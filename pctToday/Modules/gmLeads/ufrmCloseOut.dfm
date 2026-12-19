object frmCloseOut: TfrmCloseOut
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Close Out'
  ClientHeight = 862
  ClientWidth = 964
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
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 964
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmLeads.imgLstNavButtons
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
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
      object ToolButton4: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 94
        Top = 0
        Caption = 'Admin Mode'
        Enabled = False
        ImageIndex = 20
        Style = tbsCheck
        OnClick = btnAdminClick
      end
    end
    object btnReviewed: TButton
      Left = 184
      Top = 8
      Width = 153
      Height = 25
      Caption = 'Not Awarded Reviewed'
      TabOrder = 1
      OnClick = btnReviewedClick
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 41
    Width = 964
    Height = 821
    Align = alClient
    TabOrder = 1
    object pnlJobInfo: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 962
      Height = 54
      Align = alTop
      Buttons = []
      Caption = 'Job Info'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object Label16: TLabel
        Left = 12
        Top = 25
        Width = 25
        Height = 13
        Caption = 'Job#'
      end
      object Label18: TLabel
        Left = 119
        Top = 25
        Width = 20
        Height = 13
        Caption = 'Part'
      end
      object Label20: TLabel
        Left = 482
        Top = 25
        Width = 27
        Height = 13
        Caption = 'Name'
      end
      object Label22: TLabel
        Left = 723
        Top = 25
        Width = 40
        Height = 13
        Caption = 'Location'
      end
      object Label23: TLabel
        Left = 218
        Top = 25
        Width = 52
        Height = 13
        Caption = 'Contractor'
      end
      object edtJobNum: TcxDBTextEdit
        Left = 43
        Top = 22
        DataBinding.DataField = 'JobNum'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 65
      end
      object edtPart: TcxDBTextEdit
        Left = 145
        Top = 22
        DataBinding.DataField = 'Part'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 47
      end
      object edtJobName: TcxDBTextEdit
        Left = 515
        Top = 22
        DataBinding.DataField = 'Job_Name'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 170
      end
      object edtJobLocation: TcxDBTextEdit
        Left = 769
        Top = 22
        DataBinding.DataField = 'Job_Location'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 150
      end
      object edtContractor: TcxDBTextEdit
        Left = 276
        Top = 22
        DataBinding.DataField = 'Contractor'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 180
      end
    end
    object ScrollBox1: TScrollBox
      Left = 1
      Top = 55
      Width = 962
      Height = 765
      Align = alClient
      TabOrder = 1
      object pnlDecision: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 941
        Height = 57
        Align = alTop
        AutoDrag = False
        Buttons = []
        Caption = 'Decision'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 9
        Visible = False
        object Label58: TLabel
          Left = 34
          Top = 26
          Width = 39
          Height = 13
          Alignment = taRightJustify
          Caption = 'Decision'
          WordWrap = True
        end
        object Label59: TLabel
          Left = 256
          Top = 26
          Width = 71
          Height = 13
          Alignment = taRightJustify
          Caption = 'Proposal Name'
          WordWrap = True
        end
        object Label60: TLabel
          Left = 647
          Top = 26
          Width = 23
          Height = 13
          Alignment = taRightJustify
          Caption = 'Date'
          WordWrap = True
        end
        object Label61: TLabel
          Left = 794
          Top = 26
          Width = 12
          Height = 13
          Alignment = taRightJustify
          Caption = 'By'
        end
        object cbDecision: TcxDBComboBox
          Left = 79
          Top = 23
          DataBinding.DataField = 'Decision'
          DataBinding.DataSource = dsDecision
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Sold'
            'Lost'
            '')
          TabOrder = 0
          Width = 121
        end
        object cbDecisionBidRevisionID: TcxDBLookupComboBox
          Left = 333
          Top = 23
          DataBinding.DataField = 'DecisionBidRevisionID'
          DataBinding.DataSource = dsDecision
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'FileName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsBidRevisions
          TabOrder = 1
          Width = 260
        end
        object edtDecisionDate: TcxDBDateEdit
          Left = 676
          Top = 23
          DataBinding.DataField = 'DecisionDate'
          DataBinding.DataSource = dsDecision
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ShowTime = False
          Properties.OnCloseUp = edtClosedCabinetDateBidPropertiesCloseUp
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Width = 95
        end
        object edtDecisionBy: TcxDBTextEdit
          Left = 812
          Top = 23
          DataBinding.DataField = 'DecisionBy'
          DataBinding.DataSource = dsDecision
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 3
          Width = 95
        end
      end
      object pnlCabinet: TJvCaptionPanel
        Left = 0
        Top = 57
        Width = 941
        Height = 158
        Align = alTop
        AutoDrag = False
        Buttons = []
        Caption = 'Close out Cabinet'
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
        object Label1: TLabel
          Left = 55
          Top = 24
          Width = 36
          Height = 13
          Alignment = taRightJustify
          Caption = 'Reason'
          WordWrap = True
        end
        object Label7: TLabel
          Left = 64
          Top = 51
          Width = 27
          Height = 13
          Caption = 'Detail'
        end
        object Label8: TLabel
          Left = 33
          Top = 78
          Width = 58
          Height = 13
          Caption = 'Awarded To'
        end
        object Label9: TLabel
          Left = 304
          Top = 24
          Width = 50
          Height = 13
          Caption = 'Comments'
        end
        object lbCabBid: TLabel
          Left = 687
          Top = 51
          Width = 47
          Height = 13
          Alignment = taRightJustify
          Caption = 'Closed By'
        end
        object Label11: TLabel
          Left = 676
          Top = 24
          Width = 58
          Height = 13
          Alignment = taRightJustify
          Caption = 'Closed Date'
        end
        object Label25: TLabel
          Left = 666
          Top = 78
          Width = 68
          Height = 13
          Alignment = taRightJustify
          Caption = 'Current Stage'
        end
        object Label62: TLabel
          Left = 8
          Top = 133
          Width = 83
          Height = 13
          Caption = 'Awarded Amount'
        end
        object Label63: TLabel
          Left = 7
          Top = 106
          Width = 84
          Height = 13
          Caption = 'Awarded Price/LF'
        end
        object mClosedCabinetCommentsBid: TcxDBMemo
          Left = 304
          Top = 37
          DataBinding.DataField = 'awardreason'
          DataBinding.DataSource = dsCabinet
          Properties.ScrollBars = ssVertical
          StyleDisabled.TextColor = clWindowText
          TabOrder = 5
          Height = 113
          Width = 326
        end
        object edtClosedCabinetDateBid: TcxDBDateEdit
          Left = 740
          Top = 21
          DataBinding.DataField = 'bidresultdate'
          DataBinding.DataSource = dsCabinet
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ShowTime = False
          Properties.OnCloseUp = edtClosedCabinetDateBidPropertiesCloseUp
          StyleDisabled.TextColor = clWindowText
          TabOrder = 6
          Width = 95
        end
        object btnReOpenCabBid: TButton
          Left = 864
          Top = 21
          Width = 55
          Height = 22
          Caption = 'Re-Open'
          TabOrder = 7
          OnClick = btnReOpenCabBidClick
        end
        object edtCabClosedBy: TcxDBTextEdit
          Left = 740
          Top = 48
          DataBinding.DataField = 'Closed_By'
          DataBinding.DataSource = dsCabinet
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 8
          Width = 95
        end
        object edtCabStage: TcxDBTextEdit
          Left = 740
          Top = 75
          DataBinding.DataField = 'CabStage'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 9
          Width = 179
        end
        object cbCompetitorsCabinetBid: TcxDBLookupComboBox
          Left = 97
          Top = 75
          DataBinding.DataField = 'CompetitorID'
          DataBinding.DataSource = dsCabinet
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'CompanyName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsCabCompetitors
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Width = 180
        end
        object cbCabClosedReason: TcxDBLookupComboBox
          Left = 97
          Top = 21
          DataBinding.DataField = 'bidresult'
          DataBinding.DataSource = dsCabinet
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'Reason'
          Properties.ListColumns = <
            item
              FieldName = 'Reason'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsCabClosedReason
          Properties.OnChange = cbCabClosedReasonPropertiesChange
          TabOrder = 0
          OnExit = cbCabClosedReasonExit
          Width = 180
        end
        object cbCabClosedDetail: TcxDBLookupComboBox
          Left = 97
          Top = 48
          DataBinding.DataField = 'Close_Detail_ID'
          DataBinding.DataSource = dsCabinet
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Detail'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsCabClosedDetail
          TabOrder = 1
          OnExit = cbCabClosedReasonExit
          Width = 180
        end
        object edtAwardedAmount: TcxDBCurrencyEdit
          Left = 97
          Top = 129
          DataBinding.DataField = 'AwardedAmount'
          DataBinding.DataSource = dsCabinet
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          TabOrder = 4
          Width = 121
        end
        object edtAwardedPriceLF: TcxDBCurrencyEdit
          Left = 97
          Top = 102
          DataBinding.DataField = 'AwardedPriceLF'
          DataBinding.DataSource = dsCabinet
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          TabOrder = 3
          Width = 121
        end
      end
      object pnlAppliance: TJvCaptionPanel
        Left = 0
        Top = 215
        Width = 941
        Height = 104
        Align = alTop
        AutoDrag = False
        Buttons = []
        Caption = 'Close out Appliance'
        CaptionColor = clMoneyGreen
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 1
        object Label4: TLabel
          Left = 33
          Top = 78
          Width = 58
          Height = 13
          Caption = 'Awarded To'
        end
        object Label2: TLabel
          Left = 55
          Top = 24
          Width = 36
          Height = 13
          Alignment = taRightJustify
          Caption = 'Reason'
          WordWrap = True
        end
        object Label5: TLabel
          Left = 304
          Top = 24
          Width = 50
          Height = 13
          Caption = 'Comments'
        end
        object Label3: TLabel
          Left = 64
          Top = 51
          Width = 27
          Height = 13
          Caption = 'Detail'
        end
        object lbAppBid: TLabel
          Left = 687
          Top = 51
          Width = 47
          Height = 13
          Alignment = taRightJustify
          Caption = 'Closed By'
        end
        object Label19: TLabel
          Left = 676
          Top = 24
          Width = 58
          Height = 13
          Alignment = taRightJustify
          Caption = 'Closed Date'
        end
        object Label28: TLabel
          Left = 666
          Top = 78
          Width = 68
          Height = 13
          Alignment = taRightJustify
          Caption = 'Current Stage'
        end
        object edtClosedApplianceDateBid: TcxDBDateEdit
          Left = 740
          Top = 21
          DataBinding.DataField = 'LostBid_Date'
          DataBinding.DataSource = dsAppliance
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ShowTime = False
          Properties.OnCloseUp = edtClosedApplianceDateBidPropertiesCloseUp
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          OnExit = edtClosedApplianceDateBidPropertiesCloseUp
          Width = 95
        end
        object mClosedApplianceCommentsBid: TcxDBMemo
          Left = 304
          Top = 37
          DataBinding.DataField = 'LostBid_Comments'
          DataBinding.DataSource = dsAppliance
          Properties.ScrollBars = ssVertical
          TabOrder = 3
          Height = 59
          Width = 326
        end
        object btnReOpenAppBid: TButton
          Left = 864
          Top = 21
          Width = 55
          Height = 22
          Caption = 'Re-Open'
          TabOrder = 4
          OnClick = btnReOpenAppBidClick
        end
        object edtApplianceClosedBy: TcxDBTextEdit
          Left = 740
          Top = 48
          DataBinding.DataField = 'Closed_By'
          DataBinding.DataSource = dsAppliance
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 6
          Width = 95
        end
        object edtApplianceStage: TcxDBTextEdit
          Left = 740
          Top = 75
          DataBinding.DataField = 'ApplianceStage'
          DataBinding.DataSource = dsAppliance
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 7
          Width = 179
        end
        object cbCompetitorsApplianceBid: TcxDBLookupComboBox
          Left = 97
          Top = 75
          DataBinding.DataField = 'CompetitorID'
          DataBinding.DataSource = dsAppliance
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'CompanyName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsAppCompetitors
          StyleDisabled.TextColor = clWindowText
          TabOrder = 5
          Width = 180
        end
        object cbAppClosedReason: TcxDBLookupComboBox
          Left = 97
          Top = 21
          DataBinding.DataField = 'LostBid_Reason'
          DataBinding.DataSource = dsAppliance
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'Reason'
          Properties.ListColumns = <
            item
              FieldName = 'Reason'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsAppClosedReason
          Properties.OnChange = cbAppClosedReasonPropertiesChange
          TabOrder = 0
          OnExit = cbAppClosedReasonExit
          Width = 180
        end
        object cbAppClosedDetail: TcxDBLookupComboBox
          Left = 97
          Top = 48
          DataBinding.DataField = 'ClosedBidDetailID'
          DataBinding.DataSource = dsAppliance
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Detail'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsAppClosedDetail
          TabOrder = 1
          OnExit = cbAppClosedReasonExit
          Width = 180
        end
      end
      object pnlCounterTop: TJvCaptionPanel
        Left = 0
        Top = 423
        Width = 941
        Height = 104
        Align = alTop
        AutoDrag = False
        Buttons = []
        Caption = 'Close out Solid Surface'
        CaptionColor = clYellow
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 2
        object Label12: TLabel
          Left = 33
          Top = 78
          Width = 58
          Height = 13
          Caption = 'Awarded To'
        end
        object Label13: TLabel
          Left = 55
          Top = 24
          Width = 36
          Height = 13
          Alignment = taRightJustify
          Caption = 'Reason'
          WordWrap = True
        end
        object Label14: TLabel
          Left = 304
          Top = 24
          Width = 50
          Height = 13
          Caption = 'Comments'
        end
        object Label15: TLabel
          Left = 64
          Top = 51
          Width = 27
          Height = 13
          Caption = 'Detail'
        end
        object lbSSBid: TLabel
          Left = 687
          Top = 51
          Width = 47
          Height = 13
          Alignment = taRightJustify
          Caption = 'Closed By'
        end
        object Label29: TLabel
          Left = 676
          Top = 24
          Width = 58
          Height = 13
          Alignment = taRightJustify
          Caption = 'Closed Date'
        end
        object Label30: TLabel
          Left = 666
          Top = 78
          Width = 68
          Height = 13
          Alignment = taRightJustify
          Caption = 'Current Stage'
        end
        object edtClosedCounterTopDateBid: TcxDBDateEdit
          Left = 740
          Top = 21
          DataBinding.DataField = 'LostBid_Date'
          DataBinding.DataSource = dsCounterTop
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ShowTime = False
          Properties.OnCloseUp = edtClosedCounterTopDateBidPropertiesCloseUp
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          OnExit = edtClosedCounterTopDateBidPropertiesCloseUp
          Width = 95
        end
        object mClosedCounterTopCommentsBid: TcxDBMemo
          Left = 304
          Top = 37
          DataBinding.DataField = 'LostBid_Comments'
          DataBinding.DataSource = dsCounterTop
          Properties.ScrollBars = ssVertical
          TabOrder = 3
          Height = 59
          Width = 326
        end
        object btnReOpenSSBid: TButton
          Left = 864
          Top = 21
          Width = 55
          Height = 22
          Caption = 'Re-Open'
          TabOrder = 4
          OnClick = btnReOpenSSBidClick
        end
        object edtCounterTopClosedBy: TcxDBTextEdit
          Left = 740
          Top = 48
          DataBinding.DataField = 'Closed_By'
          DataBinding.DataSource = dsCounterTop
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 6
          Width = 95
        end
        object edtCounterTopStage: TcxDBTextEdit
          Left = 740
          Top = 75
          DataBinding.DataField = 'CounterTopStage'
          DataBinding.DataSource = dsCounterTop
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 7
          Width = 179
        end
        object cbCompetitorsCounterTopBid: TcxDBLookupComboBox
          Left = 97
          Top = 75
          DataBinding.DataField = 'CompetitorID'
          DataBinding.DataSource = dsCounterTop
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'CompanyName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsSSCompetitors
          StyleDisabled.TextColor = clWindowText
          TabOrder = 5
          Width = 180
        end
        object cbSSClosedReason: TcxDBLookupComboBox
          Left = 97
          Top = 21
          DataBinding.DataField = 'LostBid_Reason'
          DataBinding.DataSource = dsCounterTop
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'Reason'
          Properties.ListColumns = <
            item
              FieldName = 'Reason'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsSSClosedReason
          Properties.OnChange = cbSSClosedReasonPropertiesChange
          TabOrder = 0
          OnExit = cbSSClosedReasonExit
          Width = 180
        end
        object cbSSClosedDetail: TcxDBLookupComboBox
          Left = 97
          Top = 48
          DataBinding.DataField = 'ClosedBidDetailID'
          DataBinding.DataSource = dsCounterTop
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Detail'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsSSClosedDetail
          TabOrder = 1
          OnExit = cbSSClosedReasonExit
          Width = 180
        end
      end
      object pnlFloor: TJvCaptionPanel
        Left = 0
        Top = 319
        Width = 941
        Height = 104
        Align = alTop
        AutoDrag = False
        Buttons = []
        Caption = 'Close out Floor Bid'
        CaptionColor = 553319357
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 3
        object Labelt12: TLabel
          Left = 33
          Top = 78
          Width = 58
          Height = 13
          Caption = 'Awarded To'
        end
        object Labelt13: TLabel
          Left = 55
          Top = 24
          Width = 36
          Height = 13
          Alignment = taRightJustify
          Caption = 'Reason'
          WordWrap = True
        end
        object Labelt14: TLabel
          Left = 304
          Top = 24
          Width = 50
          Height = 13
          Caption = 'Comments'
        end
        object Labelt15: TLabel
          Left = 64
          Top = 51
          Width = 27
          Height = 13
          Caption = 'Detail'
        end
        object lbFLBid: TLabel
          Left = 687
          Top = 50
          Width = 47
          Height = 13
          Alignment = taRightJustify
          Caption = 'Closed By'
        end
        object Labelt21: TLabel
          Left = 676
          Top = 24
          Width = 58
          Height = 13
          Alignment = taRightJustify
          Caption = 'Closed Date'
        end
        object Label31: TLabel
          Left = 666
          Top = 79
          Width = 68
          Height = 13
          Alignment = taRightJustify
          Caption = 'Current Stage'
        end
        object edtClosedFloorDateBid: TcxDBDateEdit
          Left = 740
          Top = 21
          DataBinding.DataField = 'LostBid_Date'
          DataBinding.DataSource = dsFloor
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ShowTime = False
          Properties.OnCloseUp = edtClosedFloorDateBidPropertiesCloseUp
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          OnExit = edtClosedFloorDateBidPropertiesCloseUp
          Width = 95
        end
        object mClosedFloorCommentsBid: TcxDBMemo
          Left = 304
          Top = 37
          DataBinding.DataField = 'LostBid_Comments'
          DataBinding.DataSource = dsFloor
          Properties.ScrollBars = ssVertical
          TabOrder = 3
          Height = 59
          Width = 326
        end
        object btnReOpenFLBid: TButton
          Left = 864
          Top = 21
          Width = 55
          Height = 22
          Caption = 'Re-Open'
          TabOrder = 4
          OnClick = btnReOpenFLBidClick
        end
        object edtFloorStage: TcxDBTextEdit
          Left = 740
          Top = 75
          DataBinding.DataField = 'FloorStage'
          DataBinding.DataSource = dsFloor
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 6
          Width = 179
        end
        object edyFloorClosedBy: TcxDBTextEdit
          Left = 740
          Top = 48
          DataBinding.DataField = 'Closed_By'
          DataBinding.DataSource = dsFloor
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 7
          Width = 95
        end
        object cbCompetitorsFloorBid: TcxDBLookupComboBox
          Left = 97
          Top = 75
          DataBinding.DataField = 'CompetitorID'
          DataBinding.DataSource = dsFloor
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'CompanyName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsFLCompetitors
          StyleDisabled.TextColor = clWindowText
          TabOrder = 5
          Width = 180
        end
        object cbFLClosedReason: TcxDBLookupComboBox
          Left = 97
          Top = 21
          DataBinding.DataField = 'LostBid_Reason'
          DataBinding.DataSource = dsFloor
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'Reason'
          Properties.ListColumns = <
            item
              FieldName = 'Reason'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsFLClosedReason
          Properties.OnChange = cbFLClosedReasonPropertiesChange
          TabOrder = 0
          OnExit = cbFLClosedReasonExit
          Width = 180
        end
        object cbFLClosedDetail: TcxDBLookupComboBox
          Left = 97
          Top = 48
          DataBinding.DataField = 'ClosedBidDetailID'
          DataBinding.DataSource = dsFloor
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Detail'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsFLClosedDetail
          TabOrder = 1
          OnExit = cbFLClosedReasonExit
          Width = 180
        end
      end
      object pnlTile: TJvCaptionPanel
        Left = 0
        Top = 527
        Width = 941
        Height = 104
        Align = alTop
        AutoDrag = False
        Buttons = []
        Caption = 'Close out Tile Bid'
        CaptionColor = 536920063
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 4
        object Label6: TLabel
          Left = 33
          Top = 78
          Width = 58
          Height = 13
          Caption = 'Awarded To'
        end
        object Label10: TLabel
          Left = 55
          Top = 24
          Width = 36
          Height = 13
          Alignment = taRightJustify
          Caption = 'Reason'
          WordWrap = True
        end
        object Label17: TLabel
          Left = 304
          Top = 24
          Width = 50
          Height = 13
          Caption = 'Comments'
        end
        object Label21: TLabel
          Left = 64
          Top = 51
          Width = 27
          Height = 13
          Caption = 'Detail'
        end
        object Label24: TLabel
          Left = 687
          Top = 50
          Width = 47
          Height = 13
          Alignment = taRightJustify
          Caption = 'Closed By'
        end
        object Label26: TLabel
          Left = 676
          Top = 24
          Width = 58
          Height = 13
          Alignment = taRightJustify
          Caption = 'Closed Date'
        end
        object Label27: TLabel
          Left = 666
          Top = 79
          Width = 68
          Height = 13
          Alignment = taRightJustify
          Caption = 'Current Stage'
        end
        object edtClosedTileDateBid: TcxDBDateEdit
          Left = 740
          Top = 21
          DataBinding.DataField = 'LostBid_Date'
          DataBinding.DataSource = dsTile
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ShowTime = False
          Properties.OnCloseUp = edtClosedTileDateBidPropertiesCloseUp
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          OnExit = edtClosedTileDateBidPropertiesCloseUp
          Width = 95
        end
        object mClosedTileCommentsBid: TcxDBMemo
          Left = 304
          Top = 37
          DataBinding.DataField = 'LostBid_Comments'
          DataBinding.DataSource = dsTile
          Properties.ScrollBars = ssVertical
          TabOrder = 3
          Height = 59
          Width = 326
        end
        object btnReOpenTLBid: TButton
          Left = 864
          Top = 21
          Width = 55
          Height = 22
          Caption = 'Re-Open'
          TabOrder = 4
          OnClick = btnReOpenTLBidClick
        end
        object edtTileStage: TcxDBTextEdit
          Left = 740
          Top = 75
          DataBinding.DataField = 'TileStage'
          DataBinding.DataSource = dsTile
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 6
          Width = 179
        end
        object edtTileClosedBy: TcxDBTextEdit
          Left = 740
          Top = 48
          DataBinding.DataField = 'Closed_By'
          DataBinding.DataSource = dsTile
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 7
          Width = 95
        end
        object cbCompetitorsTileBid: TcxDBLookupComboBox
          Left = 97
          Top = 75
          DataBinding.DataField = 'CompetitorID'
          DataBinding.DataSource = dsTile
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'CompanyName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTLCompetitors
          StyleDisabled.TextColor = clWindowText
          TabOrder = 5
          Width = 180
        end
        object cbTLClosedReason: TcxDBLookupComboBox
          Left = 97
          Top = 21
          DataBinding.DataField = 'LostBid_Reason'
          DataBinding.DataSource = dsTile
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'Reason'
          Properties.ListColumns = <
            item
              FieldName = 'Reason'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTLClosedReason
          Properties.OnChange = cbTLClosedReasonPropertiesChange
          TabOrder = 0
          OnExit = cbTLClosedReasonExit
          Width = 180
        end
        object cbTLClosedDetail: TcxDBLookupComboBox
          Left = 97
          Top = 48
          DataBinding.DataField = 'ClosedBidDetailID'
          DataBinding.DataSource = dsTile
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Detail'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsTLClosedDetail
          TabOrder = 1
          OnExit = cbTLClosedDetailExit
          Width = 180
        end
      end
      object pnlDesign: TJvCaptionPanel
        Left = 0
        Top = 839
        Width = 941
        Height = 104
        Align = alTop
        AutoDrag = False
        Buttons = []
        Caption = 'Close out Design Bid'
        CaptionColor = 12106214
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 5
        object Label37: TLabel
          Left = 33
          Top = 78
          Width = 58
          Height = 13
          Caption = 'Awarded To'
        end
        object Label38: TLabel
          Left = 55
          Top = 24
          Width = 36
          Height = 13
          Alignment = taRightJustify
          Caption = 'Reason'
          WordWrap = True
        end
        object Label39: TLabel
          Left = 304
          Top = 24
          Width = 50
          Height = 13
          Caption = 'Comments'
        end
        object Label40: TLabel
          Left = 64
          Top = 51
          Width = 27
          Height = 13
          Caption = 'Detail'
        end
        object lbDSBid: TLabel
          Left = 687
          Top = 51
          Width = 47
          Height = 13
          Alignment = taRightJustify
          Caption = 'Closed By'
        end
        object Label42: TLabel
          Left = 676
          Top = 26
          Width = 58
          Height = 13
          Alignment = taRightJustify
          Caption = 'Closed Date'
        end
        object Label33: TLabel
          Left = 666
          Top = 78
          Width = 68
          Height = 13
          Alignment = taRightJustify
          Caption = 'Current Stage'
        end
        object edtClosedDesignDateBid: TcxDBDateEdit
          Left = 740
          Top = 23
          DataBinding.DataField = 'LostBid_Date'
          DataBinding.DataSource = dsDesign
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ShowTime = False
          Properties.OnCloseUp = edtClosedDesignDateBidPropertiesCloseUp
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          OnExit = edtClosedDesignDateBidPropertiesCloseUp
          Width = 95
        end
        object mClosedDesignCommentsBid: TcxDBMemo
          Left = 304
          Top = 37
          DataBinding.DataField = 'LostBid_Comments'
          DataBinding.DataSource = dsDesign
          Properties.ScrollBars = ssVertical
          TabOrder = 3
          Height = 59
          Width = 326
        end
        object btnReOpenDSBid: TButton
          Left = 864
          Top = 21
          Width = 55
          Height = 22
          Caption = 'Re-Open'
          TabOrder = 4
          OnClick = btnReOpenDSBidClick
        end
        object edtDesignStage: TcxDBTextEdit
          Left = 740
          Top = 75
          DataBinding.DataField = 'DesignStage'
          DataBinding.DataSource = dsDesign
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 6
          Width = 179
        end
        object edtDesignClosedBy: TcxDBTextEdit
          Left = 740
          Top = 48
          DataBinding.DataField = 'Closed_By'
          DataBinding.DataSource = dsDesign
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 7
          Width = 95
        end
        object cbCompetitorsDesignBid: TcxDBLookupComboBox
          Left = 97
          Top = 75
          DataBinding.DataField = 'CompetitorID'
          DataBinding.DataSource = dsDesign
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'CompanyName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsDSCompetitors
          StyleDisabled.TextColor = clWindowText
          TabOrder = 5
          Width = 180
        end
        object cbDSClosedReason: TcxDBLookupComboBox
          Left = 97
          Top = 21
          DataBinding.DataField = 'LostBid_Reason'
          DataBinding.DataSource = dsDesign
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'Reason'
          Properties.ListColumns = <
            item
              FieldName = 'Reason'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsDSClosedReason
          Properties.OnChange = cbDSClosedReasonPropertiesChange
          TabOrder = 0
          OnExit = cbDSClosedReasonExit
          Width = 180
        end
        object cbDSClosedDetail: TcxDBLookupComboBox
          Left = 97
          Top = 48
          DataBinding.DataField = 'ClosedBidDetailID'
          DataBinding.DataSource = dsDesign
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Detail'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsDSClosedDetail
          TabOrder = 1
          OnExit = cbDSClosedReasonExit
          Width = 180
        end
      end
      object pnlWindow: TJvCaptionPanel
        Left = 0
        Top = 943
        Width = 941
        Height = 104
        Align = alTop
        AutoDrag = False
        Buttons = []
        Caption = 'Close out Window Covering Bid'
        CaptionColor = 546815685
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 6
        object Label51: TLabel
          Left = 33
          Top = 78
          Width = 58
          Height = 13
          Caption = 'Awarded To'
        end
        object Label52: TLabel
          Left = 55
          Top = 24
          Width = 36
          Height = 13
          Alignment = taRightJustify
          Caption = 'Reason'
          WordWrap = True
        end
        object Label53: TLabel
          Left = 304
          Top = 24
          Width = 50
          Height = 13
          Caption = 'Comments'
        end
        object Label54: TLabel
          Left = 64
          Top = 51
          Width = 27
          Height = 13
          Caption = 'Detail'
        end
        object lbWCBid: TLabel
          Left = 687
          Top = 51
          Width = 47
          Height = 13
          Alignment = taRightJustify
          Caption = 'Closed By'
        end
        object Label56: TLabel
          Left = 676
          Top = 24
          Width = 58
          Height = 13
          Alignment = taRightJustify
          Caption = 'Closed Date'
        end
        object Label43: TLabel
          Left = 666
          Top = 78
          Width = 68
          Height = 13
          Alignment = taRightJustify
          Caption = 'Current Stage'
        end
        object edtClosedWindowDateBid: TcxDBDateEdit
          Left = 740
          Top = 21
          DataBinding.DataField = 'LostBid_Date'
          DataBinding.DataSource = dsWindow
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ShowTime = False
          Properties.OnCloseUp = edtClosedWindowDateBidPropertiesCloseUp
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          OnExit = edtClosedWindowDateBidPropertiesCloseUp
          Width = 95
        end
        object mClosedWindowCommentsBid: TcxDBMemo
          Left = 304
          Top = 37
          DataBinding.DataField = 'LostBid_Comments'
          DataBinding.DataSource = dsWindow
          Properties.ScrollBars = ssVertical
          TabOrder = 1
          Height = 59
          Width = 326
        end
        object btnReOpenWCBid: TButton
          Left = 864
          Top = 21
          Width = 55
          Height = 22
          Caption = 'Re-Open'
          TabOrder = 2
          OnClick = btnReOpenWCBidClick
        end
        object edtWindowClosedBy: TcxDBTextEdit
          Left = 740
          Top = 48
          DataBinding.DataField = 'Closed_By'
          DataBinding.DataSource = dsWindow
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 4
          Width = 95
        end
        object edtWindowStage: TcxDBTextEdit
          Left = 740
          Top = 75
          DataBinding.DataField = 'WindowStage'
          DataBinding.DataSource = dsWindow
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 5
          Width = 179
        end
        object cbCompetitorsWindowBid: TcxDBLookupComboBox
          Left = 97
          Top = 75
          DataBinding.DataField = 'CompetitorID'
          DataBinding.DataSource = dsWindow
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'CompanyName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsWCCompetitors
          StyleDisabled.TextColor = clWindowText
          TabOrder = 3
          Width = 180
        end
        object cbWCClosedReason: TcxDBLookupComboBox
          Left = 97
          Top = 21
          DataBinding.DataField = 'LostBid_Reason'
          DataBinding.DataSource = dsWindow
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'Reason'
          Properties.ListColumns = <
            item
              FieldName = 'Reason'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsWCClosedReason
          Properties.OnChange = cbWCClosedReasonPropertiesChange
          TabOrder = 6
          OnExit = cbWCClosedReasonExit
          Width = 180
        end
        object cbWCClosedDetail: TcxDBLookupComboBox
          Left = 97
          Top = 48
          DataBinding.DataField = 'ClosedBidDetailID'
          DataBinding.DataSource = dsWindow
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Detail'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsWCClosedDetail
          TabOrder = 7
          OnExit = cbWCClosedReasonExit
          Width = 180
        end
      end
      object pnlWood: TJvCaptionPanel
        Left = 0
        Top = 631
        Width = 941
        Height = 104
        Align = alTop
        AutoDrag = False
        Buttons = []
        Caption = 'Close out Wood Bid'
        CaptionColor = 551207116
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 7
        object Label32: TLabel
          Left = 33
          Top = 78
          Width = 58
          Height = 13
          Caption = 'Awarded To'
        end
        object Label34: TLabel
          Left = 55
          Top = 24
          Width = 36
          Height = 13
          Alignment = taRightJustify
          Caption = 'Reason'
          WordWrap = True
        end
        object Label35: TLabel
          Left = 304
          Top = 24
          Width = 50
          Height = 13
          Caption = 'Comments'
        end
        object Label36: TLabel
          Left = 64
          Top = 51
          Width = 27
          Height = 13
          Caption = 'Detail'
        end
        object Label41: TLabel
          Left = 687
          Top = 50
          Width = 47
          Height = 13
          Alignment = taRightJustify
          Caption = 'Closed By'
        end
        object Label44: TLabel
          Left = 676
          Top = 24
          Width = 58
          Height = 13
          Alignment = taRightJustify
          Caption = 'Closed Date'
        end
        object Label45: TLabel
          Left = 666
          Top = 79
          Width = 68
          Height = 13
          Alignment = taRightJustify
          Caption = 'Current Stage'
        end
        object edtClosedWoodDateBid: TcxDBDateEdit
          Left = 740
          Top = 21
          DataBinding.DataField = 'LostBid_Date'
          DataBinding.DataSource = dsWood
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ShowTime = False
          Properties.OnCloseUp = edtClosedWoodDateBidPropertiesCloseUp
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          OnExit = edtClosedWoodDateBidPropertiesCloseUp
          Width = 95
        end
        object mClosedWoodCommentsBid: TcxDBMemo
          Left = 304
          Top = 37
          DataBinding.DataField = 'LostBid_Comments'
          DataBinding.DataSource = dsWood
          Properties.ScrollBars = ssVertical
          TabOrder = 3
          Height = 59
          Width = 326
        end
        object btnReOpenWDBid: TButton
          Left = 864
          Top = 21
          Width = 55
          Height = 22
          Caption = 'Re-Open'
          TabOrder = 4
          OnClick = btnReOpenWDBidClick
        end
        object edtWoodStage: TcxDBTextEdit
          Left = 740
          Top = 75
          DataBinding.DataField = 'WoodStage'
          DataBinding.DataSource = dsWood
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 6
          Width = 179
        end
        object edtWoodClosedBy: TcxDBTextEdit
          Left = 740
          Top = 48
          DataBinding.DataField = 'Closed_By'
          DataBinding.DataSource = dsWood
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 7
          Width = 95
        end
        object cbCompetitorsWoodBid: TcxDBLookupComboBox
          Left = 97
          Top = 75
          DataBinding.DataField = 'CompetitorID'
          DataBinding.DataSource = dsWood
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'CompanyName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsWDCompetitors
          StyleDisabled.TextColor = clWindowText
          TabOrder = 5
          Width = 180
        end
        object cbWDClosedReason: TcxDBLookupComboBox
          Left = 97
          Top = 21
          DataBinding.DataField = 'LostBid_Reason'
          DataBinding.DataSource = dsWood
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'Reason'
          Properties.ListColumns = <
            item
              FieldName = 'Reason'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsWDClosedReason
          Properties.OnChange = cbWDClosedReasonPropertiesChange
          TabOrder = 0
          OnExit = cbWDClosedReasonExit
          Width = 180
        end
        object cbWDClosedDetail: TcxDBLookupComboBox
          Left = 97
          Top = 48
          DataBinding.DataField = 'ClosedBidDetailID'
          DataBinding.DataSource = dsWood
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Detail'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsWDClosedDetail
          TabOrder = 1
          OnExit = cbWDClosedDetailExit
          Width = 180
        end
      end
      object pnlCarpet: TJvCaptionPanel
        Left = 0
        Top = 735
        Width = 941
        Height = 104
        Align = alTop
        AutoDrag = False
        Buttons = []
        Caption = 'Close out Carpet Bid'
        CaptionColor = 542411668
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 8
        object Label46: TLabel
          Left = 33
          Top = 78
          Width = 58
          Height = 13
          Caption = 'Awarded To'
        end
        object Label47: TLabel
          Left = 55
          Top = 24
          Width = 36
          Height = 13
          Alignment = taRightJustify
          Caption = 'Reason'
          WordWrap = True
        end
        object Label48: TLabel
          Left = 304
          Top = 24
          Width = 50
          Height = 13
          Caption = 'Comments'
        end
        object Label49: TLabel
          Left = 64
          Top = 51
          Width = 27
          Height = 13
          Caption = 'Detail'
        end
        object Label50: TLabel
          Left = 687
          Top = 50
          Width = 47
          Height = 13
          Alignment = taRightJustify
          Caption = 'Closed By'
        end
        object Label55: TLabel
          Left = 676
          Top = 24
          Width = 58
          Height = 13
          Alignment = taRightJustify
          Caption = 'Closed Date'
        end
        object Label57: TLabel
          Left = 666
          Top = 79
          Width = 68
          Height = 13
          Alignment = taRightJustify
          Caption = 'Current Stage'
        end
        object edtClosedCarpetDateBid: TcxDBDateEdit
          Left = 740
          Top = 21
          DataBinding.DataField = 'LostBid_Date'
          DataBinding.DataSource = dsCarpet
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ShowTime = False
          Properties.OnCloseUp = edtClosedCarpetDateBidPropertiesCloseUp
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          OnExit = edtClosedCarpetDateBidPropertiesCloseUp
          Width = 95
        end
        object mClosedCarpetCommentsBid: TcxDBMemo
          Left = 304
          Top = 37
          DataBinding.DataField = 'LostBid_Comments'
          DataBinding.DataSource = dsCarpet
          Properties.ScrollBars = ssVertical
          TabOrder = 3
          Height = 59
          Width = 326
        end
        object btnReOpenCPBid: TButton
          Left = 864
          Top = 21
          Width = 55
          Height = 22
          Caption = 'Re-Open'
          TabOrder = 4
          OnClick = btnReOpenCPBidClick
        end
        object edtCarpetStage: TcxDBTextEdit
          Left = 740
          Top = 75
          DataBinding.DataField = 'CarpetStage'
          DataBinding.DataSource = dsCarpet
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 6
          Width = 179
        end
        object edtCarpetClosedBy: TcxDBTextEdit
          Left = 740
          Top = 48
          DataBinding.DataField = 'Closed_By'
          DataBinding.DataSource = dsCarpet
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 7
          Width = 95
        end
        object cbCompetitorsCarpetBid: TcxDBLookupComboBox
          Left = 97
          Top = 75
          DataBinding.DataField = 'CompetitorID'
          DataBinding.DataSource = dsCarpet
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'CompanyName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsCPCompetitors
          StyleDisabled.TextColor = clWindowText
          TabOrder = 5
          Width = 180
        end
        object cbCPClosedReason: TcxDBLookupComboBox
          Left = 97
          Top = 21
          DataBinding.DataField = 'LostBid_Reason'
          DataBinding.DataSource = dsCarpet
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'Reason'
          Properties.ListColumns = <
            item
              FieldName = 'Reason'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsCPClosedReason
          Properties.OnChange = cbCPClosedReasonPropertiesChange
          TabOrder = 0
          OnExit = cbCPClosedReasonExit
          Width = 180
        end
        object cbCPClosedDetail: TcxDBLookupComboBox
          Left = 97
          Top = 48
          DataBinding.DataField = 'ClosedBidDetailID'
          DataBinding.DataSource = dsCarpet
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Detail'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsCPClosedDetail
          TabOrder = 1
          OnExit = cbCPClosedDetailExit
          Width = 180
        end
      end
    end
  end
  object alDB: TActionList
    Images = dmLeads.imgLstNavButtons
    OnUpdate = alDBUpdate
    Left = 372
    Top = 4
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 19
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 18
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object datCabinet: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    AfterOpen = datCabinetAfterOpen
    BeforePost = datCabinetBeforePost
    CommandText = 
      'SELECT '#13#10#9'CTL.jobnum'#13#10#9',CTL.bidresult'#13#10#9',CTL.bidresultdate'#13#10#9',CT' +
      'L.Lost_Sales_Date'#13#10#9',CTL.Close_Detail_ID'#13#10#9',CTL.awardedto'#13#10#9',CTL' +
      '.CompetitorID'#13#10#9',CTL.awardreason'#13#10#9',CTL.Lost_Bid_Status'#13#10#9',CTL.L' +
      'ost_Bid_Stage'#13#10#9',CTL.Lost_Job_Comments'#13#10#9',CTL.StaticStatus'#13#10#9',CT' +
      'L.StaticStatusDetail'#13#10#9',CTL.Closed_Date'#13#10#9',CTL.Closed_By'#13#10#9',CTL.' +
      'AwardedAmount'#13#10#9',CTL.AwardedPriceLF'#13#10#9',JD.Approved_Sales'#13#10'FROM c' +
      'ustomteamlog CTL'#13#10#9'INNER JOIN PCJobData JD ON JD.ID = CTL.jobnum' +
      #13#10'WHERE CTL.jobnum = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 500
    Top = 214
  end
  object datAppliance: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    BeforePost = datApplianceBeforePost
    CommandText = 
      'SELECT AJ.* '#13#10#9',S.ApplianceStage'#13#10'FROM Appliance_Jobs AJ'#13#10#9'INNER' +
      ' JOIN vApplianceStage S ON S.App_Job_ID = AJ.App_Job_ID'#13#10'WHERE A' +
      'J.JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 398658
      end>
    Left = 476
    Top = 263
  end
  object dsCabinet: TDataSource
    DataSet = datCabinet
    Left = 528
    Top = 214
  end
  object dsAppliance: TDataSource
    DataSet = datAppliance
    Left = 504
    Top = 263
  end
  object updLostStatusStage: TADOCommand
    CommandText = 
      'UPDATE customteamlog '#13#10#9'SET Lost_Bid_Status = C.AcctStatus'#13#10#9#9',L' +
      'ost_Bid_Stage = C.AcctStage'#13#10'FROM customteamlog CTL'#13#10#9'INNER JOIN' +
      ' PCJobData JD ON JD.ID = CTL.jobnum'#13#10#9'INNER JOIN Contractor C ON' +
      ' C.ID = JD.ContractorID'#13#10'WHERE CTL.jobnum = :JobID'
    Connection = dmLeads.ConnMPCS
    Parameters = <
      item
        Name = 'JobID'
        Size = -1
        Value = Null
      end>
    Left = 849
    Top = 3
  end
  object datCounterTop: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    BeforePost = datApplianceBeforePost
    CommandText = 
      'SELECT CJ.* '#13#10#9',S.CounterTopStage'#13#10'FROM CounterTop_Jobs CJ'#13#10#9'INN' +
      'ER JOIN vCounterTopStage S ON S.ID = CJ.ID'#13#10'WHERE CJ.JobID = :Jo' +
      'bID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 476
    Top = 375
  end
  object dsCounterTop: TDataSource
    DataSet = datCounterTop
    Left = 504
    Top = 375
  end
  object datFloor: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    BeforePost = datApplianceBeforePost
    CommandText = 
      'SELECT FJ.* '#13#10#9',S.FloorStage'#13#10'FROM Floor_Jobs FJ'#13#10#9'INNER JOIN vF' +
      'loorStage S ON S.ID = FJ.ID'#13#10'WHERE FJ.JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 476
    Top = 487
  end
  object dsFloor: TDataSource
    DataSet = datFloor
    Left = 504
    Top = 487
  end
  object datDesign: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    BeforePost = datApplianceBeforePost
    CommandText = 
      'SELECT DJ.* '#13#10#9',S.DesignStage'#13#10'FROM Design_Jobs DJ'#13#10#9'INNER JOIN ' +
      'vDesignStage S ON S.ID = DJ.ID'#13#10'WHERE DJ.JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 476
    Top = 608
  end
  object dsDesign: TDataSource
    DataSet = datDesign
    Left = 504
    Top = 608
  end
  object datWindow: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    BeforePost = datApplianceBeforePost
    CommandText = 
      'SELECT WJ.* '#13#10#9',S.WindowStage'#13#10'FROM Window_Jobs WJ'#13#10#9'INNER JOIN ' +
      'vWindowStage S ON S.ID = WJ.ID'#13#10'WHERE WJ.JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 476
    Top = 719
  end
  object dsWindow: TDataSource
    DataSet = datWindow
    Left = 504
    Top = 719
  end
  object qryCabCompetitors: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @ACTIVEONLY BIT = :Active'#13#10'DECLARE @SQL VARCHAR(MAX)'#13#10#13#10 +
      'SET @ACTIVEONLY = ISNULL(@ACTIVEONLY,0)'#13#10#13#10'IF @ACTIVEONLY = 1'#13#10'B' +
      'EGIN'#13#10'SET @SQL = '#13#10#9#39'SELECT ID'#13#10#9#9',CompanyName'#13#10#9#9',ProductLine'#13#10 +
      #9#9',ClosedDate'#13#10#9'FROM Competitors.dbo.Competitors'#13#10#9'WHERE Product' +
      'Line = '#39#39'Cabinets'#39#39#13#10#9#9#9'AND ClosedDate IS NULL'#13#10#9'ORDER BY Compan' +
      'yName'#39#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10'SET @SQL = '#13#10#9#39'SELECT ID'#13#10#9#9',CompanyNa' +
      'me'#13#10#9#9',ProductLine'#13#10#9#9',ClosedDate'#13#10#9'FROM Competitors.dbo.Competi' +
      'tors'#13#10#9'WHERE ProductLine = '#39#39'Cabinets'#39#39#13#10#9'ORDER BY CompanyName'#39#13 +
      #10'END'#13#10#13#10'EXEC (@SQL)'
    Parameters = <
      item
        Name = 'Active'
        DataType = ftBoolean
        Size = -1
        Value = False
      end>
    Left = 552
    Top = 150
  end
  object dsCabCompetitors: TDataSource
    DataSet = qryCabCompetitors
    Left = 581
    Top = 150
  end
  object qryJobInfo: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Job_Name'#13#10#9',JD.Job' +
      '_Location'#13#10#9',JD.ContractorID'#13#10#9',C.Name AS Contractor'#13#10#9',JD.Appro' +
      'ved_Sales'#13#10#9',JD.Green_Folder_Completed'#13#10#9',CS.CabinetJobStage AS ' +
      'CabStage'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN Contractor C ON C.ID = ' +
      'JD.ContractorID'#13#10#9'INNER JOIN customteamlog CTL ON CTL.jobnum = J' +
      'D.ID'#13#10#9'INNER JOIN vCabinetStage CS ON CS.ID = JD.ID'#13#10'WHERE JD.ID' +
      ' = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 3477160000c
      end>
    Left = 344
    Top = 56
  end
  object qryAppCompetitors: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @ACTIVEONLY BIT = :Active'#13#10'DECLARE @SQL VARCHAR(MAX)'#13#10#13#10 +
      'SET @ACTIVEONLY = ISNULL(@ACTIVEONLY,0)'#13#10#13#10'IF @ACTIVEONLY = 1'#13#10'B' +
      'EGIN'#13#10'SET @SQL = '#13#10#9#39'SELECT ID'#13#10#9#9',CompanyName'#13#10#9#9',ProductLine'#13#10 +
      #9#9',ClosedDate'#13#10#9'FROM Competitors.dbo.Competitors'#13#10#9'WHERE Product' +
      'Line = '#39#39'Appliance'#39#39#13#10#9#9#9'AND ClosedDate IS NULL'#13#10#9'ORDER BY Compa' +
      'nyName'#39#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10'SET @SQL = '#13#10#9#39'SELECT ID'#13#10#9#9',CompanyN' +
      'ame'#13#10#9#9',ProductLine'#13#10#9#9',ClosedDate'#13#10#9'FROM Competitors.dbo.Compet' +
      'itors'#13#10#9'WHERE ProductLine = '#39#39'Appliance'#39#39#13#10#9'ORDER BY CompanyName' +
      #39#13#10'END'#13#10#13#10'EXEC (@SQL)'
    Parameters = <
      item
        Name = 'Active'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end>
    Left = 544
    Top = 263
  end
  object dsAppCompetitors: TDataSource
    DataSet = qryAppCompetitors
    Left = 573
    Top = 263
  end
  object qrySSCompetitors: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @ACTIVEONLY BIT = :Active'#13#10'DECLARE @SQL VARCHAR(MAX)'#13#10#13#10 +
      'SET @ACTIVEONLY = ISNULL(@ACTIVEONLY,0)'#13#10#13#10'IF @ACTIVEONLY = 1'#13#10'B' +
      'EGIN'#13#10'SET @SQL = '#13#10#9#39'SELECT ID'#13#10#9#9',CompanyName'#13#10#9#9',ProductLine'#13#10 +
      #9#9',ClosedDate'#13#10#9'FROM Competitors.dbo.Competitors'#13#10#9'WHERE Product' +
      'Line = '#39#39'Solid Surface'#39#39#13#10#9#9#9'AND ClosedDate IS NULL'#13#10#9'ORDER BY C' +
      'ompanyName'#39#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10'SET @SQL = '#13#10#9#39'SELECT ID'#13#10#9#9',Comp' +
      'anyName'#13#10#9#9',ProductLine'#13#10#9#9',ClosedDate'#13#10#9'FROM Competitors.dbo.Co' +
      'mpetitors'#13#10#9'WHERE ProductLine = '#39#39'Solid Surface'#39#39#13#10#9'ORDER BY Com' +
      'panyName'#39#13#10'END'#13#10#13#10'EXEC (@SQL)'
    Parameters = <
      item
        Name = 'Active'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end>
    Left = 544
    Top = 375
  end
  object dsSSCompetitors: TDataSource
    DataSet = qrySSCompetitors
    Left = 573
    Top = 375
  end
  object qryFLCompetitors: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @ACTIVEONLY BIT = :Active'#13#10'DECLARE @SQL VARCHAR(MAX)'#13#10#13#10 +
      'SET @ACTIVEONLY = ISNULL(@ACTIVEONLY,0)'#13#10#13#10'IF @ACTIVEONLY = 1'#13#10'B' +
      'EGIN'#13#10'SET @SQL = '#13#10#9#39'SELECT ID'#13#10#9#9',CompanyName'#13#10#9#9',ProductLine'#13#10 +
      #9#9',ClosedDate'#13#10#9'FROM Competitors.dbo.Competitors'#13#10#9'WHERE Product' +
      'Line = '#39#39'Flooring'#39#39#13#10#9#9#9'AND ClosedDate IS NULL'#13#10#9'ORDER BY Compan' +
      'yName'#39#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10'SET @SQL = '#13#10#9#39'SELECT ID'#13#10#9#9',CompanyNa' +
      'me'#13#10#9#9',ProductLine'#13#10#9#9',ClosedDate'#13#10#9'FROM Competitors.dbo.Competi' +
      'tors'#13#10#9'WHERE ProductLine = '#39#39'Flooring'#39#39#13#10#9'ORDER BY CompanyName'#39#13 +
      #10'END'#13#10#13#10'EXEC (@SQL)'
    Parameters = <
      item
        Name = 'Active'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end>
    Left = 544
    Top = 487
  end
  object dsFLCompetitors: TDataSource
    DataSet = qryFLCompetitors
    Left = 572
    Top = 487
  end
  object qryDSCompetitors: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @ACTIVEONLY BIT = :Active'#13#10'DECLARE @SQL VARCHAR(MAX)'#13#10#13#10 +
      'SET @ACTIVEONLY = ISNULL(@ACTIVEONLY,0)'#13#10#13#10'IF @ACTIVEONLY = 1'#13#10'B' +
      'EGIN'#13#10'SET @SQL = '#13#10#9#39'SELECT ID'#13#10#9#9',CompanyName'#13#10#9#9',ProductLine'#13#10 +
      #9#9',ClosedDate'#13#10#9'FROM Competitors.dbo.Competitors'#13#10#9'WHERE Product' +
      'Line = '#39#39'Design Service'#39#39#13#10#9#9#9'AND ClosedDate IS NULL'#13#10#9'ORDER BY ' +
      'CompanyName'#39#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10'SET @SQL = '#13#10#9#39'SELECT ID'#13#10#9#9',Com' +
      'panyName'#13#10#9#9',ProductLine'#13#10#9#9',ClosedDate'#13#10#9'FROM Competitors.dbo.C' +
      'ompetitors'#13#10#9'WHERE ProductLine = '#39#39'Design Service'#39#39#13#10#9'ORDER BY C' +
      'ompanyName'#39#13#10'END'#13#10#13#10'EXEC (@SQL)'
    Parameters = <
      item
        Name = 'Active'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end>
    Left = 544
    Top = 608
  end
  object dsDSCompetitors: TDataSource
    DataSet = qryDSCompetitors
    Left = 572
    Top = 608
  end
  object qryWCCompetitors: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @ACTIVEONLY BIT = :Active'#13#10'DECLARE @SQL VARCHAR(MAX)'#13#10#13#10 +
      'SET @ACTIVEONLY = ISNULL(@ACTIVEONLY,0)'#13#10#13#10'IF @ACTIVEONLY = 1'#13#10'B' +
      'EGIN'#13#10'SET @SQL = '#13#10#9#39'SELECT ID'#13#10#9#9',CompanyName'#13#10#9#9',ProductLine'#13#10 +
      #9#9',ClosedDate'#13#10#9'FROM Competitors.dbo.Competitors'#13#10#9'WHERE Product' +
      'Line = '#39#39'Window Covering'#39#39#13#10#9#9#9'AND ClosedDate IS NULL'#13#10#9'ORDER BY' +
      ' CompanyName'#39#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10'SET @SQL = '#13#10#9#39'SELECT ID'#13#10#9#9',Co' +
      'mpanyName'#13#10#9#9',ProductLine'#13#10#9#9',ClosedDate'#13#10#9'FROM Competitors.dbo.' +
      'Competitors'#13#10#9'WHERE ProductLine = '#39#39'Window Covering'#39#39#13#10#9'ORDER BY' +
      ' CompanyName'#39#13#10'END'#13#10#13#10'EXEC (@SQL)'
    Parameters = <
      item
        Name = 'Active'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end>
    Left = 544
    Top = 719
  end
  object dsWCCompetitors: TDataSource
    DataSet = qryWCCompetitors
    Left = 573
    Top = 719
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 372
    Top = 56
  end
  object qryCabClosedReason: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT DISTINCT'#13#10#9'Reason'#13#10'FROM BidCloseDetail'#13#10'ORDER BY Reason'
    Parameters = <>
    Left = 321
    Top = 160
  end
  object dsCabClosedReason: TDataSource
    DataSet = qryCabClosedReason
    Left = 353
    Top = 160
  end
  object qryCabClosedDetail: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @REASON VARCHAR(50) = :Reason'#13#10'DECLARE @ACTIVEONLY BIT  ' +
      '= :Active'#13#10'DECLARE @SQL VARCHAR(MAX)'#13#10#13#10'IF @ACTIVEONLY = 1'#13#10'BEGI' +
      'N'#13#10'SET @SQL = '#13#10#9#39'SELECT ID'#13#10#9#9',Reason'#13#10#9#9',Detail'#13#10#9' FROM BidClo' +
      'seDetail'#13#10#9' WHERE Reason = '#39#39#39'+@REASON+'#39#39#39#13#10#9#9'AND ClosedDate IS ' +
      'NULL'#13#10#9' ORDER BY Detail'#39#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10'SET @SQL = '#13#10#9#39'SELEC' +
      'T ID'#13#10#9#9',Reason'#13#10#9#9',Detail'#13#10#9' FROM BidCloseDetail'#13#10#9' WHERE Reaso' +
      'n = '#39#39#39'+@REASON+'#39#39#39#13#10#9' ORDER BY Detail'#39#13#10'END'#13#10#13#10'EXEC (@SQL)'#13#10
    IndexFieldNames = 'Reason'
    Parameters = <
      item
        Name = 'Reason'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = 'Lost'
      end
      item
        Name = 'Active'
        DataType = ftBoolean
        Size = -1
        Value = False
      end>
    Left = 384
    Top = 160
  end
  object dsCabClosedDetail: TDataSource
    DataSet = qryCabClosedDetail
    Left = 416
    Top = 160
  end
  object dsAppClosedDetail: TDataSource
    DataSet = qryAppClosedDetail
    Left = 416
    Top = 272
  end
  object qryAppClosedDetail: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @REASON VARCHAR(50) = :Reason'#13#10'DECLARE @ACTIVEONLY BIT  ' +
      '= :Active'#13#10'DECLARE @SQL VARCHAR(MAX)'#13#10#13#10'IF @ACTIVEONLY = 1'#13#10'BEGI' +
      'N'#13#10'SET @SQL = '#13#10#9#39'SELECT ID'#13#10#9#9',Reason'#13#10#9#9',Detail'#13#10#9' FROM BidClo' +
      'seDetail'#13#10#9' WHERE Reason = '#39#39#39'+@REASON+'#39#39#39#13#10#9#9'AND ClosedDate IS ' +
      'NULL'#13#10#9' ORDER BY Detail'#39#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10'SET @SQL = '#13#10#9#39'SELEC' +
      'T ID'#13#10#9#9',Reason'#13#10#9#9',Detail'#13#10#9' FROM BidCloseDetail'#13#10#9' WHERE Reaso' +
      'n = '#39#39#39'+@REASON+'#39#39#39#13#10#9' ORDER BY Detail'#39#13#10'END'#13#10#13#10'EXEC (@SQL)'#13#10
    IndexFieldNames = 'Reason'
    Parameters = <
      item
        Name = 'Reason'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = 'Lost'
      end
      item
        Name = 'Active'
        DataType = ftBoolean
        Size = -1
        Value = False
      end>
    Left = 384
    Top = 272
  end
  object dsAppClosedReason: TDataSource
    DataSet = qryAppClosedReason
    Left = 353
    Top = 272
  end
  object qryAppClosedReason: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT DISTINCT'#13#10#9'Reason'#13#10'FROM BidCloseDetail'#13#10'ORDER BY Reason'
    Parameters = <>
    Left = 321
    Top = 272
  end
  object dsSSClosedDetail: TDataSource
    DataSet = qrySSClosedDetail
    Left = 408
    Top = 384
  end
  object qrySSClosedDetail: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @REASON VARCHAR(50) = :Reason'#13#10'DECLARE @ACTIVEONLY BIT  ' +
      '= :Active'#13#10'DECLARE @SQL VARCHAR(MAX)'#13#10#13#10'IF @ACTIVEONLY = 1'#13#10'BEGI' +
      'N'#13#10'SET @SQL = '#13#10#9#39'SELECT ID'#13#10#9#9',Reason'#13#10#9#9',Detail'#13#10#9' FROM BidClo' +
      'seDetail'#13#10#9' WHERE Reason = '#39#39#39'+@REASON+'#39#39#39#13#10#9#9'AND ClosedDate IS ' +
      'NULL'#13#10#9' ORDER BY Detail'#39#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10'SET @SQL = '#13#10#9#39'SELEC' +
      'T ID'#13#10#9#9',Reason'#13#10#9#9',Detail'#13#10#9' FROM BidCloseDetail'#13#10#9' WHERE Reaso' +
      'n = '#39#39#39'+@REASON+'#39#39#39#13#10#9' ORDER BY Detail'#39#13#10'END'#13#10#13#10'EXEC (@SQL)'#13#10
    IndexFieldNames = 'Reason'
    Parameters = <
      item
        Name = 'Reason'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = 'Lost'
      end
      item
        Name = 'Active'
        DataType = ftBoolean
        Size = -1
        Value = False
      end>
    Left = 376
    Top = 384
  end
  object dsSSClosedReason: TDataSource
    DataSet = qrySSClosedReason
    Left = 345
    Top = 384
  end
  object qrySSClosedReason: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT DISTINCT'#13#10#9'Reason'#13#10'FROM BidCloseDetail'#13#10'ORDER BY Reason'
    Parameters = <>
    Left = 313
    Top = 384
  end
  object dsFLClosedDetail: TDataSource
    DataSet = qryFLClosedDetail
    Left = 416
    Top = 496
  end
  object qryFLClosedDetail: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @REASON VARCHAR(50) = :Reason'#13#10'DECLARE @ACTIVEONLY BIT  ' +
      '= :Active'#13#10'DECLARE @SQL VARCHAR(MAX)'#13#10#13#10'IF @ACTIVEONLY = 1'#13#10'BEGI' +
      'N'#13#10'SET @SQL = '#13#10#9#39'SELECT ID'#13#10#9#9',Reason'#13#10#9#9',Detail'#13#10#9' FROM BidClo' +
      'seDetail'#13#10#9' WHERE Reason = '#39#39#39'+@REASON+'#39#39#39#13#10#9#9'AND ClosedDate IS ' +
      'NULL'#13#10#9' ORDER BY Detail'#39#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10'SET @SQL = '#13#10#9#39'SELEC' +
      'T ID'#13#10#9#9',Reason'#13#10#9#9',Detail'#13#10#9' FROM BidCloseDetail'#13#10#9' WHERE Reaso' +
      'n = '#39#39#39'+@REASON+'#39#39#39#13#10#9' ORDER BY Detail'#39#13#10'END'#13#10#13#10'EXEC (@SQL)'#13#10
    IndexFieldNames = 'Reason'
    Parameters = <
      item
        Name = 'Reason'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end
      item
        Name = 'Active'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end>
    Left = 384
    Top = 496
  end
  object dsFLClosedReason: TDataSource
    DataSet = qryFLClosedReason
    Left = 353
    Top = 496
  end
  object qryFLClosedReason: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT DISTINCT'#13#10#9'Reason'#13#10'FROM BidCloseDetail'#13#10'ORDER BY Reason'
    Parameters = <>
    Left = 321
    Top = 496
  end
  object dsDSClosedDetail: TDataSource
    DataSet = qryDSClosedDetail
    Left = 408
    Top = 608
  end
  object qryDSClosedDetail: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @REASON VARCHAR(50) = :Reason'#13#10'DECLARE @ACTIVEONLY BIT  ' +
      '= :Active'#13#10'DECLARE @SQL VARCHAR(MAX)'#13#10#13#10'IF @ACTIVEONLY = 1'#13#10'BEGI' +
      'N'#13#10'SET @SQL = '#13#10#9#39'SELECT ID'#13#10#9#9',Reason'#13#10#9#9',Detail'#13#10#9' FROM BidClo' +
      'seDetail'#13#10#9' WHERE Reason = '#39#39#39'+@REASON+'#39#39#39#13#10#9#9'AND ClosedDate IS ' +
      'NULL'#13#10#9' ORDER BY Detail'#39#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10'SET @SQL = '#13#10#9#39'SELEC' +
      'T ID'#13#10#9#9',Reason'#13#10#9#9',Detail'#13#10#9' FROM BidCloseDetail'#13#10#9' WHERE Reaso' +
      'n = '#39#39#39'+@REASON+'#39#39#39#13#10#9' ORDER BY Detail'#39#13#10'END'#13#10#13#10'EXEC (@SQL)'#13#10
    IndexFieldNames = 'Reason'
    Parameters = <
      item
        Name = 'Reason'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end
      item
        Name = 'Active'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end>
    Left = 376
    Top = 608
  end
  object dsDSClosedReason: TDataSource
    DataSet = qryDSClosedReason
    Left = 345
    Top = 608
  end
  object qryDSClosedReason: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT DISTINCT'#13#10#9'Reason'#13#10'FROM BidCloseDetail'#13#10'ORDER BY Reason'
    Parameters = <>
    Left = 313
    Top = 608
  end
  object dsWCClosedDetail: TDataSource
    DataSet = qryWCClosedDetail
    Left = 416
    Top = 720
  end
  object qryWCClosedDetail: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @REASON VARCHAR(50) = :Reason'#13#10'DECLARE @ACTIVEONLY BIT  ' +
      '= :Active'#13#10'DECLARE @SQL VARCHAR(MAX)'#13#10#13#10'IF @ACTIVEONLY = 1'#13#10'BEGI' +
      'N'#13#10'SET @SQL = '#13#10#9#39'SELECT ID'#13#10#9#9',Reason'#13#10#9#9',Detail'#13#10#9' FROM BidClo' +
      'seDetail'#13#10#9' WHERE Reason = '#39#39#39'+@REASON+'#39#39#39#13#10#9#9'AND ClosedDate IS ' +
      'NULL'#13#10#9' ORDER BY Detail'#39#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10'SET @SQL = '#13#10#9#39'SELEC' +
      'T ID'#13#10#9#9',Reason'#13#10#9#9',Detail'#13#10#9' FROM BidCloseDetail'#13#10#9' WHERE Reaso' +
      'n = '#39#39#39'+@REASON+'#39#39#39#13#10#9' ORDER BY Detail'#39#13#10'END'#13#10#13#10'EXEC (@SQL)'#13#10
    IndexFieldNames = 'Reason'
    Parameters = <
      item
        Name = 'Reason'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end
      item
        Name = 'Active'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end>
    Left = 384
    Top = 720
  end
  object dsWCClosedReason: TDataSource
    DataSet = qryWCClosedReason
    Left = 353
    Top = 720
  end
  object qryWCClosedReason: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT DISTINCT'#13#10#9'Reason'#13#10'FROM BidCloseDetail'#13#10'ORDER BY Reason'
    Parameters = <>
    Left = 321
    Top = 720
  end
  object qryNAID: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID, ProductLine'#13#10'FROM Competitors.dbo.Competitors'#13#10'WHERE ' +
      'CompanyName = '#39'N/A'#39
    Parameters = <>
    Left = 440
  end
  object qryTLClosedReason: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT DISTINCT'#13#10#9'Reason'#13#10'FROM BidCloseDetail'#13#10'ORDER BY Reason'
    Parameters = <>
    Left = 321
    Top = 448
  end
  object dsTLClosedReason: TDataSource
    DataSet = qryTLClosedReason
    Left = 353
    Top = 448
  end
  object qryTLClosedDetail: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @REASON VARCHAR(50) = :Reason'#13#10'DECLARE @ACTIVEONLY BIT  ' +
      '= :Active'#13#10'DECLARE @SQL VARCHAR(MAX)'#13#10#13#10'IF @ACTIVEONLY = 1'#13#10'BEGI' +
      'N'#13#10'SET @SQL = '#13#10#9#39'SELECT ID'#13#10#9#9',Reason'#13#10#9#9',Detail'#13#10#9' FROM BidClo' +
      'seDetail'#13#10#9' WHERE Reason = '#39#39#39'+@REASON+'#39#39#39#13#10#9#9'AND ClosedDate IS ' +
      'NULL'#13#10#9' ORDER BY Detail'#39#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10'SET @SQL = '#13#10#9#39'SELEC' +
      'T ID'#13#10#9#9',Reason'#13#10#9#9',Detail'#13#10#9' FROM BidCloseDetail'#13#10#9' WHERE Reaso' +
      'n = '#39#39#39'+@REASON+'#39#39#39#13#10#9' ORDER BY Detail'#39#13#10'END'#13#10#13#10'EXEC (@SQL)'#13#10
    IndexFieldNames = 'Reason'
    Parameters = <
      item
        Name = 'Reason'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end
      item
        Name = 'Active'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end>
    Left = 384
    Top = 448
  end
  object dsTLClosedDetail: TDataSource
    DataSet = qryTLClosedDetail
    Left = 416
    Top = 448
  end
  object datTile: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    BeforePost = datApplianceBeforePost
    CommandText = 
      'SELECT TJ.* '#13#10#9',S.TileStage'#13#10'FROM Tile_Jobs TJ'#13#10#9'INNER JOIN vTil' +
      'eStage S ON S.ID = TJ.ID'#13#10'WHERE TJ.JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 476
    Top = 439
  end
  object dsTile: TDataSource
    DataSet = datTile
    Left = 504
    Top = 439
  end
  object qryTLCompetitors: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @ACTIVEONLY BIT = :Active'#13#10'DECLARE @SQL VARCHAR(MAX)'#13#10#13#10 +
      'SET @ACTIVEONLY = ISNULL(@ACTIVEONLY,0)'#13#10#13#10'IF @ACTIVEONLY = 1'#13#10'B' +
      'EGIN'#13#10'SET @SQL = '#13#10#9#39'SELECT ID'#13#10#9#9',CompanyName'#13#10#9#9',ProductLine'#13#10 +
      #9#9',ClosedDate'#13#10#9'FROM Competitors.dbo.Competitors'#13#10#9'WHERE Product' +
      'Line = '#39#39'Tile'#39#39#13#10#9#9#9'AND ClosedDate IS NULL'#13#10#9'ORDER BY CompanyNam' +
      'e'#39#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10'SET @SQL = '#13#10#9#39'SELECT ID'#13#10#9#9',CompanyName'#13#10 +
      #9#9',ProductLine'#13#10#9#9',ClosedDate'#13#10#9'FROM Competitors.dbo.Competitors' +
      #13#10#9'WHERE ProductLine = '#39#39'Tile'#39#39#13#10#9'ORDER BY CompanyName'#39#13#10'END'#13#10#13#10 +
      'EXEC (@SQL)'
    Parameters = <
      item
        Name = 'Active'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end>
    Left = 544
    Top = 439
  end
  object dsTLCompetitors: TDataSource
    DataSet = qryTLCompetitors
    Left = 572
    Top = 439
  end
  object qryWDClosedReason: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT DISTINCT'#13#10#9'Reason'#13#10'FROM BidCloseDetail'#13#10'ORDER BY Reason'
    Parameters = <>
    Left = 321
    Top = 800
  end
  object dsWDClosedReason: TDataSource
    DataSet = qryWDClosedReason
    Left = 353
    Top = 800
  end
  object qryWDClosedDetail: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @REASON VARCHAR(50) = :Reason'#13#10'DECLARE @ACTIVEONLY BIT  ' +
      '= :Active'#13#10'DECLARE @SQL VARCHAR(MAX)'#13#10#13#10'IF @ACTIVEONLY = 1'#13#10'BEGI' +
      'N'#13#10'SET @SQL = '#13#10#9#39'SELECT ID'#13#10#9#9',Reason'#13#10#9#9',Detail'#13#10#9' FROM BidClo' +
      'seDetail'#13#10#9' WHERE Reason = '#39#39#39'+@REASON+'#39#39#39#13#10#9#9'AND ClosedDate IS ' +
      'NULL'#13#10#9' ORDER BY Detail'#39#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10'SET @SQL = '#13#10#9#39'SELEC' +
      'T ID'#13#10#9#9',Reason'#13#10#9#9',Detail'#13#10#9' FROM BidCloseDetail'#13#10#9' WHERE Reaso' +
      'n = '#39#39#39'+@REASON+'#39#39#39#13#10#9' ORDER BY Detail'#39#13#10'END'#13#10#13#10'EXEC (@SQL)'#13#10
    IndexFieldNames = 'Reason'
    Parameters = <
      item
        Name = 'Reason'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end
      item
        Name = 'Active'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end>
    Left = 384
    Top = 800
  end
  object dsWDClosedDetail: TDataSource
    DataSet = qryWDClosedDetail
    Left = 416
    Top = 800
  end
  object datWood: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    BeforePost = datApplianceBeforePost
    CommandText = 
      'SELECT WJ.* '#13#10#9',S.WoodStage'#13#10'FROM Wood_Jobs WJ'#13#10#9'INNER JOIN vWoo' +
      'dStage S ON S.ID = WJ.ID'#13#10'WHERE WJ.JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 476
    Top = 791
  end
  object dsWood: TDataSource
    DataSet = datWood
    Left = 504
    Top = 791
  end
  object qryWDCompetitors: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @ACTIVEONLY BIT = :Active'#13#10'DECLARE @SQL VARCHAR(MAX)'#13#10#13#10 +
      'SET @ACTIVEONLY = ISNULL(@ACTIVEONLY,0)'#13#10#13#10'IF @ACTIVEONLY = 1'#13#10'B' +
      'EGIN'#13#10'SET @SQL = '#13#10#9#39'SELECT ID'#13#10#9#9',CompanyName'#13#10#9#9',ProductLine'#13#10 +
      #9#9',ClosedDate'#13#10#9'FROM Competitors.dbo.Competitors'#13#10#9'WHERE Product' +
      'Line = '#39#39'Wood'#39#39#13#10#9#9#9'AND ClosedDate IS NULL'#13#10#9'ORDER BY CompanyNam' +
      'e'#39#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10'SET @SQL = '#13#10#9#39'SELECT ID'#13#10#9#9',CompanyName'#13#10 +
      #9#9',ProductLine'#13#10#9#9',ClosedDate'#13#10#9'FROM Competitors.dbo.Competitors' +
      #13#10#9'WHERE ProductLine = '#39#39'Wood'#39#39#13#10#9'ORDER BY CompanyName'#39#13#10'END'#13#10#13#10 +
      'EXEC (@SQL)'
    Parameters = <
      item
        Name = 'Active'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end>
    Left = 544
    Top = 791
  end
  object dsWDCompetitors: TDataSource
    DataSet = qryWDCompetitors
    Left = 572
    Top = 791
  end
  object qryCPClosedReason: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT DISTINCT'#13#10#9'Reason'#13#10'FROM BidCloseDetail'#13#10'ORDER BY Reason'
    Parameters = <>
    Left = 329
    Top = 672
  end
  object dsCPClosedReason: TDataSource
    DataSet = qryCPClosedReason
    Left = 361
    Top = 672
  end
  object qryCPClosedDetail: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @REASON VARCHAR(50) = :Reason'#13#10'DECLARE @ACTIVEONLY BIT  ' +
      '= :Active'#13#10'DECLARE @SQL VARCHAR(MAX)'#13#10#13#10'IF @ACTIVEONLY = 1'#13#10'BEGI' +
      'N'#13#10'SET @SQL = '#13#10#9#39'SELECT ID'#13#10#9#9',Reason'#13#10#9#9',Detail'#13#10#9' FROM BidClo' +
      'seDetail'#13#10#9' WHERE Reason = '#39#39#39'+@REASON+'#39#39#39#13#10#9#9'AND ClosedDate IS ' +
      'NULL'#13#10#9' ORDER BY Detail'#39#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10'SET @SQL = '#13#10#9#39'SELEC' +
      'T ID'#13#10#9#9',Reason'#13#10#9#9',Detail'#13#10#9' FROM BidCloseDetail'#13#10#9' WHERE Reaso' +
      'n = '#39#39#39'+@REASON+'#39#39#39#13#10#9' ORDER BY Detail'#39#13#10'END'#13#10#13#10'EXEC (@SQL)'#13#10
    IndexFieldNames = 'Reason'
    Parameters = <
      item
        Name = 'Reason'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end
      item
        Name = 'Active'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end>
    Left = 392
    Top = 672
  end
  object dsCPClosedDetail: TDataSource
    DataSet = qryCPClosedDetail
    Left = 424
    Top = 672
  end
  object datCarpet: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    BeforePost = datApplianceBeforePost
    CommandText = 
      'SELECT CJ.* '#13#10#9',S.CarpetStage'#13#10'FROM Carpet_Jobs CJ'#13#10#9'INNER JOIN ' +
      'vCarpetStage S ON S.ID = CJ.ID'#13#10'WHERE CJ.JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 484
    Top = 663
  end
  object dsCarpet: TDataSource
    DataSet = datCarpet
    Left = 512
    Top = 663
  end
  object qryCPCompetitors: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @ACTIVEONLY BIT = :Active'#13#10'DECLARE @SQL VARCHAR(MAX)'#13#10#13#10 +
      'SET @ACTIVEONLY = ISNULL(@ACTIVEONLY,0)'#13#10#13#10'IF @ACTIVEONLY = 1'#13#10'B' +
      'EGIN'#13#10'SET @SQL = '#13#10#9#39'SELECT ID'#13#10#9#9',CompanyName'#13#10#9#9',ProductLine'#13#10 +
      #9#9',ClosedDate'#13#10#9'FROM Competitors.dbo.Competitors'#13#10#9'WHERE Product' +
      'Line = '#39#39'Carpet'#39#39#13#10#9#9#9'AND ClosedDate IS NULL'#13#10#9'ORDER BY CompanyN' +
      'ame'#39#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10'SET @SQL = '#13#10#9#39'SELECT ID'#13#10#9#9',CompanyName' +
      #13#10#9#9',ProductLine'#13#10#9#9',ClosedDate'#13#10#9'FROM Competitors.dbo.Competito' +
      'rs'#13#10#9'WHERE ProductLine = '#39#39'Carpet'#39#39#13#10#9'ORDER BY CompanyName'#39#13#10'END' +
      #13#10#13#10'EXEC (@SQL)'
    Parameters = <
      item
        Name = 'Active'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end>
    Left = 552
    Top = 663
  end
  object dsCPCompetitors: TDataSource
    DataSet = qryCPCompetitors
    Left = 580
    Top = 663
  end
  object updBidRevsionStatus: TADOCommand
    CommandText = 
      'UPDATE ProjectBidRevisions SET [Status] = '#39'Lost'#39#13#10'WHERE ID = '#13#10#9 +
      '(SELECT TOP 1 ID'#13#10#9'FROM ProjectBidRevisions'#13#10#9'WHERE JobID = :Job' +
      'ID'#13#10#9'ORDER BY BidRevision DESC)'
    Connection = dmLeads.ConnMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 608
    Top = 8
  end
  object datDecision: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    BeforePost = datDecisionBeforePost
    OnNewRecord = datDecisionNewRecord
    CommandText = 
      'SELECT '#13#10#9'PD.JobID'#13#10#9',PD.Decision'#13#10#9',PD.DecisionBidRevisionID'#13#10#9 +
      ',PD.DecisionBy'#13#10#9',PD.DecisionDate'#13#10'FROM PCProjectData PD'#13#10'WHERE ' +
      'JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 705
    Top = 120
  end
  object dsDecision: TDataSource
    DataSet = datDecision
    Left = 737
    Top = 112
  end
  object qryBidRevisions: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID'#13#10#9',JobID'#13#10#9',FileName'#13#10'FROM ProjectBidRevisions'#13#10'WHERE ' +
      'JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 841
    Top = 120
  end
  object dsBidRevisions: TDataSource
    DataSet = qryBidRevisions
    Left = 873
    Top = 120
  end
end
