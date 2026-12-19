object frmBidSoldBreakdown: TfrmBidSoldBreakdown
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Bid Breakdown '
  ClientHeight = 359
  ClientWidth = 511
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
    Width = 511
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 168
      Height = 39
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmProductLines.imgLstNavButtons
      ParentColor = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 9
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnPost: TToolButton
        Left = 9
        Top = 0
        Action = acSave
        ParentShowHint = False
        ShowHint = True
      end
      object btnCancel: TToolButton
        Left = 50
        Top = 0
        Action = acCancel
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton2: TToolButton
        Left = 91
        Top = 0
        Width = 7
        Caption = 'ToolButton2'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 98
        Top = 0
        Caption = 'Admin'
        ImageIndex = 11
        Style = tbsCheck
        OnClick = btnAdminClick
      end
    end
  end
  object pnlBidPanel: TPanel
    Left = 0
    Top = 41
    Width = 511
    Height = 168
    Align = alTop
    TabOrder = 1
    object pnlBidInfo1: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 184
      Height = 166
      Align = alLeft
      Buttons = []
      Caption = 'Bid Information'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object Label1: TLabel
        Left = 8
        Top = 49
        Width = 49
        Height = 13
        Alignment = taRightJustify
        Caption = 'Bid Margin'
      end
      object Label2: TLabel
        Left = 29
        Top = 71
        Width = 28
        Height = 13
        Alignment = taRightJustify
        Caption = 'Bid LF'
      end
      object Label17: TLabel
        Left = 27
        Top = 93
        Width = 30
        Height = 13
        Alignment = taRightJustify
        Caption = 'Rev #'
      end
      object Label9: TLabel
        Left = 17
        Top = 115
        Width = 40
        Height = 13
        Alignment = taRightJustify
        Caption = 'Login By'
      end
      object Label10: TLabel
        Left = 6
        Top = 138
        Width = 51
        Height = 13
        Alignment = taRightJustify
        Caption = 'Login Date'
      end
      object Label21: TLabel
        Left = 16
        Top = 27
        Width = 41
        Height = 13
        Alignment = taRightJustify
        Caption = 'Bid Type'
      end
      object edtBidJobMargin: TcxDBCurrencyEdit
        Left = 63
        Top = 46
        DataBinding.DataField = 'JobMargin'
        DataBinding.DataSource = dsBidBreakdown
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        OnKeyDown = edtBidJobMarginKeyDown
        Width = 95
      end
      object edtBidLF: TcxDBCurrencyEdit
        Left = 63
        Top = 68
        DataBinding.DataField = 'LF'
        DataBinding.DataSource = dsBidBreakdown
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00) LF'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        OnKeyDown = edtBidLFKeyDown
        Width = 95
      end
      object edtBidRevision: TcxDBCurrencyEdit
        Left = 63
        Top = 90
        DataBinding.DataField = 'Revision'
        DataBinding.DataSource = dsBidBreakdown
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        OnKeyDown = edtBidLFKeyDown
        Width = 95
      end
      object edtBidLoggedBy: TcxDBTextEdit
        Left = 63
        Top = 112
        DataBinding.DataField = 'LoggedBy'
        DataBinding.DataSource = dsBidBreakdown
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 95
      end
      object edtBidLoggedDate: TcxDBDateEdit
        Left = 63
        Top = 135
        DataBinding.DataField = 'LoggedDate'
        DataBinding.DataSource = dsBidBreakdown
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 95
      end
      object cbbidlogtype: TcxDBComboBox
        Left = 63
        Top = 24
        DataBinding.DataField = 'bidlogtype'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.Items.Strings = (
          'Draw'
          'LF'
          'LF-Draw')
        TabOrder = 5
        Width = 95
      end
    end
    object pnlBidInfo2: TJvCaptionPanel
      Left = 185
      Top = 1
      Width = 325
      Height = 166
      Align = alClient
      Buttons = []
      Caption = '           Item                    Amount           LF Cost'
      CaptionColor = 15325901
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object Label3: TLabel
        Left = 50
        Top = 27
        Width = 67
        Height = 13
        Alignment = taRightJustify
        Caption = 'Cabinets Cost'
      end
      object Label11: TLabel
        Left = 9
        Top = 49
        Width = 108
        Height = 13
        Alignment = taRightJustify
        Caption = 'Cabinet Features Cost'
      end
      object Label12: TLabel
        Left = 51
        Top = 71
        Width = 66
        Height = 13
        Alignment = taRightJustify
        Caption = 'Handling Cost'
      end
      object Label16: TLabel
        Left = 25
        Top = 93
        Width = 92
        Height = 13
        Alignment = taRightJustify
        Caption = 'Factory Finish Cost'
      end
      object edtBidCabinets: TcxDBCurrencyEdit
        Left = 123
        Top = 24
        DataBinding.DataField = 'Cabinets'
        DataBinding.DataSource = dsBidBreakdown
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        OnKeyDown = edtBidCabinetsKeyDown
        Width = 95
      end
      object edtBidLFCabintes: TcxDBCurrencyEdit
        Left = 229
        Top = 24
        DataBinding.DataField = 'LFCabinets'
        DataBinding.DataSource = dsBidBreakdown
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 75
      end
      object edtBidFeatures: TcxDBCurrencyEdit
        Left = 123
        Top = 46
        DataBinding.DataField = 'Features'
        DataBinding.DataSource = dsBidBreakdown
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        OnKeyDown = edtBidFeaturesKeyDown
        Width = 95
      end
      object edtBidLFFeature: TcxDBCurrencyEdit
        Left = 229
        Top = 46
        DataBinding.DataField = 'LFFeatures'
        DataBinding.DataSource = dsBidBreakdown
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 75
      end
      object edtBidHandling: TcxDBCurrencyEdit
        Left = 123
        Top = 68
        DataBinding.DataField = 'Handling'
        DataBinding.DataSource = dsBidBreakdown
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        OnKeyDown = edtBidHandlingKeyDown
        Width = 95
      end
      object edtBidLFHandling: TcxDBCurrencyEdit
        Left = 229
        Top = 68
        DataBinding.DataField = 'LFHandling'
        DataBinding.DataSource = dsBidBreakdown
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 75
      end
      object edtBidFactoryFinish: TcxDBCurrencyEdit
        Left = 123
        Top = 90
        DataBinding.DataField = 'FactoryFinish'
        DataBinding.DataSource = dsBidBreakdown
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        OnKeyDown = edtBidFactoryFinishKeyDown
        Width = 95
      end
      object edtBidLFFactoryFinish: TcxDBCurrencyEdit
        Left = 229
        Top = 90
        DataBinding.DataField = 'LFFactoryFinish'
        DataBinding.DataSource = dsBidBreakdown
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 75
      end
      object Panel3: TPanel
        Left = 10
        Top = 112
        Width = 296
        Height = 25
        TabOrder = 8
        object Label8: TLabel
          Left = 74
          Top = 4
          Width = 31
          Height = 14
          Alignment = taRightJustify
          Caption = 'Total'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object edtBidTotalCost: TcxDBCurrencyEdit
          Left = 219
          Top = 2
          DataBinding.DataField = 'TotalCost'
          DataBinding.DataSource = dsBidBreakdown
          Enabled = False
          Properties.Alignment.Horz = taRightJustify
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 75
        end
        object edtBidTotalAmount: TcxDBCurrencyEdit
          Left = 113
          Top = 2
          DataBinding.DataField = 'TotalAmount'
          DataBinding.DataSource = dsBidBreakdown
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = '$,0;($,0)'
          Properties.OnChange = edtBidTotalAmountPropertiesChange
          Style.Color = 11777023
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          Width = 95
        end
      end
    end
  end
  object pnlSoldPanel: TPanel
    Left = 0
    Top = 209
    Width = 511
    Height = 150
    Align = alClient
    TabOrder = 2
    object pnlSoldInfo1: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 184
      Height = 148
      Align = alLeft
      Buttons = []
      Caption = 'Sold Information'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object Label4: TLabel
        Left = 2
        Top = 27
        Width = 55
        Height = 13
        Alignment = taRightJustify
        Caption = 'Sold Margin'
      end
      object Label5: TLabel
        Left = 23
        Top = 49
        Width = 34
        Height = 13
        Alignment = taRightJustify
        Caption = 'Sold LF'
      end
      object Label6: TLabel
        Left = 27
        Top = 71
        Width = 30
        Height = 13
        Alignment = taRightJustify
        Caption = 'Rev #'
      end
      object Label7: TLabel
        Left = 17
        Top = 93
        Width = 40
        Height = 13
        Alignment = taRightJustify
        Caption = 'Login By'
      end
      object Label13: TLabel
        Left = 6
        Top = 116
        Width = 51
        Height = 13
        Alignment = taRightJustify
        Caption = 'Login Date'
      end
      object edtSoldJobMargin: TcxDBCurrencyEdit
        Left = 63
        Top = 24
        DataBinding.DataField = 'JobMargin'
        DataBinding.DataSource = dsSoldBreakdown
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        OnKeyDown = edtSoldJobMarginKeyDown
        Width = 95
      end
      object edtSoldLF: TcxDBCurrencyEdit
        Left = 63
        Top = 46
        DataBinding.DataField = 'LF'
        DataBinding.DataSource = dsSoldBreakdown
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00) LF'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        OnKeyDown = edtSoldLFKeyDown
        Width = 95
      end
      object edtSoldRevision: TcxDBCurrencyEdit
        Left = 63
        Top = 68
        DataBinding.DataField = 'Revision'
        DataBinding.DataSource = dsSoldBreakdown
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        OnKeyDown = edtSoldRevisionKeyDown
        Width = 95
      end
      object edtSoldLoggedBy: TcxDBTextEdit
        Left = 63
        Top = 90
        DataBinding.DataField = 'LoggedBy'
        DataBinding.DataSource = dsSoldBreakdown
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 95
      end
      object edtSoldLoggedDate: TcxDBDateEdit
        Left = 63
        Top = 113
        DataBinding.DataField = 'LoggedDate'
        DataBinding.DataSource = dsSoldBreakdown
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 95
      end
    end
    object pnlSoldInfo2: TJvCaptionPanel
      Left = 185
      Top = 1
      Width = 325
      Height = 148
      Align = alClient
      Buttons = []
      Caption = '           Item                    Amount           LF Cost'
      CaptionColor = 15325901
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object Label14: TLabel
        Left = 50
        Top = 27
        Width = 67
        Height = 13
        Alignment = taRightJustify
        Caption = 'Cabinets Cost'
      end
      object Label15: TLabel
        Left = 9
        Top = 49
        Width = 108
        Height = 13
        Alignment = taRightJustify
        Caption = 'Cabinet Features Cost'
      end
      object Label18: TLabel
        Left = 51
        Top = 71
        Width = 66
        Height = 13
        Alignment = taRightJustify
        Caption = 'Handling Cost'
      end
      object Label19: TLabel
        Left = 25
        Top = 93
        Width = 92
        Height = 13
        Alignment = taRightJustify
        Caption = 'Factory Finish Cost'
      end
      object edtSoldCabinets: TcxDBCurrencyEdit
        Left = 123
        Top = 24
        DataBinding.DataField = 'Cabinets'
        DataBinding.DataSource = dsSoldBreakdown
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        OnKeyDown = edtSoldCabinetsKeyDown
        Width = 95
      end
      object edtSoldLFCabinets: TcxDBCurrencyEdit
        Left = 229
        Top = 24
        DataBinding.DataField = 'LFCabinets'
        DataBinding.DataSource = dsSoldBreakdown
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 75
      end
      object edtSoldFeatures: TcxDBCurrencyEdit
        Left = 123
        Top = 46
        DataBinding.DataField = 'Features'
        DataBinding.DataSource = dsSoldBreakdown
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        OnKeyDown = edtSoldFeaturesKeyDown
        Width = 95
      end
      object edtSoldLFFeatures: TcxDBCurrencyEdit
        Left = 229
        Top = 46
        DataBinding.DataField = 'LFFeatures'
        DataBinding.DataSource = dsSoldBreakdown
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 75
      end
      object edtSoldHandling: TcxDBCurrencyEdit
        Left = 123
        Top = 68
        DataBinding.DataField = 'Handling'
        DataBinding.DataSource = dsSoldBreakdown
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        OnKeyDown = edtSoldHandlingKeyDown
        Width = 95
      end
      object edtSoldLFHandling: TcxDBCurrencyEdit
        Left = 229
        Top = 68
        DataBinding.DataField = 'LFHandling'
        DataBinding.DataSource = dsSoldBreakdown
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 75
      end
      object edtSoldFactoryFinish: TcxDBCurrencyEdit
        Left = 123
        Top = 90
        DataBinding.DataField = 'FactoryFinish'
        DataBinding.DataSource = dsSoldBreakdown
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = '$,0;($,0)'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        OnKeyDown = edtSoldFactoryFinishKeyDown
        Width = 95
      end
      object edtSoldLFFactoryFinish: TcxDBCurrencyEdit
        Left = 229
        Top = 90
        DataBinding.DataField = 'LFFactoryFinish'
        DataBinding.DataSource = dsSoldBreakdown
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 75
      end
      object Panel2: TPanel
        Left = 10
        Top = 112
        Width = 296
        Height = 25
        TabOrder = 8
        object Label20: TLabel
          Left = 74
          Top = 4
          Width = 31
          Height = 14
          Alignment = taRightJustify
          Caption = 'Total'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object edtSoldTotalCost: TcxDBCurrencyEdit
          Left = 219
          Top = 2
          DataBinding.DataField = 'TotalCost'
          DataBinding.DataSource = dsSoldBreakdown
          Enabled = False
          Properties.Alignment.Horz = taRightJustify
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 75
        end
        object edtSoldTotalAmount: TcxDBCurrencyEdit
          Left = 113
          Top = 2
          DataBinding.DataField = 'TotalAmount'
          DataBinding.DataSource = dsSoldBreakdown
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = '$,0;($,0)'
          Properties.OnChange = edtSoldTotalAmountPropertiesChange
          Style.Color = 11777023
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          Width = 95
        end
      end
    end
  end
  object alDB: TActionList
    Images = dmProductLines.imgLstNavButtons
    OnUpdate = alDBUpdate
    Left = 184
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 10
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 9
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object datBidBreakdown: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    CommandText = 'SELECT *'#13#10'FROM BidBreakdown'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 405704
      end>
    Left = 281
    Top = 74
  end
  object dspBidBreakdown: TDataSetProvider
    DataSet = datBidBreakdown
    Left = 280
    Top = 128
  end
  object cdsBidBreakdown: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspBidBreakdown'
    BeforePost = cdsBidBreakdownBeforePost
    OnCalcFields = cdsBidBreakdownCalcFields
    OnNewRecord = cdsBidBreakdownNewRecord
    AfterApplyUpdates = cdsBidBreakdownAfterApplyUpdates
    Left = 280
    Top = 184
    object cdsBidBreakdownJobID: TIntegerField
      FieldName = 'JobID'
    end
    object cdsBidBreakdownJobMargin: TBCDField
      FieldName = 'JobMargin'
      Precision = 5
      Size = 2
    end
    object cdsBidBreakdownLF: TBCDField
      FieldName = 'LF'
      Precision = 7
      Size = 2
    end
    object cdsBidBreakdownCabinets: TBCDField
      FieldName = 'Cabinets'
      Precision = 19
    end
    object cdsBidBreakdownFeatures: TBCDField
      FieldName = 'Features'
      Precision = 19
    end
    object cdsBidBreakdownHandling: TBCDField
      FieldName = 'Handling'
      Precision = 19
    end
    object cdsBidBreakdownFactoryFinish: TBCDField
      FieldName = 'FactoryFinish'
      Precision = 19
    end
    object cdsBidBreakdownLoggedBy: TStringField
      FieldName = 'LoggedBy'
      Size = 50
    end
    object cdsBidBreakdownLoggedDate: TDateTimeField
      FieldName = 'LoggedDate'
    end
    object cdsBidBreakdownLFCabinets: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'LFCabinets'
      ProviderFlags = []
    end
    object cdsBidBreakdownLFFeatures: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'LFFeatures'
      ProviderFlags = []
    end
    object cdsBidBreakdownLFHandling: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'LFHandling'
      ProviderFlags = []
    end
    object cdsBidBreakdownLFFactoryFinish: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'LFFactoryFinish'
      ProviderFlags = []
    end
    object cdsBidBreakdowncalcTotalAmount: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'calcTotalAmount'
      ProviderFlags = []
      DisplayFormat = '$,0'
    end
    object cdsBidBreakdownTotalCost: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'TotalCost'
      ProviderFlags = []
    end
    object cdsBidBreakdownTotalAmount: TBCDField
      FieldName = 'TotalAmount'
      Precision = 19
    end
    object cdsBidBreakdownRevision: TIntegerField
      FieldName = 'Revision'
    end
  end
  object dsBidBreakdown: TDataSource
    DataSet = cdsBidBreakdown
    Left = 280
    Top = 240
  end
  object datJobInfo: TADODataSet
    Connection = dmProductLines.conMPCS
    BeforePost = datJobInfoBeforePost
    CommandText = 
      'SELECT JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.LF_SIZE'#13#10#9',CTL.LFbid'#13 +
      #10#9',CTL.bidresultdate'#13#10#9',CTL.bidlogtype'#13#10'FROM PCJobData JD'#13#10#9'INNE' +
      'R JOIN CustomTeamLog CTL ON CTL.jobnum = JD.ID'#13#10'WHERE JD.ID = :J' +
      'obID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 4057040000c
      end>
    Left = 176
    Top = 72
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 176
    Top = 104
  end
  object updBidCustomTeamLog: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10#13#10'UPDATE CustomTeamLog '#13#10#9'SET LFbid' +
      ' = :LFBid'#13#10#9#9',bidamount = :BidAmount '#13#10#9#9',BidBy = :BidBy'#13#10#9#9',bid' +
      'submitted = :BidDate'#13#10'WHERE jobnum = @JOBID'#13#10#13#10'DECLARE @PRICESCH' +
      'EDULEID INT'#13#10#13#10'SELECT @PRICESCHEDULEID = MAX(ID)'#13#10'FROM Job_Price' +
      '_Schedule'#13#10#13#10'UPDATE PCJobData'#13#10#9'SET PriceScheduleID = @PRICESCHE' +
      'DULEID'#13#10'WHERE ID = @JOBID'
    Connection = dmProductLines.conMPCS
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end
      item
        Name = 'LFBid'
        Attributes = [paSigned, paNullable]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end
      item
        Name = 'BidAmount'
        Attributes = [paSigned, paNullable]
        DataType = ftBCD
        NumericScale = 4
        Precision = 19
        Size = 8
        Value = Null
      end
      item
        Name = 'BidBy'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end
      item
        Name = 'BidDate'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = Null
      end>
    Left = 84
    Top = 199
  end
  object datSoldBreakdown: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    CommandText = 'SELECT *'#13#10'FROM SoldBreakdown'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 405704
      end>
    Left = 392
    Top = 72
  end
  object dspSoldBreakdown: TDataSetProvider
    DataSet = datSoldBreakdown
    Left = 392
    Top = 128
  end
  object cdsSoldBreakdown: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspSoldBreakdown'
    OnCalcFields = cdsBidBreakdownCalcFields
    OnNewRecord = cdsBidBreakdownNewRecord
    AfterApplyUpdates = cdsSoldBreakdownAfterApplyUpdates
    Left = 392
    Top = 192
    object IntegerField1: TIntegerField
      FieldName = 'JobID'
    end
    object BCDField1: TBCDField
      FieldName = 'JobMargin'
      Precision = 5
      Size = 2
    end
    object BCDField2: TBCDField
      FieldName = 'LF'
      Precision = 7
      Size = 2
    end
    object BCDField3: TBCDField
      FieldName = 'Cabinets'
      Precision = 19
    end
    object BCDField4: TBCDField
      FieldName = 'Features'
      Precision = 19
    end
    object BCDField5: TBCDField
      FieldName = 'Handling'
      Precision = 19
    end
    object BCDField6: TBCDField
      FieldName = 'FactoryFinish'
      Precision = 19
    end
    object StringField1: TStringField
      FieldName = 'LoggedBy'
      Size = 50
    end
    object DateTimeField1: TDateTimeField
      FieldName = 'LoggedDate'
    end
    object CurrencyField1: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'LFCabinets'
      ProviderFlags = []
    end
    object CurrencyField2: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'LFFeatures'
      ProviderFlags = []
    end
    object CurrencyField3: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'LFHandling'
      ProviderFlags = []
    end
    object CurrencyField4: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'LFFactoryFinish'
      ProviderFlags = []
    end
    object CurrencyField5: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'calcTotalAmount'
      ProviderFlags = []
      DisplayFormat = '$,0'
    end
    object CurrencyField6: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'TotalCost'
      ProviderFlags = []
    end
    object BCDField7: TBCDField
      FieldName = 'TotalAmount'
      Precision = 19
    end
    object cdsSoldBreakdownRevision: TIntegerField
      FieldName = 'Revision'
    end
  end
  object dsSoldBreakdown: TDataSource
    DataSet = cdsSoldBreakdown
    Left = 392
    Top = 248
  end
  object updSoldCustomTeamLog: TADOCommand
    CommandText = 
      'UPDATE PCJobData'#13#10#9'SET LF_SIZE = :LFSold'#13#10#9#9',Sales_Amount = :Sol' +
      'dAmount'#13#10#9#9',SalesBy = :SoldBy'#13#10#9#9',Approved_Sales = :SoldDate'#13#10'WH' +
      'ERE ID = :JobID'
    Connection = dmProductLines.conMPCS
    Parameters = <
      item
        Name = 'LFSold'
        Attributes = [paSigned, paNullable]
        DataType = ftFloat
        NumericScale = 255
        Precision = 15
        Size = 8
        Value = Null
      end
      item
        Name = 'SoldAmount'
        Attributes = [paSigned, paNullable]
        DataType = ftBCD
        NumericScale = 4
        Precision = 19
        Size = 8
        Value = Null
      end
      item
        Name = 'SoldBy'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end
      item
        Name = 'SoldDate'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = Null
      end
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 84
    Top = 247
  end
end
