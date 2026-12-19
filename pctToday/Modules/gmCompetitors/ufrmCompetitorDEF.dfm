object frmCompetitorDEF: TfrmCompetitorDEF
  Left = 0
  Top = 0
  Caption = 'Competitor Data Entry'
  ClientHeight = 836
  ClientWidth = 630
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
    Width = 630
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmCompetitors.ButtonImageList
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
    end
    object btnDocs: TButton
      Left = 148
      Top = 9
      Width = 150
      Height = 25
      Caption = 'Documents Available (0)'
      TabOrder = 1
      OnClick = btnDocsClick
    end
    object btnLostJobsHistory: TButton
      Left = 405
      Top = 9
      Width = 150
      Height = 25
      Caption = 'Lost Jobs History'
      TabOrder = 2
      OnClick = btnLostJobsHistoryClick
    end
  end
  object pnlCompetitorInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 630
    Height = 288
    Align = alTop
    Buttons = []
    Caption = 'Competitor Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object GroupBox1: TGroupBox
      Left = 1
      Top = 24
      Width = 622
      Height = 257
      Align = alClient
      Caption = 'General Information'
      TabOrder = 0
      object Label2: TLabel
        Left = 19
        Top = 19
        Width = 80
        Height = 13
        Alignment = taRightJustify
        Caption = 'Competitor Type'
      end
      object Label1: TLabel
        Left = 24
        Top = 46
        Width = 75
        Height = 13
        Alignment = taRightJustify
        Caption = 'Company Name'
      end
      object Label3: TLabel
        Left = 58
        Top = 73
        Width = 41
        Height = 13
        Alignment = taRightJustify
        Caption = 'Street #'
      end
      object Label4: TLabel
        Left = 39
        Top = 100
        Width = 60
        Height = 13
        Alignment = taRightJustify
        Caption = 'Street Name'
      end
      object Label5: TLabel
        Left = 80
        Top = 127
        Width = 19
        Height = 13
        Alignment = taRightJustify
        Caption = 'City'
      end
      object Label6: TLabel
        Left = 263
        Top = 127
        Width = 26
        Height = 13
        Alignment = taRightJustify
        Caption = 'State'
      end
      object Label7: TLabel
        Left = 60
        Top = 154
        Width = 39
        Height = 13
        Alignment = taRightJustify
        Caption = 'Website'
      end
      object Label8: TLabel
        Left = 69
        Top = 181
        Width = 30
        Height = 13
        Alignment = taRightJustify
        Caption = 'Phone'
      end
      object Label9: TLabel
        Left = 32
        Top = 208
        Width = 67
        Height = 13
        Alignment = taRightJustify
        Caption = 'Owners Name'
      end
      object Label14: TLabel
        Left = 481
        Top = 25
        Width = 71
        Height = 13
        Alignment = taCenter
        Caption = 'Past 3 Yrs Lost'
      end
      object Label12: TLabel
        Left = 424
        Top = 46
        Width = 42
        Height = 13
        Alignment = taRightJustify
        Caption = 'Quantity'
      end
      object Label13: TLabel
        Left = 429
        Top = 73
        Width = 37
        Height = 13
        Alignment = taRightJustify
        Caption = 'Amount'
      end
      object Label10: TLabel
        Left = 416
        Top = 181
        Width = 50
        Height = 13
        Alignment = taRightJustify
        Caption = 'Logged By'
      end
      object Label11: TLabel
        Left = 405
        Top = 208
        Width = 61
        Height = 13
        Alignment = taRightJustify
        Caption = 'Logged Date'
      end
      object Label15: TLabel
        Left = 48
        Top = 232
        Width = 51
        Height = 13
        Alignment = taRightJustify
        Caption = 'Production'
      end
      object edtCompanyName: TcxDBTextEdit
        Left = 105
        Top = 43
        DataBinding.DataField = 'CompanyName'
        DataBinding.DataSource = dsCompetitor
        Properties.Alignment.Horz = taCenter
        TabOrder = 1
        Width = 230
      end
      object edtStreetNumber: TcxDBTextEdit
        Left = 105
        Top = 70
        DataBinding.DataField = 'Street_Number'
        DataBinding.DataSource = dsCompetitor
        Properties.Alignment.Horz = taCenter
        TabOrder = 2
        Width = 230
      end
      object edtAddress: TcxDBTextEdit
        Left = 105
        Top = 97
        DataBinding.DataField = 'Address'
        DataBinding.DataSource = dsCompetitor
        Properties.Alignment.Horz = taCenter
        TabOrder = 3
        Width = 230
      end
      object cbCity: TcxDBLookupComboBox
        Left = 105
        Top = 124
        DataBinding.DataField = 'City'
        DataBinding.DataSource = dsCompetitor
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'City'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsCities
        TabOrder = 4
        Width = 145
      end
      object edtState: TcxDBTextEdit
        Left = 295
        Top = 124
        DataBinding.DataField = 'State'
        DataBinding.DataSource = dsCompetitor
        Properties.Alignment.Horz = taCenter
        TabOrder = 5
        Width = 40
      end
      object cxDBHyperLinkEdit1: TcxDBHyperLinkEdit
        Left = 105
        Top = 151
        DataBinding.DataField = 'WebSiteURL'
        DataBinding.DataSource = dsCompetitor
        Properties.Alignment.Horz = taCenter
        TabOrder = 6
        Width = 230
      end
      object edOfficePhone: TcxDBMaskEdit
        Left = 105
        Top = 178
        DataBinding.DataField = 'PhoneNumber'
        DataBinding.DataSource = dsCompetitor
        Properties.Alignment.Horz = taCenter
        Properties.MaskKind = emkRegExpr
        Properties.EditMask = '(\(\d\d\d\))? \d(\d\d?)? - \d\d\d - \d\d\d\d'
        Properties.MaxLength = 0
        Properties.ValidateOnEnter = False
        TabOrder = 7
        Width = 136
      end
      object edtOwnerName: TcxDBTextEdit
        Left = 105
        Top = 205
        DataBinding.DataField = 'OwnerName'
        DataBinding.DataSource = dsCompetitor
        Properties.Alignment.Horz = taCenter
        TabOrder = 8
        Width = 230
      end
      object edtLostBidQty3Yrs: TcxDBCurrencyEdit
        Left = 472
        Top = 43
        DataBinding.DataField = 'LostBidQty3Yrs'
        DataBinding.DataSource = dsPast
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 90
      end
      object edtLostBidAmount3Yrs: TcxDBCurrencyEdit
        Left = 472
        Top = 70
        DataBinding.DataField = 'LostBidAmount3Yrs'
        DataBinding.DataSource = dsPast
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 10
        Width = 90
      end
      object edtLoggedBy: TcxDBTextEdit
        Left = 472
        Top = 178
        DataBinding.DataField = 'LoggedBy'
        DataBinding.DataSource = dsCompetitor
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 11
        Width = 90
      end
      object edtLoggedDate: TcxDBDateEdit
        Left = 472
        Top = 205
        DataBinding.DataField = 'LoggedDate'
        DataBinding.DataSource = dsCompetitor
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 12
        Width = 90
      end
      object cbProductLine: TcxDBComboBox
        Left = 105
        Top = 16
        DataBinding.DataField = 'ProductLine'
        DataBinding.DataSource = dsCompetitor
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Cabinets'
          'Appliance'
          'Solid Surface'
          'Flooring'
          'Design Service'
          'Window Covering')
        Properties.OnChange = cbProductLinePropertiesChange
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 136
      end
      object cxDBCheckBox1: TcxDBCheckBox
        Left = 105
        Top = 232
        DataBinding.DataField = 'Production'
        DataBinding.DataSource = dsCompetitor
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 13
        Width = 13
      end
    end
  end
  object pgProducts: TcxPageControl
    Left = 0
    Top = 329
    Width = 630
    Height = 507
    Align = alClient
    TabOrder = 2
    Properties.ActivePage = tsCabinets
    Properties.CustomButtons.Buttons = <>
    ClientRectBottom = 507
    ClientRectRight = 630
    ClientRectTop = 24
    object tsCabinets: TcxTabSheet
      Caption = 'tsCabinets'
      ImageIndex = 0
      object pnlCabinets: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 630
        Height = 483
        Align = alClient
        Buttons = []
        Caption = 'Cabinets'
        CaptionColor = clSkyBlue
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        object gbCabMarket: TGroupBox
          Left = 1
          Top = 24
          Width = 622
          Height = 89
          Align = alTop
          Caption = 'Marketing Information'
          TabOrder = 0
          object mCabMarketComments: TcxDBMemo
            Left = 2
            Top = 15
            Align = alClient
            DataBinding.DataField = 'MarketComments'
            DataBinding.DataSource = dsCabinets
            TabOrder = 0
            Height = 72
            Width = 618
          end
        end
        object gbCabProduct: TGroupBox
          Left = 1
          Top = 113
          Width = 622
          Height = 89
          Align = alTop
          Caption = 'Product Information'
          TabOrder = 1
          object mCabProductComments: TcxDBMemo
            Left = 2
            Top = 15
            Align = alClient
            DataBinding.DataField = 'ProductComments'
            DataBinding.DataSource = dsCabinets
            TabOrder = 0
            Height = 72
            Width = 618
          end
        end
        object gbCabService: TGroupBox
          Left = 1
          Top = 202
          Width = 622
          Height = 89
          Align = alTop
          Caption = 'Service Information'
          TabOrder = 2
          object mCabServiceComments: TcxDBMemo
            Left = 2
            Top = 15
            Align = alClient
            DataBinding.DataField = 'ServiceComments'
            DataBinding.DataSource = dsCabinets
            TabOrder = 0
            Height = 72
            Width = 618
          end
        end
        object gbCabQuality: TGroupBox
          Left = 1
          Top = 291
          Width = 622
          Height = 89
          Align = alTop
          Caption = 'Quality Information'
          TabOrder = 3
          object mCabQualityComments: TcxDBMemo
            Left = 2
            Top = 15
            Align = alClient
            DataBinding.DataField = 'QualityComments'
            DataBinding.DataSource = dsCabinets
            TabOrder = 0
            Height = 72
            Width = 618
          end
        end
        object gbCabPricing: TGroupBox
          Left = 1
          Top = 380
          Width = 622
          Height = 89
          Align = alTop
          Caption = 'Pricing Information'
          TabOrder = 4
          object mCabPricingComments: TcxDBMemo
            Left = 2
            Top = 15
            Align = alClient
            DataBinding.DataField = 'PricingComments'
            DataBinding.DataSource = dsCabinets
            TabOrder = 0
            Height = 72
            Width = 618
          end
        end
      end
    end
    object tsAppliance: TcxTabSheet
      Caption = 'tsAppliance'
      ImageIndex = 1
      object pnlAppliance: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 630
        Height = 483
        Align = alClient
        Buttons = []
        Caption = 'Appliance'
        CaptionColor = clMoneyGreen
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        object gbAppMarket: TGroupBox
          Left = 1
          Top = 24
          Width = 622
          Height = 89
          Align = alTop
          Caption = 'Marketing Information'
          TabOrder = 0
          object mAppMarketComments: TcxDBMemo
            Left = 2
            Top = 15
            Align = alClient
            DataBinding.DataField = 'MarketComments'
            DataBinding.DataSource = dsAppliance
            TabOrder = 0
            Height = 72
            Width = 618
          end
        end
        object gbAppProduct: TGroupBox
          Left = 1
          Top = 113
          Width = 622
          Height = 89
          Align = alTop
          Caption = 'Product Information'
          TabOrder = 1
          object mAppProductComments: TcxDBMemo
            Left = 2
            Top = 15
            Align = alClient
            DataBinding.DataField = 'ProductComments'
            DataBinding.DataSource = dsAppliance
            TabOrder = 0
            Height = 72
            Width = 618
          end
        end
        object gbAppService: TGroupBox
          Left = 1
          Top = 202
          Width = 622
          Height = 89
          Align = alTop
          Caption = 'Service Information'
          TabOrder = 2
          object mAppServiceComments: TcxDBMemo
            Left = 2
            Top = 15
            Align = alClient
            DataBinding.DataField = 'ServiceComments'
            DataBinding.DataSource = dsAppliance
            TabOrder = 0
            Height = 72
            Width = 618
          end
        end
        object gbAppQuality: TGroupBox
          Left = 1
          Top = 291
          Width = 622
          Height = 89
          Align = alTop
          Caption = 'Quality Information'
          TabOrder = 3
          object mAppQualityComments: TcxDBMemo
            Left = 2
            Top = 15
            Align = alClient
            DataBinding.DataField = 'QualityComments'
            DataBinding.DataSource = dsAppliance
            TabOrder = 0
            Height = 72
            Width = 618
          end
        end
        object gbAppPricing: TGroupBox
          Left = 1
          Top = 380
          Width = 622
          Height = 89
          Align = alTop
          Caption = 'Pricing Information'
          TabOrder = 4
          object mAppPricingComments: TcxDBMemo
            Left = 2
            Top = 15
            Align = alClient
            DataBinding.DataField = 'PricingComments'
            DataBinding.DataSource = dsAppliance
            TabOrder = 0
            Height = 72
            Width = 618
          end
        end
      end
    end
    object tsCounterTop: TcxTabSheet
      Caption = 'tsCounterTop'
      ImageIndex = 2
      object pnlCounterTop: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 630
        Height = 483
        Align = alClient
        Buttons = []
        Caption = 'Soild Surface'
        CaptionColor = clYellow
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        object gbSSMarket: TGroupBox
          Left = 1
          Top = 24
          Width = 622
          Height = 89
          Align = alTop
          Caption = 'Marketing Information'
          TabOrder = 0
          object mSSMarketComments: TcxDBMemo
            Left = 2
            Top = 15
            Align = alClient
            DataBinding.DataField = 'MarketComments'
            DataBinding.DataSource = dsCounterTop
            TabOrder = 0
            Height = 72
            Width = 618
          end
        end
        object gbSSProduct: TGroupBox
          Left = 1
          Top = 113
          Width = 622
          Height = 89
          Align = alTop
          Caption = 'Product Information'
          TabOrder = 1
          object mSSProductComments: TcxDBMemo
            Left = 2
            Top = 15
            Align = alClient
            DataBinding.DataField = 'ProductComments'
            DataBinding.DataSource = dsCounterTop
            TabOrder = 0
            Height = 72
            Width = 618
          end
        end
        object gbSSService: TGroupBox
          Left = 1
          Top = 202
          Width = 622
          Height = 89
          Align = alTop
          Caption = 'Service Information'
          TabOrder = 2
          object mSSServiceComments: TcxDBMemo
            Left = 2
            Top = 15
            Align = alClient
            DataBinding.DataField = 'ServiceComments'
            DataBinding.DataSource = dsCounterTop
            TabOrder = 0
            Height = 72
            Width = 618
          end
        end
        object gbQuality: TGroupBox
          Left = 1
          Top = 291
          Width = 622
          Height = 89
          Align = alTop
          Caption = 'Quality Information'
          TabOrder = 3
          object mSSQualityComments: TcxDBMemo
            Left = 2
            Top = 15
            Align = alClient
            DataBinding.DataField = 'QualityComments'
            DataBinding.DataSource = dsCounterTop
            TabOrder = 0
            Height = 72
            Width = 618
          end
        end
        object gbPricing: TGroupBox
          Left = 1
          Top = 380
          Width = 622
          Height = 89
          Align = alTop
          Caption = 'Pricing Information'
          TabOrder = 4
          object mSSPricingComments: TcxDBMemo
            Left = 2
            Top = 15
            Align = alClient
            DataBinding.DataField = 'PricingComments'
            DataBinding.DataSource = dsCounterTop
            TabOrder = 0
            Height = 72
            Width = 618
          end
        end
      end
    end
    object tsFloor: TcxTabSheet
      Caption = 'tsFloor'
      ImageIndex = 3
      object pnlFloor: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 630
        Height = 483
        Align = alClient
        Buttons = []
        Caption = 'Flooring'
        CaptionColor = 33603839
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        object gbFLMarket: TGroupBox
          Left = 1
          Top = 24
          Width = 622
          Height = 89
          Align = alTop
          Caption = 'Marketing Information'
          TabOrder = 0
          object mFLMarketComments: TcxDBMemo
            Left = 2
            Top = 15
            Align = alClient
            DataBinding.DataField = 'MarketComments'
            DataBinding.DataSource = dsFloor
            TabOrder = 0
            Height = 72
            Width = 618
          end
        end
        object gbFLProduct: TGroupBox
          Left = 1
          Top = 113
          Width = 622
          Height = 89
          Align = alTop
          Caption = 'Product Information'
          TabOrder = 1
          object mFLProductComments: TcxDBMemo
            Left = 2
            Top = 15
            Align = alClient
            DataBinding.DataField = 'ProductComments'
            DataBinding.DataSource = dsFloor
            TabOrder = 0
            Height = 72
            Width = 618
          end
        end
        object gbFLService: TGroupBox
          Left = 1
          Top = 202
          Width = 622
          Height = 89
          Align = alTop
          Caption = 'Service Information'
          TabOrder = 2
          object mFLServiceComments: TcxDBMemo
            Left = 2
            Top = 15
            Align = alClient
            DataBinding.DataField = 'ServiceComments'
            DataBinding.DataSource = dsFloor
            TabOrder = 0
            Height = 72
            Width = 618
          end
        end
        object gbFLQuality: TGroupBox
          Left = 1
          Top = 291
          Width = 622
          Height = 89
          Align = alTop
          Caption = 'Quality Information'
          TabOrder = 3
          object mFLQualityComments: TcxDBMemo
            Left = 2
            Top = 15
            Align = alClient
            DataBinding.DataField = 'QualityComments'
            DataBinding.DataSource = dsFloor
            TabOrder = 0
            Height = 72
            Width = 618
          end
        end
        object gbFLPricing: TGroupBox
          Left = 1
          Top = 380
          Width = 622
          Height = 89
          Align = alTop
          Caption = 'Pricing Information'
          TabOrder = 4
          object mFLPricingComments: TcxDBMemo
            Left = 2
            Top = 15
            Align = alClient
            DataBinding.DataField = 'PricingComments'
            DataBinding.DataSource = dsFloor
            TabOrder = 0
            Height = 72
            Width = 618
          end
        end
      end
    end
    object tsDesign: TcxTabSheet
      Caption = 'tsDesign'
      ImageIndex = 4
      object pnlDesign: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 630
        Height = 483
        Align = alClient
        Buttons = []
        Caption = 'Design Services'
        CaptionColor = 12106214
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        object gbDSMarket: TGroupBox
          Left = 1
          Top = 24
          Width = 622
          Height = 89
          Align = alTop
          Caption = 'Marketing Information'
          TabOrder = 0
          object mDSMarketComments: TcxDBMemo
            Left = 2
            Top = 15
            Align = alClient
            DataBinding.DataField = 'MarketComments'
            DataBinding.DataSource = dsDesign
            TabOrder = 0
            Height = 72
            Width = 618
          end
        end
        object gbDSProduct: TGroupBox
          Left = 1
          Top = 113
          Width = 622
          Height = 89
          Align = alTop
          Caption = 'Product Information'
          TabOrder = 1
          object mDSProductComments: TcxDBMemo
            Left = 2
            Top = 15
            Align = alClient
            DataBinding.DataField = 'ProductComments'
            DataBinding.DataSource = dsDesign
            TabOrder = 0
            Height = 72
            Width = 618
          end
        end
        object gbDSService: TGroupBox
          Left = 1
          Top = 202
          Width = 622
          Height = 89
          Align = alTop
          Caption = 'Service Information'
          TabOrder = 2
          object mDSServiceComments: TcxDBMemo
            Left = 2
            Top = 15
            Align = alClient
            DataBinding.DataField = 'ServiceComments'
            DataBinding.DataSource = dsDesign
            TabOrder = 0
            Height = 72
            Width = 618
          end
        end
        object gbDSQuality: TGroupBox
          Left = 1
          Top = 291
          Width = 622
          Height = 89
          Align = alTop
          Caption = 'Quality Information'
          TabOrder = 3
          object mDSQualityComments: TcxDBMemo
            Left = 2
            Top = 15
            Align = alClient
            DataBinding.DataField = 'QualityComments'
            DataBinding.DataSource = dsDesign
            TabOrder = 0
            Height = 72
            Width = 618
          end
        end
        object gbDSPricing: TGroupBox
          Left = 1
          Top = 380
          Width = 622
          Height = 89
          Align = alTop
          Caption = 'Pricing Information'
          TabOrder = 4
          object mDSPricingComments: TcxDBMemo
            Left = 2
            Top = 15
            Align = alClient
            DataBinding.DataField = 'PricingComments'
            DataBinding.DataSource = dsDesign
            TabOrder = 0
            Height = 72
            Width = 618
          end
        end
      end
    end
    object tsWindow: TcxTabSheet
      Caption = 'tsWindow'
      ImageIndex = 5
      object pnlWindow: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 630
        Height = 483
        Align = alClient
        Buttons = []
        Caption = 'Window Covering'
        CaptionColor = 546815685
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        object gbWCMarket: TGroupBox
          Left = 1
          Top = 24
          Width = 622
          Height = 89
          Align = alTop
          Caption = 'Marketing Information'
          TabOrder = 0
          object mWCMarketComments: TcxDBMemo
            Left = 2
            Top = 15
            Align = alClient
            DataBinding.DataField = 'MarketComments'
            DataBinding.DataSource = dsWindow
            TabOrder = 0
            Height = 72
            Width = 618
          end
        end
        object gbWCProduct: TGroupBox
          Left = 1
          Top = 113
          Width = 622
          Height = 89
          Align = alTop
          Caption = 'Product Information'
          TabOrder = 1
          object mWCProductComments: TcxDBMemo
            Left = 2
            Top = 15
            Align = alClient
            DataBinding.DataField = 'ProductComments'
            DataBinding.DataSource = dsWindow
            TabOrder = 0
            Height = 72
            Width = 618
          end
        end
        object gbWCService: TGroupBox
          Left = 1
          Top = 202
          Width = 622
          Height = 89
          Align = alTop
          Caption = 'Service Information'
          TabOrder = 2
          object mWCServiceComments: TcxDBMemo
            Left = 2
            Top = 15
            Align = alClient
            DataBinding.DataField = 'ServiceComments'
            DataBinding.DataSource = dsWindow
            TabOrder = 0
            Height = 72
            Width = 618
          end
        end
        object gbWCQuality: TGroupBox
          Left = 1
          Top = 291
          Width = 622
          Height = 89
          Align = alTop
          Caption = 'Quality Information'
          TabOrder = 3
          object mWCQualityComments: TcxDBMemo
            Left = 2
            Top = 15
            Align = alClient
            DataBinding.DataField = 'QualityComments'
            DataBinding.DataSource = dsWindow
            TabOrder = 0
            Height = 72
            Width = 618
          end
        end
        object gbWCPricing: TGroupBox
          Left = 1
          Top = 380
          Width = 622
          Height = 89
          Align = alTop
          Caption = 'Pricing Information'
          TabOrder = 4
          object mWCPricingComments: TcxDBMemo
            Left = 2
            Top = 15
            Align = alClient
            DataBinding.DataField = 'PricingComments'
            DataBinding.DataSource = dsWindow
            TabOrder = 0
            Height = 72
            Width = 618
          end
        end
      end
    end
  end
  object datCompetitor: TADODataSet
    Connection = dmCompetitors.conMPCS
    CursorType = ctStatic
    AfterOpen = datCompetitorAfterOpen
    AfterPost = datCompetitorAfterPost
    OnNewRecord = datCompetitorNewRecord
    CommandText = 
      'SELECT *'#13#10'FROM Competitors.dbo.Competitors'#13#10'WHERE ID = :Competit' +
      'orID'
    Parameters = <
      item
        Name = 'CompetitorID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 280
    Top = 80
  end
  object dsCompetitor: TDataSource
    DataSet = datCompetitor
    Left = 312
    Top = 80
  end
  object ActionList1: TActionList
    Images = dmCompetitors.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 384
    Top = 128
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changed'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Caption = 'New Competitor'
      Hint = 'Add a New Competitor'
      ImageIndex = 6
      OnExecute = acNewExecute
    end
  end
  object qryCities: TADODataSet
    Connection = dmCompetitors.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT ID, City'#13#10'FROM mpcs.dbo.Cities'#13#10'ORDER By City'
    Parameters = <>
    Left = 456
    Top = 166
  end
  object dsCities: TDataSource
    DataSet = qryCities
    Left = 456
    Top = 198
  end
  object qryPast: TADODataSet
    Connection = dmCompetitors.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT C.ID'#13#10#9',CASE '#13#10#9#9'WHEN C.ProductLine = '#39'Flooring'#39' THEN '#39'4 ' +
      '- Flooring'#39#13#10#9#9'WHEN C.ProductLine = '#39'Cabinets'#39' THEN '#39'1 - Cabinet' +
      's'#39#13#10#9#9'WHEN C.ProductLine = '#39'Appliance'#39' THEN '#39'2 - Appliance'#39#13#10#9#9'W' +
      'HEN C.ProductLine = '#39'Design Service'#39' THEN '#39'5 - Design Service'#39#13#10 +
      #9#9'WHEN C.ProductLine = '#39'Solid Surface'#39' THEN '#39'3 - Solid Surface'#39#13 +
      #10#9#9'WHEN C.ProductLine = '#39'Window Covering'#39' THEN '#39'6 - Window Cover' +
      'ing'#39#13#10#9#9'ELSE '#39'No Competitor Type'#39#13#10#9'END AS ProductLine'#13#10#9',CASE '#13 +
      #10#9#9'WHEN C.ProductLine = '#39'Cabinets'#39' THEN CTL.LostBidQty3Yrs'#13#10#9#9'WH' +
      'EN C.ProductLine = '#39'Appliance'#39' THEN AJ.LostBidQty3Yrs'#13#10#9#9'WHEN C.' +
      'ProductLine = '#39'Solid Surface'#39' THEN CJ.LostBidQty3Yrs'#13#10#9#9'WHEN C.P' +
      'roductLine = '#39'Flooring'#39' THEN FJ.LostBidQty3Yrs'#13#10#9#9'WHEN C.Product' +
      'Line = '#39'Design Service'#39' THEN DJ.LostBidQty3Yrs'#13#10#9#9'WHEN C.Product' +
      'Line = '#39'Window Covering'#39' THEN WJ.LostBidQty3Yrs'#13#10#9'END AS LostBid' +
      'Qty3Yrs'#13#10#9',CASE '#13#10#9#9'WHEN C.ProductLine = '#39'Cabinets'#39' THEN CTL.Los' +
      'tBidAmount3Yrs'#13#10#9#9'WHEN C.ProductLine = '#39'Appliance'#39' THEN AJ.LostB' +
      'idAmount3Yrs'#13#10#9#9'WHEN C.ProductLine = '#39'Solid Surface'#39' THEN CJ.Los' +
      'tBidAmount3Yrs'#13#10#9#9'WHEN C.ProductLine = '#39'Flooring'#39' THEN FJ.LostBi' +
      'dAmount3Yrs'#13#10#9#9'WHEN C.ProductLine = '#39'Design Service'#39' THEN DJ.Los' +
      'tBidAmount3Yrs'#13#10#9#9'WHEN C.ProductLine = '#39'Window Covering'#39' THEN WJ' +
      '.LostBidAmount3Yrs'#13#10#9'END AS LostBidAmount3Yrs'#13#10'FROM Competitors.' +
      'dbo.Competitors C'#13#10#9'LEFT OUTER JOIN '#13#10#9#9'(SELECT CompetitorID, CO' +
      'UNT(*) AS LostBidQty3Yrs , SUM(bidamount) AS LostBidAmount3Yrs'#13#10 +
      #9#9' FROM customteamlog '#13#10#9#9' WHERE bidresultdate BETWEEN DATEADD(m' +
      'm,-36,GETDATE()) AND GETDATE() GROUP BY CompetitorID) CTL ON CTL' +
      '.CompetitorID = C.ID'#13#10#13#10#9'LEFT OUTER JOIN '#13#10#9#9'(SELECT CompetitorI' +
      'D, COUNT(*) AS LostBidQty3Yrs , SUM(BidSent_Amount) AS LostBidAm' +
      'ount3Yrs'#13#10#9#9' FROM Appliance_Jobs '#13#10#9#9' WHERE LostBid_Date BETWEEN' +
      ' DATEADD(mm,-36,GETDATE()) AND GETDATE() GROUP BY CompetitorID) ' +
      'AJ ON AJ.CompetitorID = C.ID'#13#10#13#10#9'LEFT OUTER JOIN '#13#10#9#9'(SELECT Com' +
      'petitorID, COUNT(*) AS LostBidQty3Yrs , SUM(BidSent_Amount) AS L' +
      'ostBidAmount3Yrs'#13#10#9#9' FROM CounterTop_Jobs '#13#10#9#9' WHERE LostBid_Dat' +
      'e BETWEEN DATEADD(mm,-36,GETDATE()) AND GETDATE() GROUP BY Compe' +
      'titorID) CJ ON CJ.CompetitorID = C.ID'#13#10#13#10#9'LEFT OUTER JOIN '#13#10#9#9'(S' +
      'ELECT CompetitorID, COUNT(*) AS LostBidQty3Yrs , SUM(BidSent_Amo' +
      'unt) AS LostBidAmount3Yrs'#13#10#9#9' FROM Floor_Jobs '#13#10#9#9' WHERE LostBid' +
      '_Date BETWEEN DATEADD(mm,-36,GETDATE()) AND GETDATE() GROUP BY C' +
      'ompetitorID) FJ ON FJ.CompetitorID = C.ID'#13#10#13#10#9'LEFT OUTER JOIN '#13#10 +
      #9#9'(SELECT CompetitorID, COUNT(*) AS LostBidQty3Yrs , SUM(BidSent' +
      '_Amount) AS LostBidAmount3Yrs'#13#10#9#9' FROM Design_Jobs '#13#10#9#9' WHERE Lo' +
      'stBid_Date BETWEEN DATEADD(mm,-36,GETDATE()) AND GETDATE() GROUP' +
      ' BY CompetitorID) DJ ON DJ.CompetitorID = C.ID'#13#10#13#10#9'LEFT OUTER JO' +
      'IN '#13#10#9#9'(SELECT CompetitorID, COUNT(*) AS LostBidQty3Yrs , SUM(Bi' +
      'dSent_Amount) AS LostBidAmount3Yrs'#13#10#9#9' FROM Window_Jobs '#13#10#9#9' WHE' +
      'RE LostBid_Date BETWEEN DATEADD(mm,-36,GETDATE()) AND GETDATE() ' +
      'GROUP BY CompetitorID) WJ ON WJ.CompetitorID = C.ID'#13#10'WHERE C.ID ' +
      '= :CompetitorID '#13#10' AND C.ProductLine = :ProductLine'
    Parameters = <
      item
        Name = 'CompetitorID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 6
      end
      item
        Name = 'ProductLine'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = 'Cabinets'
      end>
    Left = 504
    Top = 169
  end
  object dsPast: TDataSource
    DataSet = qryPast
    Left = 504
    Top = 201
  end
  object datCabinets: TADODataSet
    Connection = dmCompetitors.conMPCS
    CursorType = ctStatic
    OnNewRecord = datCabinetsNewRecord
    CommandText = 
      'SELECT *'#13#10'FROM Competitors.dbo.CompetitorCabinets'#13#10'WHERE Competi' +
      'torID = :ID'#13#10
    DataSource = dsCompetitor
    IndexFieldNames = 'CompetitorID'
    MasterFields = 'ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 136
    Top = 368
  end
  object dsCabinets: TDataSource
    DataSet = datCabinets
    Left = 136
    Top = 416
  end
  object datAppliance: TADODataSet
    Connection = dmCompetitors.conMPCS
    CursorType = ctStatic
    OnNewRecord = datCabinetsNewRecord
    CommandText = 
      'SELECT *'#13#10'FROM Competitors.dbo.CompetitorAppliance'#13#10'WHERE Compet' +
      'itorID = :ID'#13#10
    DataSource = dsCompetitor
    IndexFieldNames = 'CompetitorID'
    MasterFields = 'ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 208
    Top = 368
  end
  object dsAppliance: TDataSource
    DataSet = datAppliance
    Left = 208
    Top = 416
  end
  object datCounterTop: TADODataSet
    Connection = dmCompetitors.conMPCS
    CursorType = ctStatic
    OnNewRecord = datCabinetsNewRecord
    CommandText = 
      'SELECT *'#13#10'FROM Competitors.dbo.CompetitorCounterTop'#13#10'WHERE Compe' +
      'titorID = :ID'#13#10
    DataSource = dsCompetitor
    IndexFieldNames = 'CompetitorID'
    MasterFields = 'ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 280
    Top = 368
  end
  object dsCounterTop: TDataSource
    DataSet = datCounterTop
    Left = 280
    Top = 416
  end
  object datDesign: TADODataSet
    Connection = dmCompetitors.conMPCS
    CursorType = ctStatic
    OnNewRecord = datCabinetsNewRecord
    CommandText = 
      'SELECT *'#13#10'FROM Competitors.dbo.CompetitorDesign'#13#10'WHERE Competito' +
      'rID = :ID'#13#10
    DataSource = dsCompetitor
    IndexFieldNames = 'CompetitorID'
    MasterFields = 'ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 352
    Top = 368
  end
  object dsDesign: TDataSource
    DataSet = datDesign
    Left = 352
    Top = 416
  end
  object datWindow: TADODataSet
    Connection = dmCompetitors.conMPCS
    CursorType = ctStatic
    OnNewRecord = datCabinetsNewRecord
    CommandText = 
      'SELECT *'#13#10'FROM Competitors.dbo.CompetitorWindow'#13#10'WHERE Competito' +
      'rID = :ID'#13#10
    DataSource = dsCompetitor
    IndexFieldNames = 'CompetitorID'
    MasterFields = 'ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 424
    Top = 368
  end
  object dsWindow: TDataSource
    DataSet = datWindow
    Left = 424
    Top = 416
  end
  object datFloor: TADODataSet
    Connection = dmCompetitors.conMPCS
    CursorType = ctStatic
    OnNewRecord = datCabinetsNewRecord
    CommandText = 
      'SELECT *'#13#10'FROM Competitors.dbo.CompetitorFloor'#13#10'WHERE Competitor' +
      'ID = :ID'#13#10
    DataSource = dsCompetitor
    IndexFieldNames = 'CompetitorID'
    MasterFields = 'ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 496
    Top = 368
  end
  object dsFloor: TDataSource
    DataSet = datFloor
    Left = 496
    Top = 416
  end
  object spUpdateCompetitorLinks: TADOStoredProc
    Connection = dmCompetitors.conMPCS
    ProcedureName = 'Competitors.dbo.spUpdateBusinessLinks;1'
    Parameters = <>
    Left = 352
    Top = 224
  end
end
