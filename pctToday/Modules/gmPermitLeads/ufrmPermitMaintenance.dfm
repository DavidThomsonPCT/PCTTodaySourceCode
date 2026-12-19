object frmPermitMaint: TfrmPermitMaint
  Left = 2231
  Top = 114
  Caption = 'Permit Maintenance'
  ClientHeight = 819
  ClientWidth = 1331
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
  object pnlPermits: TPanel
    Left = 0
    Top = 41
    Width = 913
    Height = 332
    Align = alLeft
    TabOrder = 0
    object pnlPermitInfo: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 911
      Height = 144
      Align = alTop
      Buttons = []
      Caption = 'Permit Info'
      CaptionColor = clMoneyGreen
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clBlack
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object lblReportDate: TcxLabel
        Left = 8
        Top = 21
        Caption = 'Report Date'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 71
      end
      object edReportDate: TcxDBTextEdit
        Left = 77
        Top = 20
        TabStop = False
        DataBinding.DataField = 'ReportDate'
        DataBinding.DataSource = dsPermit
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 76
      end
      object lblCounty: TcxLabel
        Left = 32
        Top = 43
        Caption = 'County'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 71
      end
      object edCounty: TcxDBTextEdit
        Left = 77
        Top = 42
        TabStop = False
        DataBinding.DataField = 'County'
        DataBinding.DataSource = dsPermit
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 220
      end
      object lblBuildingDept: TcxLabel
        Left = 4
        Top = 66
        Caption = 'Building/Dept'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 4
        AnchorX = 71
      end
      object edBuildingDept: TcxDBTextEdit
        Left = 77
        Top = 65
        TabStop = False
        DataBinding.DataField = 'BuildingDept'
        DataBinding.DataSource = dsPermit
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 220
      end
      object lblPermitStatus: TcxLabel
        Left = 3
        Top = 89
        Caption = 'Permit Status'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 6
        AnchorX = 71
      end
      object edPermitStatus: TcxDBTextEdit
        Left = 77
        Top = 88
        TabStop = False
        DataBinding.DataField = 'PermitStatus'
        DataBinding.DataSource = dsPermit
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 220
      end
      object lblProposedWork: TcxLabel
        Left = 315
        Top = 21
        Caption = 'Proposed Work'
        TabOrder = 8
      end
      object edProposedWork: TcxDBTextEdit
        Left = 398
        Top = 20
        DataBinding.DataField = 'ProposedWork'
        DataBinding.DataSource = dsPermit
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        StyleDisabled.TextStyle = [fsBold]
        TabOrder = 9
        Width = 258
      end
      object lblWorkIncludes: TcxLabel
        Left = 320
        Top = 43
        Caption = 'Work Includes'
        TabOrder = 10
      end
      object lblSiteStreetNumber: TcxLabel
        Left = 352
        Top = 89
        Caption = 'Address'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 11
        AnchorX = 395
      end
      object edSiteStreetNumber: TcxDBTextEdit
        Left = 398
        Top = 88
        DataBinding.DataField = 'SiteStreetNumber'
        DataBinding.DataSource = dsPermit
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 12
        Width = 44
      end
      object edSiteStreetName: TcxDBTextEdit
        Left = 444
        Top = 88
        DataBinding.DataField = 'SiteStreetName'
        DataBinding.DataSource = dsPermit
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 13
        Width = 212
      end
      object lblSiteCity: TcxLabel
        Left = 369
        Top = 111
        Caption = 'City'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 14
        AnchorX = 392
      end
      object edSiteCity: TcxDBTextEdit
        Left = 398
        Top = 110
        DataBinding.DataField = 'SiteCity'
        DataBinding.DataSource = dsPermit
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 15
        Width = 150
      end
      object edSiteState: TcxDBTextEdit
        Left = 554
        Top = 110
        DataBinding.DataField = 'SiteState'
        DataBinding.DataSource = dsPermit
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 16
        Width = 26
      end
      object edSiteZip: TcxDBTextEdit
        Left = 584
        Top = 110
        DataBinding.DataField = 'SiteZip'
        DataBinding.DataSource = dsPermit
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 17
        Width = 72
      end
      object lblWorkValuation: TcxLabel
        Left = 676
        Top = 21
        Caption = 'Work $'
        TabOrder = 18
      end
      object edWorkValuation: TcxDBCurrencyEdit
        Left = 720
        Top = 20
        DataBinding.DataField = 'WorkValuation'
        DataBinding.DataSource = dsPermit
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Properties.ReadOnly = True
        Style.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        StyleDisabled.TextStyle = [fsBold]
        TabOrder = 19
        Width = 83
      end
      object cxLabel4: TcxLabel
        Left = 825
        Top = 21
        Caption = 'Rank'
        TabOrder = 20
      end
      object cxDBCurrencyEdit1: TcxDBCurrencyEdit
        Left = 859
        Top = 20
        DataBinding.DataField = 'Rank_Test'
        DataBinding.DataSource = dsPermit
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Properties.ReadOnly = True
        Style.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        StyleDisabled.TextStyle = [fsBold]
        TabOrder = 21
        Width = 27
      end
      object lblDateIssued: TcxLabel
        Left = 37
        Top = 113
        Caption = 'Issued'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 22
        AnchorX = 73
      end
      object edDateIssued: TcxDBDateEdit
        Left = 77
        Top = 112
        TabStop = False
        DataBinding.DataField = 'DatePermitIssued'
        DataBinding.DataSource = dsPermit
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = True
        Style.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 23
        Width = 76
      end
      object cxDBMemo1: TcxDBMemo
        Left = 398
        Top = 42
        DataBinding.DataField = 'WorkIncludes'
        DataBinding.DataSource = dsPermit
        Enabled = False
        Properties.Alignment = taCenter
        StyleDisabled.TextColor = clWindowText
        StyleDisabled.TextStyle = [fsBold]
        TabOrder = 24
        Height = 44
        Width = 258
      end
    end
    object pnlSecondRow: TPanel
      Left = 1
      Top = 145
      Width = 911
      Height = 186
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 1
      object pnlPermitContractor: TJvCaptionPanel
        Left = 623
        Top = 0
        Width = 288
        Height = 186
        Align = alRight
        Buttons = []
        Caption = 'Permit Contractor'
        CaptionColor = clMoneyGreen
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clBlack
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        object lblContractorName: TcxLabel
          Left = 2
          Top = 44
          Caption = 'Contractor'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 0
          AnchorX = 58
        end
        object lblContractorPermitName: TcxDBTextEdit
          Left = 60
          Top = 43
          TabStop = False
          DataBinding.DataField = 'ContractorName'
          DataBinding.DataSource = dsPermit
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Style.Color = clWindow
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          Width = 220
        end
        object lblContractorStreetNumber: TcxLabel
          Left = 13
          Top = 89
          Caption = 'Address'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 2
          AnchorX = 56
        end
        object edContractorStreetNumber: TcxDBTextEdit
          Left = 60
          Top = 88
          DataBinding.DataField = 'ContractorStreetNumber'
          DataBinding.DataSource = dsPermit
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 3
          Width = 44
        end
        object edContractorStreetName: TcxDBTextEdit
          Left = 106
          Top = 88
          DataBinding.DataField = 'ContractorStreetName'
          DataBinding.DataSource = dsPermit
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 4
          Width = 174
        end
        object lblContractorCity: TcxLabel
          Left = 33
          Top = 112
          Caption = 'City'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 5
          AnchorX = 56
        end
        object edContractorCity: TcxDBTextEdit
          Left = 60
          Top = 111
          DataBinding.DataField = 'ContractorCity'
          DataBinding.DataSource = dsPermit
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 6
          Width = 117
        end
        object edContractorState: TcxDBTextEdit
          Left = 180
          Top = 111
          DataBinding.DataField = 'ContractorState'
          DataBinding.DataSource = dsPermit
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 7
          Width = 26
        end
        object edContractorZip: TcxDBTextEdit
          Left = 208
          Top = 111
          DataBinding.DataField = 'ContractorZip'
          DataBinding.DataSource = dsPermit
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 8
          Width = 72
        end
        object lblContractorPhone: TcxLabel
          Left = 22
          Top = 67
          Caption = 'Phone'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 9
          AnchorX = 56
        end
        object edContractorPhone: TcxDBTextEdit
          Left = 60
          Top = 66
          DataBinding.DataField = 'ContractorPhone'
          DataBinding.DataSource = dsPermit
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 10
          Width = 121
        end
        object lblLicense: TcxLabel
          Left = 35
          Top = 23
          Caption = 'Lic.'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 11
          AnchorX = 55
        end
        object edLicense: TcxDBTextEdit
          Left = 60
          Top = 21
          DataBinding.DataField = 'License'
          DataBinding.DataSource = dsPermit
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 12
          Width = 83
        end
        object edtEmail: TcxDBTextEdit
          Left = 60
          Top = 135
          DataBinding.DataField = 'Email'
          DataBinding.DataSource = dsPermit
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Style.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 13
          Width = 220
        end
        object cxLabel1: TcxLabel
          Left = 27
          Top = 136
          Caption = 'Email'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 14
          AnchorX = 55
        end
        object cxLabel17: TcxLabel
          Left = 11
          Top = 159
          Caption = 'WebSite'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 15
          AnchorX = 55
        end
        object cxDBTextEdit8: TcxDBTextEdit
          Left = 60
          Top = 158
          DataBinding.DataField = 'WebSite'
          DataBinding.DataSource = dsPermit
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Style.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 16
          Width = 220
        end
      end
      object pnlOwnerInfo: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 300
        Height = 186
        Align = alLeft
        Buttons = []
        Caption = 'Property Owner'
        CaptionColor = clMoneyGreen
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clBlack
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 1
        object lblOwnerFirstName: TcxLabel
          Left = 19
          Top = 25
          Caption = 'Name'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 0
          AnchorX = 50
        end
        object edOwnerFirstName: TcxDBTextEdit
          Left = 56
          Top = 24
          DataBinding.DataField = 'OwnerFirstName'
          DataBinding.DataSource = dsPermit
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          Width = 85
        end
        object edOwnerLastName: TcxDBTextEdit
          Left = 147
          Top = 24
          DataBinding.DataField = 'OwnerLastName'
          DataBinding.DataSource = dsPermit
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Width = 132
        end
        object lblOwnerStreetNumber: TcxLabel
          Left = 7
          Top = 50
          Caption = 'Address'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 3
          AnchorX = 50
        end
        object edOwnerStreetNumber: TcxDBTextEdit
          Left = 56
          Top = 49
          DataBinding.DataField = 'OwnerStreetNumber'
          DataBinding.DataSource = dsPermit
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 4
          Width = 44
        end
        object edOwnerStreetName: TcxDBTextEdit
          Left = 105
          Top = 49
          DataBinding.DataField = 'OwnerStreetName'
          DataBinding.DataSource = dsPermit
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 5
          Width = 174
        end
        object lblOwnerCity: TcxLabel
          Left = 27
          Top = 76
          Caption = 'City'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 6
          AnchorX = 50
        end
        object edOwnerCity: TcxDBTextEdit
          Left = 56
          Top = 74
          DataBinding.DataField = 'OwnerCity'
          DataBinding.DataSource = dsPermit
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 7
          Width = 117
        end
        object lblOwnerPhone: TcxLabel
          Left = 16
          Top = 100
          Caption = 'Phone'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 8
          AnchorX = 50
        end
        object edOwnerPhone: TcxDBTextEdit
          Left = 56
          Top = 99
          DataBinding.DataField = 'OwnerPhone'
          DataBinding.DataSource = dsPermit
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 9
          Width = 121
        end
        object edOwnerState: TcxDBTextEdit
          Left = 175
          Top = 74
          DataBinding.DataField = 'OwnerState'
          DataBinding.DataSource = dsPermit
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 10
          Width = 31
        end
        object edOwnerZip: TcxDBTextEdit
          Left = 207
          Top = 74
          DataBinding.DataField = 'OwnerZip'
          DataBinding.DataSource = dsPermit
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 11
          Width = 72
        end
      end
      object sbArchitectDesigner: TScrollBox
        Left = 300
        Top = 0
        Width = 323
        Height = 186
        Align = alClient
        BevelInner = bvNone
        BevelOuter = bvNone
        BorderStyle = bsNone
        TabOrder = 2
        object pnlArchitectDesigner: TJvCaptionPanel
          Left = 0
          Top = 0
          Width = 306
          Height = 238
          Buttons = []
          Caption = 'Architect / Designer'
          CaptionColor = clMoneyGreen
          CaptionPosition = dpTop
          CaptionFont.Charset = DEFAULT_CHARSET
          CaptionFont.Color = clBlack
          CaptionFont.Height = -13
          CaptionFont.Name = 'Tahoma'
          CaptionFont.Style = [fsBold]
          OutlookLook = True
          Resizable = False
          TabOrder = 0
          object cxLabel22: TcxLabel
            Left = 36
            Top = 22
            Caption = 'Type'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 0
            AnchorX = 64
          end
          object cxDBTextEdit17: TcxDBTextEdit
            Left = 70
            Top = 21
            DataBinding.DataField = 'DesignerType'
            DataBinding.DataSource = dsPermit
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 1
            Width = 85
          end
          object cxLabel23: TcxLabel
            Left = 15
            Top = 44
            Caption = 'Company'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 2
            AnchorX = 64
          end
          object cxDBTextEdit18: TcxDBTextEdit
            Left = 70
            Top = 43
            TabStop = False
            DataBinding.DataField = 'DesignerCompany'
            DataBinding.DataSource = dsPermit
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            Style.Color = clBtnFace
            StyleDisabled.TextColor = clWindowText
            TabOrder = 3
            Width = 220
          end
          object cxLabel24: TcxLabel
            Left = 30
            Top = 67
            Caption = 'Phone'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 4
            AnchorX = 64
          end
          object cxDBTextEdit19: TcxDBTextEdit
            Left = 70
            Top = 66
            DataBinding.DataField = 'DesignerCompanyPhone'
            DataBinding.DataSource = dsPermit
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 5
            Width = 90
          end
          object cxLabel25: TcxLabel
            Left = 172
            Top = 67
            Caption = 'Fax'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 6
            AnchorX = 194
          end
          object cxDBTextEdit20: TcxDBTextEdit
            Left = 200
            Top = 66
            DataBinding.DataField = 'DesignerFax'
            DataBinding.DataSource = dsPermit
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 7
            Width = 90
          end
          object cxLabel19: TcxLabel
            Left = 21
            Top = 89
            Caption = 'Address'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 8
            AnchorX = 64
          end
          object cxDBTextEdit12: TcxDBTextEdit
            Left = 70
            Top = 88
            DataBinding.DataField = 'DesignerStreet'
            DataBinding.DataSource = dsPermit
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 9
            Width = 220
          end
          object cxLabel20: TcxLabel
            Left = 41
            Top = 112
            Caption = 'City'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 10
            AnchorX = 64
          end
          object cxDBTextEdit13: TcxDBTextEdit
            Left = 70
            Top = 111
            DataBinding.DataField = 'DesignerCity'
            DataBinding.DataSource = dsPermit
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 11
            Width = 117
          end
          object cxDBTextEdit14: TcxDBTextEdit
            Left = 187
            Top = 111
            DataBinding.DataField = 'DesignerState'
            DataBinding.DataSource = dsPermit
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 12
            Width = 26
          end
          object cxDBTextEdit15: TcxDBTextEdit
            Left = 218
            Top = 111
            DataBinding.DataField = 'DesignerZip'
            DataBinding.DataSource = dsPermit
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 13
            Width = 72
          end
          object cxLabel18: TcxLabel
            Left = 33
            Top = 181
            Caption = 'Name'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 14
            AnchorX = 64
          end
          object cxDBTextEdit9: TcxDBTextEdit
            Left = 70
            Top = 180
            DataBinding.DataField = 'DesignerFirstName'
            DataBinding.DataSource = dsPermit
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 15
            Width = 94
          end
          object cxDBTextEdit10: TcxDBTextEdit
            Left = 165
            Top = 180
            DataBinding.DataField = 'DesignerLastName'
            DataBinding.DataSource = dsPermit
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 16
            Width = 125
          end
          object cxLabel21: TcxLabel
            Left = 5
            Top = 203
            Caption = 'Priv. Phone'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 17
            AnchorX = 64
          end
          object cxDBTextEdit16: TcxDBTextEdit
            Left = 70
            Top = 202
            DataBinding.DataField = 'DesignerPrivatePhone'
            DataBinding.DataSource = dsPermit
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 18
            Width = 121
          end
          object cxLabel26: TcxLabel
            Left = 36
            Top = 135
            Caption = 'Email'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 19
            AnchorX = 64
          end
          object cxDBTextEdit11: TcxDBTextEdit
            Left = 70
            Top = 134
            DataBinding.DataField = 'DesignerEmail'
            DataBinding.DataSource = dsPermit
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            Style.Color = clBtnFace
            StyleDisabled.TextColor = clWindowText
            TabOrder = 20
            Width = 220
          end
          object cxLabel27: TcxLabel
            Left = 20
            Top = 158
            Caption = 'WebSite'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 21
            AnchorX = 64
          end
          object cxDBTextEdit21: TcxDBTextEdit
            Left = 70
            Top = 157
            DataBinding.DataField = 'DesignerWebSite'
            DataBinding.DataSource = dsPermit
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            Style.Color = clBtnFace
            StyleDisabled.TextColor = clWindowText
            TabOrder = 22
            Width = 220
          end
        end
      end
    end
  end
  object pnlPCT: TPanel
    Left = 913
    Top = 41
    Width = 418
    Height = 332
    Align = alClient
    TabOrder = 1
    object pnlClosed: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 416
      Height = 330
      Align = alClient
      Buttons = []
      Caption = 'Permit Status'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clBlack
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object Label4: TLabel
        Left = 7
        Top = 118
        Width = 83
        Height = 13
        Alignment = taRightJustify
        Caption = 'Permit Comments'
        WordWrap = True
      end
      object Label1: TLabel
        Left = 274
        Top = 65
        Width = 33
        Height = 26
        Alignment = taRightJustify
        Caption = 'Permit Assign'
        WordWrap = True
      end
      object Label2: TLabel
        Left = 257
        Top = 23
        Width = 50
        Height = 13
        Caption = 'Acct. Mgr.'
      end
      object Label3: TLabel
        Left = 262
        Top = 46
        Width = 45
        Height = 13
        Caption = 'Cab. Rep'
      end
      object Bevel1: TBevel
        Left = 1
        Top = 184
        Width = 410
        Height = 5
      end
      object mComments: TcxDBMemo
        Left = 4
        Top = 132
        DataBinding.DataField = 'Comments'
        DataBinding.DataSource = dsPermit
        ParentShowHint = False
        Properties.ScrollBars = ssVertical
        ShowHint = False
        TabOrder = 0
        Height = 47
        Width = 404
      end
      object gbClosed: TGroupBox
        Left = 17
        Top = 195
        Width = 375
        Height = 122
        Hint = 'Right Click to Re-open'
        Caption = 'Closed'
        ParentShowHint = False
        PopupMenu = pmReopen
        ShowHint = True
        TabOrder = 1
        object By: TLabel
          Left = 252
          Top = 97
          Width = 12
          Height = 13
          Caption = 'By'
        end
        object cxLabel3: TcxLabel
          Left = 24
          Top = 12
          Caption = 'Reason'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 0
          AnchorX = 64
        end
        object edtClosedReason: TcxDBLookupComboBox
          Left = 70
          Top = 11
          DataBinding.DataField = 'ClosedReasonID'
          DataBinding.DataSource = dsPermit
          Properties.Alignment.Horz = taCenter
          Properties.ClearKey = 46
          Properties.KeyFieldNames = 'PermitClosedReasonID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsPermitClosedReason
          Properties.OnCloseUp = edtClosedReasonPropertiesCloseUp
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          Width = 289
        end
        object lblDateClosed: TcxLabel
          Left = 38
          Top = 95
          Caption = 'Date'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 2
          AnchorX = 65
        end
        object edDateClosed: TcxDBDateEdit
          Left = 70
          Top = 94
          DataBinding.DataField = 'ClosedDate'
          DataBinding.DataSource = dsPermit
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ReadOnly = True
          Properties.ShowTime = False
          Style.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 3
          Width = 97
        end
        object cxLabel2: TcxLabel
          Left = 10
          Top = 37
          Caption = 'Closed Comments'
          Properties.Alignment.Horz = taRightJustify
          Properties.WordWrap = True
          TabOrder = 4
          Width = 54
          AnchorX = 64
        end
        object mClosedComments: TcxDBMemo
          Left = 70
          Top = 37
          DataBinding.DataField = 'ClosedComments'
          DataBinding.DataSource = dsPermit
          ParentShowHint = False
          Properties.ClearKey = 46
          Properties.ScrollBars = ssVertical
          ShowHint = True
          StyleDisabled.TextColor = clWindowText
          TabOrder = 5
          OnEnter = mClosedCommentsEnter
          Height = 52
          Width = 289
        end
        object edClosedBy: TcxDBTextEdit
          Left = 270
          Top = 94
          DataBinding.DataField = 'ClosedBy'
          DataBinding.DataSource = dsPermit
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 6
          Width = 89
        end
      end
      object cxLabel6: TcxLabel
        Left = 5
        Top = 21
        Caption = 'Contr. Link'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 61
      end
      object edtName: TcxDBTextEdit
        Left = 63
        Top = 20
        TabStop = False
        DataBinding.DataField = 'Name'
        DataBinding.DataSource = dsContractorInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 188
      end
      object cxLabel7: TcxLabel
        Left = 12
        Top = 68
        Caption = 'Linked By'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 4
        AnchorX = 61
      end
      object cxDBTextEdit2: TcxDBTextEdit
        Left = 63
        Top = 67
        DataBinding.DataField = 'ContractorLinkedBy'
        DataBinding.DataSource = dsPermit
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 188
      end
      object edtAccountManager: TcxDBTextEdit
        Left = 313
        Top = 20
        DataBinding.DataField = 'AccountManager'
        DataBinding.DataSource = dsContractorInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Width = 95
      end
      object edtSalesPerson: TcxDBTextEdit
        Left = 313
        Top = 43
        DataBinding.DataField = 'Sales_Person'
        DataBinding.DataSource = dsContractorInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 95
      end
      object cxLabel8: TcxLabel
        Left = -1
        Top = 93
        Caption = 'Possible Job'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 8
        AnchorX = 61
      end
      object edtPossibleJob: TcxDBCurrencyEdit
        Left = 63
        Top = 92
        DataBinding.DataField = 'PossibleMatches'
        DataBinding.DataSource = dsPermit
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 40
      end
      object cxLabel5: TcxLabel
        Left = 134
        Top = 94
        Caption = 'Jobs Matched'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 10
        AnchorX = 204
      end
      object edtJobsMatched: TcxDBCurrencyEdit
        Left = 209
        Top = 92
        DataBinding.DataField = 'JobsMatched'
        DataBinding.DataSource = dsPermit
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 11
        Width = 40
      end
      object edtUserID: TcxDBTextEdit
        Left = 313
        Top = 67
        DataBinding.DataField = 'UserID'
        DataBinding.DataSource = dsPermitAssignedTo
        PopupMenu = pmReAssign
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.Color = clBtnFace
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 12
        Width = 95
      end
      object cxLabel9: TcxLabel
        Left = 21
        Top = 39
        Caption = 'Linked Method'
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        TabOrder = 13
        Width = 40
        AnchorX = 61
      end
      object cxDBTextEdit1: TcxDBTextEdit
        Left = 63
        Top = 43
        DataBinding.DataField = 'ContractorLinkedMethod'
        DataBinding.DataSource = dsPermit
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.Color = clBtnFace
        StyleDisabled.TextColor = clWindowText
        TabOrder = 14
        Width = 188
      end
    end
  end
  object pnlContactsFollowUps: TPanel
    Left = 0
    Top = 373
    Width = 1331
    Height = 446
    Align = alBottom
    TabOrder = 3
    object pnlContacts: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 1329
      Height = 182
      Align = alTop
      Buttons = []
      Caption = 'Contacts'
      CaptionColor = clAppWorkSpace
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clBlack
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object grdContacts: TcxGrid
        Left = 1
        Top = 24
        Width = 1321
        Height = 151
        Align = alClient
        TabOrder = 0
        object tvContacts: TcxGridDBTableView
          OnKeyDown = tvContactsKeyDown
          OnCellClick = tvContactsCellClick
          OnEditing = tvContactsEditing
          DataController.DataSource = dsContacts
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoInsertOnNewItemRowFocusing]
          NewItemRow.InfoText = 'Click here to add a new Contact'
          NewItemRow.Visible = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.IncSearch = True
          OptionsCustomize.ColumnHidingOnGrouping = False
          OptionsData.Appending = True
          OptionsData.Deleting = False
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          OptionsView.Indicator = True
          Styles.ContentOdd = dmJobLeads.styOddRow
          OnColumnHeaderClick = tvContactsColumnHeaderClick
          object tvContactsID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            Visible = False
          end
          object tvContactsName: TcxGridDBColumn
            DataBinding.FieldName = 'Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 264
          end
          object tvContactsFirst_Name: TcxGridDBColumn
            Caption = 'First Name'
            DataBinding.FieldName = 'First_Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 170
          end
          object tvContactsLast_Name: TcxGridDBColumn
            Caption = 'Last Name'
            DataBinding.FieldName = 'Last_Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 170
          end
          object tvContactsTitle: TcxGridDBColumn
            DataBinding.FieldName = 'Title'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 219
          end
          object tvContactsPhone: TcxGridDBColumn
            Caption = 'Office Phone'
            DataBinding.FieldName = 'Phone'
            PropertiesClassName = 'TcxMaskEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.EditMask = '!\(999\) 000-0000;1;_'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 150
          end
          object tvContactsCell: TcxGridDBColumn
            DataBinding.FieldName = 'Cell'
            PropertiesClassName = 'TcxMaskEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.EditMask = '!\(999\) 000-0000;1;_'
            HeaderAlignmentHorz = taCenter
            Width = 190
          end
          object tvContactsFax: TcxGridDBColumn
            DataBinding.FieldName = 'Fax'
            PropertiesClassName = 'TcxMaskEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.EditMask = '!\(999\) 000-0000;1;_'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 135
          end
          object tvContactsEmail: TcxGridDBColumn
            DataBinding.FieldName = 'Email'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 414
          end
          object tvContactsCloseDate: TcxGridDBColumn
            Caption = 'Closed Date'
            DataBinding.FieldName = 'CloseDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 91
          end
          object tvContactsContact_Type: TcxGridDBColumn
            Caption = 'Contact Type'
            DataBinding.FieldName = 'Contact_Type'
            Visible = False
            Width = 120
          end
          object tvContactsLinkID: TcxGridDBColumn
            DataBinding.FieldName = 'LinkID'
            Visible = False
            Width = 50
          end
          object tvContactsBillingContact: TcxGridDBColumn
            Caption = 'Billing'
            DataBinding.FieldName = 'BillingContact'
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.NullStyle = nssUnchecked
            HeaderAlignmentHorz = taCenter
            Width = 73
          end
        end
        object lvContacts: TcxGridLevel
          GridView = tvContacts
        end
      end
    end
    object pnlFollowUps: TJvCaptionPanel
      Left = 1
      Top = 183
      Width = 1329
      Height = 262
      Align = alClient
      Buttons = []
      Caption = 'Follow-Ups'
      CaptionColor = clAppWorkSpace
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clBlack
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object grdFollowUp: TcxGrid
        Left = 1
        Top = 24
        Width = 1321
        Height = 231
        Align = alClient
        TabOrder = 0
        object tvFollowUp: TcxGridDBTableView
          OnKeyDown = tvFollowUpKeyDown
          OnEditing = tvFollowUpEditing
          OnEditKeyDown = tvFollowUpEditKeyDown
          DataController.DataSource = dsFollowUp
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting, dcoInsertOnNewItemRowFocusing]
          NewItemRow.InfoText = 'Click here to add a new Follow Up entry'
          NewItemRow.Visible = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.IncSearch = True
          OptionsCustomize.ColumnHidingOnGrouping = False
          OptionsData.Appending = True
          OptionsData.Deleting = False
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          OptionsView.Indicator = True
          Styles.ContentOdd = dmJobLeads.styOddRow
          OnColumnHeaderClick = tvFollowUpColumnHeaderClick
          OnCustomDrawColumnHeader = tvFollowUpCustomDrawColumnHeader
          object tvFollowUpLogin_Date: TcxGridDBColumn
            Caption = 'Login Date'
            DataBinding.FieldName = 'EntryDate'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Options.Editing = False
            SortIndex = 0
            SortOrder = soDescending
            Width = 85
          end
          object tvFollowUpUser_Name: TcxGridDBColumn
            Caption = 'Logged In By'
            DataBinding.FieldName = 'UserName'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Options.Editing = False
            Width = 100
          end
          object tvFollowUpFollowUpSource: TcxGridDBColumn
            Caption = 'Team'
            DataBinding.FieldName = 'FollowUpSource'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
          object tvFollowUpContact: TcxGridDBColumn
            DataBinding.FieldName = 'Contact'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
          object tvFollowUpActionTaken: TcxGridDBColumn
            Caption = 'Contact Method'
            DataBinding.FieldName = 'ActionTaken'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.KeyFieldNames = 'ID'
            Properties.ListColumns = <
              item
                FieldName = 'MethodOfContact'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsContactMethodBusiness
            OnGetPropertiesForEdit = tvFollowUpActionTakenGetPropertiesForEdit
            HeaderAlignmentHorz = taCenter
            Width = 169
          end
          object tvFollowUpComments: TcxGridDBColumn
            Caption = 'Follow-Up Comments'
            DataBinding.FieldName = 'Comments'
            PropertiesClassName = 'TcxTextEditProperties'
            HeaderAlignmentHorz = taCenter
            Width = 506
          end
          object tvFollowUpFollowUp_Date: TcxGridDBColumn
            Caption = 'Next Follow-Up'
            DataBinding.FieldName = 'NextFollowUp'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
          object tvFollowUpPriority: TcxGridDBColumn
            Caption = 'Follow-Up Priority'
            DataBinding.FieldName = 'Priority'
            PropertiesClassName = 'TcxComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.Items.Strings = (
              'Low'
              'Medium'
              'High')
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 79
          end
          object tvFollowUpPurposeID: TcxGridDBColumn
            Caption = 'Purpose'
            DataBinding.FieldName = 'PurposeID'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.KeyFieldNames = 'ID'
            Properties.ListColumns = <
              item
                FieldName = 'Description'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsFollowupPurpose
            OnGetPropertiesForEdit = tvFollowUpPurposeIDGetPropertiesForEdit
            HeaderAlignmentHorz = taCenter
            Width = 125
          end
        end
        object lvFollowUp: TcxGridLevel
          GridView = tvFollowUp
        end
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1331
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 210
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmJobLeads.imgLstButtonGlyphs
      ParentColor = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object btnPost: TToolButton
        Left = 0
        Top = 0
        Action = acSave
        ParentShowHint = False
        ShowHint = True
      end
      object btnCancel: TToolButton
        Left = 39
        Top = 0
        Action = acCancel
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton3: TToolButton
        Left = 78
        Top = 0
        Width = 7
        Caption = 'ToolButton3'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnPrint: TToolButton
        Left = 85
        Top = 0
        Hint = 'Print Form...'
        Caption = 'Print form'
        ImageIndex = 3
        OnClick = btnPrintClick
      end
      object btnPrintPreview: TToolButton
        Left = 124
        Top = 0
        Hint = 'Preview Form'
        Caption = 'Preview Form'
        ImageIndex = 4
        OnClick = btnPrintPreviewClick
      end
      object ToolButton1: TToolButton
        Left = 163
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 171
        Top = 0
        Caption = 'Admin'
        ImageIndex = 22
        Style = tbsCheck
        OnClick = btnAdminClick
      end
    end
    object btnLinkToContractor: TButton
      Left = 594
      Top = 8
      Width = 150
      Height = 25
      Caption = 'Link to Permit Contractor'
      TabOrder = 1
      OnClick = btnLinkToContractorClick
    end
    object btnContractor: TButton
      Left = 771
      Top = 8
      Width = 150
      Height = 25
      Caption = 'Show Contractor Details'
      TabOrder = 2
      OnClick = btnContractorClick
    end
    object btnAssign: TButton
      Left = 958
      Top = 8
      Width = 150
      Height = 25
      Caption = 'Links Jobs to Permit'
      TabOrder = 3
      OnClick = btnAssignClick
    end
    object btnSeeAllPermits: TButton
      Left = 373
      Top = 8
      Width = 190
      Height = 25
      Caption = 'See all Permits () for Contractor'
      TabOrder = 4
      OnClick = btnSeeAllPermitsClick
    end
    object btnAddToIgnore: TButton
      Left = 1143
      Top = 8
      Width = 150
      Height = 25
      Caption = 'Add to Ignore List'
      Enabled = False
      TabOrder = 5
      OnClick = btnAddToIgnoreClick
    end
  end
  object dsContacts: TDataSource
    DataSet = qryContacts
    Left = 140
    Top = 464
  end
  object dsFollowUp: TDataSource
    DataSet = datFollowUps
    Left = 69
    Top = 701
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 300
    Top = 2
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = Owner
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Permit Information'
      ReportDocument.CreationDate = 45509.399836736110000000
      ReportTitle.Text = 'Permit Information'
      ShrinkToPageWidth = True
      OptionsTransparent.Containers = False
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
  object updCreateLeadsFollowUp: TADOCommand
    CommandText = 
      'DECLARE @CONTRACTOR'#9#9'VARCHAR(150) = :ContractorName'#13#10'DECLARE @US' +
      'ERNAME'#9#9'VARCHAR(50) = :UserName'#13#10'DECLARE @CONTRACTORID'#9'INT = :Co' +
      'ntractorID'#13#10'DECLARE @COMMENTS VARCHAR(150) = :Comments'#13#10'DECLARE ' +
      '@PERMITID INT = :PermitID'#13#10#13#10'DECLARE @NEXTFOLLOWUP'#9'DATETIME'#9' '#13#10'S' +
      'ET @NEXTFOLLOWUP = (SELECT TOP 1 CalendarDays FROM Calendar WHER' +
      'E OfficeWorkdays = '#39'WorkDay'#39' AND CalendarDays > GETDATE())'#13#10#13#10'IN' +
      'SERT INTO Leads_FollowUP '#13#10#9'(Contractor,EntryDate,UserName,Conta' +
      'ct,Comments,ActionTaken,NextFollowUp,Priority,ContractorID,Follo' +
      'wUpSource,PermitID, PurposeID) '#13#10'VALUES '#13#10#9'(@CONTRACTOR,GETDATE(' +
      '),@USERNAME,'#39'Permit Grid'#39',@COMMENTS,18,@NEXTFOLLOWUP,'#39'High'#39',@CON' +
      'TRACTORID,'#39'Admin'#39',@PERMITID,2)'
    Connection = dmJobLeads.dbMPCS
    Parameters = <
      item
        Name = 'ContractorName'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'UserName'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'ContractorID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'Comments'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'PermitID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 505
    Top = 648
  end
  object qryClosedReasonAll: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM PermitClosedReason'
    Parameters = <>
    Left = 712
    Top = 457
  end
  object dsPermitClosedReason: TDataSource
    DataSet = qryClosedReasonAll
    Left = 840
    Top = 481
  end
  object qryPermitAssignedTo: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT TOP 1 '#13#10#9'AM.UserID'#13#10#9',P.AccountManagerID'#13#10'FROM PermitAssi' +
      'gnedTo P'#13#10#9'INNER JOIN mpcs.dbo.AccountManagers AM ON AM.ID = P.A' +
      'ccountManagerID'#13#10'WHERE P.PermitID = :PermitID'#13#10'ORDER BY P.ID DES' +
      'C'
    Parameters = <
      item
        Name = 'PermitID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 233
    Top = 477
  end
  object dsPermitAssignedTo: TDataSource
    DataSet = qryPermitAssignedTo
    Left = 265
    Top = 509
  end
  object datPermit: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    AfterOpen = datPermitAfterOpen
    BeforePost = datPermitBeforePost
    CommandText = 
      'SELECT P.*'#13#10#9',(SELECT COUNT(*) FROM mpcs.dbo.PCJobData JD'#13#10#9#9'INN' +
      'ER JOIN mpcs.dbo.customteamlog CTL ON CTL.jobnum = JD.ID'#13#10#9'WHERE' +
      ' JD.Part IN ('#39#39','#39'A'#39') AND JD.Sales_Initial <> '#39'PD'#39' AND'#13#10#9#9'JD.Job_' +
      'Location = P.SiteCity AND'#13#10#9#9'CTL.Street_Num = P.SiteStreetNumber' +
      ' AND '#13#10#9#9'LEFT(CTL.Street_Name,1) = LEFT(P.SiteStreetName,1) AND'#13 +
      #10#9#9'ISNULL(JD.PermitID,0) <> P.ID) '#13#10#9'- (SELECT COUNT(*) FROM mpc' +
      's.dbo.NotPossibleMatches WHERE PermitID = P.ID) AS PossibleMatch' +
      'es'#13#10#9',(SELECT COUNT(ID) FROM mpcs.dbo.PCJobData WHERE PermitID =' +
      ' P.ID) AS JobsMatched'#13#10'FROM Permits P '#13#10'WHERE P.ID = :PermitID'
    Parameters = <
      item
        Name = 'PermitID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 391856
      end>
    Left = 753
    Top = 93
  end
  object dsPermit: TDataSource
    DataSet = datPermit
    Left = 805
    Top = 93
  end
  object ActionList1: TActionList
    Images = dmJobLeads.imgLstButtonGlyphs
    OnUpdate = ActionList1Update
    Left = 513
    Top = 509
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 13
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object qryContacts: TADODataSet
    Connection = dmJobLeads.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @CONTRACTORNAME VARCHAR(100) =  :ContractorName'#13#10'DECLARE' +
      ' @CONTRACTORID INT = :ContractorID'#13#10#13#10'SELECT * '#13#10'FROM Leads_Cont' +
      'acts'#13#10'WHERE Company_Name = @CONTRACTORNAME'#13#10#9'OR ContractorID = @' +
      'CONTRACTORID'
    Parameters = <
      item
        Name = 'ContractorName'
        DataType = ftString
        Size = 29
        Value = Null
      end
      item
        Name = 'ContractorID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 73
    Top = 464
  end
  object datFollowUps: TADODataSet
    Connection = dmJobLeads.dbMPCS
    CursorType = ctStatic
    BeforePost = datFollowUpsBeforePost
    OnNewRecord = datFollowUpsNewRecord
    CommandText = 
      'DECLARE @CONTRACTORNAME VARCHAR(100) = :ContractorName'#13#10'DECLARE ' +
      '@CONTRACTORID INT = :ContractorID'#13#10#13#10'SELECT * '#13#10'FROM Leads_Follo' +
      'wUP'#13#10'WHERE  (Contractor = @CONTRACTORNAME OR ContractorID = @CON' +
      'TRACTORID)'
    Parameters = <
      item
        Name = 'ContractorName'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end
      item
        Name = 'ContractorID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 73
    Top = 653
  end
  object qryContractorInfo: TADODataSet
    Connection = dmJobLeads.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT C.ID'#13#10#9',C.Name'#13#10#9',C.Owner'#13#10#9',C.Street_Number'#13#10#9',C.Street_' +
      'Name'#13#10#9',C.City'#13#10#9',C.State'#13#10#9',C.Zip'#13#10#9',C.Phone'#13#10#9',C.LicenseNumber' +
      #13#10#9',C.LicenseActive'#13#10#9',C.Sales_Person'#13#10#9',C.AccountManagerID'#13#10#9',A' +
      'M.UserID AS AccountManager'#13#10'FROM mpcs.dbo.Contractor C'#13#10#9'LEFT OU' +
      'TER JOIN mpcs.dbo.AccountManagers AM ON AM.ID = C.AccountManager' +
      'ID'#13#10'WHERE C.ID = :ContractorID'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = 130000c
      end>
    Left = 800
    Top = 651
  end
  object dsContractorInfo: TDataSource
    DataSet = qryContractorInfo
    Left = 880
    Top = 651
  end
  object qryClosedReasonSelect: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM PermitClosedReason'#13#10'WHERE ClosedDate IS NULL'
    Parameters = <>
    Left = 712
    Top = 505
  end
  object qryAccountManagers: TADODataSet
    Connection = dmJobLeads.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM mpcs.dbo.AccountManagers'
    Parameters = <>
    Left = 961
    Top = 455
  end
  object dsAccountManagers: TDataSource
    DataSet = qryAccountManagers
    Left = 961
    Top = 503
  end
  object updFollowUpContractorID: TADOCommand
    CommandText = 
      'DECLARE @CONTRACTORID INT = :ContractorID'#13#10'DECLARE @CONTRACTORNA' +
      'ME VARCHAR(100) = :ContractorName'#13#10#13#10'UPDATE Leads_FollowUP SET C' +
      'ontractorID = @CONTRACTORID'#13#10'WHERE Contractor = @CONTRACTORNAME '
    Connection = dmJobLeads.dbMPCS
    Parameters = <
      item
        Name = 'ContractorID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ContractorName'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 505
    Top = 701
  end
  object updContactsContractorID: TADOCommand
    CommandText = 
      'DECLARE @CONTRACTORID INT = :ContractorID'#13#10'DECLARE @CONTRACTORNA' +
      'ME VARCHAR(100) = :ContractorName'#13#10#13#10'UPDATE Leads_Contacts SET C' +
      'ontractorID = @CONTRACTORID'#13#10'WHERE Company_Name = @CONTRACTORNAM' +
      'E '
    Connection = dmJobLeads.dbMPCS
    Parameters = <
      item
        Name = 'ContractorID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ContractorName'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 505
    Top = 757
  end
  object updPermitContractorID: TADOCommand
    CommandText = 
      'DECLARE @CONTRACTORID INT = :ContractorID'#13#10'DECLARE @CONTRACTORNA' +
      'ME VARCHAR(100) = :ContractorName'#13#10#13#10'UPDATE Permits SET Contract' +
      'orID = @CONTRACTORID'#13#10'WHERE ContractorName = @CONTRACTORNAME'
    Connection = dmJobLeads.dbJobLeads
    Parameters = <
      item
        Name = 'ContractorID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ContractorName'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 665
    Top = 741
  end
  object cxEditRepository1: TcxEditRepository
    Left = 409
    Top = 455
    PixelsPerInch = 96
    object cxEditRepository1LookupComboBoxItem1: TcxEditRepositoryLookupComboBoxItem
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'MethodOfContact'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsContactMethodBusiness
    end
  end
  object qryContactMethodBusiness: TADODataSet
    Connection = dmJobLeads.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM MethodOfContactBusiness'#13#10'ORDER BY SortOrder'
    Parameters = <>
    Left = 185
    Top = 648
  end
  object qryContactMethodBusinessActive: TADODataSet
    Connection = dmJobLeads.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT * '#13#10'FROM MethodOfContactBusiness'#13#10'WHERE ClosedDate IS NUL' +
      'L'#13#10'ORDER BY SortOrder'
    Parameters = <>
    Left = 345
    Top = 648
  end
  object dsContactMethodBusiness: TDataSource
    DataSet = qryContactMethodBusiness
    Left = 185
    Top = 704
  end
  object dsContactMethodBusinessActive: TDataSource
    DataSet = qryContactMethodBusinessActive
    Left = 344
    Top = 708
  end
  object qryFollowupPurpose: TADODataSet
    Connection = dmJobLeads.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM FollowupPurpose'
    Parameters = <>
    Left = 984
    Top = 656
  end
  object dsFollowupPurpose: TDataSource
    DataSet = qryFollowupPurpose
    Left = 984
    Top = 704
  end
  object qryFollowupPurposeActive: TADODataSet
    Connection = dmJobLeads.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM FollowupPurpose'
    Parameters = <>
    Left = 1072
    Top = 664
  end
  object dsFollowupPurposeActive: TDataSource
    DataSet = qryFollowupPurposeActive
    Left = 1072
    Top = 712
  end
  object cmdInsertIgnoreList: TADOCommand
    CommandText = 
      'DECLARE @PERMITCONTRACTOR VARCHAR(150) = :PermitContractor'#13#10'DECL' +
      'ARE @USERID VARCHAR(50) = :UserID'#13#10'DECLARE @REASON VARCHAR(500) ' +
      '= :Reason'#13#10#13#10'DECLARE @FOUND INT'#13#10#13#10'SELECT @FOUND = COUNT(*)'#13#10'FRO' +
      'M IgnoreList'#13#10'WHERE (PermitContractorName = @PERMITCONTRACTOR)'#13#10 +
      #13#10'IF @FOUND = 0'#13#10'BEGIN'#13#10#9'BEGIN TRY'#13#10#9#9'INSERT INTO IgnoreList VAL' +
      'UES (@PERMITCONTRACTOR, @USERID, GETDATE(), @REASON)'#13#10#9'END TRY'#13#10 +
      #9'BEGIN CATCH'#13#10#9#9'-- Nope'#13#10#9'END CATCH'#13#10'END'
    Connection = dmJobLeads.dbJobLeads
    Parameters = <
      item
        Name = 'PermitContractor'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Reason'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 552
    Top = 457
  end
  object qryPermitCount: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(*) AS PermitCount '#13#10'FROM Permits '#13#10'WHERE Contractor' +
      'Name = :PermitContractorName'#13#10
    Parameters = <
      item
        Name = 'PermitContractorName'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 833
    Top = 741
  end
  object qryInIgnoreList: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(*) AS InIgnoreList'#13#10'FROM IgnoreList'#13#10'WHERE PermitCo' +
      'ntractorName = :PermitContractorName'
    Parameters = <
      item
        Name = 'PermitContractorName'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 745
    Top = 709
  end
  object pmReopen: TPopupMenu
    Left = 1123
    Top = 277
    object ReOpen1: TMenuItem
      Caption = 'Re Open'
      Enabled = False
      OnClick = ReOpen1Click
    end
  end
  object pmReAssign: TPopupMenu
    Left = 1258
    Top = 138
    object ReAssignAccountManager1: TMenuItem
      Caption = 'Re-Assign Account Manager'
      OnClick = ReAssignAccountManager1Click
    end
  end
end
