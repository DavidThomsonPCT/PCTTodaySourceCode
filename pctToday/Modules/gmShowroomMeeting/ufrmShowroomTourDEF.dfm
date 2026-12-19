object frmShowroomTourDEF: TfrmShowroomTourDEF
  Left = 0
  Top = 0
  Caption = 'Schedule Tour Appointment'
  ClientHeight = 897
  ClientWidth = 933
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  TextHeight = 13
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 933
    Height = 44
    Align = alTop
    TabOrder = 0
    DesignSize = (
      933
      44)
    object tbTour: TToolBar
      Left = 1
      Top = 1
      Width = 248
      Height = 42
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Color = clBtnFace
      Images = dmShowroomMeeting.imgList
      ParentColor = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object ToolButton2: TToolButton
        Left = 0
        Top = 0
        Width = 10
        Caption = 'tbSeparator1'
        Style = tbsSeparator
      end
      object btnTourSave: TToolButton
        Left = 10
        Top = 0
        Action = acMeetingSave
      end
      object btnTourCancel: TToolButton
        Left = 51
        Top = 0
        Action = acMeetingCancel
      end
      object ToolButton5: TToolButton
        Left = 92
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 13
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 100
        Top = 0
        Caption = 'Admin Mode'
        ImageIndex = 18
        Style = tbsCheck
        OnClick = btnAdminClick
      end
      object ToolButton3: TToolButton
        Left = 141
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 26
        Style = tbsSeparator
      end
      object btnCancelTour: TToolButton
        Left = 149
        Top = 0
        Hint = 'Cancel Tour'
        Caption = 'Cancel Tour'
        ImageIndex = 20
        OnClick = btnCancelTourClick
      end
      object ToolButton4: TToolButton
        Left = 190
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 36
        Style = tbsSeparator
      end
      object btnSendInvites: TToolButton
        Left = 198
        Top = 0
        Caption = 'btnSendInvites'
        ImageIndex = 19
        OnClick = btnSendInvitesClick
      end
    end
    object btnBusinessFolderLink: TButton
      Left = 784
      Top = 8
      Width = 139
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Business Folder Link'
      TabOrder = 1
      OnClick = btnBusinessFolderLinkClick
    end
  end
  object pnlCustomer: TJvCaptionPanel
    Left = 0
    Top = 44
    Width = 933
    Height = 199
    Align = alTop
    Buttons = []
    Caption = 'Customer Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object lblCompanyName: TLabel
      Left = 17
      Top = 34
      Width = 75
      Height = 13
      Caption = 'Company Name'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblStreetNumber: TLabel
      Left = 22
      Top = 56
      Width = 70
      Height = 13
      Caption = 'Street Number'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblStreet_Name: TLabel
      Left = 175
      Top = 56
      Width = 60
      Height = 13
      Caption = 'Street Name'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblAddress2: TLabel
      Left = 23
      Top = 78
      Width = 69
      Height = 13
      Caption = 'Suite / PO Box'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblCity: TLabel
      Left = 73
      Top = 100
      Width = 19
      Height = 13
      Caption = 'City'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblState: TLabel
      Left = 231
      Top = 100
      Width = 26
      Height = 13
      Caption = 'State'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblZip: TLabel
      Left = 323
      Top = 100
      Width = 14
      Height = 13
      Caption = 'Zip'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblLicenseNumber: TLabel
      Left = 46
      Top = 123
      Width = 46
      Height = 13
      Caption = 'License #'
      FocusControl = edLicenseNumber
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label22: TLabel
      Left = 178
      Top = 123
      Width = 100
      Height = 13
      Alignment = taRightJustify
      Caption = 'Primary Project Type'
      WordWrap = True
    end
    object lblWebSite: TLabel
      Left = 49
      Top = 145
      Width = 43
      Height = 13
      Caption = 'Web Site'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblMainPhone: TLabel
      Left = 26
      Top = 167
      Width = 66
      Height = 13
      Caption = 'Main Phone #'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblOwner: TLabel
      Left = 230
      Top = 167
      Width = 32
      Height = 13
      Caption = 'Owner'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label19: TLabel
      Left = 485
      Top = 30
      Width = 72
      Height = 13
      Caption = 'Company Type'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label20: TLabel
      Left = 726
      Top = 30
      Width = 28
      Height = 13
      Caption = 'Trade'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblStatus: TLabel
      Left = 526
      Top = 52
      Width = 31
      Height = 13
      Caption = 'Status'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblStatusDetail: TLabel
      Left = 726
      Top = 52
      Width = 28
      Height = 13
      Caption = 'Stage'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblAssignedSalesPerson: TLabel
      Left = 496
      Top = 74
      Width = 61
      Height = 13
      Caption = 'Sales Person'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblProjectCoordinator: TLabel
      Left = 697
      Top = 69
      Width = 57
      Height = 26
      Alignment = taRightJustify
      Caption = 'Project Coordinator'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object lblBillingTerms: TLabel
      Left = 496
      Top = 96
      Width = 61
      Height = 13
      Caption = 'Credit Terms'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblCYearVolume: TLabel
      Left = 487
      Top = 114
      Width = 70
      Height = 26
      Alignment = taRightJustify
      Caption = 'Current Years Volume'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object lblLYearVolume: TLabel
      Left = 701
      Top = 114
      Width = 53
      Height = 26
      Alignment = taRightJustify
      Caption = 'Last Years Volume'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object Label21: TLabel
      Left = 507
      Top = 145
      Width = 50
      Height = 13
      Caption = 'Comments'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblRanking: TLabel
      Left = 716
      Top = 96
      Width = 38
      Height = 13
      Caption = 'Ranking'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object edtStreetNumber: TcxDBMaskEdit
      Left = 98
      Top = 53
      DataBinding.DataField = 'Street_Number'
      DataBinding.DataSource = dsContractorInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.IgnoreMaskBlank = True
      Properties.MaskKind = emkRegExpr
      Properties.EditMask = '\d+'
      Properties.MaxLength = 0
      Properties.ReadOnly = True
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWhite
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlack
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.LookAndFeel.Kind = lfStandard
      Style.IsFontAssigned = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.LookAndFeel.Kind = lfStandard
      StyleDisabled.TextColor = clWindowText
      StyleDisabled.TextStyle = []
      StyleFocused.Color = clInfoBk
      StyleFocused.LookAndFeel.Kind = lfStandard
      StyleHot.Color = clSkyBlue
      StyleHot.LookAndFeel.Kind = lfStandard
      StyleReadOnly.LookAndFeel.Kind = lfStandard
      TabOrder = 0
      Width = 70
    end
    object edtStreet_Name: TcxDBTextEdit
      Left = 241
      Top = 53
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dsContractorInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = False
      Style.Color = clWhite
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlack
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      StyleDisabled.TextStyle = []
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 1
      Width = 162
    end
    object edtAddress2: TcxDBTextEdit
      Left = 98
      Top = 75
      DataBinding.DataField = 'Address2'
      DataBinding.DataSource = dsContractorInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = False
      Style.Color = clWhite
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlack
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clBlack
      StyleDisabled.TextStyle = []
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 2
      Width = 305
    end
    object edtCity: TcxDBTextEdit
      Left = 98
      Top = 96
      DataBinding.DataField = 'City'
      DataBinding.DataSource = dsContractorInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = False
      Style.Color = clWhite
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlack
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      StyleDisabled.TextStyle = []
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 3
      Width = 118
    end
    object edtState: TcxDBTextEdit
      Left = 263
      Top = 97
      DataBinding.DataField = 'State'
      DataBinding.DataSource = dsContractorInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = False
      Style.Color = clWhite
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlack
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      StyleDisabled.TextStyle = []
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 4
      Width = 29
    end
    object edtZip: TcxDBMaskEdit
      Left = 343
      Top = 97
      DataBinding.DataField = 'Zip'
      DataBinding.DataSource = dsContractorInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.EditMask = '00000;1;_'
      Properties.MaxLength = 0
      Properties.ReadOnly = False
      Style.Color = clWhite
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clBlack
      StyleDisabled.TextStyle = []
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 5
      Width = 60
    end
    object edLicenseNumber: TcxDBMaskEdit
      Left = 98
      Top = 120
      DataBinding.DataField = 'LicenseNumber'
      DataBinding.DataSource = dsContractorInfo
      Enabled = False
      Properties.MaskKind = emkRegExpr
      Properties.MaxLength = 0
      Properties.ReadOnly = True
      Style.Color = clWhite
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clBlack
      StyleDisabled.TextStyle = []
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 6
      Width = 70
    end
    object edtPrimaryConstType: TcxDBTextEdit
      Left = 284
      Top = 120
      DataBinding.DataField = 'Primary_Const_Type'
      DataBinding.DataSource = dsContractorInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = False
      Style.Color = clWhite
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlack
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      StyleDisabled.TextStyle = []
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 7
      Width = 119
    end
    object edWebSite: TcxDBHyperLinkEdit
      Left = 98
      Top = 142
      DataBinding.DataField = 'Web_Site'
      DataBinding.DataSource = dsContractorInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.SingleClick = True
      Properties.UsePrefix = upNever
      Style.Color = clWhite
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextStyle = [fsUnderline]
      TabOrder = 8
      Width = 305
    end
    object edMainPhone: TcxDBTextEdit
      Left = 98
      Top = 164
      DataBinding.DataField = 'Phone'
      DataBinding.DataSource = dsContractorInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = False
      Style.Color = clWhite
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clBlack
      StyleDisabled.TextStyle = []
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 9
      Width = 126
    end
    object edtOwner: TcxDBTextEdit
      Left = 263
      Top = 164
      DataBinding.DataField = 'Owner'
      DataBinding.DataSource = dsContractorInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = False
      Style.Color = clWhite
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clBlack
      StyleDisabled.TextStyle = []
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 10
      Width = 140
    end
    object edtCustomerType: TcxDBTextEdit
      Left = 563
      Top = 27
      DataBinding.DataField = 'Customer_Type'
      DataBinding.DataSource = dsContractorInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = False
      Style.Color = clWhite
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlack
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      StyleDisabled.TextStyle = []
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 11
      Width = 125
    end
    object edtTrade: TcxDBTextEdit
      Left = 760
      Top = 25
      DataBinding.DataField = 'Trade'
      DataBinding.DataSource = dsContractorInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = False
      Style.Color = clWhite
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlack
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      StyleDisabled.TextStyle = []
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 12
      Width = 125
    end
    object edtAcctStatus: TcxDBTextEdit
      Left = 563
      Top = 49
      DataBinding.DataField = 'AcctStatus'
      DataBinding.DataSource = dsContractorInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = False
      Style.Color = clWhite
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlack
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      StyleDisabled.TextStyle = []
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 13
      Width = 125
    end
    object edtAcctStage: TcxDBTextEdit
      Left = 760
      Top = 49
      DataBinding.DataField = 'ContractorStage'
      DataBinding.DataSource = dsContractorInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = False
      Style.Color = clWhite
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlack
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      StyleDisabled.TextStyle = []
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 14
      Width = 125
    end
    object edtSalesPerson: TcxDBTextEdit
      Left = 563
      Top = 71
      DataBinding.DataField = 'Sales_Person'
      DataBinding.DataSource = dsContractorInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = False
      Style.Color = clWhite
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlack
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      StyleDisabled.TextStyle = []
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 15
      Width = 125
    end
    object edtProject_Coord: TcxDBTextEdit
      Left = 760
      Top = 71
      DataBinding.DataField = 'Project_Coord'
      DataBinding.DataSource = dsContractorInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = False
      Style.Color = clWhite
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlack
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      StyleDisabled.TextStyle = []
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 16
      Width = 125
    end
    object edtBillingTerms: TcxDBTextEdit
      Left = 563
      Top = 93
      DataBinding.DataField = 'Billing_Terms'
      DataBinding.DataSource = dsContractorInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = False
      Style.Color = clWhite
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlack
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      StyleDisabled.TextStyle = []
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 17
      Width = 125
    end
    object edtRanking: TcxDBTextEdit
      Left = 760
      Top = 93
      TabStop = False
      DataBinding.DataField = 'Ranking'
      DataBinding.DataSource = dsContractorInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.Color = clWhite
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      StyleDisabled.TextStyle = []
      StyleFocused.Color = clInfoBk
      StyleHot.Color = clSkyBlue
      TabOrder = 18
      Width = 125
    end
    object edtCYearVolume: TcxDBCurrencyEdit
      Left = 563
      Top = 116
      TabStop = False
      DataBinding.DataField = 'Current_Years_Volume'
      DataBinding.DataSource = dsContractorInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Properties.UseThousandSeparator = True
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWhite
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      StyleDisabled.TextStyle = []
      TabOrder = 19
      Width = 125
    end
    object edtLYearVolume: TcxDBCurrencyEdit
      Left = 760
      Top = 116
      TabStop = False
      DataBinding.DataField = 'Last_Years_Volume'
      DataBinding.DataSource = dsContractorInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Properties.UseThousandSeparator = True
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWhite
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      StyleDisabled.TextStyle = []
      TabOrder = 20
      Width = 125
    end
    object mContractorComments: TcxDBMemo
      Left = 563
      Top = 142
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsContractorInfo
      ParentFont = False
      Properties.ReadOnly = True
      Properties.ScrollBars = ssVertical
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      StyleDisabled.TextStyle = []
      TabOrder = 21
      Height = 45
      Width = 322
    end
    object cbContractor: TcxDBLookupComboBox
      Left = 98
      Top = 29
      DataBinding.DataField = 'ContractorID'
      DataBinding.DataSource = dsMeeting
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'ContractorName'
        end>
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsContractorList
      Properties.OnCloseUp = cbContractorPropertiesCloseUp
      Style.Color = clWindow
      TabOrder = 22
      OnEnter = cbContractorEnter
      OnExit = cbContractorExit
      Width = 305
    end
  end
  object pnlContacts: TJvCaptionPanel
    Left = 0
    Top = 243
    Width = 933
    Height = 209
    Align = alTop
    Buttons = []
    Caption = 'Contact Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdContacts: TcxGrid
      Left = 1
      Top = 24
      Width = 925
      Height = 178
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvContacts: TcxGridDBTableView
        Navigator.Buttons.First.Visible = True
        Navigator.Buttons.PriorPage.Visible = True
        Navigator.Buttons.Prior.Visible = True
        Navigator.Buttons.Next.Visible = True
        Navigator.Buttons.NextPage.Visible = True
        Navigator.Buttons.Last.Visible = True
        Navigator.Buttons.Insert.Visible = True
        Navigator.Buttons.Append.Visible = False
        Navigator.Buttons.Delete.Visible = True
        Navigator.Buttons.Edit.Visible = True
        Navigator.Buttons.Post.Visible = True
        Navigator.Buttons.Cancel.Visible = True
        Navigator.Buttons.Refresh.Visible = True
        Navigator.Buttons.SaveBookmark.Visible = True
        Navigator.Buttons.GotoBookmark.Visible = True
        Navigator.Buttons.Filter.Visible = True
        DataController.DataSource = dsContacts
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvContactsFirst_Name
          end>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to add a new Contact'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmShowroomMeeting.styOddRow
        object tvContactsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvContactsFirst_Name: TcxGridDBColumn
          Caption = 'First Name'
          DataBinding.FieldName = 'First_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvContactsLast_Name: TcxGridDBColumn
          Caption = 'Last Name'
          DataBinding.FieldName = 'Last_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvContactsTitle: TcxGridDBColumn
          DataBinding.FieldName = 'Title'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvContactsPhone: TcxGridDBColumn
          DataBinding.FieldName = 'Phone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 144
        end
        object tvContactsCell: TcxGridDBColumn
          DataBinding.FieldName = 'Cell'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvContactsHomePhone: TcxGridDBColumn
          Caption = 'Home'
          DataBinding.FieldName = 'HomePhone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvContactsFax: TcxGridDBColumn
          DataBinding.FieldName = 'Fax'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvContactsEmail: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.SingleClick = True
          Properties.Prefix = 'mailto:'
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
        object tvContactsLinkID: TcxGridDBColumn
          DataBinding.FieldName = 'LinkID'
          Visible = False
          Width = 50
        end
      end
      object lvContacts: TcxGridLevel
        GridView = tvContacts
      end
    end
  end
  object pnlTourAppointments: TPanel
    Left = 0
    Top = 452
    Width = 933
    Height = 287
    Align = alTop
    TabOrder = 3
    object Splitter1: TSplitter
      Left = 489
      Top = 1
      Height = 285
      ExplicitLeft = 640
      ExplicitTop = 56
      ExplicitHeight = 100
    end
    object pnlAppointment: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 488
      Height = 285
      Align = alLeft
      Buttons = []
      Caption = 'Appointment Information'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Locked = True
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object Label2: TLabel
        Left = 276
        Top = 25
        Width = 39
        Height = 13
        Caption = 'Logged:'
      end
      object Label5: TLabel
        Left = 4
        Top = 25
        Width = 91
        Height = 13
        Caption = 'Appointment Date:'
      end
      object Label8: TLabel
        Left = 32
        Top = 72
        Width = 63
        Height = 13
        Caption = 'Product Line:'
      end
      object Label9: TLabel
        Left = 51
        Top = 120
        Width = 44
        Height = 13
        Caption = 'Location:'
      end
      object Label6: TLabel
        Left = 5
        Top = 48
        Width = 90
        Height = 13
        Caption = 'Appointment Time:'
      end
      object Label17: TLabel
        Left = 243
        Top = 72
        Width = 72
        Height = 13
        Caption = 'Lunch Needed:'
      end
      object Label1: TLabel
        Left = 11
        Top = 211
        Width = 84
        Height = 13
        Caption = 'Meeting Purpose:'
      end
      object Label3: TLabel
        Left = 247
        Top = 48
        Width = 68
        Height = 13
        Caption = 'Scheduled By:'
      end
      object Label10: TLabel
        Left = 261
        Top = 96
        Width = 54
        Height = 13
        Caption = '# Lunches:'
      end
      object Label11: TLabel
        Left = 26
        Top = 96
        Width = 69
        Height = 13
        Caption = 'Meeting Type:'
      end
      object edtAppointment_StartDate: TcxDBDateEdit
        Left = 101
        Top = 22
        DataBinding.DataField = 'Appointment_Start'
        DataBinding.DataSource = dsMeeting
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        OnExit = edtAppointment_StartDateExit
        Width = 121
      end
      object mComments: TcxDBMemo
        Left = 11
        Top = 225
        DataBinding.DataField = 'Comments'
        DataBinding.DataSource = dsMeeting
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        OnExit = mCommentsExit
        Height = 50
        Width = 460
      end
      object cbMeetingType: TcxDBComboBox
        Left = 101
        Top = 69
        DataBinding.DataField = 'Meeting_Type'
        DataBinding.DataSource = dsMeeting
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Cabinets'
          'Appliance'
          'Solid Surface'
          'Flooring'
          'Design Service'
          'Window Covering')
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        OnExit = cbMeetingTypeExit
        Width = 121
      end
      object cbLocation: TcxDBComboBox
        Left = 101
        Top = 117
        DataBinding.DataField = 'Location'
        DataBinding.DataSource = dsMeeting
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Pleasanton'
          'Brentwood')
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        OnExit = cbLocationExit
        Width = 121
      end
      object edtScheduledBy: TcxDBLookupComboBox
        Left = 321
        Top = 45
        DataBinding.DataField = 'ScheduledBy'
        DataBinding.DataSource = dsMeeting
        Properties.Alignment.Horz = taCenter
        Properties.ClearKey = 46
        Properties.KeyFieldNames = 'SalesRep'
        Properties.ListColumns = <
          item
            FieldName = 'SalesRep'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsScheduledBy
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        OnExit = edtScheduledByExit
        Width = 82
      end
      object cbTime: TcxComboBox
        Left = 101
        Top = 45
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.Items.Strings = (
          '6:00 AM'
          '6:30 AM'
          '7:00 AM'
          '7:30 AM'
          '8:00 AM'
          '8:30 AM'
          '9:00 AM'
          '9:30 AM'
          '10:00 AM'
          '10:30 AM'
          '11:00 AM'
          '11:30 AM'
          '12:00 PM'
          '12:30 PM'
          '1:00 PM'
          '1:30 PM'
          '2:00 PM'
          '2:30 PM'
          '3:00 PM'
          '3:30 PM'
          '4:00 PM'
          '4:30 PM'
          '5:00 PM')
        Properties.OnCloseUp = cbTimePropertiesCloseUp
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        OnExit = cbTimeExit
        Width = 121
      end
      object lbLoggedInBy: TcxDBLabel
        Left = 321
        Top = 22
        DataBinding.DataField = 'LoggedIn_By'
        DataBinding.DataSource = dsMeeting
        Properties.Alignment.Horz = taCenter
        Style.BorderColor = clBtnShadow
        Style.BorderStyle = ebsUltraFlat
        StyleDisabled.BorderStyle = ebsUltraFlat
        TabOrder = 8
        Height = 21
        Width = 82
        AnchorX = 362
      end
      object edtLunchCount: TcxDBCurrencyEdit
        Left = 321
        Top = 93
        DataBinding.DataField = 'LunchCount'
        DataBinding.DataSource = dsMeeting
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        OnExit = edtLunchCountExit
        Width = 45
      end
      object edtLunchNeeded: TcxDBImageComboBox
        Left = 321
        Top = 69
        DataBinding.DataField = 'LunchNeeded'
        DataBinding.DataSource = dsMeeting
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
          end>
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        OnExit = edtLunchNeededExit
        Width = 45
      end
      object gbOffered: TGroupBox
        Left = 4
        Top = 142
        Width = 467
        Height = 63
        Caption = 'Approved Job Services'
        TabOrder = 7
        object Label4: TLabel
          Left = 302
          Top = 18
          Width = 75
          Height = 13
          Alignment = taCenter
          Caption = 'Design Services'
        end
        object Label15: TLabel
          Left = 152
          Top = 18
          Width = 67
          Height = 13
          Alignment = taCenter
          Caption = 'Counter/Floor'
        end
        object Label7: TLabel
          Left = 20
          Top = 18
          Width = 42
          Height = 13
          Alignment = taCenter
          Caption = 'Cabinets'
        end
        object Label13: TLabel
          Left = 11
          Top = 41
          Width = 51
          Height = 13
          Alignment = taCenter
          Caption = 'Appliances'
        end
        object Label14: TLabel
          Left = 157
          Top = 41
          Width = 62
          Height = 13
          Alignment = taCenter
          Caption = 'Solid Surface'
          Visible = False
          WordWrap = True
        end
        object Label16: TLabel
          Left = 288
          Top = 41
          Width = 84
          Height = 13
          Alignment = taCenter
          Caption = 'Window Covering'
          WordWrap = True
        end
        object edtOfferServices: TcxDBImageComboBox
          Left = 383
          Top = 14
          DataBinding.DataField = 'OfferServices'
          DataBinding.DataSource = dsMeeting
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
            end>
          Style.Color = clWindow
          StyleDisabled.TextColor = clWindowText
          TabOrder = 4
          OnExit = edtOfferCabinetsExit
          Width = 45
        end
        object edtOfferFlooring: TcxDBImageComboBox
          Left = 225
          Top = 14
          DataBinding.DataField = 'OfferFlooring'
          DataBinding.DataSource = dsMeeting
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
            end>
          Style.Color = clWindow
          StyleDisabled.TextColor = clWindowText
          TabOrder = 3
          OnExit = edtOfferCabinetsExit
          Width = 45
        end
        object edtOfferCabinets: TcxDBImageComboBox
          Left = 68
          Top = 14
          DataBinding.DataField = 'OfferCabinets'
          DataBinding.DataSource = dsMeeting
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
            end>
          Style.Color = clWindow
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          OnExit = edtOfferCabinetsExit
          Width = 45
        end
        object edtOfferAppliances: TcxDBImageComboBox
          Left = 68
          Top = 37
          DataBinding.DataField = 'OfferApplinaces'
          DataBinding.DataSource = dsMeeting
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
            end>
          Style.Color = clWindow
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          OnExit = edtOfferCabinetsExit
          Width = 45
        end
        object edtOfferCounterTops: TcxDBImageComboBox
          Left = 225
          Top = 37
          DataBinding.DataField = 'OfferCounterTops'
          DataBinding.DataSource = dsMeeting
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
            end>
          Style.Color = clWindow
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Visible = False
          OnExit = edtOfferCabinetsExit
          Width = 45
        end
        object edtOfferWindow: TcxDBImageComboBox
          Left = 383
          Top = 37
          DataBinding.DataField = 'OfferWindowCoverings'
          DataBinding.DataSource = dsMeeting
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
            end>
          Style.Color = clWindow
          StyleDisabled.TextColor = clWindowText
          TabOrder = 5
          OnExit = edtOfferCabinetsExit
          Width = 45
        end
      end
      object edtLoggedInDate: TcxDBDateEdit
        Left = 406
        Top = 22
        DataBinding.DataField = 'LoggedIn_Date'
        DataBinding.DataSource = dsMeeting
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 10
        Width = 75
      end
      object edtWalkIn: TcxTextEdit
        Left = 101
        Top = 93
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 11
        Width = 121
      end
    end
    object pnlAttendees: TJvCaptionPanel
      Left = 492
      Top = 1
      Width = 440
      Height = 285
      Align = alClient
      Buttons = []
      Caption = 'Attendees'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object grdTourAttendees: TcxGrid
        Left = 1
        Top = 24
        Width = 432
        Height = 254
        Align = alClient
        TabOrder = 0
        OnEnter = grdTourAttendeesEnter
        object tvTourAttendees: TcxGridDBTableView
          DataController.DataSource = dsTourAttendees
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
            end>
          NewItemRow.InfoText = 'Click here to add a new attendee'
          NewItemRow.Visible = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Appending = True
          OptionsData.CancelOnExit = False
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmShowroomMeeting.styOddRow
          Styles.Header = dmShowroomMeeting.styBold
          object tvTourAttendeesTourAttendeeID: TcxGridDBColumn
            Caption = 'Tour Attendee ID'
            DataBinding.FieldName = 'TourAttendeeID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvTourAttendeesContactID: TcxGridDBColumn
            Caption = 'Contact Name'
            DataBinding.FieldName = 'ContactID'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ImmediatePost = True
            Properties.KeyFieldNames = 'ID'
            Properties.ListColumns = <
              item
                FieldName = 'Name'
              end>
            Properties.ListSource = dsContactsList
            HeaderAlignmentHorz = taCenter
            Width = 157
          end
          object tvTourAttendeesShowroomTourID: TcxGridDBColumn
            Caption = 'Showroom Tour ID'
            DataBinding.FieldName = 'ShowroomTourID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvTourAttendeesTitle: TcxGridDBColumn
            DataBinding.FieldName = 'Title'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 142
          end
          object tvTourAttendeesCellPhone: TcxGridDBColumn
            DataBinding.FieldName = 'Cell'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 118
          end
        end
        object lvTourAttendees: TcxGridLevel
          GridView = tvTourAttendees
        end
      end
    end
  end
  object pnlFollowUp: TJvCaptionPanel
    Left = 0
    Top = 739
    Width = 933
    Height = 158
    Align = alClient
    Buttons = []
    Caption = 'Followup Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    object grdFollowUp: TcxGrid
      Left = 1
      Top = 24
      Width = 925
      Height = 127
      Align = alClient
      TabOrder = 0
      OnEnter = grdFollowUpEnter
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvFollowUp: TcxGridDBTableView
        OnDblClick = tvFollowUpDblClick
        OnCanFocusRecord = tvFollowUpCanFocusRecord
        OnEditing = tvFollowUpEditing
        OnEditKeyDown = tvFollowUpEditKeyDown
        DataController.DataSource = dsTourFollowup
        DataController.DetailKeyFieldNames = 'ID'
        NewItemRow.InfoText = 'Click here to add a new Follow Up entry'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OnColumnHeaderClick = tvFollowUpColumnHeaderClick
        object tvFollowUpID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvFollowUpEntryDate: TcxGridDBColumn
          Caption = 'Log In Date'
          DataBinding.FieldName = 'EntryDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          SortIndex = 0
          SortOrder = soDescending
          Width = 85
        end
        object tvFollowUpUserName: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'UserName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 76
        end
        object tvFollowUpFollowUpSource: TcxGridDBColumn
          Caption = 'Team'
          DataBinding.FieldName = 'FollowUpSource'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Cab'
            'App'
            'SS'
            'FL'
            'DS'
            'WC')
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvFollowUpType: TcxGridDBColumn
          Caption = 'Source'
          DataBinding.FieldName = 'Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvFollowUpContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 79
        end
        object tvFollowUpComments: TcxGridDBColumn
          Caption = 'Follow-Up Comments'
          DataBinding.FieldName = 'Comments'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 384
        end
        object tvFollowUpActionTaken: TcxGridDBColumn
          Caption = 'Action Taken'
          DataBinding.FieldName = 'ActionTaken'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              SortOrder = soAscending
              FieldName = 'ActionTaken'
            end>
          Properties.ListSource = dsActionTaken
          HeaderAlignmentHorz = taCenter
          Width = 143
        end
        object tvFollowUpNextFollowUp: TcxGridDBColumn
          Caption = 'Next Follow-Up'
          DataBinding.FieldName = 'NextFollowUp'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvFollowUp: TcxGridLevel
        GridView = tvFollowUp
      end
    end
  end
  object dsMeeting: TDataSource
    DataSet = datMeeting
    Left = 128
    Top = 670
  end
  object alMeetingDB: TActionList
    Images = dmShowroomMeeting.imgList
    OnUpdate = alMeetingDBUpdate
    Left = 792
    object acMeetingSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acMeetingSaveExecute
    end
    object acMeetingCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acMeetingCancelExecute
    end
  end
  object dsContractorInfo: TDataSource
    DataSet = qryContractorInfo
    Left = 433
    Top = 150
  end
  object dsTourFollowup: TDataSource
    DataSet = datTourFollowup
    Left = 208
    Top = 800
  end
  object dsActionTaken: TDataSource
    DataSet = qryActionTaken
    Left = 777
    Top = 818
  end
  object dsContacts: TDataSource
    DataSet = datContacts
    Left = 625
    Top = 382
  end
  object dsTourAttendees: TDataSource
    DataSet = datTourAttendees
    Left = 500
    Top = 574
  end
  object dsContactsList: TDataSource
    DataSet = qryContactsList
    Left = 465
    Top = 371
  end
  object dsContractorList: TDataSource
    DataSet = qryContractorList
    Left = 105
    Top = 365
  end
  object dsScheduledBy: TDataSource
    DataSet = qryScheduledBy
    Left = 464
    Top = 701
  end
  object qrySenderEmail: TFDQuery
    Connection = dmShowroomMeeting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT eMail '
      'FROM gasBinder.dbo.Users '
      'WHERE UserID = :UserID')
    Left = 424
    Top = 16
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryInviteList: TFDQuery
    Connection = dmShowroomMeeting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @listStr VARCHAR(MAX)'
      'SELECT @listStr = COALESCE(@listStr+'#39';'#39' ,'#39#39') + Email'
      'FROM MeetingAttendees '
      'WHERE ShowroomMeetingID = :ShowroomMeetingID'
      'SELECT @listStr AS EmailList')
    Left = 624
    Top = 16
    ParamData = <
      item
        Name = 'SHOWROOMMEETINGID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryContractorInfo: TFDQuery
    Connection = dmShowroomMeeting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT C.*, OC.Status, CS.ContractorStage'
      'FROM Contractor C'
      
        #9'INNER JOIN ContractorOpenClosedReason OC ON OC.ID = C.OpenClose' +
        'dID'
      #9'INNER JOIN vContractorStatusStage CS ON CS.ContractorID = C.ID'
      'WHERE C.ID = :ContractorID')
    Left = 432
    Top = 92
    ParamData = <
      item
        Name = 'CONTRACTORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryContractorList: TFDQuery
    Connection = dmShowroomMeeting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT C.ID, C.Name AS ContractorName, OC.Status'
      'FROM Contractor C'
      
        #9'INNER JOIN ContractorOpenClosedReason OC ON OC.ID = C.OpenClose' +
        'dID'
      'WHERE  OC.Status = '#39'Open'#39
      'ORDER BY C.Name ')
    Left = 104
    Top = 315
  end
  object qryAppointmentExists: TFDQuery
    Connection = dmShowroomMeeting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE'#9'@JOBID INT = :JobID'
      'DECLARE @DATE DATETIME'
      ''
      'SET @DATE = CONVERT(VARCHAR(10), GETDATE(),101)'
      ''
      'SELECT ShowroomMeetingID, JobID, Appointment_Start'
      'FROM ShowroomMeeting'
      'WHERE JobID = @JOBID'
      #9'AND Appointment_Start >= @DATE'
      '')
    Left = 288
    Top = 315
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryContactsList: TFDQuery
    Connection = dmShowroomMeeting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'ID'
      #9',First_Name'
      #9',Last_Name'
      #9',Name'
      #9',Title'
      #9',Phone'
      #9',Cell'
      #9',HomePhone'
      #9',Fax'
      #9',Email'
      #9',ContractorID'
      'FROM Leads_Contacts'
      'WHERE ContractorID = :ContractorID')
    Left = 464
    Top = 315
    ParamData = <
      item
        Name = 'CONTRACTORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datContacts: TFDQuery
    AfterPost = datContactsAfterPost
    OnNewRecord = datContactsNewRecord
    Connection = dmShowroomMeeting.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'ID'
      #9',First_Name'
      #9',Last_Name'
      #9',Name'
      #9',Title'
      #9',Phone'
      #9',Cell'
      #9',HomePhone'
      #9',Fax'
      #9',Email'
      #9',ContractorID'
      'FROM Leads_Contacts'
      'WHERE ContractorID = :ContractorID')
    Left = 624
    Top = 323
    ParamData = <
      item
        Name = 'CONTRACTORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datMeeting: TFDQuery
    AfterOpen = datMeetingAfterOpen
    BeforePost = datMeetingBeforePost
    AfterPost = datMeetingAfterPost
    AfterScroll = datMeetingAfterScroll
    OnNewRecord = datMeetingNewRecord
    Connection = dmShowroomMeeting.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ShowroomTour'
      'WHERE ShowroomTourID = :ShowroomTourID')
    Left = 125
    Top = 625
    ParamData = <
      item
        Name = 'SHOWROOMTOURID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryScheduledBy: TFDQuery
    Connection = dmShowroomMeeting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT SalesRep'
      'FROM SalesReps'
      'WHERE Active = 1 '
      '')
    Left = 468
    Top = 653
  end
  object datTourAttendees: TFDQuery
    OnNewRecord = datTourAttendeesNewRecord
    Connection = dmShowroomMeeting.conMPCS
    SQL.Strings = (
      'SELECT TourAttendeeID'
      #9',ContactID'
      #9',ShowroomTourID'
      'FROM TourAttendees'
      'WHERE ShowroomTourID = :ShowroomTourID')
    Left = 500
    Top = 525
    ParamData = <
      item
        Name = 'SHOWROOMTOURID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datTourFollowup: TFDQuery
    BeforePost = datTourFollowupBeforePost
    OnNewRecord = datTourFollowupNewRecord
    Connection = dmShowroomMeeting.conMPCS
    SQL.Strings = (
      'SELECT'
      #9' ID'
      #9',Contractor'
      #9',EntryDate'
      #9',UserName'
      #9',Contact'
      #9',Comments'
      #9',ActionTaken'
      #9',NextFollowUp'
      #9',Priority'
      #9',ContractorID'
      #9',FollowUpSource'
      'FROM  Leads_FollowUP'
      'WHERE ContractorID = :ContractorID'
      'ORDER BY ID DESC')
    Left = 160
    Top = 803
    ParamData = <
      item
        Name = 'CONTRACTORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryActionTaken: TFDQuery
    Connection = dmShowroomMeeting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM FollowupActions'
      'ORDER BY ActionTaken '
      '')
    Left = 704
    Top = 819
  end
end
