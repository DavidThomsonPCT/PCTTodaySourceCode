object frmProductLines: TfrmProductLines
  Left = 274
  Top = 0
  Caption = 'Product Lines'
  ClientHeight = 935
  ClientWidth = 1553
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
  object splContactsProductLines: TSplitter
    Left = 1125
    Top = 212
    Height = 723
    Align = alRight
    ExplicitLeft = 701
    ExplicitTop = 218
    ExplicitHeight = 730
  end
  object sbProcess: TScrollBox
    Left = 1128
    Top = 212
    Width = 425
    Height = 723
    HorzScrollBar.Position = 421
    Align = alRight
    TabOrder = 0
    object pnlAllProducts: TPanel
      Left = -421
      Top = 0
      Width = 4250
      Height = 702
      Align = alLeft
      BevelOuter = bvNone
      TabOrder = 0
      object pnl0AccountManager: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 425
        Height = 702
        Align = alLeft
        Buttons = []
        Caption = 'Account Manager'
        CaptionColor = 4774911
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 5
        object sbAccountManager: TScrollBox
          Left = 1
          Top = 229
          Width = 417
          Height = 466
          Align = alClient
          TabOrder = 0
          object pnlApplianceAM: TJvCaptionPanel
            Left = 0
            Top = 120
            Width = 396
            Height = 120
            Align = alTop
            Buttons = []
            Caption = 'Appliance Bid'
            CaptionColor = clMoneyGreen
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -11
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            Locked = True
            OutlookLook = True
            Resizable = False
            TabOrder = 0
            object Label196: TLabel
              Left = 16
              Top = 28
              Width = 68
              Height = 13
              Alignment = taRightJustify
              Caption = 'Scope of work'
            end
            object mAMAppDescription: TcxDBMemo
              Left = 90
              Top = 25
              DataBinding.DataField = 'Description'
              DataBinding.DataSource = dsAppliance
              TabOrder = 0
              Height = 80
              Width = 275
            end
          end
          object pnlSolidSurfaceAM: TJvCaptionPanel
            Left = 0
            Top = 240
            Width = 396
            Height = 120
            Align = alTop
            Buttons = []
            Caption = 'Solid Surface Bid'
            CaptionColor = clYellow
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -11
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            Locked = True
            OutlookLook = True
            Resizable = False
            TabOrder = 1
            object Label197: TLabel
              Left = 16
              Top = 28
              Width = 68
              Height = 13
              Alignment = taRightJustify
              Caption = 'Scope of work'
            end
            object mAMSSDescription: TcxDBMemo
              Left = 90
              Top = 25
              DataBinding.DataField = 'Description'
              DataBinding.DataSource = dsCounterTop
              TabOrder = 0
              Height = 80
              Width = 275
            end
          end
          object pnlFlooringAM: TJvCaptionPanel
            Left = 0
            Top = 360
            Width = 396
            Height = 120
            Align = alTop
            Buttons = []
            Caption = 'Flooring Bid'
            CaptionColor = 553319357
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -11
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            Locked = True
            OutlookLook = True
            Resizable = False
            TabOrder = 2
            object Label198: TLabel
              Left = 16
              Top = 30
              Width = 68
              Height = 13
              Alignment = taRightJustify
              Caption = 'Scope of work'
            end
            object mAMFLDescription: TcxDBMemo
              Left = 90
              Top = 25
              DataBinding.DataField = 'Description'
              DataBinding.DataSource = dsFloor
              TabOrder = 0
              Height = 80
              Width = 275
            end
          end
          object pnlDesignServiceAM: TJvCaptionPanel
            Left = 0
            Top = 840
            Width = 396
            Height = 120
            Align = alTop
            Buttons = []
            Caption = 'Design Service Bid'
            CaptionColor = 12106214
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -11
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            Locked = True
            OutlookLook = True
            Resizable = False
            TabOrder = 3
            object Label199: TLabel
              Left = 16
              Top = 28
              Width = 68
              Height = 13
              Alignment = taRightJustify
              Caption = 'Scope of work'
            end
            object mAMDSDescription: TcxDBMemo
              Left = 90
              Top = 25
              DataBinding.DataField = 'Description'
              DataBinding.DataSource = dsDesign
              TabOrder = 0
              Height = 80
              Width = 275
            end
          end
          object pnlWindowCoveringAM: TJvCaptionPanel
            Left = 0
            Top = 960
            Width = 396
            Height = 120
            Align = alTop
            Buttons = []
            Caption = 'Window Covering Bid'
            CaptionColor = 546815685
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -11
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            Locked = True
            OutlookLook = True
            Resizable = False
            TabOrder = 4
            object Label200: TLabel
              Left = 16
              Top = 28
              Width = 68
              Height = 13
              Alignment = taRightJustify
              Caption = 'Scope of work'
            end
            object cbNoWCBidReasonID: TcxDBLookupComboBox
              Left = 108
              Top = 47
              DataBinding.DataField = 'NoWindowBidReasonID'
              DataBinding.DataSource = dsProductLineBids
              Properties.Alignment.Horz = taCenter
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'NoWindowBidReason'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = dsReasonForNoWindowBid
              Style.BorderColor = clWindowFrame
              Style.Color = clWindow
              StyleDisabled.BorderColor = clBtnShadow
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Visible = False
              Width = 201
            end
            object mAMWCDescription: TcxDBMemo
              Left = 90
              Top = 25
              DataBinding.DataField = 'Description'
              DataBinding.DataSource = dsWindow
              TabOrder = 1
              Height = 80
              Width = 275
            end
          end
          object pnlAMCabinets: TJvCaptionPanel
            Left = 0
            Top = 0
            Width = 396
            Height = 120
            Align = alTop
            Buttons = []
            Caption = 'Cabinets'
            CaptionColor = clSkyBlue
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -11
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            FullRepaint = False
            OutlookLook = True
            Resizable = False
            TabOrder = 5
            object Label201: TLabel
              Left = 16
              Top = 27
              Width = 68
              Height = 13
              Alignment = taRightJustify
              Caption = 'Scope of work'
            end
            object mAMJobDescription: TcxDBMemo
              Left = 90
              Top = 25
              DataBinding.DataField = 'Description'
              DataBinding.DataSource = dsCabinet
              TabOrder = 0
              Height = 80
              Width = 275
            end
          end
          object pnlTileAM: TJvCaptionPanel
            Left = 0
            Top = 480
            Width = 396
            Height = 120
            Align = alTop
            Buttons = []
            Caption = 'Tile Bid'
            CaptionColor = 33603839
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -11
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            Locked = True
            OutlookLook = True
            Resizable = False
            TabOrder = 6
            object Label332: TLabel
              Left = 16
              Top = 30
              Width = 68
              Height = 13
              Alignment = taRightJustify
              Caption = 'Scope of work'
            end
            object mAMTLDescription: TcxDBMemo
              Left = 90
              Top = 25
              DataBinding.DataField = 'Description'
              DataBinding.DataSource = dsTile
              TabOrder = 0
              Height = 80
              Width = 275
            end
          end
          object pnlWoodAM: TJvCaptionPanel
            Left = 0
            Top = 600
            Width = 396
            Height = 120
            Align = alTop
            Buttons = []
            Caption = 'Wood Bid'
            CaptionColor = 551207116
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -11
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            Locked = True
            OutlookLook = True
            Resizable = False
            TabOrder = 7
            object Label333: TLabel
              Left = 16
              Top = 30
              Width = 68
              Height = 13
              Alignment = taRightJustify
              Caption = 'Scope of work'
            end
            object mAMWDDescription: TcxDBMemo
              Left = 90
              Top = 25
              DataBinding.DataField = 'Description'
              DataBinding.DataSource = dsWood
              TabOrder = 0
              Height = 80
              Width = 275
            end
          end
          object pnlCarpetAM: TJvCaptionPanel
            Left = 0
            Top = 720
            Width = 396
            Height = 120
            Align = alTop
            Buttons = []
            Caption = 'Carpet Bid'
            CaptionColor = 542411668
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -11
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            Locked = True
            OutlookLook = True
            Resizable = False
            TabOrder = 8
            object Label334: TLabel
              Left = 16
              Top = 30
              Width = 68
              Height = 13
              Alignment = taRightJustify
              Caption = 'Scope of work'
            end
            object mAMCPDescription: TcxDBMemo
              Left = 90
              Top = 25
              DataBinding.DataField = 'Description'
              DataBinding.DataSource = dsCarpet
              TabOrder = 0
              Height = 80
              Width = 275
            end
          end
        end
        object pnlAcctManagerGeneral: TJvCaptionPanel
          Left = 1
          Top = 94
          Width = 417
          Height = 135
          Align = alTop
          Buttons = []
          Caption = 'General Job Description'
          CaptionColor = 4774911
          CaptionPosition = dpTop
          CaptionFont.Charset = DEFAULT_CHARSET
          CaptionFont.Color = clDefault
          CaptionFont.Height = -11
          CaptionFont.Name = 'Tahoma'
          CaptionFont.Style = [fsBold]
          OutlookLook = True
          Resizable = False
          TabOrder = 1
          object mAccountManagerNotes: TcxDBMemo
            Left = 1
            Top = 24
            Align = alClient
            DataBinding.DataField = 'AccountManagerNotes'
            DataBinding.DataSource = dsCabinet
            Properties.ScrollBars = ssVertical
            TabOrder = 0
            Height = 104
            Width = 409
          end
        end
        object pnlAMButtons: TPanel
          Left = 1
          Top = 24
          Width = 417
          Height = 70
          Align = alTop
          TabOrder = 2
          object Label202: TLabel
            Left = 184
            Top = 28
            Width = 77
            Height = 13
            Caption = 'Lead Completed'
          end
          object Label204: TLabel
            Left = 200
            Top = 6
            Width = 61
            Height = 13
            Caption = 'Lead Logged'
          end
          object Label205: TLabel
            Left = 206
            Top = 51
            Width = 55
            Height = 13
            Caption = 'Job Logged'
          end
          object btnBids: TButton
            Left = 27
            Top = 6
            Width = 135
            Height = 25
            Caption = 'Product Line Bid Request'
            TabOrder = 0
            OnClick = btnBidsClick
          end
          object btnLeadComplete: TButton
            Left = 27
            Top = 38
            Width = 135
            Height = 25
            Caption = 'Lead Complete'
            TabOrder = 1
            OnClick = btnLeadCompleteClick
          end
          object edtLeadComleteBy: TcxDBTextEdit
            Left = 265
            Top = 25
            DataBinding.DataField = 'LeadCompleteBy'
            DataBinding.DataSource = dsCabinet
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 2
            Width = 69
          end
          object edtLeadCompleteDate: TcxDBDateEdit
            Left = 337
            Top = 25
            DataBinding.DataField = 'LeadCompleteDate'
            DataBinding.DataSource = dsCabinet
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            StyleDisabled.TextColor = clWindowText
            TabOrder = 3
            Width = 72
          end
          object edtCabLeadLoginBy: TcxDBTextEdit
            Left = 265
            Top = 3
            DataBinding.DataField = 'LeadLoginBy'
            DataBinding.DataSource = dsCabinet
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 4
            Width = 69
          end
          object edtCabLeadLoginDate: TcxDBDateEdit
            Left = 337
            Top = 3
            DataBinding.DataField = 'LeadLoginDate'
            DataBinding.DataSource = dsCabinet
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            StyleDisabled.TextColor = clWindowText
            TabOrder = 5
            Width = 72
          end
          object edtCabAMLoggedInBy: TcxDBTextEdit
            Left = 265
            Top = 47
            DataBinding.DataField = 'LoggedInBy'
            DataBinding.DataSource = dsCabinet
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 6
            Width = 69
          end
          object edtCabAMloggedin: TcxDBDateEdit
            Left = 337
            Top = 47
            DataBinding.DataField = 'loggedin'
            DataBinding.DataSource = dsCabinet
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            StyleDisabled.TextColor = clWindowText
            TabOrder = 7
            Width = 72
          end
        end
      end
      object pnl3CounterTop: TJvCaptionPanel
        Left = 1275
        Top = 0
        Width = 425
        Height = 702
        Align = alLeft
        Buttons = []
        Caption = '                                  Solid Surface Process'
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
        object sbCounterTop: TScrollBox
          Left = 1
          Top = 169
          Width = 417
          Height = 526
          VertScrollBar.Smooth = True
          VertScrollBar.Tracking = True
          Align = alClient
          TabOrder = 0
          OnMouseWheel = sbCabinetPRDMouseWheel
          object pnlCttQualifying: TJvCaptionPanel
            Left = 0
            Top = 0
            Width = 396
            Height = 200
            Align = alTop
            Buttons = []
            Caption = 'Stage 1 - Qualifying'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 0
            object Label99: TLabel
              Left = 17
              Top = 39
              Width = 79
              Height = 13
              Alignment = taRightJustify
              Caption = 'Solid Surface Bid'
              WordWrap = True
            end
            object Label98: TLabel
              Left = 60
              Top = 65
              Width = 36
              Height = 13
              Caption = 'Reason'
            end
            object Label97: TLabel
              Left = 51
              Top = 92
              Width = 45
              Height = 13
              Caption = 'Comment'
            end
            object Label157: TLabel
              Left = 286
              Top = 21
              Width = 12
              Height = 13
              Caption = 'By'
            end
            object Label158: TLabel
              Left = 273
              Top = 39
              Width = 25
              Height = 13
              Caption = 'Login'
            end
            object edtCttRequestBid: TcxDBImageComboBox
              Tag = 1
              Left = 102
              Top = 35
              DataBinding.DataField = 'RequestCounterTopBid'
              DataBinding.DataSource = dsProductLineBids
              Properties.Alignment.Horz = taCenter
              Properties.Items = <
                item
                  ImageIndex = 0
                end
                item
                  Description = 'Yes'
                  Value = True
                end
                item
                  Description = 'No'
                  Value = False
                end>
              Properties.OnCloseUp = cbCounterTopRequestBidPropertiesCloseUp
              TabOrder = 0
              OnExit = cbCounterTopRequestBidPropertiesCloseUp
              Width = 60
            end
            object edtNoCttBidReasonID: TcxDBLookupComboBox
              Tag = 1
              Left = 102
              Top = 62
              DataBinding.DataField = 'NoCounterTopBidReasonID'
              DataBinding.DataSource = dsProductLineBids
              Properties.Alignment.Horz = taCenter
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'NoCounterTopBidReason'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = dsReasonForNoCounterTopBid
              TabOrder = 1
              Width = 185
            end
            object edtCounterTopBidComment: TcxDBMemo
              Tag = 1
              Left = 102
              Top = 89
              DataBinding.DataField = 'CounterTopBidComment'
              DataBinding.DataSource = dsProductLineBids
              Properties.ScrollBars = ssVertical
              TabOrder = 2
              Height = 101
              Width = 284
            end
            object edtSSLoggedInBy: TcxDBTextEdit
              Left = 301
              Top = 18
              DataBinding.DataField = 'LoggedIn_By'
              DataBinding.DataSource = dsCounterTop
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 85
            end
            object edtSSLoggedInDate: TcxDBDateEdit
              Left = 301
              Top = 36
              DataBinding.DataField = 'LoggedIn_Date'
              DataBinding.DataSource = dsCounterTop
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 85
            end
          end
          object pnlCttBid: TJvCaptionPanel
            Left = 0
            Top = 200
            Width = 396
            Height = 195
            Align = alTop
            Buttons = []
            Caption = 'Stage 2 - Bid/Proposal'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 1
            object Label62: TLabel
              Left = 47
              Top = 29
              Width = 40
              Height = 13
              Caption = 'Request'
            end
            object Label63: TLabel
              Left = 208
              Top = 29
              Width = 23
              Height = 13
              Caption = 'Date'
            end
            object Label100: TLabel
              Left = 42
              Top = 56
              Width = 45
              Height = 13
              Caption = 'Complete'
            end
            object Label101: TLabel
              Left = 208
              Top = 56
              Width = 23
              Height = 13
              Caption = 'Date'
            end
            object Label107: TLabel
              Left = 45
              Top = 83
              Width = 41
              Height = 13
              Caption = 'Bid Send'
            end
            object Label102: TLabel
              Left = 208
              Top = 83
              Width = 23
              Height = 13
              Caption = 'Date'
            end
            object Label103: TLabel
              Left = 194
              Top = 110
              Width = 37
              Height = 13
              Caption = 'Amount'
            end
            object Label143: TLabel
              Left = 9
              Top = 110
              Width = 78
              Height = 13
              Alignment = taRightJustify
              Caption = 'Sales Probability'
              WordWrap = True
            end
            object Label151: TLabel
              Left = 18
              Top = 164
              Width = 69
              Height = 13
              Caption = 'Price Schedule'
            end
            object edtCttRequestedBy: TcxDBTextEdit
              Left = 93
              Top = 26
              DataBinding.DataField = 'Requested_By'
              DataBinding.DataSource = dsCounterTop
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 95
            end
            object edtCttRequestedDate: TcxDBDateEdit
              Left = 237
              Top = 26
              DataBinding.DataField = 'Requested_Date'
              DataBinding.DataSource = dsCounterTop
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ShowTime = False
              Properties.OnCloseUp = edtCttRequestedDatePropertiesCloseUp
              Properties.OnValidate = edtCttRequestedDatePropertiesValidate
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              OnExit = edtCttRequestedDatePropertiesCloseUp
              Width = 100
            end
            object edtCttCompleteBy: TcxDBTextEdit
              Left = 93
              Top = 53
              DataBinding.DataField = 'Complete_By'
              DataBinding.DataSource = dsCounterTop
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 95
            end
            object edtCttCompleteDate: TcxDBDateEdit
              Left = 237
              Top = 53
              DataBinding.DataField = 'Complete_Date'
              DataBinding.DataSource = dsCounterTop
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ShowTime = False
              Properties.OnCloseUp = edtCttCompleteDatePropertiesCloseUp
              Properties.OnValidate = edtCttCompleteDatePropertiesValidate
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              OnExit = edtCttCompleteDatePropertiesCloseUp
              Width = 100
            end
            object edtCttBidSentBy: TcxDBTextEdit
              Left = 93
              Top = 80
              DataBinding.DataField = 'BidSent_By'
              DataBinding.DataSource = dsCounterTop
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 95
            end
            object edtCttBidSentDate: TcxDBDateEdit
              Left = 237
              Top = 80
              DataBinding.DataField = 'BidSent_Date'
              DataBinding.DataSource = dsCounterTop
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ShowTime = False
              Properties.OnCloseUp = edtCttBidSentDatePropertiesCloseUp
              Properties.OnValidate = edtCttBidSentDatePropertiesValidate
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              OnExit = edtCttBidSentDatePropertiesCloseUp
              Width = 100
            end
            object edtCttBidSentAmount: TcxDBCurrencyEdit
              Left = 237
              Top = 107
              DataBinding.DataField = 'BidSent_Amount'
              DataBinding.DataSource = dsCounterTop
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 6
              Width = 100
            end
            object edtCttSalesProbability: TcxDBComboBox
              Left = 93
              Top = 107
              DataBinding.DataField = 'SalesProbability'
              DataBinding.DataSource = dsCounterTop
              Properties.Alignment.Horz = taCenter
              Properties.Items.Strings = (
                '1-High'
                '2-Med'
                '3-Low')
              TabOrder = 7
              Width = 95
            end
            object edtCttPriceScheduleID: TcxDBLookupComboBox
              Left = 93
              Top = 161
              DataBinding.DataField = 'SSPriceScheduleID'
              DataBinding.DataSource = dsCounterTop
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.ClearKey = 46
              Properties.DropDownWidth = 150
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'Name'
                end>
              Properties.ListOptions.ColumnSorting = False
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = dsCttPriceSchedule
              StyleDisabled.TextColor = clWindowText
              TabOrder = 8
              Width = 200
            end
            object btnSSBidEntry: TButton
              Left = 240
              Top = -1
              Width = 150
              Height = 20
              Caption = 'Solid Surface Bid Entry'
              TabOrder = 9
              OnClick = btnSSBidEntryClick
            end
            object cxLabel2: TcxLabel
              Left = 56
              Top = 135
              Caption = 'Rev#'
              TabOrder = 10
              Transparent = True
            end
            object edtCttBidSendRevision: TcxDBCurrencyEdit
              Left = 93
              Top = 134
              DataBinding.DataField = 'BidSent_Revision'
              DataBinding.DataSource = dsCounterTop
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 11
              Width = 56
            end
          end
          object pnlCttSold: TJvCaptionPanel
            Left = 0
            Top = 395
            Width = 396
            Height = 140
            Align = alTop
            Buttons = []
            Caption = 'Stage 3 - Sold'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 2
            object Label116: TLabel
              Left = 12
              Top = 28
              Width = 75
              Height = 13
              Caption = 'Approved Sales'
            end
            object Label117: TLabel
              Left = 208
              Top = 28
              Width = 23
              Height = 13
              Caption = 'Date'
            end
            object Label111: TLabel
              Left = 194
              Top = 55
              Width = 37
              Height = 13
              Caption = 'Amount'
            end
            object lblCttSpecHome: TLabel
              Left = 199
              Top = 82
              Width = 53
              Height = 13
              Caption = 'Spec Home'
            end
            object Label290: TLabel
              Left = 171
              Top = 111
              Width = 60
              Height = 13
              Caption = 'Paid Amount'
            end
            object edtCttSoldBy: TcxDBTextEdit
              Left = 93
              Top = 25
              DataBinding.DataField = 'Sold_By'
              DataBinding.DataSource = dsCounterTop
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 95
            end
            object edtCttSoldDate: TcxDBDateEdit
              Left = 237
              Top = 25
              DataBinding.DataField = 'Sold_Date'
              DataBinding.DataSource = dsCounterTop
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ShowTime = False
              Properties.OnCloseUp = edtCttSoldDatePropertiesCloseUp
              Properties.OnValidate = edtCttSoldDatePropertiesValidate
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              OnExit = edtCttSoldDatePropertiesCloseUp
              Width = 100
            end
            object cxLabel1: TcxLabel
              Left = 76
              Top = 53
              Caption = 'Rev#'
              TabOrder = 2
              Transparent = True
            end
            object edtCttSoldRevision: TcxDBCurrencyEdit
              Left = 111
              Top = 52
              DataBinding.DataField = 'Sold_Revision'
              DataBinding.DataSource = dsCounterTop
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 56
            end
            object edtCttSoldAmount: TcxDBCurrencyEdit
              Left = 237
              Top = 52
              DataBinding.DataField = 'Sold_Amount'
              DataBinding.DataSource = dsCounterTop
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 100
            end
            object btnSSSoldEntry: TButton
              Left = 240
              Top = -1
              Width = 150
              Height = 20
              Caption = 'Solid Surface Sold Entry'
              TabOrder = 5
              OnClick = btnSSSoldEntryClick
            end
            object btnCttMeasure: TButton
              Left = 12
              Top = 77
              Width = 95
              Height = 25
              Caption = 'Measure'
              TabOrder = 6
              OnClick = btnCttMeasureClick
            end
            object btnCttGFC: TButton
              Left = 135
              Top = 77
              Width = 50
              Height = 25
              Caption = 'GFC'
              TabOrder = 7
              Visible = False
              OnClick = btnCttGFCClick
            end
            object lcCttSpecHomeID: TcxDBLookupComboBox
              Left = 258
              Top = 79
              DataBinding.DataField = 'SpecHomeID'
              DataBinding.DataSource = dsCounterTop
              Properties.Alignment.Horz = taCenter
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'Description'
                end>
              Properties.ListOptions.GridLines = glNone
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = dsSpecHome
              TabOrder = 8
              OnEnter = lcCttSpecHomeIDEnter
              Width = 124
            end
            object edtCttPaidAmount: TcxCurrencyEdit
              Left = 237
              Top = 106
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 9
              Width = 99
            end
          end
          object pnlSSOperations: TJvCaptionPanel
            Left = 0
            Top = 620
            Width = 396
            Height = 600
            Align = alBottom
            Buttons = []
            Caption = 'Operations'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -13
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 3
            object btnCttOperations: TButton
              Left = 275
              Top = -1
              Width = 107
              Height = 20
              Caption = 'Update'
              TabOrder = 0
              OnClick = btnCttOperationsClick
            end
            object pnlSSStage5: TJvCaptionPanel
              Left = 1
              Top = 24
              Width = 388
              Height = 90
              Align = alTop
              Buttons = []
              Caption = 'Stage 5 - PO Ordered Complete'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -13
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 1
              object Label83: TLabel
                Left = 4
                Top = 61
                Width = 129
                Height = 13
                Alignment = taRightJustify
                Caption = 'Material Ordered Complete'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label87: TLabel
                Left = 256
                Top = 61
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object Label319: TLabel
                Left = 141
                Top = 31
                Width = 73
                Height = 13
                Caption = 'In House Labor'
              end
              object Label320: TLabel
                Left = 256
                Top = 31
                Width = 12
                Height = 13
                Caption = 'By'
              end
              object edtSSOrderCompleteDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 58
                DataBinding.DataField = 'OrderComplete_Date'
                DataBinding.DataSource = dsCounterTop
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object btnSSViewPO: TButton
                Left = 5
                Top = 26
                Width = 75
                Height = 25
                Caption = 'View PO'#39's'
                TabOrder = 1
                OnClick = btnSSViewPOClick
              end
              object edtSSOrderCompleteBy: TcxDBTextEdit
                Left = 274
                Top = 58
                DataBinding.DataField = 'OrderComplete_By'
                DataBinding.DataSource = dsCounterTop
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
              object cbSSOnHouseLabor: TcxDBCheckBox
                Left = 221
                Top = 31
                DataBinding.DataField = 'InHouseLabor'
                DataBinding.DataSource = dsCounterTop
                Enabled = False
                Properties.NullStyle = nssUnchecked
                Style.TransparentBorder = False
                StyleDisabled.TextColor = clWindowText
                TabOrder = 3
              end
              object cbSSOnHouseBy: TcxDBTextEdit
                Left = 274
                Top = 28
                DataBinding.DataField = 'InHouseBy'
                DataBinding.DataSource = dsCounterTop
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 4
                Width = 100
              end
            end
            object pnlSSStage6: TJvCaptionPanel
              Left = 1
              Top = 114
              Width = 388
              Height = 90
              Align = alTop
              Buttons = []
              Caption = 'Stage 6 - Material Received'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -13
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 2
              object Label88: TLabel
                Left = 15
                Top = 57
                Width = 118
                Height = 13
                Alignment = taRightJustify
                Caption = 'Actual Material Received'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label89: TLabel
                Left = 28
                Top = 30
                Width = 105
                Height = 13
                Alignment = taRightJustify
                Caption = 'Sch Material Received'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label91: TLabel
                Left = 248
                Top = 56
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object edtSSMaterialsReceivedDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 54
                DataBinding.DataField = 'Materials_Received_Date'
                DataBinding.DataSource = dsCounterTop
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object edtSSMaterialsScheduledDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 27
                DataBinding.DataField = 'MaterialReceivedDate'
                DataBinding.DataSource = dsSSJobSchedule
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 95
              end
              object edtSSMaterialsReceivedBy: TcxDBTextEdit
                Left = 266
                Top = 54
                DataBinding.DataField = 'Materials_Received_By'
                DataBinding.DataSource = dsCounterTop
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
            end
            object pnlSSStage7: TJvCaptionPanel
              Left = 1
              Top = 204
              Width = 388
              Height = 90
              Align = alTop
              Buttons = []
              Caption = 'Stage 7 - Material Delivered to Job'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -12
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 3
              object Label92: TLabel
                Left = 11
                Top = 57
                Width = 122
                Height = 13
                Alignment = taRightJustify
                Caption = 'Actual Material Del to Job'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label94: TLabel
                Left = 24
                Top = 30
                Width = 109
                Height = 13
                Alignment = taRightJustify
                Caption = 'Sch Material Del to Job'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label112: TLabel
                Left = 248
                Top = 57
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object edtSSDeliveryInstallComplete: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 53
                DataBinding.DataField = 'DeliveryInstall_Complete'
                DataBinding.DataSource = dsCounterTop
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object edtSSMaterialDeliveryDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 26
                DataBinding.DataField = 'MaterialDeliveryDate'
                DataBinding.DataSource = dsSSJobSchedule
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 95
              end
              object edtSSDeliveryInstallBy: TcxDBTextEdit
                Left = 266
                Top = 53
                DataBinding.DataField = 'DeliveryInstall_By'
                DataBinding.DataSource = dsCounterTop
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
            end
            object pnlSSStage9: TJvCaptionPanel
              Left = 1
              Top = 384
              Width = 388
              Height = 90
              Align = alTop
              Buttons = []
              Caption = 'Stage 9 - Install Complete'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -13
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 4
              object Label122: TLabel
                Left = 23
                Top = 57
                Width = 110
                Height = 13
                Alignment = taRightJustify
                Caption = 'Actual Install Complete'
              end
              object Label124: TLabel
                Left = 36
                Top = 31
                Width = 97
                Height = 13
                Alignment = taRightJustify
                AutoSize = False
                Caption = 'Sch Install Complete'
              end
              object Label125: TLabel
                Left = 248
                Top = 56
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object edtSSInstallInspectedComplete: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 53
                DataBinding.DataField = 'InstallInspected_Complete'
                DataBinding.DataSource = dsCounterTop
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object edtSSSchInstallCompleteDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 26
                DataBinding.DataField = 'InstallCompleteDate'
                DataBinding.DataSource = dsSSJobSchedule
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 95
              end
              object edtSSInstallInspectedBy: TcxDBTextEdit
                Left = 266
                Top = 53
                DataBinding.DataField = 'InstallInspected_By'
                DataBinding.DataSource = dsCounterTop
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
            end
            object pnlSSStage8: TJvCaptionPanel
              Left = 1
              Top = 294
              Width = 388
              Height = 90
              Align = alTop
              Buttons = []
              Caption = 'Stage 8 - Install Start'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -13
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 5
              object Label77: TLabel
                Left = 44
                Top = 56
                Width = 89
                Height = 13
                Alignment = taRightJustify
                Caption = 'Actual Install Start'
              end
              object Label123: TLabel
                Left = 57
                Top = 29
                Width = 76
                Height = 13
                Alignment = taRightJustify
                Caption = 'Sch Install Start'
              end
              object Label129: TLabel
                Left = 248
                Top = 56
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object edtSSActualInstallStartDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 53
                DataBinding.DataField = 'InstallStart_Date'
                DataBinding.DataSource = dsCounterTop
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object edtSSInstallStartDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 26
                DataBinding.DataField = 'InstallStartDate'
                DataBinding.DataSource = dsSSJobSchedule
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 95
              end
              object edtSSInstallStartBy: TcxDBTextEdit
                Left = 266
                Top = 53
                DataBinding.DataField = 'InstallStart_By'
                DataBinding.DataSource = dsCounterTop
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
            end
            object pnlSSStage10: TJvCaptionPanel
              Left = 1
              Top = 474
              Width = 388
              Height = 119
              Align = alTop
              Buttons = []
              Caption = 'Stage 10 - Job Review'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -13
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 6
              object Label361: TLabel
                Left = 22
                Top = 27
                Width = 55
                Height = 13
                Alignment = taRightJustify
                Caption = 'Job Review'
              end
              object Label362: TLabel
                Left = 224
                Top = 27
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object Label363: TLabel
                Left = 27
                Top = 53
                Width = 50
                Height = 13
                Alignment = taRightJustify
                Caption = 'Comments'
              end
              object edtSSJobReviewDate: TcxDBDateEdit
                Tag = 1
                Left = 83
                Top = 23
                DataBinding.DataField = 'JobReviewDate'
                DataBinding.DataSource = dsCounterTop
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object edtSSJobReviewBy: TcxDBTextEdit
                Left = 242
                Top = 23
                DataBinding.DataField = 'JobReviewBy'
                DataBinding.DataSource = dsCounterTop
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 100
              end
              object mSSJobReviewComments: TcxDBMemo
                Left = 83
                Top = 50
                DataBinding.DataField = 'JobReviewComments'
                DataBinding.DataSource = dsCounterTop
                Properties.ReadOnly = True
                Properties.ScrollBars = ssVertical
                TabOrder = 2
                Height = 55
                Width = 259
              end
            end
          end
          object pnlCttFinal: TJvCaptionPanel
            Left = 0
            Top = 535
            Width = 396
            Height = 85
            Align = alTop
            Buttons = []
            Caption = 'Stage 4 - Finalized'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 4
            object Label126: TLabel
              Left = 18
              Top = 29
              Width = 69
              Height = 13
              Caption = 'Finalized Sales'
            end
            object Label127: TLabel
              Left = 208
              Top = 29
              Width = 23
              Height = 13
              Caption = 'Date'
            end
            object Label121: TLabel
              Left = 194
              Top = 56
              Width = 37
              Height = 13
              Caption = 'Amount'
            end
            object edtCttFinalized_By: TcxDBTextEdit
              Left = 93
              Top = 26
              DataBinding.DataField = 'Finalized_By'
              DataBinding.DataSource = dsCounterTop
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 95
            end
            object edtCttFinalizedDate: TcxDBDateEdit
              Left = 237
              Top = 26
              DataBinding.DataField = 'Finalized_Date'
              DataBinding.DataSource = dsCounterTop
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ShowTime = False
              Properties.OnCloseUp = edtCttFinalizedDatePropertiesCloseUp
              Properties.OnValidate = edtCttFinalizedDatePropertiesValidate
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              OnExit = edtCttFinalizedDatePropertiesCloseUp
              Width = 100
            end
            object edtCttFinalizedAmount: TcxDBCurrencyEdit
              Left = 237
              Top = 53
              DataBinding.DataField = 'Finalized_Amount'
              DataBinding.DataSource = dsCounterTop
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 100
            end
            object btnSSFinalEntry: TButton
              Left = 240
              Top = -1
              Width = 150
              Height = 20
              Caption = 'Solid Surface Finalize Entry'
              TabOrder = 3
              OnClick = btnSSFinalEntryClick
            end
          end
        end
        object pnlCounterTopDescription: TJvCaptionPanel
          Left = 1
          Top = 24
          Width = 417
          Height = 145
          Align = alTop
          Buttons = []
          Caption = 'Solid Surface Job Desc.'
          CaptionPosition = dpTop
          CaptionFont.Charset = DEFAULT_CHARSET
          CaptionFont.Color = clWhite
          CaptionFont.Height = -12
          CaptionFont.Name = 'Tahoma'
          CaptionFont.Style = [fsBold]
          OutlookLook = True
          Resizable = False
          TabOrder = 1
          object Label150: TLabel
            Left = 208
            Top = 1
            Width = 85
            Height = 13
            Alignment = taRightJustify
            Caption = 'Services Provided'
          end
          object mCttDescription: TcxDBMemo
            Left = 1
            Top = 24
            Align = alClient
            DataBinding.DataField = 'Description'
            DataBinding.DataSource = dsCounterTop
            Properties.ScrollBars = ssVertical
            TabOrder = 0
            Height = 114
            Width = 409
          end
        end
        object edtCttServicesProvidedID: TcxDBLookupComboBox
          Left = 300
          Top = 25
          DataBinding.DataField = 'ServicesProvidedID'
          DataBinding.DataSource = dsCounterTop
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsServicesProvided
          TabOrder = 2
          Width = 115
        end
      end
      object pnl8DesignServices: TJvCaptionPanel
        Left = 3400
        Top = 0
        Width = 425
        Height = 702
        Align = alLeft
        Buttons = []
        Caption = '                               Design Services Process'
        CaptionColor = 12106214
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 2
        object sbDesignServices: TScrollBox
          Left = 1
          Top = 169
          Width = 417
          Height = 526
          VertScrollBar.Position = 180
          Align = alClient
          TabOrder = 0
          OnMouseWheel = sbCabinetPRDMouseWheel
          object pnlDSFinal: TJvCaptionPanel
            Left = 0
            Top = 247
            Width = 396
            Height = 85
            Align = alTop
            Buttons = []
            Caption = 'Stage 4 - Finalized'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 0
            object Labeld126: TLabel
              Left = 20
              Top = 28
              Width = 69
              Height = 13
              Caption = 'Finalized Sales'
            end
            object Labeld127: TLabel
              Left = 209
              Top = 28
              Width = 23
              Height = 13
              Caption = 'Date'
            end
            object Labeld121: TLabel
              Left = 195
              Top = 55
              Width = 37
              Height = 13
              Caption = 'Amount'
            end
            object edDSFinalizedBy: TcxDBTextEdit
              Left = 94
              Top = 25
              DataBinding.DataField = 'Finalized_By'
              DataBinding.DataSource = dsDesign
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 95
            end
            object edtDSFinalizedDate: TcxDBDateEdit
              Left = 238
              Top = 25
              DataBinding.DataField = 'Finalized_Date'
              DataBinding.DataSource = dsDesign
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.ShowTime = False
              Properties.OnCloseUp = edtDSFinalizedDatePropertiesCloseUp
              Properties.OnValidate = edtDSFinalizedDatePropertiesValidate
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              OnExit = edtDSFinalizedDatePropertiesCloseUp
              Width = 100
            end
            object edtDSFinalizedAmount: TcxDBCurrencyEdit
              Left = 238
              Top = 52
              DataBinding.DataField = 'Finalized_Amount'
              DataBinding.DataSource = dsDesign
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 100
            end
          end
          object pnlDSSold: TJvCaptionPanel
            Left = 0
            Top = 162
            Width = 396
            Height = 85
            Align = alTop
            Buttons = []
            Caption = 'Stage 3 - Sold'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 1
            object Labeld116: TLabel
              Left = 15
              Top = 29
              Width = 75
              Height = 13
              Caption = 'Approved Sales'
            end
            object Labeld117: TLabel
              Left = 209
              Top = 29
              Width = 23
              Height = 13
              Caption = 'Date'
            end
            object Labeld111: TLabel
              Left = 195
              Top = 56
              Width = 37
              Height = 13
              Caption = 'Amount'
            end
            object edtDSSoldBy: TcxDBTextEdit
              Left = 94
              Top = 26
              DataBinding.DataField = 'Sold_By'
              DataBinding.DataSource = dsDesign
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 95
            end
            object edtDSSoldDate: TcxDBDateEdit
              Left = 238
              Top = 26
              DataBinding.DataField = 'Sold_Date'
              DataBinding.DataSource = dsDesign
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.ShowTime = False
              Properties.OnCloseUp = edtDSSoldDatePropertiesCloseUp
              Properties.OnValidate = edtDSSoldDatePropertiesValidate
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              OnExit = edtDSSoldDatePropertiesCloseUp
              Width = 100
            end
            object edtDSSoldAmount: TcxDBCurrencyEdit
              Left = 238
              Top = 53
              DataBinding.DataField = 'Sold_Amount'
              DataBinding.DataSource = dsDesign
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 100
            end
            object cxLabeld3: TcxLabel
              Left = 81
              Top = 54
              Caption = 'Rev#'
              TabOrder = 4
              Transparent = True
            end
            object edtDSSoldRevision: TcxDBCurrencyEdit
              Left = 114
              Top = 53
              DataBinding.DataField = 'Sold_Revision'
              DataBinding.DataSource = dsDesign
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 56
            end
          end
          object pnlDSQualifying: TJvCaptionPanel
            Left = 0
            Top = -180
            Width = 396
            Height = 200
            Align = alTop
            Buttons = []
            Caption = 'Stage 1 - Qualifying'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 2
            object Labeld99: TLabel
              Left = 33
              Top = 32
              Width = 57
              Height = 26
              Alignment = taRightJustify
              Caption = 'Design Services Bid'
              WordWrap = True
            end
            object Labeld98: TLabel
              Left = 54
              Top = 65
              Width = 36
              Height = 13
              Caption = 'Reason'
            end
            object Labeld97: TLabel
              Left = 45
              Top = 92
              Width = 45
              Height = 13
              Caption = 'Comment'
            end
            object Label155: TLabel
              Left = 289
              Top = 21
              Width = 12
              Height = 13
              Caption = 'By'
            end
            object Label156: TLabel
              Left = 276
              Top = 39
              Width = 25
              Height = 13
              Caption = 'Login'
            end
            object edtDSRequestBid: TcxDBImageComboBox
              Tag = 1
              Left = 96
              Top = 35
              DataBinding.DataField = 'RequestDesignBid'
              DataBinding.DataSource = dsProductLineBids
              Properties.Alignment.Horz = taCenter
              Properties.Items = <
                item
                  ImageIndex = 0
                end
                item
                  Description = 'Yes'
                  Value = True
                end
                item
                  Description = 'No'
                  Value = False
                end>
              Properties.OnCloseUp = edtDSRequestBidPropertiesCloseUp
              TabOrder = 0
              OnExit = edtDSRequestBidPropertiesCloseUp
              Width = 60
            end
            object edtNoDSBidReasonID: TcxDBLookupComboBox
              Tag = 1
              Left = 96
              Top = 62
              DataBinding.DataField = 'NoDesignBidReasonID'
              DataBinding.DataSource = dsProductLineBids
              Properties.Alignment.Horz = taCenter
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'NoDesignBidReason'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = dsReasonForNoDesignBid
              TabOrder = 1
              Width = 185
            end
            object edtDesignBidComment: TcxDBMemo
              Tag = 1
              Left = 96
              Top = 89
              DataBinding.DataField = 'DesignBidComment'
              DataBinding.DataSource = dsProductLineBids
              Properties.ScrollBars = ssVertical
              TabOrder = 2
              Height = 100
              Width = 292
            end
            object edtDSLoggedInBy: TcxDBTextEdit
              Left = 303
              Top = 18
              DataBinding.DataField = 'LoggedIn_By'
              DataBinding.DataSource = dsDesign
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 85
            end
            object edtDSLoggedInDate: TcxDBDateEdit
              Left = 303
              Top = 36
              DataBinding.DataField = 'LoggedIn_Date'
              DataBinding.DataSource = dsDesign
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 85
            end
          end
          object pnlDSAccountsReceivable: TJvCaptionPanel
            Left = 0
            Top = 332
            Width = 396
            Height = 197
            Align = alBottom
            Buttons = []
            Caption = 'Stage 6 - Accounts Receivable'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 3
            object Label84: TLabel
              Left = 84
              Top = 30
              Width = 80
              Height = 13
              Alignment = taRightJustify
              Caption = 'Deposit Invoiced'
            end
            object Label93: TLabel
              Left = 81
              Top = 57
              Width = 83
              Height = 13
              Alignment = taRightJustify
              Caption = 'Deposit Received'
            end
            object Label114: TLabel
              Left = 111
              Top = 84
              Width = 53
              Height = 13
              Alignment = taRightJustify
              Caption = 'PreBill Sent'
            end
            object Label118: TLabel
              Left = 104
              Top = 111
              Width = 60
              Height = 13
              Alignment = taRightJustify
              Caption = 'Final Invoice'
            end
            object Label119: TLabel
              Left = 72
              Top = 138
              Width = 92
              Height = 13
              Alignment = taRightJustify
              Caption = 'Closed By Payment'
            end
            object Label120: TLabel
              Left = 82
              Top = 165
              Width = 47
              Height = 13
              Alignment = taRightJustify
              Caption = 'Closed By'
            end
            object edtDSDepositReceived: TcxDBDateEdit
              Tag = 1
              Left = 170
              Top = 54
              DataBinding.DataField = 'Deposit_Received'
              DataBinding.DataSource = dsDesign
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              TabOrder = 0
              Width = 121
            end
            object edtDSDepositInvoiced: TcxDBDateEdit
              Tag = 1
              Left = 170
              Top = 27
              DataBinding.DataField = 'Deposit_Invoiced'
              DataBinding.DataSource = dsDesign
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              TabOrder = 1
              Width = 121
            end
            object edtDSPreBillSent: TcxDBDateEdit
              Tag = 1
              Left = 170
              Top = 81
              DataBinding.DataField = 'PreBill_Sent'
              DataBinding.DataSource = dsDesign
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              TabOrder = 2
              Width = 121
            end
            object edtDSFinalInvoice: TcxDBDateEdit
              Tag = 1
              Left = 170
              Top = 108
              DataBinding.DataField = 'Final_Invoice'
              DataBinding.DataSource = dsDesign
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              TabOrder = 3
              Width = 121
            end
            object edtDSClosedByPayment: TcxDBDateEdit
              Tag = 1
              Left = 170
              Top = 135
              DataBinding.DataField = 'Closed_By_Payment'
              DataBinding.DataSource = dsDesign
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              TabOrder = 4
              Width = 121
            end
            object edtDSClosedByPaymentDate: TcxDBDateEdit
              Tag = 1
              Left = 215
              Top = 162
              DataBinding.DataField = 'ClosedByPaymentDate'
              DataBinding.DataSource = dsDesign
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              TabOrder = 6
              Width = 75
            end
            object edtDSClosedByPaymentUser: TcxDBTextEdit
              Left = 135
              Top = 162
              DataBinding.DataField = 'ClosedByPaymentUser'
              DataBinding.DataSource = dsDesign
              Properties.Alignment.Horz = taCenter
              TabOrder = 5
              Width = 75
            end
          end
          object pnlDesignTopBidProposal: TJvCaptionPanel
            Left = 0
            Top = 20
            Width = 396
            Height = 142
            Align = alTop
            Buttons = []
            Caption = 'Stage 2 - Bid/Proposal'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -13
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 4
            object Labeld105: TLabel
              Left = 48
              Top = 29
              Width = 40
              Height = 13
              Caption = 'Request'
            end
            object Labeld106: TLabel
              Left = 43
              Top = 56
              Width = 45
              Height = 13
              Caption = 'Complete'
            end
            object Labeld107: TLabel
              Left = 64
              Top = 83
              Width = 24
              Height = 13
              Caption = 'Send'
            end
            object Labeld100: TLabel
              Left = 208
              Top = 29
              Width = 23
              Height = 13
              Caption = 'Date'
            end
            object Labeld101: TLabel
              Left = 208
              Top = 56
              Width = 23
              Height = 13
              Caption = 'Date'
            end
            object Labeld102: TLabel
              Left = 208
              Top = 83
              Width = 23
              Height = 13
              Caption = 'Date'
            end
            object Labeld103: TLabel
              Left = 194
              Top = 110
              Width = 37
              Height = 13
              Caption = 'Amount'
            end
            object edtDSRequestedBy: TcxDBTextEdit
              Left = 93
              Top = 26
              DataBinding.DataField = 'Requested_By'
              DataBinding.DataSource = dsDesign
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 95
            end
            object edtDSCompleteBy: TcxDBTextEdit
              Left = 93
              Top = 53
              DataBinding.DataField = 'Complete_By'
              DataBinding.DataSource = dsDesign
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 95
            end
            object edtDSBidSendBy: TcxDBTextEdit
              Left = 93
              Top = 80
              DataBinding.DataField = 'BidSent_By'
              DataBinding.DataSource = dsDesign
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 95
            end
            object edtDSRequestedDate: TcxDBDateEdit
              Left = 236
              Top = 26
              DataBinding.DataField = 'Requested_Date'
              DataBinding.DataSource = dsDesign
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.ShowTime = False
              Properties.OnCloseUp = edtDSRequestedDatePropertiesCloseUp
              Properties.OnValidate = edtDSRequestedDatePropertiesValidate
              TabOrder = 3
              OnExit = edtDSRequestedDatePropertiesCloseUp
              Width = 100
            end
            object edtDSCompleteDate: TcxDBDateEdit
              Left = 236
              Top = 53
              DataBinding.DataField = 'Complete_Date'
              DataBinding.DataSource = dsDesign
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.ShowTime = False
              Properties.OnCloseUp = edtDSCompleteDatePropertiesCloseUp
              Properties.OnValidate = edtDSCompleteDatePropertiesValidate
              TabOrder = 4
              OnExit = edtDSCompleteDatePropertiesCloseUp
              Width = 100
            end
            object edtDSBidSentDate: TcxDBDateEdit
              Left = 236
              Top = 80
              DataBinding.DataField = 'BidSent_Date'
              DataBinding.DataSource = dsDesign
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.ShowTime = False
              Properties.OnCloseUp = edtDSBidSentDatePropertiesCloseUp
              Properties.OnValidate = edtDSBidSentDatePropertiesValidate
              TabOrder = 5
              OnExit = edtDSBidSentDatePropertiesCloseUp
              Width = 100
            end
            object edtDSBidSentAmount: TcxDBCurrencyEdit
              Left = 236
              Top = 107
              DataBinding.DataField = 'BidSent_Amount'
              DataBinding.DataSource = dsDesign
              Properties.Alignment.Horz = taCenter
              TabOrder = 6
              Width = 100
            end
            object cxLabeld4: TcxLabel
              Left = 57
              Top = 108
              Caption = 'Rev#'
              TabOrder = 7
              Transparent = True
            end
            object edtDSBidRevision: TcxDBCurrencyEdit
              Left = 93
              Top = 107
              DataBinding.DataField = 'Bid_Revision'
              DataBinding.DataSource = dsDesign
              Enabled = False
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 8
              Width = 56
            end
          end
        end
        object pnlDSDescription: TJvCaptionPanel
          Left = 1
          Top = 24
          Width = 417
          Height = 145
          Align = alTop
          Buttons = []
          Caption = 'Design Services Job Description'
          CaptionPosition = dpTop
          CaptionFont.Charset = DEFAULT_CHARSET
          CaptionFont.Color = clWhite
          CaptionFont.Height = -12
          CaptionFont.Name = 'Tahoma'
          CaptionFont.Style = [fsBold]
          OutlookLook = True
          Resizable = False
          TabOrder = 1
          object edtDSDescription: TcxDBMemo
            Left = 1
            Top = 24
            Align = alClient
            DataBinding.DataField = 'Description'
            DataBinding.DataSource = dsDesign
            Properties.ScrollBars = ssVertical
            TabOrder = 0
            Height = 114
            Width = 409
          end
        end
      end
      object pnl2Appliance: TJvCaptionPanel
        Left = 850
        Top = 0
        Width = 425
        Height = 702
        Align = alLeft
        Buttons = []
        Caption = '                                  Appliance Process'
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
        object sbAppliance: TScrollBox
          Left = 1
          Top = 169
          Width = 417
          Height = 526
          VertScrollBar.Smooth = True
          VertScrollBar.Tracking = True
          Align = alClient
          TabOrder = 0
          OnMouseWheel = sbCabinetPRDMouseWheel
          object pnlAppOperations: TJvCaptionPanel
            Left = 0
            Top = 622
            Width = 396
            Height = 600
            Align = alBottom
            Buttons = []
            Caption = 'Operations'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -13
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 4
            object pnlAppStage5: TJvCaptionPanel
              Left = 1
              Top = 24
              Width = 388
              Height = 90
              Align = alTop
              Buttons = []
              Caption = 'Stage 5 - PO Ordered Complete'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -13
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 0
              object Label36: TLabel
                Left = 4
                Top = 61
                Width = 129
                Height = 13
                Alignment = taRightJustify
                Caption = 'Material Ordered Complete'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label37: TLabel
                Left = 250
                Top = 61
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object Label317: TLabel
                Left = 142
                Top = 31
                Width = 73
                Height = 13
                Caption = 'In House Labor'
              end
              object Label318: TLabel
                Left = 251
                Top = 31
                Width = 12
                Height = 13
                Caption = 'By'
              end
              object edtAppOrderCompleteDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 58
                DataBinding.DataField = 'OrderComplete_Date'
                DataBinding.DataSource = dsAppliance
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object btnAppViewPO: TButton
                Left = 5
                Top = 26
                Width = 75
                Height = 25
                Caption = 'View PO'#39's'
                TabOrder = 1
                OnClick = btnAppViewPOClick
              end
              object edtAppOrderCompleteBy: TcxDBTextEdit
                Left = 268
                Top = 58
                DataBinding.DataField = 'OrderComplete_By'
                DataBinding.DataSource = dsAppliance
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
              object cbAppOnHouseLabor: TcxDBCheckBox
                Left = 221
                Top = 30
                DataBinding.DataField = 'InHouseLabor'
                DataBinding.DataSource = dsAppliance
                Enabled = False
                Properties.NullStyle = nssUnchecked
                Style.TransparentBorder = False
                StyleDisabled.TextColor = clWindowText
                TabOrder = 3
              end
              object edtAppInHouseBy: TcxDBTextEdit
                Left = 269
                Top = 28
                DataBinding.DataField = 'InHouseBy'
                DataBinding.DataSource = dsAppliance
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 4
                Width = 100
              end
            end
            object pnlAppStage6: TJvCaptionPanel
              Left = 1
              Top = 114
              Width = 388
              Height = 90
              Align = alTop
              Buttons = []
              Caption = 'Stage 6 - Material Received'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -13
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 1
              object Label38: TLabel
                Left = 15
                Top = 57
                Width = 118
                Height = 13
                Alignment = taRightJustify
                Caption = 'Actual Material Received'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label39: TLabel
                Left = 28
                Top = 30
                Width = 105
                Height = 13
                Alignment = taRightJustify
                Caption = 'Sch Material Received'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label41: TLabel
                Left = 248
                Top = 56
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object edtAppMaterialsReceivedDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 54
                DataBinding.DataField = 'Materials_Received_Date'
                DataBinding.DataSource = dsAppliance
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object edtAppMaterialsScheduledDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 27
                DataBinding.DataField = 'MaterialReceivedDate'
                DataBinding.DataSource = dsAppJobSchedule
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 95
              end
              object edtAppMaterialsReceivedBy: TcxDBTextEdit
                Left = 266
                Top = 54
                DataBinding.DataField = 'Materials_Received_By'
                DataBinding.DataSource = dsAppliance
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
            end
            object pnlAppStage7: TJvCaptionPanel
              Left = 1
              Top = 204
              Width = 388
              Height = 90
              Align = alTop
              Buttons = []
              Caption = 'Stage 7 - Material Delivered to Job'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -12
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 2
              object Label57: TLabel
                Left = 11
                Top = 57
                Width = 122
                Height = 13
                Alignment = taRightJustify
                Caption = 'Actual Material Del to Job'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label58: TLabel
                Left = 24
                Top = 30
                Width = 109
                Height = 13
                Alignment = taRightJustify
                Caption = 'Sch Material Del to Job'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label59: TLabel
                Left = 248
                Top = 57
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object edtAppDeliveryInstallComplete: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 53
                DataBinding.DataField = 'DeliveryInstall_Complete'
                DataBinding.DataSource = dsAppliance
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object edtAppMaterialDeliveryDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 26
                DataBinding.DataField = 'MaterialDeliveryDate'
                DataBinding.DataSource = dsAppJobSchedule
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 95
              end
              object edtAppDeliveryInstallBy: TcxDBTextEdit
                Left = 266
                Top = 53
                DataBinding.DataField = 'DeliveryInstall_By'
                DataBinding.DataSource = dsAppliance
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
            end
            object pnlAppStage9: TJvCaptionPanel
              Left = 1
              Top = 384
              Width = 388
              Height = 90
              Align = alTop
              Buttons = []
              Caption = 'Stage 9 - Install Complete'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -13
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 3
              object Label60: TLabel
                Left = 23
                Top = 57
                Width = 110
                Height = 13
                Alignment = taRightJustify
                Caption = 'Actual Install Complete'
              end
              object Label65: TLabel
                Left = 36
                Top = 29
                Width = 97
                Height = 13
                Alignment = taRightJustify
                AutoSize = False
                Caption = 'Sch Install Complete'
              end
              object Label66: TLabel
                Left = 248
                Top = 57
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object edtAppInstallInspectedComplete: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 53
                DataBinding.DataField = 'InstallInspected_Complete'
                DataBinding.DataSource = dsAppliance
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object edtAppSchInstallCompleteDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 26
                DataBinding.DataField = 'InstallCompleteDate'
                DataBinding.DataSource = dsAppJobSchedule
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 95
              end
              object edtAppInstallInspectedBy: TcxDBTextEdit
                Left = 266
                Top = 53
                DataBinding.DataField = 'InstallInspected_By'
                DataBinding.DataSource = dsAppliance
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
            end
            object btnAppOperations: TButton
              Left = 314
              Top = -1
              Width = 75
              Height = 20
              Caption = 'Update'
              TabOrder = 4
              OnClick = btnAppOperationsClick
            end
            object pnlAppStage8: TJvCaptionPanel
              Left = 1
              Top = 294
              Width = 388
              Height = 90
              Align = alTop
              Buttons = []
              Caption = 'Stage 8 - Install Start'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -13
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 5
              object Label61: TLabel
                Left = 57
                Top = 28
                Width = 76
                Height = 13
                Alignment = taRightJustify
                Caption = 'Sch Install Start'
              end
              object Label67: TLabel
                Left = 44
                Top = 56
                Width = 89
                Height = 13
                Alignment = taRightJustify
                Caption = 'Actual Install Start'
              end
              object Label128: TLabel
                Left = 248
                Top = 56
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object edtAppInstallStartDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 26
                DataBinding.DataField = 'InstallStartDate'
                DataBinding.DataSource = dsAppJobSchedule
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object edtAppActuallInstallStartDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 53
                DataBinding.DataField = 'InstallStart_Date'
                DataBinding.DataSource = dsAppliance
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 95
              end
              object edtAppActualInstallStartBy: TcxDBTextEdit
                Left = 266
                Top = 53
                DataBinding.DataField = 'InstallStart_By'
                DataBinding.DataSource = dsAppliance
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
            end
            object pnlAppStage10: TJvCaptionPanel
              Left = 1
              Top = 474
              Width = 388
              Height = 119
              Align = alTop
              Buttons = []
              Caption = 'Stage 10 - Job Review'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -13
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 6
              object Label357: TLabel
                Left = 22
                Top = 27
                Width = 55
                Height = 13
                Alignment = taRightJustify
                Caption = 'Job Review'
              end
              object Label359: TLabel
                Left = 224
                Top = 27
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object Label360: TLabel
                Left = 27
                Top = 53
                Width = 50
                Height = 13
                Alignment = taRightJustify
                Caption = 'Comments'
              end
              object edtAppJobReviewDate: TcxDBDateEdit
                Tag = 1
                Left = 83
                Top = 23
                DataBinding.DataField = 'JobReviewDate'
                DataBinding.DataSource = dsAppliance
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object edtAppJobReviewBy: TcxDBTextEdit
                Left = 242
                Top = 23
                DataBinding.DataField = 'JobReviewBy'
                DataBinding.DataSource = dsAppliance
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 100
              end
              object mAppJobReviewComments: TcxDBMemo
                Left = 83
                Top = 50
                DataBinding.DataField = 'JobReviewComments'
                DataBinding.DataSource = dsAppliance
                Properties.ReadOnly = True
                Properties.ScrollBars = ssVertical
                TabOrder = 2
                Height = 55
                Width = 259
              end
            end
          end
          object pnlAppQualifying: TJvCaptionPanel
            Left = 0
            Top = 0
            Width = 396
            Height = 200
            Align = alTop
            Buttons = []
            Caption = 'Stage 1 - Qualifying'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 0
            object pnlApplianceLeads: TPanel
              Left = 1
              Top = 24
              Width = 388
              Height = 171
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 0
              object Label2: TLabel
                Left = 33
                Top = 15
                Width = 63
                Height = 13
                Caption = 'Appliance Bid'
              end
              object Label79: TLabel
                Left = 62
                Top = 42
                Width = 36
                Height = 13
                Caption = 'Reason'
              end
              object Label80: TLabel
                Left = 53
                Top = 67
                Width = 45
                Height = 13
                Caption = 'Comment'
              end
              object Label159: TLabel
                Left = 285
                Top = 2
                Width = 12
                Height = 13
                Caption = 'By'
              end
              object Label160: TLabel
                Left = 272
                Top = 20
                Width = 25
                Height = 13
                Caption = 'Login'
              end
              object edtAppRequestBid: TcxDBImageComboBox
                Left = 104
                Top = 12
                DataBinding.DataField = 'RequestApplianceBid'
                DataBinding.DataSource = dsProductLineBids
                Properties.Alignment.Horz = taCenter
                Properties.Items = <
                  item
                    ImageIndex = 0
                  end
                  item
                    Description = 'Yes'
                    Value = True
                  end
                  item
                    Description = 'No'
                    Value = False
                  end>
                Properties.OnCloseUp = cbApplianceRequestBidPropertiesCloseUp
                TabOrder = 0
                OnExit = cbApplianceRequestBidPropertiesCloseUp
                Width = 60
              end
              object edtNoAppBidReasonID: TcxDBLookupComboBox
                Tag = 1
                Left = 104
                Top = 39
                DataBinding.DataField = 'NoApplianceBidReasonID'
                DataBinding.DataSource = dsProductLineBids
                Properties.Alignment.Horz = taCenter
                Properties.KeyFieldNames = 'ID'
                Properties.ListColumns = <
                  item
                    FieldName = 'NoApplianceBidReason'
                  end>
                Properties.ListOptions.ShowHeader = False
                Properties.ListSource = dsReasonForNoApplianceBid
                TabOrder = 1
                Width = 185
              end
              object edtApplianceBidComment: TcxDBMemo
                Tag = 1
                Left = 104
                Top = 64
                DataBinding.DataField = 'ApplianceBidComment'
                DataBinding.DataSource = dsProductLineBids
                Properties.ScrollBars = ssVertical
                TabOrder = 2
                Height = 102
                Width = 281
              end
              object edtAppLoggedInBy: TcxDBTextEdit
                Left = 300
                Top = -1
                DataBinding.DataField = 'LoggedIn_By'
                DataBinding.DataSource = dsAppliance
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 3
                Width = 85
              end
              object edtAppLoggedInDate: TcxDBDateEdit
                Left = 300
                Top = 17
                DataBinding.DataField = 'LoggedIn_Date'
                DataBinding.DataSource = dsAppliance
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 4
                Width = 85
              end
            end
          end
          object pnlAppBid: TJvCaptionPanel
            Left = 0
            Top = 200
            Width = 396
            Height = 195
            Align = alTop
            Buttons = []
            Caption = 'Stage 2 - Bid/Proposal'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 1
            object Label33: TLabel
              Left = 50
              Top = 29
              Width = 40
              Height = 13
              Caption = 'Request'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label26: TLabel
              Left = 211
              Top = 29
              Width = 23
              Height = 13
              Caption = 'Date'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label29: TLabel
              Left = 211
              Top = 56
              Width = 23
              Height = 13
              Caption = 'Date'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label34: TLabel
              Left = 45
              Top = 56
              Width = 45
              Height = 13
              Caption = 'Complete'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label35: TLabel
              Left = 49
              Top = 83
              Width = 41
              Height = 13
              Caption = 'Bid Send'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label30: TLabel
              Left = 211
              Top = 83
              Width = 23
              Height = 13
              Caption = 'Date'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label31: TLabel
              Left = 197
              Top = 110
              Width = 37
              Height = 13
              Caption = 'Amount'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label32: TLabel
              Left = 21
              Top = 164
              Width = 69
              Height = 13
              Caption = 'Price Schedule'
            end
            object Label141: TLabel
              Left = 12
              Top = 110
              Width = 78
              Height = 13
              Alignment = taRightJustify
              Caption = 'Sales Probability'
              WordWrap = True
            end
            object edtAppRequestedBy: TcxDBTextEdit
              Left = 96
              Top = 26
              DataBinding.DataField = 'Requested_By'
              DataBinding.DataSource = dsAppliance
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 95
            end
            object edtAppRequestedDate: TcxDBDateEdit
              Left = 240
              Top = 26
              DataBinding.DataField = 'Requested_Date'
              DataBinding.DataSource = dsAppliance
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ShowTime = False
              Properties.OnCloseUp = edtAppRequestedDatePropertiesCloseUp
              Properties.OnValidate = edtAppRequestedDatePropertiesValidate
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              StyleFocused.TextColor = clWindowText
              TabOrder = 1
              OnExit = edtAppRequestedDatePropertiesCloseUp
              Width = 100
            end
            object edtAppCompleteDate: TcxDBDateEdit
              Left = 240
              Top = 53
              DataBinding.DataField = 'Complete_Date'
              DataBinding.DataSource = dsAppliance
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ShowTime = False
              Properties.OnCloseUp = edtAppCompleteDatePropertiesCloseUp
              Properties.OnValidate = edtAppCompleteDatePropertiesValidate
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              StyleFocused.TextColor = clWindowText
              TabOrder = 2
              OnExit = edtAppCompleteDatePropertiesCloseUp
              Width = 100
            end
            object edtAppCompleteBy: TcxDBTextEdit
              Left = 96
              Top = 53
              DataBinding.DataField = 'Complete_By'
              DataBinding.DataSource = dsAppliance
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 95
            end
            object edtAppBidSentBy: TcxDBTextEdit
              Left = 96
              Top = 80
              DataBinding.DataField = 'BidSent_By'
              DataBinding.DataSource = dsAppliance
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 95
            end
            object edtAppBidSentDate: TcxDBDateEdit
              Left = 240
              Top = 80
              DataBinding.DataField = 'BidSent_Date'
              DataBinding.DataSource = dsAppliance
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ShowTime = False
              Properties.OnCloseUp = edtAppBidSentDatePropertiesCloseUp
              Properties.OnValidate = edtAppBidSentDatePropertiesValidate
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              StyleFocused.TextColor = clWindowText
              TabOrder = 5
              OnExit = edtAppBidSentDateExit
              Width = 100
            end
            object edtAppBidSentAmount: TcxDBCurrencyEdit
              Left = 240
              Top = 107
              DataBinding.DataField = 'BidSent_Amount'
              DataBinding.DataSource = dsAppliance
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              StyleFocused.TextColor = clWindowText
              TabOrder = 6
              Width = 100
            end
            object edtAppPriceScheduleID: TcxDBLookupComboBox
              Left = 96
              Top = 161
              DataBinding.DataField = 'PriceScheduleID'
              DataBinding.DataSource = dsAppliance
              Properties.Alignment.Horz = taCenter
              Properties.ClearKey = 46
              Properties.DropDownWidth = 150
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'Name'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = dsAppPriceSchedule
              StyleDisabled.TextColor = clWindowText
              StyleFocused.TextColor = clWindowText
              TabOrder = 9
              Width = 200
            end
            object edtAppSalesProbability: TcxDBComboBox
              Left = 96
              Top = 107
              DataBinding.DataField = 'SalesProbability'
              DataBinding.DataSource = dsAppliance
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.Items.Strings = (
                '1-High'
                '2-Med'
                '3-Low')
              StyleDisabled.TextColor = clWindowText
              StyleFocused.TextColor = clWindowText
              TabOrder = 7
              Width = 95
            end
            object btnAppBidEntry: TButton
              Left = 240
              Top = -1
              Width = 150
              Height = 20
              Caption = 'Appliance Bid Entry'
              TabOrder = 10
              OnClick = btnAppBidEntryClick
            end
            object Label23: TcxLabel
              Left = 59
              Top = 136
              Caption = 'Rev#'
              TabOrder = 11
              Transparent = True
            end
            object edtAppBidRevision: TcxDBCurrencyEdit
              Left = 96
              Top = 134
              DataBinding.DataField = 'Bid_Revision'
              DataBinding.DataSource = dsAppliance
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 8
              Width = 56
            end
          end
          object pnlAppFinal: TJvCaptionPanel
            Left = 0
            Top = 535
            Width = 396
            Height = 87
            Align = alTop
            Buttons = []
            Caption = 'Stage 4 - Finalized'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 2
            object edtAppFinalizedBy: TcxDBTextEdit
              Left = 89
              Top = 26
              DataBinding.DataField = 'Finalized_By'
              DataBinding.DataSource = dsAppliance
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 95
            end
            object edtAppFinalizedDate: TcxDBDateEdit
              Left = 233
              Top = 26
              DataBinding.DataField = 'Finalized_Date'
              DataBinding.DataSource = dsAppliance
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ShowTime = False
              Properties.OnCloseUp = edtAppFinalizedDatePropertiesCloseUp
              Properties.OnValidate = edtAppFinalizedDatePropertiesValidate
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              OnExit = edtAppFinalizedDatePropertiesCloseUp
              Width = 100
            end
            object edtAppFinalizedAmount: TcxDBCurrencyEdit
              Left = 233
              Top = 53
              DataBinding.DataField = 'Finalized_Amount'
              DataBinding.DataSource = dsAppliance
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 100
            end
            object Label95: TcxLabel
              Left = 14
              Top = 28
              Caption = 'Finalized Sales'
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 3
              Transparent = True
            end
            object Label96: TcxLabel
              Left = 204
              Top = 28
              Caption = 'Date'
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 4
              Transparent = True
            end
            object Label90: TcxLabel
              Left = 190
              Top = 54
              Caption = 'Amount'
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 5
              Transparent = True
            end
            object btnAppFinalEntry: TButton
              Left = 240
              Top = -1
              Width = 150
              Height = 20
              Caption = 'Appliance Finalize Entry'
              TabOrder = 6
              OnClick = btnAppFinalEntryClick
            end
          end
          object pnlAppSold: TJvCaptionPanel
            Left = 0
            Top = 395
            Width = 396
            Height = 140
            Align = alTop
            Buttons = []
            Caption = 'Stage 3 - Sold'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 3
            object lblAppSpecHome: TLabel
              Left = 200
              Top = 83
              Width = 53
              Height = 13
              Caption = 'Spec Home'
            end
            object Label325: TLabel
              Left = 174
              Top = 113
              Width = 60
              Height = 13
              Caption = 'Paid Amount'
            end
            object Label85: TcxLabel
              Left = 12
              Top = 27
              Caption = 'Approved Sales'
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Transparent = True
            end
            object edtAppSoldBy: TcxDBTextEdit
              Left = 97
              Top = 26
              DataBinding.DataField = 'Sold_By'
              DataBinding.DataSource = dsAppliance
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 95
            end
            object Label1: TcxLabel
              Left = 84
              Top = 54
              Caption = 'Rev#'
              TabOrder = 2
              Transparent = True
            end
            object edtAppSoldRevision: TcxDBCurrencyEdit
              Left = 117
              Top = 53
              DataBinding.DataField = 'Sold_Revision'
              DataBinding.DataSource = dsAppliance
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 56
            end
            object Label86: TcxLabel
              Left = 212
              Top = 27
              Caption = 'Date'
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 4
              Transparent = True
            end
            object edtAppSoldDate: TcxDBDateEdit
              Left = 240
              Top = 26
              DataBinding.DataField = 'Sold_Date'
              DataBinding.DataSource = dsAppliance
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ShowTime = False
              Properties.OnCloseUp = edtAppSoldDatePropertiesCloseUp
              Properties.OnValidate = edtAppSoldDatePropertiesValidate
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              OnExit = edtAppSoldDatePropertiesCloseUp
              Width = 100
            end
            object Label70: TcxLabel
              Left = 198
              Top = 54
              Caption = 'Amount'
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 6
              Transparent = True
            end
            object edtAppSoldAmount: TcxDBCurrencyEdit
              Left = 240
              Top = 53
              DataBinding.DataField = 'Sold_Amount'
              DataBinding.DataSource = dsAppliance
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 7
              Width = 100
            end
            object btnAppSoldEntry: TButton
              Left = 240
              Top = -1
              Width = 150
              Height = 20
              Caption = 'Appliance Sold Entry'
              TabOrder = 8
              OnClick = btnAppSoldEntryClick
            end
            object btnAppMeasure: TButton
              Left = 12
              Top = 77
              Width = 95
              Height = 25
              Caption = 'Measure'
              TabOrder = 9
              OnClick = btnAppMeasureClick
            end
            object btnAppGFC: TButton
              Left = 135
              Top = 77
              Width = 42
              Height = 25
              Caption = 'GFC'
              TabOrder = 10
              Visible = False
              OnClick = btnAppGFCClick
            end
            object lcAppSpecHomeID: TcxDBLookupComboBox
              Left = 259
              Top = 80
              DataBinding.DataField = 'SpecHomeID'
              DataBinding.DataSource = dsAppliance
              Properties.Alignment.Horz = taCenter
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'Description'
                end>
              Properties.ListOptions.GridLines = glNone
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = dsSpecHome
              TabOrder = 11
              OnEnter = lcAppSpecHomeIDEnter
              Width = 124
            end
            object edtAppPaidAmount: TcxCurrencyEdit
              Left = 240
              Top = 107
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 12
              Width = 99
            end
          end
        end
        object pnlApplianceJobDescription: TJvCaptionPanel
          Left = 1
          Top = 24
          Width = 417
          Height = 145
          Align = alTop
          Buttons = []
          Caption = 'Appliance Job Description'
          CaptionPosition = dpTop
          CaptionFont.Charset = DEFAULT_CHARSET
          CaptionFont.Color = clWhite
          CaptionFont.Height = -12
          CaptionFont.Name = 'Tahoma'
          CaptionFont.Style = [fsBold]
          OutlookLook = True
          Resizable = False
          TabOrder = 1
          object Label153: TLabel
            Left = 209
            Top = 1
            Width = 85
            Height = 13
            Alignment = taRightJustify
            Caption = 'Services Provided'
          end
          object mAppDescription: TcxDBMemo
            Left = 1
            Top = 24
            Align = alClient
            DataBinding.DataField = 'Description'
            DataBinding.DataSource = dsAppliance
            Properties.ScrollBars = ssVertical
            TabOrder = 0
            Height = 114
            Width = 409
          end
        end
        object edtAppServicesProvidedID: TcxDBLookupComboBox
          Left = 301
          Top = 25
          DataBinding.DataField = 'ServicesProvidedID'
          DataBinding.DataSource = dsAppliance
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsServicesProvided
          TabOrder = 2
          Width = 115
        end
      end
      object pnl9Window: TJvCaptionPanel
        Left = 3825
        Top = 0
        Width = 425
        Height = 702
        Align = alLeft
        Buttons = []
        Caption = '                              Window Covering Process'
        CaptionColor = 546815685
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 3
        object sbWindow: TScrollBox
          Left = 1
          Top = 164
          Width = 417
          Height = 531
          Align = alClient
          TabOrder = 0
          OnMouseWheel = sbCabinetPRDMouseWheel
          object pnlWCQualifying: TJvCaptionPanel
            Left = 0
            Top = 0
            Width = 396
            Height = 200
            Align = alTop
            Buttons = []
            Caption = 'Stage 1 - Qualifying'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 0
            object Labelw99: TLabel
              Left = 30
              Top = 30
              Width = 60
              Height = 26
              Alignment = taRightJustify
              Caption = 'Window Covering Bid'
              WordWrap = True
            end
            object Labelw98: TLabel
              Left = 54
              Top = 63
              Width = 36
              Height = 13
              Caption = 'Reason'
            end
            object Labelw97: TLabel
              Left = 45
              Top = 90
              Width = 45
              Height = 13
              Caption = 'Comment'
            end
            object Label149: TLabel
              Left = 287
              Top = 21
              Width = 12
              Height = 13
              Caption = 'By'
            end
            object Label154: TLabel
              Left = 274
              Top = 39
              Width = 25
              Height = 13
              Caption = 'Login'
            end
            object edtWCRequestBid: TcxDBImageComboBox
              Tag = 1
              Left = 96
              Top = 33
              DataBinding.DataField = 'RequestWindowBid'
              DataBinding.DataSource = dsProductLineBids
              Properties.Alignment.Horz = taCenter
              Properties.Items = <
                item
                  ImageIndex = 0
                end
                item
                  Description = 'Yes'
                  Value = True
                end
                item
                  Description = 'No'
                  Value = False
                end>
              Properties.OnCloseUp = edtWCRequestBidPropertiesCloseUp
              TabOrder = 0
              OnExit = edtWCRequestBidPropertiesCloseUp
              Width = 60
            end
            object edtNoWCBidReasonID: TcxDBLookupComboBox
              Tag = 1
              Left = 96
              Top = 58
              DataBinding.DataField = 'NoWindowBidReasonID'
              DataBinding.DataSource = dsProductLineBids
              Properties.Alignment.Horz = taCenter
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'NoWindowBidReason'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = dsReasonForNoWindowBid
              TabOrder = 1
              Width = 185
            end
            object edtWindowBidComment: TcxDBMemo
              Tag = 1
              Left = 96
              Top = 87
              DataBinding.DataField = 'WindowBidComment'
              DataBinding.DataSource = dsProductLineBids
              Properties.ScrollBars = ssVertical
              TabOrder = 2
              Height = 103
              Width = 290
            end
            object edtWCLoggedInBy: TcxDBTextEdit
              Left = 301
              Top = 18
              DataBinding.DataField = 'LoggedIn_By'
              DataBinding.DataSource = dsWindow
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 85
            end
            object edtWCLoggedInDate: TcxDBDateEdit
              Left = 301
              Top = 36
              DataBinding.DataField = 'LoggedIn_Date'
              DataBinding.DataSource = dsWindow
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 85
            end
          end
          object pnlWCBidProposal: TJvCaptionPanel
            Left = 0
            Top = 200
            Width = 396
            Height = 165
            Align = alTop
            Buttons = []
            Caption = 'Stage 2 - Bid/Proposal'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 4
            object Labelw105: TLabel
              Left = 50
              Top = 28
              Width = 40
              Height = 13
              Caption = 'Request'
            end
            object Labelw106: TLabel
              Left = 45
              Top = 55
              Width = 45
              Height = 13
              Caption = 'Complete'
            end
            object Labelw107: TLabel
              Left = 66
              Top = 82
              Width = 24
              Height = 13
              Caption = 'Send'
            end
            object Labelw100: TLabel
              Left = 210
              Top = 28
              Width = 23
              Height = 13
              Caption = 'Date'
            end
            object Labelw101: TLabel
              Left = 210
              Top = 55
              Width = 23
              Height = 13
              Caption = 'Date'
            end
            object Labelw102: TLabel
              Left = 210
              Top = 82
              Width = 23
              Height = 13
              Caption = 'Date'
            end
            object Labelw103: TLabel
              Left = 196
              Top = 109
              Width = 37
              Height = 13
              Caption = 'Amount'
            end
            object Label163: TLabel
              Left = 21
              Top = 133
              Width = 69
              Height = 13
              Caption = 'Price Schedule'
            end
            object edtWCRequestedBy: TcxDBTextEdit
              Left = 95
              Top = 25
              DataBinding.DataField = 'Requested_By'
              DataBinding.DataSource = dsWindow
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 95
            end
            object edtWCCompleteBy: TcxDBTextEdit
              Left = 95
              Top = 52
              DataBinding.DataField = 'Complete_By'
              DataBinding.DataSource = dsWindow
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 95
            end
            object edtWCBidSendBy: TcxDBTextEdit
              Left = 95
              Top = 79
              DataBinding.DataField = 'BidSend_By'
              DataBinding.DataSource = dsWindow
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 95
            end
            object edtWCRequestedDate: TcxDBDateEdit
              Left = 238
              Top = 25
              DataBinding.DataField = 'Requested_Date'
              DataBinding.DataSource = dsWindow
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.ShowTime = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 100
            end
            object edtWCCompleteDate: TcxDBDateEdit
              Left = 238
              Top = 52
              DataBinding.DataField = 'Complete_Date'
              DataBinding.DataSource = dsWindow
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.ShowTime = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 100
            end
            object edtWCBidSentDate: TcxDBDateEdit
              Left = 239
              Top = 79
              DataBinding.DataField = 'BidSent_Date'
              DataBinding.DataSource = dsWindow
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.ShowTime = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              Width = 100
            end
            object edtWCBidSentAmount: TcxDBCurrencyEdit
              Left = 238
              Top = 106
              DataBinding.DataField = 'BidSent_Amount'
              DataBinding.DataSource = dsWindow
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 6
              Width = 100
            end
            object edtWCPriceScheduleID: TcxDBLookupComboBox
              Left = 96
              Top = 133
              DataBinding.DataField = 'PriceScheduleID'
              DataBinding.DataSource = dsWindow
              Properties.Alignment.Horz = taCenter
              Properties.ClearKey = 46
              Properties.DropDownWidth = 150
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'Name'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = dsWCPriceschedule
              StyleDisabled.TextColor = clWindowText
              TabOrder = 8
              Width = 200
            end
            object btnWCBidEntry: TButton
              Left = 240
              Top = -1
              Width = 150
              Height = 20
              Caption = 'Window Bid Entry'
              TabOrder = 9
              OnClick = btnWCBidEntryClick
            end
            object cxLabelw3: TcxLabel
              Left = 59
              Top = 108
              Caption = 'Rev#'
              TabOrder = 10
              Transparent = True
            end
            object edtWCBidRevision: TcxDBCurrencyEdit
              Left = 96
              Top = 106
              DataBinding.DataField = 'Bid_Revision'
              DataBinding.DataSource = dsWindow
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 7
              Width = 56
            end
          end
          object pnlWCSold: TJvCaptionPanel
            Left = 0
            Top = 365
            Width = 396
            Height = 140
            Align = alTop
            Buttons = []
            Caption = 'Stage 3 - Sold'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 1
            object Labelw116: TLabel
              Left = 15
              Top = 29
              Width = 75
              Height = 13
              Caption = 'Approved Sales'
            end
            object Labelw117: TLabel
              Left = 209
              Top = 28
              Width = 23
              Height = 13
              Caption = 'Date'
            end
            object Labelw111: TLabel
              Left = 195
              Top = 55
              Width = 37
              Height = 13
              Caption = 'Amount'
            end
            object lblWCSpecHome: TLabel
              Left = 199
              Top = 82
              Width = 53
              Height = 13
              Caption = 'Spec Home'
            end
            object Label384: TLabel
              Left = 173
              Top = 109
              Width = 60
              Height = 13
              Caption = 'Paid Amount'
            end
            object edtWCSoldBy: TcxDBTextEdit
              Left = 94
              Top = 25
              DataBinding.DataField = 'Sold_By'
              DataBinding.DataSource = dsWindow
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 95
            end
            object edtWCSoldDate: TcxDBDateEdit
              Left = 238
              Top = 25
              DataBinding.DataField = 'Sold_Date'
              DataBinding.DataSource = dsWindow
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.ShowTime = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 100
            end
            object edtWCSoldAmount: TcxDBCurrencyEdit
              Left = 238
              Top = 52
              DataBinding.DataField = 'Sold_Amount'
              DataBinding.DataSource = dsWindow
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 100
            end
            object btnWCSoldEntry: TButton
              Left = 240
              Top = -1
              Width = 150
              Height = 20
              Caption = 'Window Sold Entry'
              TabOrder = 3
              OnClick = btnWCBidEntryClick
            end
            object cxLabelw4: TcxLabel
              Left = 59
              Top = 53
              Caption = 'Rev#'
              TabOrder = 5
              Transparent = True
            end
            object edtWCSoldRevision: TcxDBCurrencyEdit
              Left = 94
              Top = 52
              DataBinding.DataField = 'Sold_Revision'
              DataBinding.DataSource = dsWindow
              Enabled = False
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 56
            end
            object btnWCMeasure: TButton
              Left = 12
              Top = 80
              Width = 95
              Height = 25
              Caption = 'Measure'
              TabOrder = 6
              OnClick = btnWCMeasureClick
            end
            object btnWCGFC: TButton
              Left = 135
              Top = 80
              Width = 50
              Height = 25
              Caption = 'GFC'
              TabOrder = 7
              Visible = False
              OnClick = btnWCGFCClick
            end
            object lcWCSpecHomeID: TcxDBLookupComboBox
              Left = 258
              Top = 79
              DataBinding.DataField = 'SpecHomeID'
              DataBinding.DataSource = dsWindow
              Properties.Alignment.Horz = taCenter
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'Description'
                end>
              Properties.ListOptions.GridLines = glNone
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = dsSpecHome
              TabOrder = 8
              OnEnter = lcWCSpecHomeIDEnter
              Width = 124
            end
            object edtWCPaidAmount: TcxCurrencyEdit
              Left = 239
              Top = 106
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 9
              Width = 99
            end
          end
          object pnlWCOperations: TJvCaptionPanel
            Left = 0
            Top = 593
            Width = 396
            Height = 600
            Align = alTop
            Buttons = []
            Caption = 'Operations'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -13
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 2
            object btnWCOperations: TButton
              Left = 281
              Top = -1
              Width = 107
              Height = 20
              Caption = 'Update'
              TabOrder = 0
              OnClick = btnWCOperationsClick
            end
            object pnlWCStage5: TJvCaptionPanel
              Left = 1
              Top = 24
              Width = 388
              Height = 90
              Align = alTop
              Buttons = []
              Caption = 'Stage 5 - PO Ordered Complete'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -13
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 1
              object Label113: TLabel
                Left = 4
                Top = 61
                Width = 129
                Height = 13
                Alignment = taRightJustify
                Caption = 'Material Ordered Complete'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label115: TLabel
                Left = 248
                Top = 61
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object Label355: TLabel
                Left = 140
                Top = 34
                Width = 73
                Height = 13
                Caption = 'In House Labor'
              end
              object Label356: TLabel
                Left = 248
                Top = 34
                Width = 12
                Height = 13
                Caption = 'By'
              end
              object edtWCOrderCompleteDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 58
                DataBinding.DataField = 'OrderComplete_Date'
                DataBinding.DataSource = dsWindow
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object btnWCViewPO: TButton
                Left = 5
                Top = 26
                Width = 75
                Height = 25
                Caption = 'View PO'#39's'
                TabOrder = 1
                OnClick = btnWCViewPOClick
              end
              object edtWCOrderCompleteBy: TcxDBTextEdit
                Left = 266
                Top = 58
                DataBinding.DataField = 'OrderComplete_By'
                DataBinding.DataSource = dsWindow
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
              object cbWCInhouseLabor: TcxDBCheckBox
                Left = 219
                Top = 33
                DataBinding.DataField = 'InHouseLabor'
                DataBinding.DataSource = dsWindow
                Enabled = False
                Properties.NullStyle = nssUnchecked
                Style.TransparentBorder = False
                StyleDisabled.TextColor = clWindowText
                TabOrder = 3
              end
              object edtWCInHouseBy: TcxDBTextEdit
                Left = 266
                Top = 31
                DataBinding.DataField = 'InHouseBy'
                DataBinding.DataSource = dsWindow
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 4
                Width = 100
              end
            end
            object pnlWCStage6: TJvCaptionPanel
              Left = 1
              Top = 114
              Width = 388
              Height = 90
              Align = alTop
              Buttons = []
              Caption = 'Stage 6 - Material Received'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -13
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 2
              object Label132: TLabel
                Left = 15
                Top = 57
                Width = 118
                Height = 13
                Alignment = taRightJustify
                Caption = 'Actual Material Received'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label139: TLabel
                Left = 28
                Top = 30
                Width = 105
                Height = 13
                Alignment = taRightJustify
                Caption = 'Sch Material Received'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label288: TLabel
                Left = 248
                Top = 56
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object edtWCMaterialsReceivedDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 54
                DataBinding.DataField = 'Materials_Received_Date'
                DataBinding.DataSource = dsWindow
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object edtWCMaterialsScheduledDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 27
                DataBinding.DataField = 'MaterialReceivedDate'
                DataBinding.DataSource = dsWCJobSchedule
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 95
              end
              object edtWCMaterialsReceivedBy: TcxDBTextEdit
                Left = 266
                Top = 54
                DataBinding.DataField = 'Materials_Received_By'
                DataBinding.DataSource = dsWindow
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
            end
            object pnlWCStage7: TJvCaptionPanel
              Left = 1
              Top = 204
              Width = 388
              Height = 90
              Align = alTop
              Buttons = []
              Caption = 'Stage 7 - Material Delivered to Job'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -12
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 3
              object Label291: TLabel
                Left = 11
                Top = 57
                Width = 122
                Height = 13
                Alignment = taRightJustify
                Caption = 'Actual Material Del to Job'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label292: TLabel
                Left = 24
                Top = 30
                Width = 109
                Height = 13
                Alignment = taRightJustify
                Caption = 'Sch Material Del to Job'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label293: TLabel
                Left = 248
                Top = 57
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object edtWCDeliveryInstallComplete: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 53
                DataBinding.DataField = 'DeliveryInstall_Complete'
                DataBinding.DataSource = dsWindow
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object edtWCMaterialDeliveryDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 26
                DataBinding.DataField = 'MaterialDeliveryDate'
                DataBinding.DataSource = dsWCJobSchedule
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 95
              end
              object edtWCDeliveryInstallBy: TcxDBTextEdit
                Left = 266
                Top = 53
                DataBinding.DataField = 'DeliveryInstall_By'
                DataBinding.DataSource = dsWindow
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
            end
            object pnlWCStage9: TJvCaptionPanel
              Left = 1
              Top = 384
              Width = 388
              Height = 90
              Align = alTop
              Buttons = []
              Caption = 'Stage 9 Install Complete'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -13
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 4
              object Label294: TLabel
                Left = 23
                Top = 56
                Width = 110
                Height = 13
                Alignment = taRightJustify
                Caption = 'Actual Install Complete'
              end
              object Label311: TLabel
                Left = 36
                Top = 29
                Width = 97
                Height = 13
                Alignment = taRightJustify
                AutoSize = False
                Caption = 'Sch Install Complete'
              end
              object Label312: TLabel
                Left = 248
                Top = 56
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object edtWCInstallInspectedComplete: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 53
                DataBinding.DataField = 'InstallInspected_Complete'
                DataBinding.DataSource = dsWindow
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object edtWCSchInstallCompleteDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 26
                DataBinding.DataField = 'InstallCompleteDate'
                DataBinding.DataSource = dsWCJobSchedule
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 95
              end
              object edtWCInstallInspectedBy: TcxDBTextEdit
                Left = 266
                Top = 53
                DataBinding.DataField = 'InstallInspected_By'
                DataBinding.DataSource = dsWindow
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
            end
            object pnlWCStage8: TJvCaptionPanel
              Left = 1
              Top = 294
              Width = 388
              Height = 90
              Align = alTop
              Buttons = []
              Caption = 'Stage 8 Install Start'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -13
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 5
              object Label110: TLabel
                Left = 44
                Top = 56
                Width = 89
                Height = 13
                Alignment = taRightJustify
                Caption = 'Actual Install Start'
              end
              object Label295: TLabel
                Left = 57
                Top = 29
                Width = 76
                Height = 13
                Alignment = taRightJustify
                Caption = 'Sch Install Start'
              end
              object Label148: TLabel
                Left = 248
                Top = 56
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object edtWCActualInstallStartDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 53
                DataBinding.DataField = 'InstallStart_Date'
                DataBinding.DataSource = dsWindow
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object edtWCInstallStartDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 26
                DataBinding.DataField = 'InstallStartDate'
                DataBinding.DataSource = dsWCJobSchedule
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 95
              end
              object edtWCInstallStartBy: TcxDBTextEdit
                Left = 266
                Top = 53
                DataBinding.DataField = 'InstallStart_By'
                DataBinding.DataSource = dsWindow
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
            end
            object pnlWCStage10: TJvCaptionPanel
              Left = 1
              Top = 474
              Width = 388
              Height = 119
              Align = alTop
              Buttons = []
              Caption = 'Stage 10 - Job Review'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -13
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 6
              object Label373: TLabel
                Left = 22
                Top = 27
                Width = 55
                Height = 13
                Alignment = taRightJustify
                Caption = 'Job Review'
              end
              object Label374: TLabel
                Left = 224
                Top = 27
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object Label375: TLabel
                Left = 27
                Top = 53
                Width = 50
                Height = 13
                Alignment = taRightJustify
                Caption = 'Comments'
              end
              object edtWCJobReviewDate: TcxDBDateEdit
                Tag = 1
                Left = 83
                Top = 23
                DataBinding.DataField = 'JobReviewDate'
                DataBinding.DataSource = dsWindow
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object edtWCJobReviewBy: TcxDBTextEdit
                Left = 242
                Top = 23
                DataBinding.DataField = 'JobReviewBy'
                DataBinding.DataSource = dsWindow
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 100
              end
              object mWCJobReviewComments: TcxDBMemo
                Left = 83
                Top = 50
                DataBinding.DataField = 'JobReviewComments'
                DataBinding.DataSource = dsWindow
                Properties.ReadOnly = True
                Properties.ScrollBars = ssVertical
                TabOrder = 2
                Height = 55
                Width = 259
              end
            end
          end
          object pnlWCFinal: TJvCaptionPanel
            Left = 0
            Top = 505
            Width = 396
            Height = 88
            Align = alTop
            Buttons = []
            Caption = 'Stage 4 - Finalized'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 3
            object Labelw126: TLabel
              Left = 20
              Top = 28
              Width = 69
              Height = 13
              Caption = 'Finalized Sales'
            end
            object Labelw127: TLabel
              Left = 209
              Top = 28
              Width = 23
              Height = 13
              Caption = 'Date'
            end
            object Labelw121: TLabel
              Left = 195
              Top = 53
              Width = 37
              Height = 13
              Caption = 'Amount'
            end
            object edWCFinalizedBy: TcxDBTextEdit
              Left = 94
              Top = 25
              DataBinding.DataField = 'Finalized_By'
              DataBinding.DataSource = dsWindow
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 95
            end
            object edtWCFinalizedDate: TcxDBDateEdit
              Left = 238
              Top = 25
              DataBinding.DataField = 'Finalized_Date'
              DataBinding.DataSource = dsWindow
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.ShowTime = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 100
            end
            object edtWCFinalizedAmount: TcxDBCurrencyEdit
              Left = 238
              Top = 50
              DataBinding.DataField = 'Finalized_Amount'
              DataBinding.DataSource = dsWindow
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 100
            end
            object btnWCFinalEntry: TButton
              Left = 240
              Top = -1
              Width = 150
              Height = 20
              Caption = 'Window Final Entry'
              TabOrder = 3
              OnClick = btnWCBidEntryClick
            end
          end
        end
        object pnlWCDescription: TJvCaptionPanel
          Left = 1
          Top = 24
          Width = 417
          Height = 140
          Align = alTop
          Buttons = []
          Caption = 'Window Covering Job Desc.'
          CaptionPosition = dpTop
          CaptionFont.Charset = DEFAULT_CHARSET
          CaptionFont.Color = clWhite
          CaptionFont.Height = -12
          CaptionFont.Name = 'Tahoma'
          CaptionFont.Style = [fsBold]
          OutlookLook = True
          Resizable = False
          TabOrder = 1
          object Label316: TLabel
            Left = 209
            Top = 1
            Width = 85
            Height = 13
            Alignment = taRightJustify
            Caption = 'Services Provided'
          end
          object mWCDescription: TcxDBMemo
            Left = 1
            Top = 24
            Align = alClient
            DataBinding.DataField = 'Description'
            DataBinding.DataSource = dsWindow
            Properties.ScrollBars = ssVertical
            TabOrder = 0
            Height = 109
            Width = 409
          end
        end
        object edtWCServicesProvidedID: TcxDBLookupComboBox
          Left = 300
          Top = 25
          DataBinding.DataField = 'ServicesProvidedID'
          DataBinding.DataSource = dsWindow
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsServicesProvided
          TabOrder = 2
          Width = 115
        end
      end
      object pnl4Flooring: TJvCaptionPanel
        Left = 1700
        Top = 0
        Width = 425
        Height = 702
        Align = alLeft
        Buttons = []
        Caption = '                                             Flooring'
        CaptionColor = 553319357
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 4
        object sbFlooring: TScrollBox
          Left = 1
          Top = 169
          Width = 417
          Height = 526
          Align = alClient
          TabOrder = 0
          OnMouseWheel = sbCabinetPRDMouseWheel
          object pnlFlQualifying: TJvCaptionPanel
            Left = 0
            Top = 0
            Width = 413
            Height = 200
            Align = alTop
            Buttons = []
            Caption = 'Stage 1 - Qualifying'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 0
            object Labelt99: TLabel
              Left = 12
              Top = 39
              Width = 84
              Height = 13
              Alignment = taRightJustify
              Caption = 'Counter/Floor Bid'
              WordWrap = True
            end
            object Labelt98: TLabel
              Left = 60
              Top = 65
              Width = 36
              Height = 13
              Caption = 'Reason'
            end
            object Labelt97: TLabel
              Left = 51
              Top = 92
              Width = 45
              Height = 13
              Caption = 'Comment'
            end
            object Label43: TLabel
              Left = 288
              Top = 21
              Width = 12
              Height = 13
              Caption = 'By'
            end
            object Label44: TLabel
              Left = 275
              Top = 39
              Width = 25
              Height = 13
              Caption = 'Login'
            end
            object edtFLRequestBid: TcxDBImageComboBox
              Tag = 1
              Left = 102
              Top = 35
              DataBinding.DataField = 'RequestFloorBid'
              DataBinding.DataSource = dsProductLineBids
              Properties.Alignment.Horz = taCenter
              Properties.Items = <
                item
                  ImageIndex = 0
                end
                item
                  Description = 'Yes'
                  Value = True
                end
                item
                  Description = 'No'
                  Value = False
                end>
              Properties.OnCloseUp = edtFLRequestBidPropertiesCloseUp
              TabOrder = 0
              OnExit = edtFLRequestBidPropertiesCloseUp
              Width = 60
            end
            object edtNoFLBidReasonID: TcxDBLookupComboBox
              Tag = 1
              Left = 102
              Top = 62
              DataBinding.DataField = 'NoFloorBidReasonID'
              DataBinding.DataSource = dsProductLineBids
              Properties.Alignment.Horz = taCenter
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'NoTileBidReason'
                end>
              Properties.ListOptions.ShowHeader = False
              TabOrder = 1
              Width = 185
            end
            object edtFloorBidComment: TcxDBMemo
              Tag = 1
              Left = 102
              Top = 89
              DataBinding.DataField = 'FloorBidComment'
              DataBinding.DataSource = dsProductLineBids
              Properties.ScrollBars = ssVertical
              TabOrder = 2
              Height = 101
              Width = 286
            end
            object edtFLLoggedInBy: TcxDBTextEdit
              Left = 303
              Top = 18
              DataBinding.DataField = 'LoggedIn_By'
              DataBinding.DataSource = dsFloor
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 85
            end
            object edtFLLoggedInDate: TcxDBDateEdit
              Left = 303
              Top = 36
              DataBinding.DataField = 'LoggedIn_Date'
              DataBinding.DataSource = dsFloor
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 85
            end
            object btnFlooring: TButton
              Left = 168
              Top = 33
              Width = 101
              Height = 25
              Caption = 'Tile/Wood/Carpet'
              TabOrder = 5
              Visible = False
              OnClick = btnFlooringClick
            end
          end
          object pnlFLBid: TJvCaptionPanel
            Left = 0
            Top = 200
            Width = 413
            Height = 166
            Align = alTop
            Buttons = []
            Caption = 'Stage 2 - Bid/Proposal'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 1
            object Label136: TLabel
              Left = 6
              Top = 43
              Width = 55
              Height = 13
              Alignment = taRightJustify
              Caption = 'Countertop'
            end
            object Label336: TLabel
              Left = 96
              Top = 23
              Width = 37
              Height = 13
              Alignment = taCenter
              Caption = 'Amount'
            end
            object Label342: TLabel
              Left = 198
              Top = 23
              Width = 40
              Height = 13
              Alignment = taCenter
              Caption = 'Bid Date'
            end
            object Label343: TLabel
              Left = 325
              Top = 23
              Width = 29
              Height = 13
              Alignment = taCenter
              Caption = 'Bid By'
            end
            object Label353: TLabel
              Left = 45
              Top = 70
              Width = 16
              Height = 13
              Alignment = taRightJustify
              Caption = 'Tile'
            end
            object Label354: TLabel
              Left = 33
              Top = 97
              Width = 28
              Height = 13
              Alignment = taRightJustify
              Caption = 'Wood'
            end
            object Label358: TLabel
              Left = 28
              Top = 124
              Width = 33
              Height = 13
              Alignment = taRightJustify
              Caption = 'Carpet'
            end
            object btnFLBidEntry: TButton
              Left = 248
              Top = -1
              Width = 140
              Height = 20
              Caption = 'Counter/Floor Bid Entry'
              TabOrder = 0
              OnClick = btnFLBidEntryClick
            end
            object edtFLSSBidBy: TcxDBTextEdit
              Left = 297
              Top = 40
              DataBinding.DataField = 'BidSent_By'
              DataBinding.DataSource = dsCounterTop
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 85
            end
            object edtFLSSBidDate: TcxDBDateEdit
              Left = 182
              Top = 40
              DataBinding.DataField = 'BidSent_Date'
              DataBinding.DataSource = dsCounterTop
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ShowTime = False
              Properties.OnCloseUp = edtCttBidSentDatePropertiesCloseUp
              Properties.OnValidate = edtCttBidSentDatePropertiesValidate
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              OnExit = edtCttBidSentDatePropertiesCloseUp
              Width = 85
            end
            object edtFLSSBidAmount: TcxDBCurrencyEdit
              Left = 67
              Top = 40
              DataBinding.DataField = 'BidSent_Amount'
              DataBinding.DataSource = dsCounterTop
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 95
            end
            object edtFLTLBidAmount: TcxDBCurrencyEdit
              Left = 67
              Top = 67
              DataBinding.DataField = 'BidSent_Amount'
              DataBinding.DataSource = dsTile
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 95
            end
            object edtFLTLBidDate: TcxDBDateEdit
              Left = 181
              Top = 67
              DataBinding.DataField = 'BidSent_Date'
              DataBinding.DataSource = dsTile
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ShowTime = False
              Properties.OnCloseUp = edtCttBidSentDatePropertiesCloseUp
              Properties.OnValidate = edtCttBidSentDatePropertiesValidate
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              OnExit = edtCttBidSentDatePropertiesCloseUp
              Width = 85
            end
            object edtFLTLBidBy: TcxDBTextEdit
              Left = 296
              Top = 67
              DataBinding.DataField = 'BidSent_By'
              DataBinding.DataSource = dsTile
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 6
              Width = 85
            end
            object edtFLWDBidAmount: TcxDBCurrencyEdit
              Left = 67
              Top = 94
              DataBinding.DataField = 'BidSent_Amount'
              DataBinding.DataSource = dsWood
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 7
              Width = 95
            end
            object edtFLWDBidDate: TcxDBDateEdit
              Left = 181
              Top = 94
              DataBinding.DataField = 'BidSent_Date'
              DataBinding.DataSource = dsWood
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ShowTime = False
              Properties.OnCloseUp = edtCttBidSentDatePropertiesCloseUp
              Properties.OnValidate = edtCttBidSentDatePropertiesValidate
              StyleDisabled.TextColor = clWindowText
              TabOrder = 8
              OnExit = edtCttBidSentDatePropertiesCloseUp
              Width = 85
            end
            object edtFLWDBidBy: TcxDBTextEdit
              Left = 296
              Top = 94
              DataBinding.DataField = 'BidSent_By'
              DataBinding.DataSource = dsWood
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 9
              Width = 85
            end
            object edtFLCPBidAmount: TcxDBCurrencyEdit
              Left = 67
              Top = 121
              DataBinding.DataField = 'BidSent_Amount'
              DataBinding.DataSource = dsCarpet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 10
              Width = 95
            end
            object edtFLCPBidDate: TcxDBDateEdit
              Left = 181
              Top = 121
              DataBinding.DataField = 'BidSent_Date'
              DataBinding.DataSource = dsCarpet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ShowTime = False
              Properties.OnCloseUp = edtCttBidSentDatePropertiesCloseUp
              Properties.OnValidate = edtCttBidSentDatePropertiesValidate
              StyleDisabled.TextColor = clWindowText
              TabOrder = 11
              OnExit = edtCttBidSentDatePropertiesCloseUp
              Width = 85
            end
            object edtFLCPBidBy: TcxDBTextEdit
              Left = 296
              Top = 121
              DataBinding.DataField = 'BidSent_By'
              DataBinding.DataSource = dsCarpet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 12
              Width = 85
            end
          end
          object pnlFLSold: TJvCaptionPanel
            Left = 0
            Top = 366
            Width = 413
            Height = 155
            Align = alTop
            Buttons = []
            Caption = 'Stage 3 - Sold'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 2
            object Label376: TLabel
              Left = 6
              Top = 43
              Width = 55
              Height = 13
              Alignment = taRightJustify
              Caption = 'Countertop'
            end
            object Label377: TLabel
              Left = 96
              Top = 23
              Width = 37
              Height = 13
              Alignment = taCenter
              Caption = 'Amount'
            end
            object Label378: TLabel
              Left = 198
              Top = 23
              Width = 40
              Height = 13
              Alignment = taCenter
              Caption = 'Bid Date'
            end
            object Label379: TLabel
              Left = 325
              Top = 23
              Width = 29
              Height = 13
              Alignment = taCenter
              Caption = 'Bid By'
            end
            object Label380: TLabel
              Left = 45
              Top = 70
              Width = 16
              Height = 13
              Alignment = taRightJustify
              Caption = 'Tile'
            end
            object Label381: TLabel
              Left = 33
              Top = 97
              Width = 28
              Height = 13
              Alignment = taRightJustify
              Caption = 'Wood'
            end
            object Label382: TLabel
              Left = 28
              Top = 124
              Width = 33
              Height = 13
              Alignment = taRightJustify
              Caption = 'Carpet'
            end
            object Button1: TButton
              Left = 248
              Top = -1
              Width = 140
              Height = 20
              Caption = 'Counter/Floor Bid Entry'
              TabOrder = 0
              OnClick = btnFLBidEntryClick
            end
            object edtFLSSSoldBy: TcxDBTextEdit
              Left = 297
              Top = 40
              DataBinding.DataField = 'Sold_By'
              DataBinding.DataSource = dsCounterTop
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 85
            end
            object edtFLSSSoldDate: TcxDBDateEdit
              Left = 182
              Top = 40
              DataBinding.DataField = 'Sold_Date'
              DataBinding.DataSource = dsCounterTop
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ShowTime = False
              Properties.OnCloseUp = edtCttBidSentDatePropertiesCloseUp
              Properties.OnValidate = edtCttBidSentDatePropertiesValidate
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              OnExit = edtCttBidSentDatePropertiesCloseUp
              Width = 85
            end
            object edtFLSSSoldAmount: TcxDBCurrencyEdit
              Left = 67
              Top = 40
              DataBinding.DataField = 'Sold_Amount'
              DataBinding.DataSource = dsCounterTop
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 95
            end
            object edtFLTLSoldAmount: TcxDBCurrencyEdit
              Left = 67
              Top = 67
              DataBinding.DataField = 'Sold_Amount'
              DataBinding.DataSource = dsTile
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 95
            end
            object edtFLTLSoldDate: TcxDBDateEdit
              Left = 182
              Top = 67
              DataBinding.DataField = 'Sold_Date'
              DataBinding.DataSource = dsTile
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ShowTime = False
              Properties.OnCloseUp = edtCttBidSentDatePropertiesCloseUp
              Properties.OnValidate = edtCttBidSentDatePropertiesValidate
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              OnExit = edtCttBidSentDatePropertiesCloseUp
              Width = 85
            end
            object edtFLTLSoldBy: TcxDBTextEdit
              Left = 297
              Top = 67
              DataBinding.DataField = 'Sold_By'
              DataBinding.DataSource = dsTile
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 6
              Width = 85
            end
            object edtFLWDSoldAmount: TcxDBCurrencyEdit
              Left = 67
              Top = 94
              DataBinding.DataField = 'Sold_Amount'
              DataBinding.DataSource = dsWood
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 7
              Width = 95
            end
            object edtFLWDSoldDate: TcxDBDateEdit
              Left = 182
              Top = 94
              DataBinding.DataField = 'Sold_Date'
              DataBinding.DataSource = dsWood
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ShowTime = False
              Properties.OnCloseUp = edtCttBidSentDatePropertiesCloseUp
              Properties.OnValidate = edtCttBidSentDatePropertiesValidate
              StyleDisabled.TextColor = clWindowText
              TabOrder = 8
              OnExit = edtCttBidSentDatePropertiesCloseUp
              Width = 85
            end
            object edtFLWDSoldBy: TcxDBTextEdit
              Left = 297
              Top = 94
              DataBinding.DataField = 'Sold_By'
              DataBinding.DataSource = dsWood
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 9
              Width = 85
            end
            object edtFLCPSoldAmount: TcxDBCurrencyEdit
              Left = 67
              Top = 121
              DataBinding.DataField = 'Sold_Amount'
              DataBinding.DataSource = dsCarpet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 10
              Width = 95
            end
            object edtFLCPSoldDate: TcxDBDateEdit
              Left = 182
              Top = 121
              DataBinding.DataField = 'Sold_Date'
              DataBinding.DataSource = dsCarpet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ShowTime = False
              Properties.OnCloseUp = edtCttBidSentDatePropertiesCloseUp
              Properties.OnValidate = edtCttBidSentDatePropertiesValidate
              StyleDisabled.TextColor = clWindowText
              TabOrder = 11
              OnExit = edtCttBidSentDatePropertiesCloseUp
              Width = 85
            end
            object edtFLCPSoldBy: TcxDBTextEdit
              Left = 297
              Top = 121
              DataBinding.DataField = 'Sold_By'
              DataBinding.DataSource = dsCarpet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 12
              Width = 85
            end
          end
        end
        object pnlFLDescription: TJvCaptionPanel
          Left = 1
          Top = 24
          Width = 417
          Height = 145
          Align = alTop
          Buttons = []
          Caption = 'Floor Job Description'
          CaptionPosition = dpTop
          CaptionFont.Charset = DEFAULT_CHARSET
          CaptionFont.Color = clWhite
          CaptionFont.Height = -12
          CaptionFont.Name = 'Tahoma'
          CaptionFont.Style = [fsBold]
          OutlookLook = True
          Resizable = False
          TabOrder = 1
          object edtFLDescription: TcxDBMemo
            Left = 1
            Top = 24
            Align = alClient
            DataBinding.DataField = 'Description'
            DataBinding.DataSource = dsFloor
            Properties.ScrollBars = ssVertical
            TabOrder = 0
            Height = 114
            Width = 409
          end
        end
      end
      object pnl5Tile: TJvCaptionPanel
        Left = 2125
        Top = 0
        Width = 425
        Height = 702
        Align = alLeft
        Buttons = []
        Caption = '                                            Tile'
        CaptionColor = 33603839
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 6
        object sbTile: TScrollBox
          Left = 1
          Top = 169
          Width = 417
          Height = 526
          VertScrollBar.Position = 207
          Align = alClient
          TabOrder = 0
          OnMouseWheel = sbCabinetPRDMouseWheel
          object pnlTLQualifying: TJvCaptionPanel
            Left = 0
            Top = -207
            Width = 396
            Height = 200
            Align = alTop
            Buttons = []
            Caption = 'Stage 1 - Qualifying'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 0
            Visible = False
            object Label224: TLabel
              Left = 55
              Top = 39
              Width = 41
              Height = 13
              Alignment = taRightJustify
              Caption = 'Floor Bid'
              WordWrap = True
            end
            object Label225: TLabel
              Left = 60
              Top = 65
              Width = 36
              Height = 13
              Caption = 'Reason'
            end
            object Label226: TLabel
              Left = 51
              Top = 92
              Width = 45
              Height = 13
              Caption = 'Comment'
            end
            object Label227: TLabel
              Left = 288
              Top = 21
              Width = 12
              Height = 13
              Caption = 'By'
            end
            object Label228: TLabel
              Left = 275
              Top = 39
              Width = 25
              Height = 13
              Caption = 'Login'
            end
            object edtRequestTileBid: TcxDBImageComboBox
              Tag = 1
              Left = 102
              Top = 35
              DataBinding.DataField = 'RequestTileBid'
              DataBinding.DataSource = dsProductLineBids
              Properties.Alignment.Horz = taCenter
              Properties.Items = <
                item
                  ImageIndex = 0
                end
                item
                  Description = 'Yes'
                  Value = True
                end
                item
                  Description = 'No'
                  Value = False
                end>
              Properties.OnCloseUp = edtFLRequestBidPropertiesCloseUp
              TabOrder = 0
              OnExit = edtFLRequestBidPropertiesCloseUp
              Width = 60
            end
            object NoTileBidReasonID: TcxDBLookupComboBox
              Tag = 1
              Left = 102
              Top = 62
              DataBinding.DataField = 'NoTileBidReasonID'
              DataBinding.DataSource = dsProductLineBids
              Properties.Alignment.Horz = taCenter
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'NoTileBidReason'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = dsReasonForNoTileBid
              TabOrder = 1
              Width = 185
            end
            object edtTileBidComment: TcxDBMemo
              Tag = 1
              Left = 102
              Top = 89
              DataBinding.DataField = 'TileBidComment'
              DataBinding.DataSource = dsProductLineBids
              Properties.ScrollBars = ssVertical
              TabOrder = 2
              Height = 101
              Width = 286
            end
            object edtLoggedInBy: TcxDBTextEdit
              Left = 303
              Top = 18
              DataBinding.DataField = 'LoggedIn_By'
              DataBinding.DataSource = dsTile
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 85
            end
            object edtTLLoggedInDate: TcxDBDateEdit
              Left = 303
              Top = 36
              DataBinding.DataField = 'LoggedIn_Date'
              DataBinding.DataSource = dsTile
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 85
            end
          end
          object pnlTLBid: TJvCaptionPanel
            Left = 0
            Top = -7
            Width = 396
            Height = 195
            Align = alTop
            Buttons = []
            Caption = 'Stage 2 - Bid/Proposal'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 3
            object Label229: TLabel
              Left = 46
              Top = 29
              Width = 40
              Height = 13
              Caption = 'Request'
            end
            object Label230: TLabel
              Left = 206
              Top = 29
              Width = 23
              Height = 13
              Caption = 'Date'
            end
            object Label231: TLabel
              Left = 41
              Top = 56
              Width = 45
              Height = 13
              Caption = 'Complete'
            end
            object Label232: TLabel
              Left = 206
              Top = 56
              Width = 23
              Height = 13
              Caption = 'Date'
            end
            object Label233: TLabel
              Left = 62
              Top = 83
              Width = 24
              Height = 13
              Caption = 'Send'
            end
            object Label234: TLabel
              Left = 206
              Top = 83
              Width = 23
              Height = 13
              Caption = 'Date'
            end
            object Label235: TLabel
              Left = 192
              Top = 110
              Width = 37
              Height = 13
              Caption = 'Amount'
            end
            object Label339: TLabel
              Left = 37
              Top = 110
              Width = 49
              Height = 13
              Alignment = taRightJustify
              Caption = 'Square ft.'
            end
            object Label350: TLabel
              Left = 17
              Top = 164
              Width = 69
              Height = 13
              Caption = 'Price Schedule'
            end
            object edtTLRequestedBy: TcxDBTextEdit
              Left = 91
              Top = 26
              DataBinding.DataField = 'Requested_By'
              DataBinding.DataSource = dsTile
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 95
            end
            object edtTLRequestedDate: TcxDBDateEdit
              Left = 235
              Top = 25
              DataBinding.DataField = 'Requested_Date'
              DataBinding.DataSource = dsTile
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.ShowTime = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 100
            end
            object edtTLCompleteBy: TcxDBTextEdit
              Left = 91
              Top = 53
              DataBinding.DataField = 'Complete_By'
              DataBinding.DataSource = dsTile
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 95
            end
            object edtTLCompleteDate: TcxDBDateEdit
              Left = 234
              Top = 53
              DataBinding.DataField = 'Complete_Date'
              DataBinding.DataSource = dsTile
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.ShowTime = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 100
            end
            object edtTLBidSentBy: TcxDBTextEdit
              Left = 91
              Top = 80
              DataBinding.DataField = 'BidSent_By'
              DataBinding.DataSource = dsTile
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 95
            end
            object edtTLBidSentDate: TcxDBDateEdit
              Left = 234
              Top = 80
              DataBinding.DataField = 'BidSent_Date'
              DataBinding.DataSource = dsTile
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.ShowTime = False
              Properties.OnCloseUp = edtTLBidSentDatePropertiesCloseUp
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              OnExit = edtTLBidSentDatePropertiesCloseUp
              Width = 100
            end
            object edtTLBidSentAmount: TcxDBCurrencyEdit
              Left = 234
              Top = 107
              DataBinding.DataField = 'BidSent_Amount'
              DataBinding.DataSource = dsTile
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 8
              Width = 100
            end
            object edtTLSquareFootage: TcxDBCurrencyEdit
              Left = 91
              Top = 107
              DataBinding.DataField = 'BidSent_SquareFoot'
              DataBinding.DataSource = dsTile
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 6
              Width = 55
            end
            object edtTLPriceScheduleID: TcxDBLookupComboBox
              Left = 91
              Top = 161
              DataBinding.DataField = 'PriceScheduleID'
              DataBinding.DataSource = dsTile
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.ClearKey = 46
              Properties.DropDownWidth = 150
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'Name'
                end>
              Properties.ListOptions.ColumnSorting = False
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = dsTLPriceSchedule
              StyleDisabled.TextColor = clWindowText
              TabOrder = 9
              Width = 200
            end
            object btnTLBidEntry: TButton
              Left = 269
              Top = -1
              Width = 120
              Height = 20
              Caption = 'Tile Bid Entry'
              TabOrder = 10
              OnClick = btnFLBidEntryClick
            end
            object cxLabel6: TcxLabel
              Left = 55
              Top = 135
              Caption = 'Rev#'
              TabOrder = 11
              Transparent = True
            end
            object edtTLBidRevision: TcxDBCurrencyEdit
              Left = 91
              Top = 134
              DataBinding.DataField = 'BidSent_Revision'
              DataBinding.DataSource = dsTile
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 7
              Width = 45
            end
          end
          object pnlTLSold: TJvCaptionPanel
            Left = 0
            Top = 188
            Width = 396
            Height = 140
            Align = alTop
            Buttons = []
            Caption = 'Stage 3 - Sold'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 1
            object Label236: TLabel
              Left = 11
              Top = 29
              Width = 75
              Height = 13
              Caption = 'Approved Sales'
            end
            object Label237: TLabel
              Left = 206
              Top = 29
              Width = 23
              Height = 13
              Caption = 'Date'
            end
            object Label238: TLabel
              Left = 192
              Top = 56
              Width = 37
              Height = 13
              Caption = 'Amount'
            end
            object Label344: TLabel
              Left = 99
              Top = 56
              Width = 31
              Height = 13
              Alignment = taRightJustify
              Caption = 'Sq. ft.'
            end
            object lblTLSpecHome: TLabel
              Left = 207
              Top = 83
              Width = 53
              Height = 13
              Caption = 'Spec Home'
            end
            object Label289: TLabel
              Left = 169
              Top = 110
              Width = 60
              Height = 13
              Caption = 'Paid Amount'
            end
            object edtTLSoldBy: TcxDBTextEdit
              Left = 91
              Top = 26
              DataBinding.DataField = 'Sold_By'
              DataBinding.DataSource = dsTile
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 95
            end
            object edtTLSoldDate: TcxDBDateEdit
              Left = 234
              Top = 26
              DataBinding.DataField = 'Sold_Date'
              DataBinding.DataSource = dsTile
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.ShowTime = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 100
            end
            object edtTLSoldAmount: TcxDBCurrencyEdit
              Left = 235
              Top = 53
              DataBinding.DataField = 'Sold_Amount'
              DataBinding.DataSource = dsTile
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 100
            end
            object edtTLSoldRevision: TcxDBCurrencyEdit
              Left = 38
              Top = 53
              DataBinding.DataField = 'Sold_Revision'
              DataBinding.DataSource = dsTile
              Enabled = False
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 45
            end
            object cxLabel5: TcxLabel
              Left = 5
              Top = 54
              Caption = 'Rev#'
              TabOrder = 4
              Transparent = True
            end
            object edtTLSoldSquareFoot: TcxDBCurrencyEdit
              Left = 136
              Top = 53
              DataBinding.DataField = 'Sold_SquareFoot'
              DataBinding.DataSource = dsTile
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              Width = 50
            end
            object btnTLSoldEntry: TButton
              Left = 269
              Top = -1
              Width = 120
              Height = 20
              Caption = 'Tile Sold Entry'
              TabOrder = 6
              OnClick = btnFLSoldEntryClick
            end
            object btnTLMeasure: TButton
              Left = 12
              Top = 80
              Width = 95
              Height = 25
              Caption = 'Measure'
              TabOrder = 7
              OnClick = btnTLMeasureClick
            end
            object btnTLGFC: TButton
              Left = 135
              Top = 80
              Width = 50
              Height = 25
              Caption = 'GFC'
              TabOrder = 8
              Visible = False
              OnClick = btnTLGFCClick
            end
            object lcTLSpecHomeID: TcxDBLookupComboBox
              Left = 266
              Top = 80
              DataBinding.DataField = 'SpecHomeID'
              DataBinding.DataSource = dsTile
              Properties.Alignment.Horz = taCenter
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'Description'
                end>
              Properties.ListOptions.GridLines = glNone
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = dsSpecHome
              TabOrder = 9
              OnEnter = lcTLSpecHomeIDEnter
              Width = 124
            end
            object edtTLPaidAmount: TcxCurrencyEdit
              Left = 235
              Top = 107
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 10
              Width = 99
            end
          end
          object pnlTLOperations: TJvCaptionPanel
            Left = 0
            Top = 418
            Width = 396
            Height = 600
            Align = alTop
            Buttons = []
            Caption = 'Operations'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -13
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 2
            object pnlTLStage7: TJvCaptionPanel
              Left = 1
              Top = 204
              Width = 388
              Height = 90
              Align = alTop
              Buttons = []
              Caption = 'Stage 7 - Material Delivered to Job'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -12
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 1
              object Label259: TLabel
                Left = 11
                Top = 57
                Width = 122
                Height = 13
                Alignment = taRightJustify
                Caption = 'Actual Material Del to Job'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label146: TLabel
                Left = 24
                Top = 30
                Width = 109
                Height = 13
                Alignment = taRightJustify
                Caption = 'Sch Material Del to Job'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label147: TLabel
                Left = 248
                Top = 57
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object edtTLDeliveryInstallComplete: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 53
                DataBinding.DataField = 'DeliveryInstall_Complete'
                DataBinding.DataSource = dsTile
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object edtTLMaterialDeliveryDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 26
                DataBinding.DataField = 'MaterialDeliveryDate'
                DataBinding.DataSource = dsTLJobSchedule
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 95
              end
              object edtTLDeliveryInstallBy: TcxDBTextEdit
                Left = 266
                Top = 53
                DataBinding.DataField = 'DeliveryInstall_By'
                DataBinding.DataSource = dsTile
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
            end
            object pnlTLStage5: TJvCaptionPanel
              Left = 1
              Top = 24
              Width = 388
              Height = 90
              Align = alTop
              Buttons = []
              Caption = 'Stage 5 - Material Ordered'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -13
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 0
              object Label104: TLabel
                Left = 4
                Top = 61
                Width = 129
                Height = 13
                Alignment = taRightJustify
                Caption = 'Material Ordered Complete'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label142: TLabel
                Left = 248
                Top = 61
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object Label324: TLabel
                Left = 142
                Top = 32
                Width = 73
                Height = 13
                Caption = 'In House Labor'
              end
              object Label327: TLabel
                Left = 248
                Top = 32
                Width = 12
                Height = 13
                Caption = 'By'
              end
              object edtTLOrderedDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 58
                DataBinding.DataField = 'OrderComplete_Date'
                DataBinding.DataSource = dsTile
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object btnTLViewPO: TButton
                Left = 5
                Top = 26
                Width = 75
                Height = 25
                Caption = 'View PO'#39's'
                TabOrder = 1
                OnClick = btnTLViewPOClick
              end
              object edtTlOrderCompleteBy: TcxDBTextEdit
                Left = 266
                Top = 58
                DataBinding.DataField = 'OrderComplete_By'
                DataBinding.DataSource = dsTile
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
              object cbTLInHouseLabor: TcxDBCheckBox
                Left = 221
                Top = 31
                DataBinding.DataField = 'InHouseLabor'
                DataBinding.DataSource = dsTile
                Enabled = False
                Properties.NullStyle = nssUnchecked
                Style.TransparentBorder = False
                StyleDisabled.TextColor = clWindowText
                TabOrder = 3
              end
              object edtTLInHouseBy: TcxDBTextEdit
                Left = 266
                Top = 29
                DataBinding.DataField = 'InHouseBy'
                DataBinding.DataSource = dsTile
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 4
                Width = 100
              end
            end
            object pnlTLStage6: TJvCaptionPanel
              Left = 1
              Top = 114
              Width = 388
              Height = 90
              Align = alTop
              Buttons = []
              Caption = 'Stage 6 - Material Received'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -13
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 2
              object Label252: TLabel
                Left = 15
                Top = 57
                Width = 118
                Height = 13
                Alignment = taRightJustify
                Caption = 'Actual Material Received'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label144: TLabel
                Left = 28
                Top = 30
                Width = 105
                Height = 13
                Alignment = taRightJustify
                Caption = 'Sch Material Received'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label145: TLabel
                Left = 248
                Top = 56
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object edtTLMaterialsReceived: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 54
                DataBinding.DataField = 'Materials_Received_Date'
                DataBinding.DataSource = dsTile
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object edtTLMaterialsScheduledDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 27
                DataBinding.DataField = 'MaterialReceivedDate'
                DataBinding.DataSource = dsTLJobSchedule
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 95
              end
              object edtTLMaterialsReceivedBy: TcxDBTextEdit
                Left = 266
                Top = 54
                DataBinding.DataField = 'Materials_Received_By'
                DataBinding.DataSource = dsTile
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
            end
            object pnlTLStage9: TJvCaptionPanel
              Left = 1
              Top = 384
              Width = 388
              Height = 90
              Align = alTop
              Buttons = []
              Caption = 'Stage 9 - Install Complete'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -13
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 4
              object Label240: TLabel
                Left = 23
                Top = 57
                Width = 110
                Height = 13
                Alignment = taRightJustify
                Caption = 'Actual Install Complete'
              end
              object Label241: TLabel
                Left = 36
                Top = 29
                Width = 97
                Height = 13
                Alignment = taRightJustify
                AutoSize = False
                Caption = 'Sch Install Complete'
              end
              object Label242: TLabel
                Left = 248
                Top = 56
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object edtTLInstallInspectedComplete: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 53
                DataBinding.DataField = 'InstallInspected_Complete'
                DataBinding.DataSource = dsTile
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object edtTLSchInstallCompleteDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 26
                DataBinding.DataField = 'InstallCompleteDate'
                DataBinding.DataSource = dsTLJobSchedule
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 95
              end
              object edtTLInstallInspectedBy: TcxDBTextEdit
                Left = 266
                Top = 53
                DataBinding.DataField = 'InstallInspected_By'
                DataBinding.DataSource = dsTile
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
            end
            object btnTLOperations: TButton
              Left = 282
              Top = -1
              Width = 107
              Height = 20
              Caption = 'Update'
              TabOrder = 3
              OnClick = btnTLOperationsClick
            end
            object pnlTLStage8: TJvCaptionPanel
              Left = 1
              Top = 294
              Width = 388
              Height = 90
              Align = alTop
              Buttons = []
              Caption = 'Stage 8 - Install Start'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -13
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 5
              object Label78: TLabel
                Left = 44
                Top = 56
                Width = 89
                Height = 13
                Alignment = taRightJustify
                Caption = 'Actual Install Start'
              end
              object Label239: TLabel
                Left = 57
                Top = 28
                Width = 76
                Height = 13
                Alignment = taRightJustify
                Caption = 'Sch Install Start'
              end
              object Label137: TLabel
                Left = 248
                Top = 56
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object edtActualInstallStartDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 53
                DataBinding.DataField = 'InstallStart_Date'
                DataBinding.DataSource = dsTile
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object edtTLInstallStartDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 26
                DataBinding.DataField = 'InstallStartDate'
                DataBinding.DataSource = dsTLJobSchedule
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 95
              end
              object edtTLInstallStartBy: TcxDBTextEdit
                Left = 266
                Top = 53
                DataBinding.DataField = 'InstallStart_By'
                DataBinding.DataSource = dsTile
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
            end
            object pnlTLStage10: TJvCaptionPanel
              Left = 1
              Top = 474
              Width = 388
              Height = 119
              Align = alTop
              Buttons = []
              Caption = 'Stage 10 - Job Review'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -13
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 6
              object Label364: TLabel
                Left = 22
                Top = 27
                Width = 55
                Height = 13
                Alignment = taRightJustify
                Caption = 'Job Review'
              end
              object Label365: TLabel
                Left = 224
                Top = 27
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object Label366: TLabel
                Left = 27
                Top = 53
                Width = 50
                Height = 13
                Alignment = taRightJustify
                Caption = 'Comments'
              end
              object edtTLJobReviewDate: TcxDBDateEdit
                Tag = 1
                Left = 83
                Top = 23
                DataBinding.DataField = 'JobReviewDate'
                DataBinding.DataSource = dsTile
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object edtTLJobReviewBy: TcxDBTextEdit
                Left = 242
                Top = 23
                DataBinding.DataField = 'JobReviewBy'
                DataBinding.DataSource = dsTile
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 100
              end
              object mTLJobReviewComments: TcxDBMemo
                Left = 83
                Top = 50
                DataBinding.DataField = 'JobReviewComments'
                DataBinding.DataSource = dsTile
                Properties.ReadOnly = True
                Properties.ScrollBars = ssVertical
                TabOrder = 2
                Height = 55
                Width = 259
              end
            end
          end
          object pnlTLFinal: TJvCaptionPanel
            Left = 0
            Top = 328
            Width = 396
            Height = 90
            Align = alTop
            Buttons = []
            Caption = 'Stage 4 - Finalized'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 4
            object Label249: TLabel
              Left = 17
              Top = 29
              Width = 69
              Height = 13
              Caption = 'Finalized Sales'
            end
            object Label250: TLabel
              Left = 206
              Top = 29
              Width = 23
              Height = 13
              Caption = 'Date'
            end
            object Label251: TLabel
              Left = 192
              Top = 56
              Width = 37
              Height = 13
              Caption = 'Amount'
            end
            object Label345: TLabel
              Left = 99
              Top = 56
              Width = 31
              Height = 13
              Alignment = taRightJustify
              Caption = 'Sq. ft.'
            end
            object edtTLFinalizedBy: TcxDBTextEdit
              Left = 91
              Top = 26
              DataBinding.DataField = 'Finalized_By'
              DataBinding.DataSource = dsTile
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 95
            end
            object edtTLFinalizedDate: TcxDBDateEdit
              Left = 234
              Top = 26
              DataBinding.DataField = 'Finalized_Date'
              DataBinding.DataSource = dsTile
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.ShowTime = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 100
            end
            object edtTLFinalizedAmount: TcxDBCurrencyEdit
              Left = 234
              Top = 53
              DataBinding.DataField = 'Finalized_Amount'
              DataBinding.DataSource = dsTile
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 100
            end
            object edtTLFinalizedSquareFoot: TcxDBCurrencyEdit
              Left = 136
              Top = 53
              DataBinding.DataField = 'Finalized_SquareFoot'
              DataBinding.DataSource = dsTile
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 50
            end
            object btnTLFinalEntry: TButton
              Left = 269
              Top = -1
              Width = 120
              Height = 20
              Caption = 'Tile Finalize Entry'
              TabOrder = 4
              OnClick = btnFLFinalEntryClick
            end
          end
        end
        object JvCaptionPanel15: TJvCaptionPanel
          Left = 1
          Top = 24
          Width = 417
          Height = 145
          Align = alTop
          Buttons = []
          Caption = 'Floor Job Description'
          CaptionPosition = dpTop
          CaptionFont.Charset = DEFAULT_CHARSET
          CaptionFont.Color = clWhite
          CaptionFont.Height = -12
          CaptionFont.Name = 'Tahoma'
          CaptionFont.Style = [fsBold]
          OutlookLook = True
          Resizable = False
          TabOrder = 1
          object Label313: TLabel
            Left = 209
            Top = 1
            Width = 85
            Height = 13
            Alignment = taRightJustify
            Caption = 'Services Provided'
          end
          object mTLDescription: TcxDBMemo
            Left = 1
            Top = 24
            Align = alClient
            DataBinding.DataField = 'Description'
            DataBinding.DataSource = dsTile
            Properties.ScrollBars = ssVertical
            TabOrder = 0
            Height = 114
            Width = 409
          end
        end
        object edtTLServicesProvidedID: TcxDBLookupComboBox
          Left = 301
          Top = 25
          DataBinding.DataField = 'ServicesProvidedID'
          DataBinding.DataSource = dsTile
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsServicesProvided
          TabOrder = 2
          Width = 115
        end
      end
      object pnl6Wood: TJvCaptionPanel
        Left = 2550
        Top = 0
        Width = 425
        Height = 702
        Align = alLeft
        Buttons = []
        Caption = '                                            Wood'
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
        object sbWood: TScrollBox
          Left = 1
          Top = 169
          Width = 417
          Height = 526
          VertScrollBar.Position = 180
          Align = alClient
          TabOrder = 0
          OnMouseWheel = sbCabinetPRDMouseWheel
          object pnlWDQualifying: TJvCaptionPanel
            Left = 0
            Top = -180
            Width = 396
            Height = 200
            Align = alTop
            Buttons = []
            Caption = 'Stage 1 - Qualifying'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 0
            Visible = False
            object Label260: TLabel
              Left = 55
              Top = 39
              Width = 41
              Height = 13
              Alignment = taRightJustify
              Caption = 'Floor Bid'
              WordWrap = True
            end
            object Label261: TLabel
              Left = 60
              Top = 65
              Width = 36
              Height = 13
              Caption = 'Reason'
            end
            object Label262: TLabel
              Left = 51
              Top = 92
              Width = 45
              Height = 13
              Caption = 'Comment'
            end
            object Label263: TLabel
              Left = 288
              Top = 21
              Width = 12
              Height = 13
              Caption = 'By'
            end
            object Label264: TLabel
              Left = 275
              Top = 39
              Width = 25
              Height = 13
              Caption = 'Login'
            end
            object edtRequestWoodBid: TcxDBImageComboBox
              Tag = 1
              Left = 102
              Top = 35
              DataBinding.DataField = 'RequestWoodBid'
              DataBinding.DataSource = dsProductLineBids
              Properties.Alignment.Horz = taCenter
              Properties.Items = <
                item
                  ImageIndex = 0
                end
                item
                  Description = 'Yes'
                  Value = True
                end
                item
                  Description = 'No'
                  Value = False
                end>
              Properties.OnCloseUp = edtFLRequestBidPropertiesCloseUp
              TabOrder = 0
              OnExit = edtFLRequestBidPropertiesCloseUp
              Width = 60
            end
            object edtNoWoodBidReasonID: TcxDBLookupComboBox
              Tag = 1
              Left = 102
              Top = 62
              DataBinding.DataField = 'NoWoodBidReasonID'
              DataBinding.DataSource = dsProductLineBids
              Properties.Alignment.Horz = taCenter
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'NoWoodBidReason'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = dsReasonForNoWoodBid
              TabOrder = 1
              Width = 185
            end
            object edtWoodBidComment: TcxDBMemo
              Tag = 1
              Left = 102
              Top = 89
              DataBinding.DataField = 'WoodBidComment'
              DataBinding.DataSource = dsProductLineBids
              Properties.ScrollBars = ssVertical
              TabOrder = 2
              Height = 101
              Width = 286
            end
            object edtWDLoggedInBy: TcxDBTextEdit
              Left = 303
              Top = 18
              DataBinding.DataField = 'LoggedIn_By'
              DataBinding.DataSource = dsWood
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 85
            end
            object edtWDLoggedInDate: TcxDBDateEdit
              Left = 303
              Top = 36
              DataBinding.DataField = 'LoggedIn_Date'
              DataBinding.DataSource = dsWood
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 85
            end
          end
          object pnlWDBid: TJvCaptionPanel
            Left = 0
            Top = 20
            Width = 396
            Height = 195
            Align = alTop
            Buttons = []
            Caption = 'Stage 2 - Bid/Proposal'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 1
            object Label265: TLabel
              Left = 46
              Top = 29
              Width = 40
              Height = 13
              Caption = 'Request'
            end
            object Label266: TLabel
              Left = 206
              Top = 29
              Width = 23
              Height = 13
              Caption = 'Date'
            end
            object Label267: TLabel
              Left = 41
              Top = 56
              Width = 45
              Height = 13
              Caption = 'Complete'
            end
            object Label268: TLabel
              Left = 206
              Top = 56
              Width = 23
              Height = 13
              Caption = 'Date'
            end
            object Label269: TLabel
              Left = 62
              Top = 83
              Width = 24
              Height = 13
              Caption = 'Send'
            end
            object Label270: TLabel
              Left = 206
              Top = 83
              Width = 23
              Height = 13
              Caption = 'Date'
            end
            object Label271: TLabel
              Left = 192
              Top = 110
              Width = 37
              Height = 13
              Caption = 'Amount'
            end
            object Label340: TLabel
              Left = 37
              Top = 110
              Width = 49
              Height = 13
              Alignment = taRightJustify
              Caption = 'Square ft.'
            end
            object Label351: TLabel
              Left = 17
              Top = 164
              Width = 69
              Height = 13
              Caption = 'Price Schedule'
            end
            object edtWDRequestedBy: TcxDBTextEdit
              Left = 91
              Top = 26
              DataBinding.DataField = 'Requested_By'
              DataBinding.DataSource = dsWood
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 95
            end
            object edtWDRequestedDate: TcxDBDateEdit
              Left = 234
              Top = 26
              DataBinding.DataField = 'Requested_Date'
              DataBinding.DataSource = dsWood
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.ShowTime = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 100
            end
            object edtWDCompleteBy: TcxDBTextEdit
              Left = 91
              Top = 53
              DataBinding.DataField = 'Complete_By'
              DataBinding.DataSource = dsWood
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 95
            end
            object edtWDCompleteDate: TcxDBDateEdit
              Left = 234
              Top = 53
              DataBinding.DataField = 'Complete_Date'
              DataBinding.DataSource = dsWood
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.ShowTime = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 100
            end
            object edtWDBidSentBy: TcxDBTextEdit
              Left = 91
              Top = 80
              DataBinding.DataField = 'BidSent_By'
              DataBinding.DataSource = dsWood
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 95
            end
            object edtWDBidSentDate: TcxDBDateEdit
              Left = 234
              Top = 80
              DataBinding.DataField = 'BidSent_Date'
              DataBinding.DataSource = dsWood
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.ShowTime = False
              Properties.OnCloseUp = edtWDBidSentDatePropertiesCloseUp
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              OnExit = edtWDBidSentDatePropertiesCloseUp
              Width = 100
            end
            object edtWDBidSentAmount: TcxDBCurrencyEdit
              Left = 234
              Top = 107
              DataBinding.DataField = 'BidSent_Amount'
              DataBinding.DataSource = dsWood
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 8
              Width = 100
            end
            object edtWDSquareFootage: TcxDBCurrencyEdit
              Left = 91
              Top = 107
              DataBinding.DataField = 'BidSent_SquareFoot'
              DataBinding.DataSource = dsWood
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 6
              Width = 55
            end
            object edtWDPriceScheduleID: TcxDBLookupComboBox
              Left = 91
              Top = 161
              DataBinding.DataField = 'PriceScheduleID'
              DataBinding.DataSource = dsWood
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.ClearKey = 46
              Properties.DropDownWidth = 150
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'Name'
                end>
              Properties.ListOptions.ColumnSorting = False
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = dsWDPriceSchedule
              StyleDisabled.TextColor = clWindowText
              TabOrder = 9
              Width = 200
            end
            object btnWDBidEntry: TButton
              Left = 270
              Top = -1
              Width = 120
              Height = 20
              Caption = 'Wood Bid Entry'
              TabOrder = 10
              OnClick = btnFLBidEntryClick
            end
            object cxLabel8: TcxLabel
              Left = 55
              Top = 135
              Caption = 'Rev#'
              TabOrder = 11
              Transparent = True
            end
            object edtWDBidRevision: TcxDBCurrencyEdit
              Left = 91
              Top = 134
              DataBinding.DataField = 'BidSent_Revision'
              DataBinding.DataSource = dsWood
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 7
              Width = 45
            end
          end
          object pnlWDSold: TJvCaptionPanel
            Left = 0
            Top = 215
            Width = 396
            Height = 140
            Align = alTop
            Buttons = []
            Caption = 'Stage 3 - Sold'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 2
            object Label272: TLabel
              Left = 11
              Top = 29
              Width = 75
              Height = 13
              Caption = 'Approved Sales'
            end
            object Label273: TLabel
              Left = 206
              Top = 29
              Width = 23
              Height = 13
              Caption = 'Date'
            end
            object Label274: TLabel
              Left = 192
              Top = 56
              Width = 37
              Height = 13
              Caption = 'Amount'
            end
            object Label346: TLabel
              Left = 99
              Top = 56
              Width = 31
              Height = 13
              Alignment = taRightJustify
              Caption = 'Sq. ft.'
            end
            object lblWDSpecHome: TLabel
              Left = 199
              Top = 83
              Width = 53
              Height = 13
              Caption = 'Spec Home'
            end
            object Label326: TLabel
              Left = 169
              Top = 110
              Width = 60
              Height = 13
              Caption = 'Paid Amount'
            end
            object edtWDSoldBy: TcxDBTextEdit
              Left = 91
              Top = 26
              DataBinding.DataField = 'Sold_By'
              DataBinding.DataSource = dsWood
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 95
            end
            object edtWDSoldDate: TcxDBDateEdit
              Left = 235
              Top = 26
              DataBinding.DataField = 'Sold_Date'
              DataBinding.DataSource = dsWood
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.ShowTime = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 100
            end
            object edtWDSoldAmount: TcxDBCurrencyEdit
              Left = 235
              Top = 53
              DataBinding.DataField = 'Sold_Amount'
              DataBinding.DataSource = dsWood
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 100
            end
            object edtWDSoldRevision: TcxDBCurrencyEdit
              Left = 38
              Top = 53
              DataBinding.DataField = 'Sold_Revision'
              DataBinding.DataSource = dsWood
              Enabled = False
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 45
            end
            object cxLabel7: TcxLabel
              Left = 5
              Top = 54
              Caption = 'Rev#'
              TabOrder = 5
              Transparent = True
            end
            object edtWDSoldSquareFoot: TcxDBCurrencyEdit
              Left = 136
              Top = 53
              DataBinding.DataField = 'Sold_SquareFoot'
              DataBinding.DataSource = dsWood
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 50
            end
            object btnWDSoldEntry: TButton
              Left = 270
              Top = -1
              Width = 120
              Height = 20
              Caption = 'Wood Sold Entry'
              TabOrder = 6
              OnClick = btnFLSoldEntryClick
            end
            object btnWDMeasure: TButton
              Left = 12
              Top = 80
              Width = 95
              Height = 25
              Caption = 'Measure'
              TabOrder = 7
              OnClick = btnWDMeasureClick
            end
            object lcWDSpecHomeID: TcxDBLookupComboBox
              Left = 258
              Top = 80
              DataBinding.DataField = 'SpecHomeID'
              DataBinding.DataSource = dsWood
              Properties.Alignment.Horz = taCenter
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'Description'
                end>
              Properties.ListOptions.GridLines = glNone
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = dsSpecHome
              TabOrder = 8
              OnEnter = lcWDSpecHomeIDEnter
              Width = 124
            end
            object edtWDPaidAmount: TcxCurrencyEdit
              Left = 235
              Top = 107
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 9
              Width = 99
            end
          end
          object pnlWDOperations: TJvCaptionPanel
            Left = 0
            Top = 442
            Width = 396
            Height = 600
            Align = alBottom
            Buttons = []
            Caption = 'Operations'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -13
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 3
            object btnWDOperations: TButton
              Left = 280
              Top = -2
              Width = 107
              Height = 20
              Caption = 'Update'
              TabOrder = 0
              OnClick = btnWDOperationsClick
            end
            object pnlWDStage9: TJvCaptionPanel
              Left = 1
              Top = 384
              Width = 388
              Height = 90
              Align = alTop
              Buttons = []
              Caption = 'Stage 9 - Install Complete'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -13
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 1
              object Label243: TLabel
                Left = 23
                Top = 56
                Width = 110
                Height = 13
                Alignment = taRightJustify
                Caption = 'Actual Install Complete'
              end
              object Label245: TLabel
                Left = 36
                Top = 29
                Width = 97
                Height = 13
                Alignment = taRightJustify
                AutoSize = False
                Caption = 'Sch Install Complete'
              end
              object Label246: TLabel
                Left = 248
                Top = 56
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object edtWDInstallInspectedComplete: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 53
                DataBinding.DataField = 'InstallInspected_Complete'
                DataBinding.DataSource = dsWood
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object edtWDSchInstallCompleteDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 26
                DataBinding.DataField = 'InstallCompleteDate'
                DataBinding.DataSource = dsWDJobSchedule
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 95
              end
              object edtWDInstallInspectedBy: TcxDBTextEdit
                Left = 266
                Top = 53
                DataBinding.DataField = 'InstallInspected_By'
                DataBinding.DataSource = dsWood
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
            end
            object pnlWDStage5: TJvCaptionPanel
              Left = 1
              Top = 24
              Width = 388
              Height = 90
              Align = alTop
              Buttons = []
              Caption = 'Stage 5 - PO Ordered Complete'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -13
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 2
              object Label108: TLabel
                Left = 4
                Top = 61
                Width = 129
                Height = 13
                Alignment = taRightJustify
                Caption = 'Material Ordered Complete'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label247: TLabel
                Left = 248
                Top = 61
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object Label328: TLabel
                Left = 142
                Top = 32
                Width = 73
                Height = 13
                Caption = 'In House Labor'
              end
              object Label329: TLabel
                Left = 248
                Top = 32
                Width = 12
                Height = 13
                Caption = 'By'
              end
              object edtWDOrderCompleteDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 58
                DataBinding.DataField = 'OrderComplete_Date'
                DataBinding.DataSource = dsWood
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object btnWDViewPO: TButton
                Left = 5
                Top = 26
                Width = 75
                Height = 25
                Caption = 'View PO'#39's'
                TabOrder = 1
                OnClick = btnWDViewPOClick
              end
              object edtWDOrderCompleteBy: TcxDBTextEdit
                Left = 266
                Top = 58
                DataBinding.DataField = 'OrderComplete_By'
                DataBinding.DataSource = dsWood
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
              object cbWDInHouseLabor: TcxDBCheckBox
                Left = 221
                Top = 31
                DataBinding.DataField = 'InHouseLabor'
                DataBinding.DataSource = dsWood
                Enabled = False
                Properties.NullStyle = nssUnchecked
                Style.TransparentBorder = False
                StyleDisabled.TextColor = clWindowText
                TabOrder = 3
              end
              object edtWDInHouseBy: TcxDBTextEdit
                Left = 266
                Top = 29
                DataBinding.DataField = 'InHouseBy'
                DataBinding.DataSource = dsWood
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 4
                Width = 100
              end
            end
            object pnlWDStage6: TJvCaptionPanel
              Left = 1
              Top = 114
              Width = 388
              Height = 90
              Align = alTop
              Buttons = []
              Caption = 'Stage 6 - Material Received'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -13
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 3
              object Label248: TLabel
                Left = 15
                Top = 57
                Width = 118
                Height = 13
                Alignment = taRightJustify
                Caption = 'Actual Material Received'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label253: TLabel
                Left = 28
                Top = 30
                Width = 105
                Height = 13
                Alignment = taRightJustify
                Caption = 'Sch Material Received'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label254: TLabel
                Left = 248
                Top = 56
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object edtWDMaterialsReceivedDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 54
                DataBinding.DataField = 'Materials_Received_Date'
                DataBinding.DataSource = dsWood
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object edtMaterialsScheduledDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 27
                DataBinding.DataField = 'MaterialReceivedDate'
                DataBinding.DataSource = dsWDJobSchedule
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 95
              end
              object edtWDMaterialsReceivedBy: TcxDBTextEdit
                Left = 266
                Top = 54
                DataBinding.DataField = 'Materials_Received_By'
                DataBinding.DataSource = dsWood
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
            end
            object pnlWDStage7: TJvCaptionPanel
              Left = 1
              Top = 204
              Width = 388
              Height = 90
              Align = alTop
              Buttons = []
              Caption = 'Stage 7 - Material Delivered to Job'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -12
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 4
              object Label255: TLabel
                Left = 11
                Top = 57
                Width = 122
                Height = 13
                Alignment = taRightJustify
                Caption = 'Actual Material Del to Job'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label256: TLabel
                Left = 24
                Top = 30
                Width = 109
                Height = 13
                Alignment = taRightJustify
                Caption = 'Sch Material Del to Job'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label257: TLabel
                Left = 248
                Top = 57
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object edtWDDeliveryInstallComplete: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 53
                DataBinding.DataField = 'DeliveryInstall_Complete'
                DataBinding.DataSource = dsWood
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object edtWDMaterialDeliveryDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 26
                DataBinding.DataField = 'MaterialDeliveryDate'
                DataBinding.DataSource = dsWDJobSchedule
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 95
              end
              object edtDeliveryInstallBy: TcxDBTextEdit
                Left = 266
                Top = 53
                DataBinding.DataField = 'DeliveryInstall_By'
                DataBinding.DataSource = dsWood
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
            end
            object pnlWDStage8: TJvCaptionPanel
              Left = 1
              Top = 294
              Width = 388
              Height = 90
              Align = alTop
              Buttons = []
              Caption = 'Stage 8 - Install Start'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -13
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 5
              object Label81: TLabel
                Left = 44
                Top = 57
                Width = 89
                Height = 13
                Alignment = taRightJustify
                Caption = 'Actual Install Start'
              end
              object Label244: TLabel
                Left = 57
                Top = 28
                Width = 76
                Height = 13
                Alignment = taRightJustify
                Caption = 'Sch Install Start'
              end
              object Label138: TLabel
                Left = 248
                Top = 56
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object edtWDActuallInstallStartDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 53
                DataBinding.DataField = 'InstallStart_Date'
                DataBinding.DataSource = dsWood
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object edtWDInstallStartDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 26
                DataBinding.DataField = 'InstallStartDate'
                DataBinding.DataSource = dsWDJobSchedule
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 95
              end
              object edtWDInstallStartBy: TcxDBTextEdit
                Left = 266
                Top = 53
                DataBinding.DataField = 'InstallStart_By'
                DataBinding.DataSource = dsWood
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
            end
            object pnlWDStage10: TJvCaptionPanel
              Left = 1
              Top = 474
              Width = 388
              Height = 119
              Align = alTop
              Buttons = []
              Caption = 'Stage 10 - Job Review'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -13
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 6
              object Label367: TLabel
                Left = 22
                Top = 27
                Width = 55
                Height = 13
                Alignment = taRightJustify
                Caption = 'Job Review'
              end
              object Label368: TLabel
                Left = 224
                Top = 27
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object Label369: TLabel
                Left = 27
                Top = 53
                Width = 50
                Height = 13
                Alignment = taRightJustify
                Caption = 'Comments'
              end
              object edtWDJobReviewDate: TcxDBDateEdit
                Tag = 1
                Left = 83
                Top = 23
                DataBinding.DataField = 'JobReviewDate'
                DataBinding.DataSource = dsWood
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object edtWDJobReviewBy: TcxDBTextEdit
                Left = 242
                Top = 23
                DataBinding.DataField = 'JobReviewBy'
                DataBinding.DataSource = dsWood
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 100
              end
              object mWDJobReviewComments: TcxDBMemo
                Left = 83
                Top = 50
                DataBinding.DataField = 'JobReviewComments'
                DataBinding.DataSource = dsWood
                Properties.ReadOnly = True
                Properties.ScrollBars = ssVertical
                TabOrder = 2
                Height = 55
                Width = 259
              end
            end
          end
          object pnlWDFinal: TJvCaptionPanel
            Left = 0
            Top = 355
            Width = 396
            Height = 87
            Align = alTop
            Buttons = []
            Caption = 'Stage 4 - Finalized'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 4
            object Label285: TLabel
              Left = 17
              Top = 29
              Width = 69
              Height = 13
              Caption = 'Finalized Sales'
            end
            object Label286: TLabel
              Left = 206
              Top = 29
              Width = 23
              Height = 13
              Caption = 'Date'
            end
            object Label287: TLabel
              Left = 192
              Top = 56
              Width = 37
              Height = 13
              Caption = 'Amount'
            end
            object Label347: TLabel
              Left = 99
              Top = 56
              Width = 31
              Height = 13
              Alignment = taRightJustify
              Caption = 'Sq. ft.'
            end
            object edtWDFinalizedBy: TcxDBTextEdit
              Left = 91
              Top = 26
              DataBinding.DataField = 'Finalized_By'
              DataBinding.DataSource = dsWood
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 95
            end
            object edtWDFinalizedDate: TcxDBDateEdit
              Left = 234
              Top = 26
              DataBinding.DataField = 'Finalized_Date'
              DataBinding.DataSource = dsWood
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.ShowTime = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 100
            end
            object edtWDFinalizedAmount: TcxDBCurrencyEdit
              Left = 234
              Top = 53
              DataBinding.DataField = 'Finalized_Amount'
              DataBinding.DataSource = dsWood
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 100
            end
            object edtWDFinalizedSquareFoot: TcxDBCurrencyEdit
              Left = 136
              Top = 53
              DataBinding.DataField = 'Finalized_SquareFoot'
              DataBinding.DataSource = dsWood
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 50
            end
            object btnWDFinalEntry: TButton
              Left = 270
              Top = -1
              Width = 120
              Height = 20
              Caption = 'Wood Finalize Entry'
              TabOrder = 4
              OnClick = btnFLFinalEntryClick
            end
          end
        end
        object JvCaptionPanel22: TJvCaptionPanel
          Left = 1
          Top = 24
          Width = 417
          Height = 145
          Align = alTop
          Buttons = []
          Caption = 'Floor Job Description'
          CaptionPosition = dpTop
          CaptionFont.Charset = DEFAULT_CHARSET
          CaptionFont.Color = clWhite
          CaptionFont.Height = -12
          CaptionFont.Name = 'Tahoma'
          CaptionFont.Style = [fsBold]
          OutlookLook = True
          Resizable = False
          TabOrder = 1
          object Label314: TLabel
            Left = 209
            Top = 1
            Width = 85
            Height = 13
            Alignment = taRightJustify
            Caption = 'Services Provided'
          end
          object mWDDescription: TcxDBMemo
            Left = 1
            Top = 24
            Align = alClient
            DataBinding.DataField = 'Description'
            DataBinding.DataSource = dsWood
            Properties.ScrollBars = ssVertical
            TabOrder = 0
            Height = 114
            Width = 409
          end
        end
        object edtWDServicesProvidedID: TcxDBLookupComboBox
          Left = 301
          Top = 25
          DataBinding.DataField = 'ServicesProvidedID'
          DataBinding.DataSource = dsWood
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsServicesProvided
          TabOrder = 2
          Width = 115
        end
      end
      object pnl7Carpet: TJvCaptionPanel
        Left = 2975
        Top = 0
        Width = 425
        Height = 702
        Align = alLeft
        Buttons = []
        Caption = '                                            Carpet'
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
        object sbCarpet: TScrollBox
          Left = 1
          Top = 169
          Width = 417
          Height = 526
          Align = alClient
          TabOrder = 0
          OnMouseWheel = sbCabinetPRDMouseWheel
          object pnlCPQualifying: TJvCaptionPanel
            Left = 0
            Top = 0
            Width = 396
            Height = 200
            Align = alTop
            Buttons = []
            Caption = 'Stage 1 - Qualifying'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 0
            Visible = False
            object Label296: TLabel
              Left = 55
              Top = 39
              Width = 41
              Height = 13
              Alignment = taRightJustify
              Caption = 'Floor Bid'
              WordWrap = True
            end
            object Label297: TLabel
              Left = 60
              Top = 65
              Width = 36
              Height = 13
              Caption = 'Reason'
            end
            object Label298: TLabel
              Left = 51
              Top = 92
              Width = 45
              Height = 13
              Caption = 'Comment'
            end
            object Label299: TLabel
              Left = 288
              Top = 21
              Width = 12
              Height = 13
              Caption = 'By'
            end
            object Label300: TLabel
              Left = 275
              Top = 39
              Width = 25
              Height = 13
              Caption = 'Login'
            end
            object edtRequestCarpetBid: TcxDBImageComboBox
              Tag = 1
              Left = 102
              Top = 35
              DataBinding.DataField = 'RequestCarpetBid'
              DataBinding.DataSource = dsProductLineBids
              Properties.Alignment.Horz = taCenter
              Properties.Items = <
                item
                  ImageIndex = 0
                end
                item
                  Description = 'Yes'
                  Value = True
                end
                item
                  Description = 'No'
                  Value = False
                end>
              Properties.OnCloseUp = edtFLRequestBidPropertiesCloseUp
              TabOrder = 0
              OnExit = edtFLRequestBidPropertiesCloseUp
              Width = 60
            end
            object edtNoCarpetBidReasonID: TcxDBLookupComboBox
              Tag = 1
              Left = 102
              Top = 62
              DataBinding.DataField = 'NoCarpetBidReasonID'
              DataBinding.DataSource = dsProductLineBids
              Properties.Alignment.Horz = taCenter
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'NoCarpetBidReason'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = dsReasonForNoCarpetBid
              TabOrder = 1
              Width = 185
            end
            object edtCarpetBidComment: TcxDBMemo
              Tag = 1
              Left = 102
              Top = 89
              DataBinding.DataField = 'CarpetBidComment'
              DataBinding.DataSource = dsProductLineBids
              Properties.ScrollBars = ssVertical
              TabOrder = 2
              Height = 101
              Width = 286
            end
            object edtCPLoggedInBy: TcxDBTextEdit
              Left = 303
              Top = 18
              DataBinding.DataField = 'LoggedIn_By'
              DataBinding.DataSource = dsCarpet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 85
            end
            object edtCPLoggedInDate: TcxDBDateEdit
              Left = 303
              Top = 36
              DataBinding.DataField = 'LoggedIn_Date'
              DataBinding.DataSource = dsCarpet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 85
            end
          end
          object pnlCPBid: TJvCaptionPanel
            Left = 0
            Top = 200
            Width = 396
            Height = 195
            Align = alTop
            Buttons = []
            Caption = 'Stage 2 - Bid/Proposal'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 3
            object Label301: TLabel
              Left = 46
              Top = 29
              Width = 40
              Height = 13
              Caption = 'Request'
            end
            object Label302: TLabel
              Left = 206
              Top = 29
              Width = 23
              Height = 13
              Caption = 'Date'
            end
            object Label303: TLabel
              Left = 41
              Top = 56
              Width = 45
              Height = 13
              Caption = 'Complete'
            end
            object Label304: TLabel
              Left = 206
              Top = 56
              Width = 23
              Height = 13
              Caption = 'Date'
            end
            object Label305: TLabel
              Left = 62
              Top = 83
              Width = 24
              Height = 13
              Caption = 'Send'
            end
            object Label306: TLabel
              Left = 206
              Top = 83
              Width = 23
              Height = 13
              Caption = 'Date'
            end
            object Label307: TLabel
              Left = 192
              Top = 110
              Width = 37
              Height = 13
              Caption = 'Amount'
            end
            object Label341: TLabel
              Left = 37
              Top = 110
              Width = 49
              Height = 13
              Alignment = taRightJustify
              Caption = 'Square ft.'
            end
            object Label352: TLabel
              Left = 17
              Top = 164
              Width = 69
              Height = 13
              Caption = 'Price Schedule'
            end
            object edtCPRequestedBy: TcxDBTextEdit
              Left = 91
              Top = 26
              DataBinding.DataField = 'Requested_By'
              DataBinding.DataSource = dsCarpet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 95
            end
            object edtCPRequestedDate: TcxDBDateEdit
              Left = 234
              Top = 26
              DataBinding.DataField = 'Requested_Date'
              DataBinding.DataSource = dsCarpet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.ShowTime = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 100
            end
            object edtCPCompleteBy: TcxDBTextEdit
              Left = 91
              Top = 53
              DataBinding.DataField = 'Complete_By'
              DataBinding.DataSource = dsCarpet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 95
            end
            object edtCPCompleteDate: TcxDBDateEdit
              Left = 234
              Top = 53
              DataBinding.DataField = 'Complete_Date'
              DataBinding.DataSource = dsCarpet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.ShowTime = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 100
            end
            object edtCpBidSentBy: TcxDBTextEdit
              Left = 91
              Top = 80
              DataBinding.DataField = 'BidSent_By'
              DataBinding.DataSource = dsCarpet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 95
            end
            object edtCPBidSentDate: TcxDBDateEdit
              Left = 234
              Top = 80
              DataBinding.DataField = 'BidSent_Date'
              DataBinding.DataSource = dsCarpet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.ShowTime = False
              Properties.OnCloseUp = edtCPBidSentDatePropertiesCloseUp
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              OnExit = edtCPBidSentDatePropertiesCloseUp
              Width = 100
            end
            object edtCPBidSentAmount: TcxDBCurrencyEdit
              Left = 234
              Top = 107
              DataBinding.DataField = 'BidSent_Amount'
              DataBinding.DataSource = dsCarpet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 8
              Width = 100
            end
            object edtCPSquareFootage: TcxDBCurrencyEdit
              Left = 91
              Top = 107
              DataBinding.DataField = 'BidSent_SquareFoot'
              DataBinding.DataSource = dsCarpet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 6
              Width = 55
            end
            object edtCPPriceScheduleID: TcxDBLookupComboBox
              Left = 91
              Top = 161
              DataBinding.DataField = 'PriceScheduleID'
              DataBinding.DataSource = dsCarpet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.ClearKey = 46
              Properties.DropDownWidth = 150
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'Name'
                end>
              Properties.ListOptions.ColumnSorting = False
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = dsCPPriceSchedule
              StyleDisabled.TextColor = clWindowText
              TabOrder = 9
              Width = 200
            end
            object btnCPBidEntry: TButton
              Left = 270
              Top = -1
              Width = 120
              Height = 20
              Caption = 'Carpet Bid Entry'
              TabOrder = 10
              OnClick = btnFLBidEntryClick
            end
            object cxLabel10: TcxLabel
              Left = 55
              Top = 135
              Caption = 'Rev#'
              TabOrder = 11
              Transparent = True
            end
            object edtCPBidRevision: TcxDBCurrencyEdit
              Left = 91
              Top = 134
              DataBinding.DataField = 'BidSent_Revision'
              DataBinding.DataSource = dsCarpet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 7
              Width = 45
            end
          end
          object pnlCPSold: TJvCaptionPanel
            Left = 0
            Top = 395
            Width = 396
            Height = 140
            Align = alTop
            Buttons = []
            Caption = 'Stage 3 - Sold'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 2
            object Label308: TLabel
              Left = 11
              Top = 29
              Width = 75
              Height = 13
              Caption = 'Approved Sales'
            end
            object Label309: TLabel
              Left = 206
              Top = 29
              Width = 23
              Height = 13
              Caption = 'Date'
            end
            object Label310: TLabel
              Left = 192
              Top = 56
              Width = 37
              Height = 13
              Caption = 'Amount'
            end
            object Label348: TLabel
              Left = 99
              Top = 56
              Width = 31
              Height = 13
              Alignment = taRightJustify
              Caption = 'Sq. ft.'
            end
            object lblCPSpecHome: TLabel
              Left = 199
              Top = 83
              Width = 53
              Height = 13
              Caption = 'Spec Home'
            end
            object Label383: TLabel
              Left = 177
              Top = 110
              Width = 60
              Height = 13
              Caption = 'Paid Amount'
            end
            object edtCPSoldBy: TcxDBTextEdit
              Left = 91
              Top = 26
              DataBinding.DataField = 'Sold_By'
              DataBinding.DataSource = dsCarpet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 95
            end
            object edtCPSoldDate: TcxDBDateEdit
              Left = 234
              Top = 26
              DataBinding.DataField = 'Sold_Date'
              DataBinding.DataSource = dsCarpet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.ShowTime = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 100
            end
            object edtCPSoldAmount: TcxDBCurrencyEdit
              Left = 234
              Top = 53
              DataBinding.DataField = 'Sold_Amount'
              DataBinding.DataSource = dsCarpet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 100
            end
            object edtCPSoldRevision: TcxDBCurrencyEdit
              Left = 38
              Top = 53
              DataBinding.DataField = 'Sold_Revision'
              DataBinding.DataSource = dsCarpet
              Enabled = False
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 45
            end
            object cxLabel9: TcxLabel
              Left = 5
              Top = 54
              Caption = 'Rev#'
              TabOrder = 5
              Transparent = True
            end
            object edtCPSoldSquareFoot: TcxDBCurrencyEdit
              Left = 136
              Top = 53
              DataBinding.DataField = 'Sold_SquareFoot'
              DataBinding.DataSource = dsCarpet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 50
            end
            object btnCPSoldEntry: TButton
              Left = 270
              Top = -1
              Width = 120
              Height = 20
              Caption = 'Carpet Sold Entry'
              TabOrder = 6
              OnClick = btnFLSoldEntryClick
            end
            object btnCPMeasure: TButton
              Left = 12
              Top = 80
              Width = 95
              Height = 25
              Caption = 'Measure'
              TabOrder = 7
              OnClick = btnCPMeasureClick
            end
            object lcCPSpecHomeID: TcxDBLookupComboBox
              Left = 258
              Top = 80
              DataBinding.DataField = 'SpecHomeID'
              DataBinding.DataSource = dsCarpet
              Properties.Alignment.Horz = taCenter
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'Description'
                end>
              Properties.ListOptions.GridLines = glNone
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = dsSpecHome
              TabOrder = 8
              OnEnter = lcCPSpecHomeIDEnter
              Width = 124
            end
            object edtCPPaidAmount: TcxCurrencyEdit
              Left = 243
              Top = 107
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 9
              Width = 99
            end
          end
          object pnlCPFinal: TJvCaptionPanel
            Left = 0
            Top = 535
            Width = 396
            Height = 87
            Align = alTop
            Buttons = []
            Caption = 'Stage 4 - Finalized'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 4
            object Label321: TLabel
              Left = 17
              Top = 29
              Width = 69
              Height = 13
              Caption = 'Finalized Sales'
            end
            object Label322: TLabel
              Left = 206
              Top = 29
              Width = 23
              Height = 13
              Caption = 'Date'
            end
            object Label323: TLabel
              Left = 192
              Top = 56
              Width = 37
              Height = 13
              Caption = 'Amount'
            end
            object Label349: TLabel
              Left = 99
              Top = 56
              Width = 31
              Height = 13
              Alignment = taRightJustify
              Caption = 'Sq. ft.'
            end
            object edtCPFinalizedBy: TcxDBTextEdit
              Left = 91
              Top = 26
              DataBinding.DataField = 'Finalized_By'
              DataBinding.DataSource = dsCarpet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 95
            end
            object edtCPFinalizedDate: TcxDBDateEdit
              Left = 234
              Top = 26
              DataBinding.DataField = 'Finalized_Date'
              DataBinding.DataSource = dsCarpet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.ShowTime = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 100
            end
            object edtCPFinalizedAmount: TcxDBCurrencyEdit
              Left = 235
              Top = 53
              DataBinding.DataField = 'Finalized_Amount'
              DataBinding.DataSource = dsCarpet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 100
            end
            object edtCPFinalizedSquareFoot: TcxDBCurrencyEdit
              Left = 136
              Top = 53
              DataBinding.DataField = 'Finalized_SquareFoot'
              DataBinding.DataSource = dsCarpet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 50
            end
            object btnCPFinalEntry: TButton
              Left = 270
              Top = -1
              Width = 120
              Height = 20
              Caption = 'Carpet Finalize Entry'
              TabOrder = 4
              OnClick = btnFLFinalEntryClick
            end
          end
          object pnlCPOperations: TJvCaptionPanel
            Left = 0
            Top = 622
            Width = 396
            Height = 600
            Align = alBottom
            Buttons = []
            Caption = 'Operations'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -13
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 1
            object btnCPOperations: TButton
              Left = 279
              Top = -1
              Width = 107
              Height = 20
              Caption = 'Update'
              TabOrder = 0
              OnClick = btnCPOperationsClick
            end
            object pnlCPStage5: TJvCaptionPanel
              Left = 1
              Top = 24
              Width = 388
              Height = 90
              Align = alTop
              Buttons = []
              Caption = 'Stage 5 - PO Ordered Complete'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -13
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 1
              object Label109: TLabel
                Left = 4
                Top = 61
                Width = 129
                Height = 13
                Alignment = taRightJustify
                Caption = 'Material Ordered Complete'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label258: TLabel
                Left = 248
                Top = 61
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object Label330: TLabel
                Left = 142
                Top = 32
                Width = 73
                Height = 13
                Caption = 'In House Labor'
              end
              object Label331: TLabel
                Left = 248
                Top = 32
                Width = 12
                Height = 13
                Caption = 'By'
              end
              object edtCPOrderCompleteDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 58
                DataBinding.DataField = 'OrderComplete_Date'
                DataBinding.DataSource = dsCarpet
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object btnCPViewPO: TButton
                Left = 5
                Top = 26
                Width = 75
                Height = 25
                Caption = 'View PO'#39's'
                TabOrder = 1
                OnClick = btnCPViewPOClick
              end
              object edtCPOrderCompleteBy: TcxDBTextEdit
                Left = 266
                Top = 58
                DataBinding.DataField = 'OrderComplete_By'
                DataBinding.DataSource = dsCarpet
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
              object cbCPInHouseLabor: TcxDBCheckBox
                Left = 221
                Top = 31
                DataBinding.DataField = 'InHouseLabor'
                DataBinding.DataSource = dsCarpet
                Enabled = False
                Properties.NullStyle = nssUnchecked
                Style.TransparentBorder = False
                StyleDisabled.TextColor = clWindowText
                TabOrder = 3
              end
              object edtCPInHouseBy: TcxDBTextEdit
                Left = 266
                Top = 29
                DataBinding.DataField = 'InHouseBy'
                DataBinding.DataSource = dsCarpet
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 4
                Width = 100
              end
            end
            object pnlCPStage6: TJvCaptionPanel
              Left = 1
              Top = 114
              Width = 388
              Height = 90
              Align = alTop
              Buttons = []
              Caption = 'Stage 6 - Material Received'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -13
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 2
              object Label275: TLabel
                Left = 15
                Top = 57
                Width = 118
                Height = 13
                Alignment = taRightJustify
                Caption = 'Actual Material Received'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label276: TLabel
                Left = 28
                Top = 30
                Width = 105
                Height = 13
                Alignment = taRightJustify
                Caption = 'Sch Material Received'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label277: TLabel
                Left = 248
                Top = 56
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object edtCPMaterialsReceivedDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 54
                DataBinding.DataField = 'Materials_Received_Date'
                DataBinding.DataSource = dsCarpet
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object edtCPMaterialsScheduledDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 27
                DataBinding.DataField = 'MaterialReceivedDate'
                DataBinding.DataSource = dsCPJobSchedule
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 95
              end
              object edtCPMaterialsReceivedBy: TcxDBTextEdit
                Left = 266
                Top = 54
                DataBinding.DataField = 'Materials_Received_By'
                DataBinding.DataSource = dsCarpet
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
            end
            object pnlCPStage7: TJvCaptionPanel
              Left = 1
              Top = 204
              Width = 388
              Height = 90
              Align = alTop
              Buttons = []
              Caption = 'Stage 7 - Material Delivered to Job'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -12
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 3
              object Label278: TLabel
                Left = 11
                Top = 57
                Width = 122
                Height = 13
                Alignment = taRightJustify
                Caption = 'Actual Material Del to Job'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label279: TLabel
                Left = 24
                Top = 30
                Width = 109
                Height = 13
                Alignment = taRightJustify
                Caption = 'Sch Material Del to Job'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label280: TLabel
                Left = 248
                Top = 57
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object edtCPDeliveryInstallComplete: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 53
                DataBinding.DataField = 'DeliveryInstall_Complete'
                DataBinding.DataSource = dsCarpet
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object edtCPMaterialDeliveryDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 26
                DataBinding.DataField = 'MaterialDeliveryDate'
                DataBinding.DataSource = dsCPJobSchedule
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 95
              end
              object edtCPDeliveryInstallBy: TcxDBTextEdit
                Left = 266
                Top = 53
                DataBinding.DataField = 'DeliveryInstall_By'
                DataBinding.DataSource = dsCarpet
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
            end
            object pnlCPStage9: TJvCaptionPanel
              Left = 1
              Top = 384
              Width = 388
              Height = 90
              Align = alTop
              Buttons = []
              Caption = 'Stage 9 - Install Complete'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -13
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 4
              object Label281: TLabel
                Left = 23
                Top = 56
                Width = 110
                Height = 13
                Alignment = taRightJustify
                Caption = 'Actual Install Complete'
              end
              object Label283: TLabel
                Left = 36
                Top = 29
                Width = 97
                Height = 13
                Alignment = taRightJustify
                AutoSize = False
                Caption = 'Sch Install Complete'
              end
              object Label284: TLabel
                Left = 248
                Top = 56
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object edtCPInstallInspectedComplete: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 53
                DataBinding.DataField = 'InstallInspected_Complete'
                DataBinding.DataSource = dsCarpet
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object edtCPInstallCompleteDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 26
                DataBinding.DataField = 'InstallCompleteDate'
                DataBinding.DataSource = dsCPJobSchedule
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 95
              end
              object edtCPInstallInspectedBy: TcxDBTextEdit
                Left = 266
                Top = 53
                DataBinding.DataField = 'InstallInspected_By'
                DataBinding.DataSource = dsCarpet
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
            end
            object pnlCPStage8: TJvCaptionPanel
              Left = 1
              Top = 294
              Width = 388
              Height = 90
              Align = alTop
              Buttons = []
              Caption = 'Stage 8 - Install Start'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -13
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 5
              object Label82: TLabel
                Left = 44
                Top = 56
                Width = 89
                Height = 13
                Alignment = taRightJustify
                Caption = 'Actual Install Start'
              end
              object Label282: TLabel
                Left = 57
                Top = 29
                Width = 76
                Height = 13
                Alignment = taRightJustify
                Caption = 'Sch Install Start'
              end
              object Label140: TLabel
                Left = 248
                Top = 56
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object edtCPActualInstallStartDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 53
                DataBinding.DataField = 'InstallStart_Date'
                DataBinding.DataSource = dsCarpet
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object edtCPInstallStartDate: TcxDBDateEdit
                Tag = 1
                Left = 139
                Top = 26
                DataBinding.DataField = 'InstallStartDate'
                DataBinding.DataSource = dsCPJobSchedule
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 95
              end
              object edtCPInstallStartBy: TcxDBTextEdit
                Left = 266
                Top = 53
                DataBinding.DataField = 'InstallStart_By'
                DataBinding.DataSource = dsCarpet
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 100
              end
            end
            object pnlCPStage10: TJvCaptionPanel
              Left = 1
              Top = 474
              Width = 388
              Height = 119
              Align = alTop
              Buttons = []
              Caption = 'Stage 10 - Job Review'
              CaptionPosition = dpTop
              CaptionFont.Charset = DEFAULT_CHARSET
              CaptionFont.Color = clWhite
              CaptionFont.Height = -13
              CaptionFont.Name = 'Tahoma'
              CaptionFont.Style = [fsBold]
              OutlookLook = True
              Resizable = False
              TabOrder = 6
              object Label370: TLabel
                Left = 22
                Top = 27
                Width = 55
                Height = 13
                Alignment = taRightJustify
                Caption = 'Job Review'
              end
              object Label371: TLabel
                Left = 224
                Top = 27
                Width = 12
                Height = 13
                Alignment = taRightJustify
                Caption = 'By'
              end
              object Label372: TLabel
                Left = 27
                Top = 53
                Width = 50
                Height = 13
                Alignment = taRightJustify
                Caption = 'Comments'
              end
              object edtCPJobReviewDate: TcxDBDateEdit
                Tag = 1
                Left = 83
                Top = 23
                DataBinding.DataField = 'JobReviewDate'
                DataBinding.DataSource = dsCarpet
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 95
              end
              object edtCPJobReviewBy: TcxDBTextEdit
                Left = 242
                Top = 23
                DataBinding.DataField = 'JobReviewBy'
                DataBinding.DataSource = dsCarpet
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 100
              end
              object mCPJobReviewComments: TcxDBMemo
                Left = 83
                Top = 50
                DataBinding.DataField = 'JobReviewComments'
                DataBinding.DataSource = dsCarpet
                Properties.ReadOnly = True
                Properties.ScrollBars = ssVertical
                TabOrder = 2
                Height = 55
                Width = 259
              end
            end
          end
        end
        object JvCaptionPanel29: TJvCaptionPanel
          Left = 1
          Top = 24
          Width = 417
          Height = 145
          Align = alTop
          Buttons = []
          Caption = 'Floor Job Description'
          CaptionPosition = dpTop
          CaptionFont.Charset = DEFAULT_CHARSET
          CaptionFont.Color = clWhite
          CaptionFont.Height = -12
          CaptionFont.Name = 'Tahoma'
          CaptionFont.Style = [fsBold]
          OutlookLook = True
          Resizable = False
          TabOrder = 1
          object Label315: TLabel
            Left = 209
            Top = 1
            Width = 85
            Height = 13
            Alignment = taRightJustify
            Caption = 'Services Provided'
          end
          object mCPDescription: TcxDBMemo
            Left = 1
            Top = 24
            Align = alClient
            DataBinding.DataField = 'Description'
            DataBinding.DataSource = dsCarpet
            Properties.ScrollBars = ssVertical
            TabOrder = 0
            Height = 114
            Width = 409
          end
        end
        object edtCPServicesProvidedID: TcxDBLookupComboBox
          Left = 300
          Top = 25
          DataBinding.DataField = 'ServicesProvidedID'
          DataBinding.DataSource = dsCarpet
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsServicesProvided
          TabOrder = 2
          Width = 115
        end
      end
      object pnl1CabinetCUS: TJvCaptionPanel
        Left = 425
        Top = 0
        Width = 425
        Height = 702
        Align = alLeft
        Buttons = []
        Caption = '                             Cabinets Process (Custom)'
        CaptionColor = clSkyBlue
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 9
        object sbCabinet: TScrollBox
          Left = 1
          Top = 169
          Width = 417
          Height = 526
          VertScrollBar.Position = 379
          VertScrollBar.Smooth = True
          VertScrollBar.Tracking = True
          Align = alClient
          TabOrder = 0
          OnMouseWheel = sbCabinetMouseWheel
          object pnlCabinetQualifyingCUS: TJvCaptionPanel
            Left = 0
            Top = -379
            Width = 396
            Height = 191
            Align = alTop
            Buttons = []
            BorderStyle = bsNone
            Caption = 'Stage 1 - Qualifying'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 8
            object Label49: TLabel
              Left = 7
              Top = 25
              Width = 74
              Height = 13
              Alignment = taRightJustify
              Caption = 'Cabinet Budget'
            end
            object lblBidType: TLabel
              Left = 40
              Top = 52
              Width = 41
              Height = 13
              Alignment = taRightJustify
              Caption = 'Bid Type'
            end
            object lblBidComments: TLabel
              Left = 31
              Top = 106
              Width = 50
              Height = 13
              Alignment = taRightJustify
              Caption = 'Comments'
            end
            object Label50: TLabel
              Left = 293
              Top = 23
              Width = 12
              Height = 13
              Caption = 'By'
            end
            object Label51: TLabel
              Left = 280
              Top = 41
              Width = 25
              Height = 13
              Caption = 'Login'
            end
            object Label52: TLabel
              Left = 19
              Top = 79
              Width = 62
              Height = 13
              Alignment = taRightJustify
              Caption = 'Bid Due Date'
            end
            object edtCabinetBudget: TcxDBCurrencyEdit
              Left = 87
              Top = 22
              DataBinding.DataField = 'CabinetBudget'
              DataBinding.DataSource = dsCabinet
              Properties.DisplayFormat = '$,0;($,0)'
              TabOrder = 0
              Width = 100
            end
            object cbbidlogtype: TcxDBComboBox
              Left = 87
              Top = 49
              DataBinding.DataField = 'bidlogtype'
              DataBinding.DataSource = dsCabinet
              Properties.Alignment.Horz = taCenter
              Properties.DropDownListStyle = lsFixedList
              Properties.Items.Strings = (
                'Draw'
                'LF'
                'LF-Draw')
              TabOrder = 1
              Width = 100
            end
            object mCTLComments: TcxDBMemo
              Left = 87
              Top = 103
              DataBinding.DataField = 'Comments'
              DataBinding.DataSource = dsCabinet
              Properties.ScrollBars = ssVertical
              TabOrder = 3
              Height = 82
              Width = 297
            end
            object edtCabLoggedInBy: TcxDBTextEdit
              Left = 308
              Top = 20
              DataBinding.DataField = 'LoggedInBy'
              DataBinding.DataSource = dsJobInfo
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 85
            end
            object edtCabloggedin: TcxDBDateEdit
              Left = 308
              Top = 38
              DataBinding.DataField = 'loggedin'
              DataBinding.DataSource = dsJobInfo
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              Width = 85
            end
            object edtCabBidDueDate: TcxDBDateEdit
              Left = 87
              Top = 76
              DataBinding.DataField = 'BidDueDate'
              DataBinding.DataSource = dsCabinet
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              TabOrder = 2
              Width = 100
            end
            object btnProductBidsCUS: TButton
              Left = 260
              Top = 69
              Width = 101
              Height = 25
              Caption = 'Product Line Bids'
              TabOrder = 6
              OnClick = btnProductBidsPRDClick
            end
          end
          object pnlCabBidProposalCUS: TJvCaptionPanel
            Left = 0
            Top = -188
            Width = 396
            Height = 128
            Align = alTop
            Buttons = []
            BorderStyle = bsNone
            Caption = 'Stage 2 - Bid/Proposal'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 1
            object Label53: TLabel
              Left = 42
              Top = 25
              Width = 40
              Height = 13
              Caption = 'Bid Date'
            end
            object Label54: TLabel
              Left = 28
              Top = 52
              Width = 54
              Height = 13
              Caption = 'Bid Amount'
            end
            object Label55: TLabel
              Left = 54
              Top = 79
              Width = 28
              Height = 13
              Caption = 'Bid LF'
            end
            object Label56: TLabel
              Left = 209
              Top = 52
              Width = 78
              Height = 13
              Alignment = taRightJustify
              Caption = 'Sales Probability'
              WordWrap = True
            end
            object Label64: TLabel
              Left = 218
              Top = 79
              Width = 69
              Height = 13
              Caption = 'Price Schedule'
            end
            object Label74: TLabel
              Left = 247
              Top = 25
              Width = 40
              Height = 13
              Caption = 'Login By'
            end
            object Label75: TLabel
              Left = 21
              Top = 106
              Width = 61
              Height = 13
              Caption = 'Bid Price / LF'
            end
            object edtCusBidDate: TcxDBDateEdit
              Tag = 2
              Left = 88
              Top = 22
              DataBinding.DataField = 'bidsubmitted'
              DataBinding.DataSource = dsCabinet
              ParentShowHint = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = True
              ShowHint = True
              Style.Color = clWindow
              TabOrder = 0
              OnEnter = edtCusBidDateEnter
              Width = 100
            end
            object edtCusBidAmount: TcxDBCurrencyEdit
              Tag = 2
              Left = 88
              Top = 49
              DataBinding.DataField = 'bidamount'
              DataBinding.DataSource = dsCabinet
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '$,0;($,0)'
              Properties.ReadOnly = True
              Style.Color = clWindow
              TabOrder = 1
              OnEnter = edtCusBidDateEnter
              Width = 100
            end
            object edtCabSalesProbability: TcxDBComboBox
              Left = 293
              Top = 49
              DataBinding.DataField = 'SalesProbability'
              DataBinding.DataSource = dsCabinet
              Properties.Alignment.Horz = taCenter
              Properties.Items.Strings = (
                '1-High'
                '2-Med'
                '3-Low')
              TabOrder = 3
              Width = 100
            end
            object edtCabPriceScheduleID: TcxDBLookupComboBox
              Left = 293
              Top = 76
              DataBinding.DataField = 'PriceScheduleID'
              DataBinding.DataSource = dsCabinet
              Properties.Alignment.Horz = taCenter
              Properties.ClearKey = 46
              Properties.DropDownWidth = 150
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'Name'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = dsCabPriceschedule
              TabOrder = 4
              Width = 100
            end
            object edtCusCabBidBy: TcxDBTextEdit
              Left = 293
              Top = 22
              DataBinding.DataField = 'BidBy'
              DataBinding.DataSource = dsJobInfo
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              Width = 100
            end
            object edtCusBidPricePerLF: TcxCurrencyEdit
              Left = 88
              Top = 103
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 6
              Width = 100
            end
            object edtCusBidLF: TcxDBCurrencyEdit
              Left = 88
              Top = 76
              DataBinding.DataField = 'LFbid'
              DataBinding.DataSource = dsCabinet
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0'
              TabOrder = 2
              OnEnter = edtCusBidDateEnter
              Width = 100
            end
          end
          object pnlCabFinal: TJvCaptionPanel
            Left = 0
            Top = 1069
            Width = 396
            Height = 289
            Align = alTop
            Buttons = []
            BorderStyle = bsNone
            Caption = 'Stage 4 - Finalized'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 2
            ExplicitTop = 1043
            object gbCabSalesEngineering: TGroupBox
              Left = 1
              Top = 24
              Width = 394
              Height = 81
              Align = alTop
              Caption = 'Sales Engineering'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object Label76: TLabel
                Left = 35
                Top = 19
                Width = 110
                Height = 13
                Alignment = taRightJustify
                Caption = 'Green Folder Complete'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label105: TLabel
                Left = 27
                Top = 46
                Width = 119
                Height = 13
                Alignment = taRightJustify
                Caption = 'Committed Delivery Date'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object edtCabGreenFolderCompleted: TcxDBDateEdit
                Left = 151
                Top = 16
                DataBinding.DataField = 'Green_Folder_Completed'
                DataBinding.DataSource = dsCabinet
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 125
              end
              object edtCabCommittedDeliveryDate1: TcxDBDateEdit
                Left = 152
                Top = 43
                DataBinding.DataField = 'Committed_Delivery_Date'
                DataBinding.DataSource = dsCabinet
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 125
              end
            end
            object gbCabManufacturing: TGroupBox
              Left = 1
              Top = 105
              Width = 394
              Height = 104
              Align = alTop
              Caption = 'Manufacturing'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              object Label106: TLabel
                Left = 79
                Top = 19
                Width = 67
                Height = 13
                Alignment = taRightJustify
                Caption = 'Finalized Date'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label130: TLabel
                Left = 65
                Top = 46
                Width = 81
                Height = 13
                Alignment = taRightJustify
                Caption = 'Finalized Amount'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label131: TLabel
                Left = 50
                Top = 73
                Width = 96
                Height = 13
                Alignment = taRightJustify
                Caption = 'Manufacturing Start'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object edtFinalizedSales: TcxDBDateEdit
                Left = 152
                Top = 16
                DataBinding.DataField = 'Finalized_Sales'
                DataBinding.DataSource = dsCabinet
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 125
              end
              object edtCabFinalizedSalesAmount: TcxDBCurrencyEdit
                Left = 152
                Top = 43
                DataBinding.DataField = 'Finalized_Sales_Amount'
                DataBinding.DataSource = dsCabinet
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 0
                Properties.DisplayFormat = '$,0;($,0)'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 125
              end
              object edtCabMfgStart: TcxDBDateEdit
                Left = 152
                Top = 70
                DataBinding.DataField = 'Mfg_Start'
                DataBinding.DataSource = dsCabinet
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 125
              end
            end
            object gbCabStorage: TGroupBox
              Left = 1
              Top = 209
              Width = 394
              Height = 72
              Align = alTop
              Caption = 'Storage'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              object Label133: TLabel
                Left = 29
                Top = 20
                Width = 117
                Height = 13
                Alignment = taRightJustify
                Caption = 'Manufacturing Complete'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label134: TLabel
                Left = 27
                Top = 47
                Width = 119
                Height = 13
                Alignment = taRightJustify
                Caption = 'Committed Delivery Date'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object edtCabClosedbyMfg: TcxDBDateEdit
                Left = 152
                Top = 17
                DataBinding.DataField = 'Closed_by_Mfg'
                DataBinding.DataSource = dsCabinet
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 125
              end
              object edtCabCommittedDeliveryDate2: TcxDBDateEdit
                Left = 152
                Top = 44
                DataBinding.DataField = 'Committed_Delivery_Date'
                DataBinding.DataSource = dsCabinet
                Enabled = False
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -11
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 125
              end
            end
          end
          object pnlCabSoldCUS: TJvCaptionPanel
            Left = 0
            Top = -60
            Width = 396
            Height = 130
            Align = alTop
            Buttons = []
            BorderStyle = bsNone
            Caption = 'Stage 3 - Sold'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 0
            object Label135: TLabel
              Left = 100
              Top = 25
              Width = 46
              Height = 13
              Caption = 'Sold Date'
            end
            object Label169: TLabel
              Left = 86
              Top = 52
              Width = 60
              Height = 13
              Caption = 'Sold Amount'
            end
            object Label335: TLabel
              Left = 28
              Top = 79
              Width = 118
              Height = 13
              Alignment = taRightJustify
              Caption = 'Design Deposit Received'
              WordWrap = True
            end
            object Label337: TLabel
              Left = 35
              Top = 106
              Width = 111
              Height = 13
              Alignment = taRightJustify
              Caption = 'Design Deposit Amount'
              WordWrap = True
            end
            object edtCabSoldDate: TcxDBDateEdit
              Tag = 1
              Left = 152
              Top = 22
              DataBinding.DataField = 'Approved_Sales'
              DataBinding.DataSource = dsCabinet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              Properties.ReadOnly = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              OnEnter = edtCabSoldDateEnter
              Width = 125
            end
            object edtCabSoldAmount: TcxDBCurrencyEdit
              Tag = 1
              Left = 152
              Top = 49
              DataBinding.DataField = 'Sales_amount'
              DataBinding.DataSource = dsCabinet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 125
            end
            object edtCabDesignDeposit: TcxDBDateEdit
              Tag = 1
              Left = 152
              Top = 76
              DataBinding.DataField = 'Design_Deposit_Received'
              DataBinding.DataSource = dsCabinet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 125
            end
            object cbDesignDeposit: TcxDBCheckBox
              Left = 285
              Top = 78
              Caption = 'N/A'
              DataBinding.DataField = 'DesignDeposit_NA'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              Enabled = False
              Properties.NullStyle = nssUnchecked
              Style.TransparentBorder = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
            end
            object edtCabDesignDepositAmount: TcxDBCurrencyEdit
              Tag = 1
              Left = 152
              Top = 103
              DataBinding.DataField = 'Design_Deposit_Amount'
              DataBinding.DataSource = dsCabinet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 125
            end
          end
          object pnlCabAccountsReceivable: TJvCaptionPanel
            Left = 0
            Top = 1438
            Width = 396
            Height = 241
            Align = alBottom
            Buttons = []
            BorderStyle = bsNone
            Caption = 'Stage 6 - Accounts Receivable'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 3
            ExplicitTop = 1411
            object Label338: TLabel
              Left = 70
              Top = 28
              Width = 80
              Height = 13
              Alignment = taRightJustify
              Caption = 'Deposit Invoiced'
            end
            object Label401: TLabel
              Left = 67
              Top = 55
              Width = 83
              Height = 13
              Alignment = taRightJustify
              Caption = 'Deposit Received'
            end
            object Label402: TLabel
              Left = 90
              Top = 109
              Width = 60
              Height = 13
              Alignment = taRightJustify
              Caption = 'PreLien Sent'
            end
            object Label403: TLabel
              Left = 97
              Top = 136
              Width = 53
              Height = 13
              Alignment = taRightJustify
              Caption = 'PreBill Sent'
            end
            object Label404: TLabel
              Left = 90
              Top = 163
              Width = 60
              Height = 13
              Alignment = taRightJustify
              Caption = 'Final Invoice'
            end
            object Label405: TLabel
              Left = 58
              Top = 190
              Width = 92
              Height = 13
              Alignment = taRightJustify
              Caption = 'Closed By Payment'
            end
            object Label406: TLabel
              Left = 71
              Top = 217
              Width = 47
              Height = 13
              Alignment = taRightJustify
              Caption = 'Closed By'
            end
            object Label3: TLabel
              Left = 74
              Top = 82
              Width = 76
              Height = 13
              Alignment = taRightJustify
              Caption = 'Deposit Amount'
            end
            object edtCabDepositInvoiced: TcxDBDateEdit
              Tag = 1
              Left = 156
              Top = 25
              DataBinding.DataField = 'Deposit_Invoiced'
              DataBinding.DataSource = dsCabinet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 121
            end
            object edtCabDepositReceived: TcxDBDateEdit
              Tag = 1
              Left = 156
              Top = 52
              DataBinding.DataField = 'Deposit_Received'
              DataBinding.DataSource = dsCabinet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 121
            end
            object edtCabPreLienSent: TcxDBDateEdit
              Tag = 1
              Left = 156
              Top = 106
              DataBinding.DataField = 'PreLien_Sent'
              DataBinding.DataSource = dsCabinet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 121
            end
            object edtCabPreBillSent: TcxDBDateEdit
              Tag = 1
              Left = 156
              Top = 133
              DataBinding.DataField = 'PreBill_Sent'
              DataBinding.DataSource = dsCabinet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 121
            end
            object edtCabFinalInvoice: TcxDBDateEdit
              Tag = 1
              Left = 156
              Top = 160
              DataBinding.DataField = 'Final_Invoice'
              DataBinding.DataSource = dsCabinet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 121
            end
            object edtCabClosedByPayment: TcxDBDateEdit
              Tag = 1
              Left = 156
              Top = 187
              DataBinding.DataField = 'Closed_By_Payment'
              DataBinding.DataSource = dsCabinet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              Width = 121
            end
            object edtCabClosedByPaymentUser: TcxDBTextEdit
              Left = 124
              Top = 214
              DataBinding.DataField = 'ClosedByPaymentUser'
              DataBinding.DataSource = dsCabinet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              StyleDisabled.TextColor = clWindowText
              TabOrder = 6
              Width = 75
            end
            object edtCabClosedByPaymentDate: TcxDBDateEdit
              Tag = 1
              Left = 202
              Top = 214
              DataBinding.DataField = 'ClosedByPaymentDate'
              DataBinding.DataSource = dsCabinet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 7
              Width = 75
            end
            object edtCabDepositAmount: TcxDBCurrencyEdit
              Left = 156
              Top = 79
              DataBinding.DataField = 'Deposit_Amount'
              DataBinding.DataSource = dsCabinet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 8
              Width = 121
            end
          end
          object pnlCabDelivery: TJvCaptionPanel
            Left = 0
            Top = 1358
            Width = 396
            Height = 79
            Align = alTop
            Buttons = []
            BorderStyle = bsNone
            Caption = 'Stage 5 - Delivery'
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clWhite
            CaptionFont.Height = -12
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 4
            ExplicitTop = 1332
            object Label407: TLabel
              Left = 82
              Top = 27
              Width = 64
              Height = 13
              Alignment = taRightJustify
              Caption = 'Shipped Date'
            end
            object Label408: TLabel
              Left = 40
              Top = 54
              Width = 106
              Height = 13
              Alignment = taRightJustify
              Caption = 'Install Scorecard Date'
            end
            object edtCabShipped: TcxDBDateEdit
              Left = 152
              Top = 24
              DataBinding.DataField = 'Shipped'
              DataBinding.DataSource = dsCabinet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 125
            end
            object edtInstallScorecardDate: TcxDBDateEdit
              Left = 152
              Top = 51
              DataBinding.DataField = 'InstallScorecardDate'
              DataBinding.DataSource = dsCabinet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 125
            end
          end
          object gbPreliminaryDesign: TGroupBox
            Left = 0
            Top = 384
            Width = 396
            Height = 70
            Align = alTop
            Caption = '  Preliminary Design'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 5
            ExplicitTop = 358
            object Label409: TLabel
              Left = 63
              Top = 18
              Width = 82
              Height = 13
              Alignment = taRightJustify
              Caption = 'Prelim Appliances'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              WordWrap = True
            end
            object Label410: TLabel
              Left = 70
              Top = 45
              Width = 75
              Height = 13
              Alignment = taRightJustify
              Caption = 'Prelim Drawings'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              WordWrap = True
            end
            object edtCabPrelimAppliances: TcxDBDateEdit
              Left = 151
              Top = 15
              DataBinding.DataField = 'PrelimApp_Date'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 125
            end
            object cbPrelimAppliances: TcxDBCheckBox
              Left = 285
              Top = 17
              Caption = 'N/A'
              DataBinding.DataField = 'PrelimApp_NA'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              TabOrder = 1
            end
            object edtCabPrelimDrawings: TcxDBDateEdit
              Left = 152
              Top = 42
              DataBinding.DataField = 'PrelimDraw_Date'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 2
              Width = 125
            end
          end
          object gbFinalDesign: TGroupBox
            Left = 0
            Top = 454
            Width = 396
            Height = 362
            Align = alTop
            Caption = '  Final Design'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 6
            ExplicitTop = 428
            object Label411: TLabel
              Left = 75
              Top = 18
              Width = 70
              Height = 13
              Alignment = taRightJustify
              Caption = 'Initial Measure'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label412: TLabel
              Left = 44
              Top = 45
              Width = 101
              Height = 13
              Alignment = taRightJustify
              Caption = 'Appliances Approved'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label413: TLabel
              Left = 45
              Top = 72
              Width = 100
              Height = 13
              Alignment = taRightJustify
              Caption = 'Sink Specs Approved'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label414: TLabel
              Left = 40
              Top = 99
              Width = 105
              Height = 13
              Alignment = taRightJustify
              Caption = 'Countertop Approved'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label415: TLabel
              Left = 7
              Top = 231
              Width = 138
              Height = 13
              Alignment = taRightJustify
              Caption = 'Cabinet Selections Approved'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label416: TLabel
              Left = 45
              Top = 258
              Width = 100
              Height = 13
              Alignment = taRightJustify
              Caption = 'Custom Finish Pricing'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label417: TLabel
              Left = 34
              Top = 285
              Width = 111
              Height = 13
              Alignment = taRightJustify
              Caption = 'Custom Material Pricing'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label418: TLabel
              Left = 79
              Top = 312
              Width = 66
              Height = 13
              Alignment = taRightJustify
              Caption = 'Custom Apps '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label419: TLabel
              Left = 41
              Top = 339
              Width = 104
              Height = 13
              Alignment = taRightJustify
              Caption = 'Submit Final Drawings'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label420: TLabel
              Left = 56
              Top = 126
              Width = 88
              Height = 13
              Alignment = taRightJustify
              Caption = 'Flooring Approved'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label421: TLabel
              Left = 78
              Top = 153
              Width = 66
              Height = 13
              Alignment = taRightJustify
              Caption = 'Tile Approved'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label422: TLabel
              Left = 69
              Top = 177
              Width = 78
              Height = 13
              Alignment = taRightJustify
              Caption = 'Wood Approved'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label423: TLabel
              Left = 61
              Top = 204
              Width = 83
              Height = 13
              Alignment = taRightJustify
              Caption = 'Carpet Approved'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtCabBlackBook: TcxDBDateEdit
              Tag = 1
              Left = 152
              Top = 15
              DataBinding.DataField = 'sales_Field_Measure'
              DataBinding.DataSource = dsCabinet
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 125
            end
            object edtAppSpecs: TcxDBDateEdit
              Left = 152
              Top = 42
              DataBinding.DataField = 'AppSpec_Date'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 125
            end
            object cbAppSpecs: TcxDBCheckBox
              Left = 285
              Top = 44
              Caption = 'N/A'
              DataBinding.DataField = 'AppSpec_NA'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              TabOrder = 2
            end
            object edtSinkSpecs: TcxDBDateEdit
              Left = 152
              Top = 69
              DataBinding.DataField = 'SinkSpec_Date'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 3
              Width = 125
            end
            object cbSinkSpecs: TcxDBCheckBox
              Left = 285
              Top = 71
              Caption = 'N/A'
              DataBinding.DataField = 'SinkSpec_NA'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              TabOrder = 4
            end
            object edtCounters: TcxDBDateEdit
              Left = 152
              Top = 96
              DataBinding.DataField = 'Counter_Date'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 5
              Width = 125
            end
            object cbCounters: TcxDBCheckBox
              Left = 285
              Top = 97
              Caption = 'N/A'
              DataBinding.DataField = 'Counter_NA'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              TabOrder = 6
            end
            object dbCabSelect: TcxDBDateEdit
              Left = 152
              Top = 228
              DataBinding.DataField = 'CabSelect_Date'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 9
              Width = 125
            end
            object edtCustFinishPrice: TcxDBDateEdit
              Left = 152
              Top = 255
              DataBinding.DataField = 'CustFinishPrice_Date'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 10
              Width = 125
            end
            object cbCustFinishPrice: TcxDBCheckBox
              Left = 285
              Top = 255
              Caption = 'N/A'
              DataBinding.DataField = 'CustFinishPrice_NA'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              TabOrder = 11
            end
            object edtCustMatPrice: TcxDBDateEdit
              Left = 152
              Top = 282
              DataBinding.DataField = 'CustMatPrice_Date'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 12
              Width = 125
            end
            object cbCustMatPrice: TcxDBCheckBox
              Left = 285
              Top = 283
              Caption = 'N/A'
              DataBinding.DataField = 'CustMatPrice_NA'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              TabOrder = 13
            end
            object edtCustomApps: TcxDBDateEdit
              Left = 152
              Top = 309
              DataBinding.DataField = 'CustomApp_Date'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 14
              Width = 125
            end
            object cbCustomApps: TcxDBCheckBox
              Left = 285
              Top = 310
              Caption = 'N/A'
              DataBinding.DataField = 'CustomApp_NA'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              TabOrder = 15
            end
            object dbSubmitFinal: TcxDBDateEdit
              Left = 152
              Top = 336
              DataBinding.DataField = 'SubmitFinal_Date'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 16
              Width = 125
            end
            object edtFloorDate: TcxDBDateEdit
              Left = 151
              Top = 123
              DataBinding.DataField = 'Floor_Date'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 7
              Width = 125
            end
            object cbFloorNA: TcxDBCheckBox
              Left = 285
              Top = 125
              Caption = 'N/A'
              DataBinding.DataField = 'Floor_NA'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              TabOrder = 8
            end
            object edtTileDate: TcxDBDateEdit
              Left = 151
              Top = 150
              DataBinding.DataField = 'Tile_Date'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 17
              Width = 125
            end
            object cbTileNA: TcxDBCheckBox
              Left = 285
              Top = 151
              Caption = 'N/A'
              DataBinding.DataField = 'Tile_NA'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              TabOrder = 18
            end
            object edtWoodDate: TcxDBDateEdit
              Left = 153
              Top = 175
              DataBinding.DataField = 'Wood_Date'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 19
              Width = 125
            end
            object cbWoodNA: TcxDBCheckBox
              Left = 285
              Top = 176
              Caption = 'N/A'
              DataBinding.DataField = 'Wood_NA'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              TabOrder = 20
            end
            object edtCarpetDate: TcxDBDateEdit
              Left = 151
              Top = 202
              DataBinding.DataField = 'Carpet_Date'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 21
              Width = 125
            end
            object cbCarpetNA: TcxDBCheckBox
              Left = 285
              Top = 205
              Caption = 'N/A'
              DataBinding.DataField = 'Carpet_NA'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              TabOrder = 22
            end
          end
          object gbFinalApproval: TGroupBox
            Left = 0
            Top = 816
            Width = 396
            Height = 253
            Align = alTop
            Caption = '  Final Approval'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 7
            ExplicitTop = 790
            object Label424: TLabel
              Left = 80
              Top = 18
              Width = 66
              Height = 13
              Alignment = taRightJustify
              Caption = 'Final Measure'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label425: TLabel
              Left = 60
              Top = 44
              Width = 86
              Height = 13
              Alignment = taRightJustify
              Caption = 'Job Site Concerns'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label426: TLabel
              Left = 66
              Top = 70
              Width = 80
              Height = 13
              Alignment = taRightJustify
              Caption = 'Deposit Invoiced'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label427: TLabel
              Left = 63
              Top = 97
              Width = 83
              Height = 13
              Alignment = taRightJustify
              Caption = 'Deposit Received'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label428: TLabel
              Left = 58
              Top = 123
              Width = 88
              Height = 13
              Alignment = taRightJustify
              Caption = 'Finalized Drawings'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label429: TLabel
              Left = 60
              Top = 149
              Width = 86
              Height = 13
              Alignment = taRightJustify
              Caption = 'Finalized Contract'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label430: TLabel
              Left = 30
              Top = 176
              Width = 116
              Height = 13
              Alignment = taRightJustify
              Caption = 'Custom Finish Approved'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label431: TLabel
              Left = 11
              Top = 203
              Width = 135
              Height = 13
              Alignment = taRightJustify
              Caption = 'Customer Supplied Materials'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label432: TLabel
              Left = 56
              Top = 230
              Width = 89
              Height = 13
              Alignment = taRightJustify
              Caption = 'Appliance Provider'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbFinalMeasure: TcxDBDateEdit
              Tag = 1
              Left = 152
              Top = 15
              DataBinding.DataField = 'final_Field_Measure'
              DataBinding.DataSource = dsCabinet
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 125
            end
            object edtSiteConcerns: TcxDBDateEdit
              Left = 152
              Top = 41
              DataBinding.DataField = 'SiteConcerns_Date'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 125
            end
            object cbSiteConcerns: TcxDBCheckBox
              Left = 285
              Top = 43
              Caption = 'N/A'
              DataBinding.DataField = 'SiteConcerns_NA'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              Enabled = False
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
            end
            object dbDepositInvoiced: TcxDBDateEdit
              Tag = 1
              Left = 152
              Top = 67
              DataBinding.DataField = 'Deposit_Invoiced'
              DataBinding.DataSource = dsCabinet
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 125
            end
            object dbDeposits: TcxDBDateEdit
              Tag = 1
              Left = 152
              Top = 94
              DataBinding.DataField = 'deposit_received'
              DataBinding.DataSource = dsCabinet
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 125
            end
            object dbFinalDraw: TcxDBDateEdit
              Left = 152
              Top = 120
              DataBinding.DataField = 'FinalDraw_Date'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              Width = 125
            end
            object dbFinalContract: TcxDBDateEdit
              Left = 152
              Top = 146
              DataBinding.DataField = 'FinalContract_Date'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 6
              Width = 125
            end
            object edtCustFinishApprove: TcxDBDateEdit
              Left = 152
              Top = 173
              DataBinding.DataField = 'CustFinishApprove_Date'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 7
              Width = 125
            end
            object cbCustFinishApprove: TcxDBCheckBox
              Left = 285
              Top = 173
              Caption = 'N/A'
              DataBinding.DataField = 'CustFinishApprove_NA'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              Enabled = False
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 8
            end
            object edtCustSuppliedMat: TcxDBDateEdit
              Left = 152
              Top = 200
              DataBinding.DataField = 'CustSuppliedMat_Date'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DateButtons = [btnClear, btnToday]
              Properties.DisplayFormat = 'mm/dd/yy'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 9
              Width = 125
            end
            object cbCustSuppliedMat: TcxDBCheckBox
              Left = 285
              Top = 201
              Caption = 'N/A'
              DataBinding.DataField = 'CustSuppliedMat_NA'
              DataBinding.DataSource = dsPCJobDataCustomProcess
              Enabled = False
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 10
            end
            object edtApplianceProvider: TcxDBLookupComboBox
              Left = 152
              Top = 227
              DataBinding.DataField = 'ApplianceProviderID'
              DataBinding.DataSource = dsCabinet
              Properties.Alignment.Horz = taCenter
              Properties.DropDownListStyle = lsEditList
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'Name'
                end>
              Properties.ListSource = dsApplianceProvider
              Style.TextStyle = []
              TabOrder = 11
              Width = 125
            end
          end
          object gbSalesMeasure: TGroupBox
            Left = 0
            Top = 70
            Width = 396
            Height = 314
            Align = alTop
            Caption = 'Sales Measure'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 9
            object Label5: TLabel
              Left = 73
              Top = 23
              Width = 92
              Height = 13
              Alignment = taRightJustify
              Caption = 'Ready for Measure'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label6: TLabel
              Left = 142
              Top = 49
              Width = 23
              Height = 13
              Alignment = taRightJustify
              Caption = 'Date'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label8: TLabel
              Left = 153
              Top = 78
              Width = 12
              Height = 13
              Alignment = taRightJustify
              Caption = 'By'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label9: TLabel
              Left = 55
              Top = 117
              Width = 110
              Height = 13
              Alignment = taRightJustify
              Caption = 'Scheduled for Measure'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label10: TLabel
              Left = 52
              Top = 146
              Width = 113
              Height = 13
              Alignment = taRightJustify
              Caption = 'First Measure Complete'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label11: TLabel
              Left = 46
              Top = 172
              Width = 119
              Height = 13
              Alignment = taRightJustify
              Caption = 'Second Measure Needed'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label12: TLabel
              Left = 8
              Top = 222
              Width = 157
              Height = 13
              Alignment = taRightJustify
              Caption = 'Second Scheduled Measure Date'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label13: TLabel
              Left = 6
              Top = 251
              Width = 159
              Height = 13
              Alignment = taRightJustify
              Caption = 'Second Measure Completed Date'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label14: TLabel
              Left = 74
              Top = 288
              Width = 91
              Height = 13
              Alignment = taRightJustify
              Caption = 'Final Field Measure'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label15: TLabel
              Left = 52
              Top = 196
              Width = 113
              Height = 13
              Alignment = taRightJustify
              Caption = 'Ready for 2nd Measure'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object ckSecondMeasureNeeded: TcxDBCheckBox
              Left = 171
              Top = 170
              DataBinding.DataField = 'SecondMeasureNeeded'
              DataBinding.DataSource = dsJobFieldMeasure
              Enabled = False
              Properties.NullStyle = nssUnchecked
              Style.TransparentBorder = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
            end
            object edtReadyForMeasureDate: TcxDBDateEdit
              Left = 171
              Top = 44
              DataBinding.DataField = 'ReadyForMeasureDate'
              DataBinding.DataSource = dsJobFieldMeasure
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yyyy'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -12
              Style.Font.Name = 'Segoe UI'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 121
            end
            object edtScheduledForMeasure: TcxDBDateEdit
              Left = 171
              Top = 112
              DataBinding.DataField = 'ScheduledForMeasure'
              DataBinding.DataSource = dsJobFieldMeasure
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yyyy'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -12
              Style.Font.Name = 'Segoe UI'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 121
            end
            object edtFirstMeasureCompleted: TcxDBDateEdit
              Left = 171
              Top = 141
              DataBinding.DataField = 'FirstMeasureCompleted'
              DataBinding.DataSource = dsJobFieldMeasure
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yyyy'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -12
              Style.Font.Name = 'Segoe UI'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              Width = 121
            end
            object edtSecondScheduledMeasureDate: TcxDBDateEdit
              Left = 171
              Top = 217
              DataBinding.DataField = 'SecondScheduledMeasureDate'
              DataBinding.DataSource = dsJobFieldMeasure
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yyyy'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -12
              Style.Font.Name = 'Segoe UI'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 121
            end
            object edtSecondMeasureCompletedDate: TcxDBDateEdit
              Left = 171
              Top = 246
              DataBinding.DataField = 'SecondMeasureCompletedDate'
              DataBinding.DataSource = dsJobFieldMeasure
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yyyy'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -12
              Style.Font.Name = 'Segoe UI'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              Width = 121
            end
            object edtReadyForMeasureBy: TcxDBTextEdit
              Left = 171
              Top = 73
              DataBinding.DataField = 'ReadyForMeasureBy'
              DataBinding.DataSource = dsJobFieldMeasure
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -12
              Style.Font.Name = 'Segoe UI'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 6
              Width = 121
            end
            object edtFinalFieldMeasure: TcxDBDateEdit
              Left = 171
              Top = 283
              DataBinding.DataField = 'FinalFieldMeasure'
              DataBinding.DataSource = dsJobInfo
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yyyy'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -12
              Style.Font.Name = 'Segoe UI'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clWindowText
              TabOrder = 7
              Width = 121
            end
            object ckReadyForMeasure: TcxCheckBox
              Left = 171
              Top = 21
              Properties.OnEditValueChanged = ckReadyForMeasurePropertiesEditValueChanged
              Style.TransparentBorder = False
              TabOrder = 8
            end
            object ckReadyForSecondMeasure: TcxDBCheckBox
              Left = 171
              Top = 194
              DataBinding.DataField = 'ReadyForSecondMeasure'
              DataBinding.DataSource = dsJobFieldMeasure
              Enabled = False
              Properties.NullStyle = nssUnchecked
              Style.TransparentBorder = False
              StyleDisabled.TextColor = clWindowText
              TabOrder = 9
            end
          end
        end
        object pnlCabJobDescriptionCUS: TJvCaptionPanel
          Left = 1
          Top = 24
          Width = 417
          Height = 145
          Align = alTop
          Buttons = []
          Caption = 'Cabinet Job Description'
          CaptionPosition = dpTop
          CaptionFont.Charset = DEFAULT_CHARSET
          CaptionFont.Color = clWhite
          CaptionFont.Height = -12
          CaptionFont.Name = 'Tahoma'
          CaptionFont.Style = [fsBold]
          OutlookLook = True
          Resizable = False
          TabOrder = 1
          object edtCabDescription: TcxDBMemo
            Left = 1
            Top = 24
            Align = alClient
            DataBinding.DataField = 'Description'
            DataBinding.DataSource = dsCabinet
            ParentShowHint = False
            Properties.ScrollBars = ssVertical
            ShowHint = False
            TabOrder = 0
            Height = 114
            Width = 409
          end
        end
      end
    end
  end
  object pnlContactsFollowUps: TPanel
    Left = 0
    Top = 212
    Width = 1125
    Height = 723
    Align = alClient
    TabOrder = 1
    object pnlContacts: TJvCaptionPanel
      Left = 1
      Top = 257
      Width = 1123
      Height = 134
      Align = alTop
      Buttons = []
      BorderStyle = bsNone
      Caption = 'Job Contacts'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 2
      object grdJobContacts: TcxGrid
        Left = 1
        Top = 24
        Width = 1121
        Height = 109
        Align = alClient
        TabOrder = 0
        object tvJobContacts: TcxGridDBTableView
          PopupMenu = pmClearContacts
          OnDblClick = tvJobContactsDblClick
          OnEditing = tvJobContactsEditing
          DataController.DataSource = dsJobContacts
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnSorting = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Inserting = False
          OptionsView.GroupByBox = False
          Styles.ContentOdd = dmProductLines.styOdd
          object tvJobContactsJobID: TcxGridDBColumn
            DataBinding.FieldName = 'JobID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 62
          end
          object tvJobContactsID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
          end
          object tvJobContactsRoleType: TcxGridDBColumn
            Caption = 'Role'
            DataBinding.FieldName = 'RoleType'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 120
          end
          object tvJobContactsFirst_Name: TcxGridDBColumn
            Caption = 'First Name'
            DataBinding.FieldName = 'First_Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 150
          end
          object tvJobContactsLast_Name: TcxGridDBColumn
            Caption = 'Last Name'
            DataBinding.FieldName = 'Last_Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 150
          end
          object tvJobContactsPhone: TcxGridDBColumn
            Caption = 'Office'
            DataBinding.FieldName = 'Phone'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 130
          end
          object tvJobContactsCell: TcxGridDBColumn
            DataBinding.FieldName = 'Cell'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 130
          end
          object tvJobContactsEmail: TcxGridDBColumn
            DataBinding.FieldName = 'Email'
            PropertiesClassName = 'TcxHyperLinkEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            Properties.Prefix = 'mailto:'
            HeaderAlignmentHorz = taCenter
            Width = 225
          end
          object tvJobContactsName: TcxGridDBColumn
            DataBinding.FieldName = 'Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 119
          end
          object tvJobContactsTitle: TcxGridDBColumn
            DataBinding.FieldName = 'Title'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 145
          end
          object tvJobContactsSort: TcxGridDBColumn
            DataBinding.FieldName = 'Sort'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 33
          end
        end
        object lvJobContacts: TcxGridLevel
          GridView = tvJobContacts
        end
      end
    end
    object pnlBillingContact: TJvCaptionPanel
      Left = 1
      Top = 391
      Width = 1123
      Height = 120
      Align = alTop
      Buttons = []
      Caption = 'Billing Contact (Send Billing To)'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object grdBillContact: TcxGrid
        Left = 1
        Top = 24
        Width = 1115
        Height = 89
        Align = alClient
        TabOrder = 0
        object tvBillContact: TcxGridDBTableView
          PopupMenu = pmClearBillContact
          OnDblClick = tvBillContactDblClick
          OnEditing = tvBillContactEditing
          DataController.DataSource = dsBillingContacts
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnSorting = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Inserting = False
          OptionsView.NoDataToDisplayInfoText = 'Billing Contact not Assigned'
          OptionsView.GroupByBox = False
          OptionsView.Header = False
          Styles.ContentOdd = dmProductLines.styOdd
          object tvBillContactID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
          end
          object tvBillContactRoleType: TcxGridDBColumn
            Caption = 'Role'
            DataBinding.FieldName = 'RoleType'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 120
          end
          object tvBillContactFirstName: TcxGridDBColumn
            Caption = 'First Name'
            DataBinding.FieldName = 'First_Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 150
          end
          object tvBillContactLastName: TcxGridDBColumn
            Caption = 'Last Name'
            DataBinding.FieldName = 'Last_Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 150
          end
          object tvBillContactPhone: TcxGridDBColumn
            Caption = 'Office'
            DataBinding.FieldName = 'Phone'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 130
          end
          object tvBillContactCell: TcxGridDBColumn
            DataBinding.FieldName = 'Cell'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 130
          end
          object tvBillContactEmail: TcxGridDBColumn
            DataBinding.FieldName = 'Email'
            PropertiesClassName = 'TcxHyperLinkEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            Properties.Prefix = 'mailto:'
            HeaderAlignmentHorz = taCenter
            Width = 225
          end
          object tvBillContactName: TcxGridDBColumn
            DataBinding.FieldName = 'Name'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 119
          end
          object tvBillContactTitle: TcxGridDBColumn
            DataBinding.FieldName = 'Title'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 145
          end
        end
        object lvBillContact: TcxGridLevel
          GridView = tvBillContact
        end
      end
    end
    object pnlDeliveryInfo: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 1123
      Height = 256
      Align = alTop
      Buttons = []
      Caption = 'Delivery Info'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 3
      Visible = False
      object Panel1: TPanel
        Left = 1
        Top = 24
        Width = 1115
        Height = 28
        Align = alTop
        TabOrder = 0
        object btnAddDelivery: TButton
          Left = 5
          Top = 1
          Width = 130
          Height = 25
          Caption = 'Add Delivery Schedule'
          TabOrder = 0
        end
      end
      object grdDelivery: TcxGrid
        Left = 1
        Top = 52
        Width = 1115
        Height = 197
        Align = alClient
        TabOrder = 1
        object tvDelivery: TcxGridDBTableView
          OnEditing = tvDeliveryEditing
          DataController.DataSource = dsApplianceDeliveries
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnHidingOnGrouping = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmProductLines.styOdd
          object tvDeliveryID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvDeliveryAppID: TcxGridDBColumn
            DataBinding.FieldName = 'AppID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvDeliveryPONUm: TcxGridDBColumn
            Caption = 'PO#'
            DataBinding.FieldName = 'PONUm'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
          object tvDeliveryRequestDate: TcxGridDBColumn
            Caption = 'App. Vendor Request Date'
            DataBinding.FieldName = 'RequestDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 90
          end
          object tvDeliveryAvailableDate: TcxGridDBColumn
            Caption = 'App. Vendor Available Date'
            DataBinding.FieldName = 'AvailableDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 90
          end
          object tvDeliveryCommittedSiteInspection: TcxGridDBColumn
            Caption = 'App. Committed Site Inspection Date'
            DataBinding.FieldName = 'CommittedSiteInspection'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 90
          end
          object tvDeliverySiteInspectionComplete: TcxGridDBColumn
            Caption = 'App. Site Inspection Complete Date'
            DataBinding.FieldName = 'SiteInspectionComplete'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 90
          end
          object tvDeliveryCommittedDeliveryDate: TcxGridDBColumn
            Caption = 'App. Committed Delivery Date'
            DataBinding.FieldName = 'CommittedDeliveryDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 90
          end
          object tvDeliveryShipDate: TcxGridDBColumn
            Caption = 'App. Ship Date'
            DataBinding.FieldName = 'ShipDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 90
          end
          object tvDeliveryInstallCompleteDate: TcxGridDBColumn
            Caption = 'App. Install Complete Date'
            DataBinding.FieldName = 'InstallCompleteDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 90
          end
          object tvDeliveryComments: TcxGridDBColumn
            DataBinding.FieldName = 'Comments'
            PropertiesClassName = 'TcxTextEditProperties'
            Width = 432
          end
        end
        object lvDelivery: TcxGridLevel
          GridView = tvDelivery
        end
      end
    end
    object pnlFollowUp: TJvCaptionPanel
      Left = 1
      Top = 511
      Width = 1123
      Height = 211
      Align = alClient
      Buttons = []
      BorderStyle = bsNone
      Caption = 'Follow-Up'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object pcFollowUps: TcxPageControl
        Left = 1
        Top = 24
        Width = 1121
        Height = 186
        Align = alClient
        TabOrder = 0
        Properties.ActivePage = tsSales
        Properties.CustomButtons.Buttons = <>
        ClientRectBottom = 186
        ClientRectRight = 1121
        ClientRectTop = 24
        object tsSales: TcxTabSheet
          Caption = 'Sales FollowUps'
          ImageIndex = 0
          object grdFollowUps: TcxGrid
            Left = 0
            Top = 0
            Width = 1121
            Height = 162
            Align = alClient
            TabOrder = 0
            LookAndFeel.ScrollbarMode = sbmClassic
            object tvFollowUps: TcxGridDBTableView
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
              OnCanFocusRecord = tvFollowUpsCanFocusRecord
              OnEditing = tvFollowUpsEditing
              OnEditKeyDown = tvFollowUpsEditKeyDown
              DataController.DataSource = dsFollowUp
              DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  Column = tvFollowUpsdatelogged
                end>
              Filtering.ColumnFilteredItemsList = True
              NewItemRow.Visible = True
              OptionsBehavior.FocusCellOnTab = True
              OptionsBehavior.GoToNextCellOnEnter = True
              OptionsBehavior.IncSearch = True
              OptionsCustomize.ColumnHidingOnGrouping = False
              OptionsCustomize.ColumnsQuickCustomization = True
              OptionsData.Deleting = False
              OptionsSelection.HideFocusRectOnExit = False
              OptionsSelection.HideSelection = True
              OptionsView.CellAutoHeight = True
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.HeaderAutoHeight = True
              OptionsView.Indicator = True
              Styles.ContentOdd = dmProductLines.styOdd
              OnColumnHeaderClick = tvFollowUpsColumnHeaderClick
              OnCustomDrawColumnHeader = tvFollowUpsCustomDrawColumnHeader
              object tvFollowUpsAppID: TcxGridDBColumn
                DataBinding.FieldName = 'AppID'
                PropertiesClassName = 'TcxTextEditProperties'
                Visible = False
                VisibleForCustomization = False
              end
              object tvFollowUpsdatelogged: TcxGridDBColumn
                Caption = 'Logged In Date'
                DataBinding.FieldName = 'datelogged'
                PropertiesClassName = 'TcxDateEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yy'
                Properties.ReadOnly = True
                Properties.ShowTime = False
                FooterAlignmentHorz = taCenter
                HeaderAlignmentHorz = taCenter
                SortIndex = 0
                SortOrder = soDescending
                Styles.Content = dmProductLines.styReadOnly
                Width = 70
              end
              object tvFollowUpsuserlogged: TcxGridDBColumn
                Caption = 'Logged In By'
                DataBinding.FieldName = 'userlogged'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.ReadOnly = True
                HeaderAlignmentHorz = taCenter
                Styles.Content = dmProductLines.styReadOnly
                Width = 75
              end
              object tvFollowUpsTeamCombo: TcxGridDBColumn
                Caption = 'Team'
                DataBinding.FieldName = 'FollowUpSource'
                PropertiesClassName = 'TcxComboBoxProperties'
                Properties.Alignment.Horz = taCenter
                Properties.Items.Strings = (
                  'AM'
                  'Cab'
                  'APP'
                  'CF'
                  'SS'
                  'FL'
                  'DS'
                  'WC')
                HeaderAlignmentHorz = taCenter
                Styles.OnGetContentStyle = tvFollowUpsTeamTextStylesGetContentStyle
                Width = 65
              end
              object tvFollowUpsTeamText: TcxGridDBColumn
                Caption = 'Team'
                DataBinding.FieldName = 'FollowUpSource'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.ReadOnly = True
                HeaderAlignmentHorz = taCenter
                Styles.Content = dmProductLines.styReadOnly
                Styles.OnGetContentStyle = tvFollowUpsTeamTextStylesGetContentStyle
                Width = 65
              end
              object tvFollowUpscontact: TcxGridDBColumn
                DataBinding.FieldName = 'Contact'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                HeaderAlignmentHorz = taCenter
                Width = 100
              end
              object tvFollowUpswhy: TcxGridDBColumn
                Caption = 'Why'
                DataBinding.FieldName = 'why'
                PropertiesClassName = 'TcxTextEditProperties'
                HeaderAlignmentHorz = taCenter
                Width = 548
              end
              object tvFollowUpsactiontaken: TcxGridDBColumn
                Caption = 'Contact Method'
                DataBinding.FieldName = 'ActionTaken'
                PropertiesClassName = 'TcxLookupComboBoxProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DropDownAutoSize = True
                Properties.KeyFieldNames = 'ID'
                Properties.ListColumns = <
                  item
                    FieldName = 'MethodOfContact'
                  end>
                Properties.ListOptions.GridLines = glNone
                Properties.ListOptions.ShowHeader = False
                Properties.ListSource = dsMethodOfContactJobs
                HeaderAlignmentHorz = taCenter
                Width = 100
              end
              object tvFollowUpschangeto: TcxGridDBColumn
                Caption = 'Follow-Up Date'
                DataBinding.FieldName = 'changeto'
                PropertiesClassName = 'TcxDateEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                Properties.DisplayFormat = 'mm/dd/yy'
                Properties.ImmediatePost = True
                HeaderAlignmentHorz = taCenter
                Width = 70
              end
              object tvFollowUpsProductType: TcxGridDBColumn
                Caption = 'Product Type'
                DataBinding.FieldName = 'ProductType'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                Visible = False
                HeaderAlignmentHorz = taCenter
                Width = 85
              end
            end
            object lvFollowUps: TcxGridLevel
              GridView = tvFollowUps
            end
          end
        end
        object tsOperations: TcxTabSheet
          Caption = 'Operations FollowUps'
          ImageIndex = 1
          object grdOPSFollowUp: TcxGrid
            Left = 0
            Top = 0
            Width = 1121
            Height = 162
            Align = alClient
            TabOrder = 0
            LookAndFeel.ScrollbarMode = sbmClassic
            object tvOPSFollowUp: TcxGridDBTableView
              OnCanFocusRecord = tvOPSFollowUpCanFocusRecord
              OnEditing = tvOPSFollowUpEditing
              OnEditKeyDown = tvFollowUpsEditKeyDown
              DataController.DataSource = dsOPSFollowUps
              DataController.DetailKeyFieldNames = 'ID'
              NewItemRow.InfoText = 'Click here to add a new Follow Up entry'
              NewItemRow.Visible = True
              OptionsBehavior.FocusCellOnTab = True
              OptionsBehavior.FocusFirstCellOnNewRecord = True
              OptionsBehavior.GoToNextCellOnEnter = True
              OptionsBehavior.FocusCellOnCycle = True
              OptionsCustomize.ColumnsQuickCustomization = True
              OptionsData.Deleting = False
              OptionsData.Inserting = False
              OptionsSelection.InvertSelect = False
              OptionsView.CellAutoHeight = True
              OptionsView.GroupByBox = False
              OptionsView.HeaderAutoHeight = True
              Styles.ContentOdd = dmApplianceTracking.styOddRow
              OnColumnHeaderClick = tvFollowUpsColumnHeaderClick
              OnCustomDrawColumnHeader = tvFollowUpsCustomDrawColumnHeader
              object tvOPSFollowUpID: TcxGridDBColumn
                DataBinding.FieldName = 'ID'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                Visible = False
                HeaderAlignmentHorz = taCenter
                Width = 45
              end
              object tvOPSFollowUpLoggedInDate: TcxGridDBColumn
                Caption = 'Log In Date'
                DataBinding.FieldName = 'LoggedInDate'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.ReadOnly = True
                HeaderAlignmentHorz = taCenter
                Options.Editing = False
                SortIndex = 0
                SortOrder = soDescending
                Width = 85
              end
              object tvOPSFollowUpLoggedInBy: TcxGridDBColumn
                Caption = 'Logged In By'
                DataBinding.FieldName = 'LoggedInBy'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.ReadOnly = True
                HeaderAlignmentHorz = taCenter
                Options.Editing = False
                Width = 76
              end
              object tvOPSFollowUpProductLineID: TcxGridDBColumn
                Caption = 'Product Line'
                DataBinding.FieldName = 'ProductLineID'
                PropertiesClassName = 'TcxLookupComboBoxProperties'
                Properties.Alignment.Horz = taCenter
                Properties.KeyFieldNames = 'ID'
                Properties.ListColumns = <
                  item
                    FieldName = 'ProductLine'
                  end>
                Properties.ListOptions.GridLines = glNone
                Properties.ListOptions.ShowHeader = False
                Properties.ListSource = dsProductLines
                HeaderAlignmentHorz = taCenter
                Styles.OnGetContentStyle = tvOPSFollowUpProductLineIDStylesGetContentStyle
                Width = 80
              end
              object tvOPSFollowUpFollowUpSource: TcxGridDBColumn
                Caption = 'Team'
                DataBinding.FieldName = 'FollowUpSource'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.ReadOnly = True
                HeaderAlignmentHorz = taCenter
                Width = 45
              end
              object tvOPSFollowUpType: TcxGridDBColumn
                Caption = 'Source'
                DataBinding.FieldName = 'Type'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                Visible = False
                HeaderAlignmentHorz = taCenter
              end
              object tvOPSFollowUpContact: TcxGridDBColumn
                DataBinding.FieldName = 'Contact'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                HeaderAlignmentHorz = taCenter
                Width = 96
              end
              object tvOPSFollowUpFollowUpNotes: TcxGridDBColumn
                Caption = 'Follow-Up Comments'
                DataBinding.FieldName = 'FollowUpNotes'
                PropertiesClassName = 'TcxMemoProperties'
                HeaderAlignmentHorz = taCenter
                Width = 421
              end
              object tvOPSFollowUpActionTaken: TcxGridDBColumn
                Caption = 'Contact Method'
                DataBinding.FieldName = 'ActionTakenID'
                PropertiesClassName = 'TcxLookupComboBoxProperties'
                Properties.Alignment.Horz = taCenter
                Properties.KeyFieldNames = 'ID'
                Properties.ListColumns = <
                  item
                    FieldName = 'MethodOfContact'
                  end>
                Properties.ListOptions.GridLines = glNone
                Properties.ListOptions.ShowHeader = False
                Properties.ListSource = dsMethodOfContactJobs
                HeaderAlignmentHorz = taCenter
                Width = 172
              end
              object tvOPSFollowUpNextFollowUp: TcxGridDBColumn
                Caption = 'Next Follow-Up'
                DataBinding.FieldName = 'FollowUpDate'
                PropertiesClassName = 'TcxDateEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DateButtons = [btnClear, btnToday]
                Properties.DisplayFormat = 'mm/dd/yy'
                Properties.ShowTime = False
                HeaderAlignmentHorz = taCenter
                Width = 85
              end
            end
            object lvOPSFollowUp: TcxGridLevel
              GridView = tvOPSFollowUp
            end
          end
        end
        object tsAllFollowUps: TcxTabSheet
          Caption = 'All Follow Ups'
          ImageIndex = 2
          object grdAllFollowUps: TcxGrid
            Left = 0
            Top = 0
            Width = 1121
            Height = 162
            Align = alClient
            TabOrder = 0
            object tvAllFollowUps: TcxGridDBTableView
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
              OnEditing = tvAllFollowUpsEditing
              DataController.DataSource = dsAllFollowUps
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  Column = tvAllFollowUpsLoggedDate
                end>
              Filtering.ColumnFilteredItemsList = True
              OptionsBehavior.FocusCellOnTab = True
              OptionsBehavior.GoToNextCellOnEnter = True
              OptionsBehavior.IncSearch = True
              OptionsCustomize.ColumnHidingOnGrouping = False
              OptionsCustomize.ColumnsQuickCustomization = True
              OptionsData.Deleting = False
              OptionsSelection.HideFocusRectOnExit = False
              OptionsSelection.HideSelection = True
              OptionsView.CellAutoHeight = True
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.HeaderAutoHeight = True
              OptionsView.Indicator = True
              Styles.ContentOdd = dmProductLines.styOdd
              object tvAllFollowUpsID: TcxGridDBColumn
                DataBinding.FieldName = 'ID'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 0
                Properties.DisplayFormat = '0'
                Visible = False
                HeaderAlignmentHorz = taCenter
                Width = 55
              end
              object tvAllFollowUpsJobID: TcxGridDBColumn
                DataBinding.FieldName = 'JobID'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 0
                Properties.DisplayFormat = '0'
                Visible = False
                HeaderAlignmentHorz = taCenter
                Width = 55
              end
              object tvAllFollowUpsLoggedDate: TcxGridDBColumn
                Caption = 'Logged Date'
                DataBinding.FieldName = 'LoggedDate'
                PropertiesClassName = 'TcxDateEditProperties'
                Properties.Alignment.Horz = taCenter
                FooterAlignmentHorz = taCenter
                GroupSummaryAlignment = taCenter
                HeaderAlignmentHorz = taCenter
                SortIndex = 0
                SortOrder = soDescending
                Width = 137
              end
              object tvAllFollowUpsLoggedBy: TcxGridDBColumn
                Caption = 'Logged By'
                DataBinding.FieldName = 'LoggedBy'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                HeaderAlignmentHorz = taCenter
                Width = 70
              end
              object tvAllFollowUpsContact: TcxGridDBColumn
                DataBinding.FieldName = 'Contact'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                HeaderAlignmentHorz = taCenter
                Width = 110
              end
              object tvAllFollowUpsComments: TcxGridDBColumn
                DataBinding.FieldName = 'Comments'
                PropertiesClassName = 'TcxMemoProperties'
                HeaderAlignmentHorz = taCenter
                Width = 698
              end
              object tvAllFollowUpsFollowUpDate: TcxGridDBColumn
                Caption = 'Follow-Up Date'
                DataBinding.FieldName = 'FollowUpDate'
                PropertiesClassName = 'TcxDateEditProperties'
                Properties.Alignment.Horz = taCenter
                HeaderAlignmentHorz = taCenter
                Width = 70
              end
              object tvAllFollowUpsWoNum: TcxGridDBColumn
                Caption = 'WO #'
                DataBinding.FieldName = 'WoNum'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                Visible = False
                HeaderAlignmentHorz = taCenter
                Width = 55
              end
              object tvAllFollowUpsSourceTable: TcxGridDBColumn
                DataBinding.FieldName = 'SourceTable'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                Visible = False
                HeaderAlignmentHorz = taCenter
                Width = 100
              end
            end
            object lvAllFollowUps: TcxGridLevel
              GridView = tvAllFollowUps
            end
          end
        end
      end
    end
  end
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 1553
    Height = 212
    Align = alTop
    TabOrder = 2
    object pnlJobInfo: TPanel
      Left = 1
      Top = 1
      Width = 1129
      Height = 210
      Align = alClient
      TabOrder = 0
      object pnlToolBar: TPanel
        Left = 1
        Top = 1
        Width = 1127
        Height = 41
        Align = alTop
        TabOrder = 0
        object ToolBar1: TToolBar
          Left = 1
          Top = 1
          Width = 288
          Height = 39
          Align = alLeft
          ButtonHeight = 39
          ButtonWidth = 39
          Caption = 'ToolBar1'
          Images = dmProductLines.imgLstNavButtons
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
          object ToolButton3: TToolButton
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
            ImageIndex = 11
            Style = tbsCheck
            OnClick = btnAdminClick
          end
          object ToolButton5: TToolButton
            Left = 133
            Top = 0
            Width = 8
            Caption = 'ToolButton5'
            ImageIndex = 12
            Style = tbsSeparator
          end
          object btnContractor: TToolButton
            Left = 141
            Top = 0
            Hint = 'View Contractor'
            Caption = 'View Contractor'
            ImageIndex = 12
            ParentShowHint = False
            ShowHint = True
            OnClick = btnContractorClick
          end
          object ToolButton6: TToolButton
            Left = 180
            Top = 0
            Width = 8
            Caption = 'ToolButton6'
            ImageIndex = 13
            Style = tbsSeparator
          end
          object btnArcitect: TToolButton
            Left = 188
            Top = 0
            Hint = 'View Arcitect'
            Caption = 'View Architect'
            ImageIndex = 13
            ParentShowHint = False
            ShowHint = True
            OnClick = btnArcitectClick
          end
          object ToolButton8: TToolButton
            Left = 227
            Top = 0
            Width = 8
            Caption = 'ToolButton8'
            ImageIndex = 14
            Style = tbsSeparator
          end
          object btnDesigner: TToolButton
            Left = 235
            Top = 0
            Hint = 'View Designer'
            Caption = 'View Designer'
            ImageIndex = 14
            ParentShowHint = False
            ShowHint = True
            OnClick = btnDesignerClick
          end
          object ToolButton7: TToolButton
            Left = 274
            Top = 0
            Width = 8
            Caption = 'ToolButton7'
            ImageIndex = 15
            Style = tbsSeparator
          end
        end
        object btnCloseOut: TButton
          Left = 1020
          Top = 6
          Width = 69
          Height = 30
          Caption = 'Close Out'
          TabOrder = 1
          OnClick = btnCloseOutClick
        end
        object btnViewPO: TButton
          Left = 355
          Top = 6
          Width = 82
          Height = 30
          Hint = 'View PO'#39's'
          Caption = 'View PO'#39's (00)'
          ParentShowHint = False
          ShowHint = True
          TabOrder = 2
          OnClick = btnViewPOClick
        end
        object btnJobFolderLink: TButton
          Left = 287
          Top = 6
          Width = 65
          Height = 30
          Caption = 'Job Folder Link'
          TabOrder = 3
          WordWrap = True
          OnClick = btnJobFolderLinkClick
          OnMouseDown = btnJobFolderLinkMouseDown
        end
        object btnMeetings: TButton
          Left = 896
          Top = 6
          Width = 116
          Height = 30
          Hint = 'View Meeting Details'
          Caption = 'Job Meetings ()'
          ParentShowHint = False
          ShowHint = True
          TabOrder = 4
          WordWrap = True
          OnClick = btnMeetingsClick
        end
        object btnJobLead: TButton
          Left = 527
          Top = 6
          Width = 60
          Height = 30
          Caption = 'Job Lead'
          TabOrder = 5
          OnClick = btnJobLeadClick
        end
        object btnViewWO: TButton
          Left = 441
          Top = 6
          Width = 82
          Height = 30
          Caption = 'View WO'#39's (00)'
          TabOrder = 6
          OnClick = btnViewWOClick
        end
        object btnViewJobSchedule: TButton
          Left = 592
          Top = 6
          Width = 120
          Height = 30
          Caption = 'View Job Schedule'
          TabOrder = 7
          OnClick = btnViewJobScheduleClick
        end
        object btnViewPI: TButton
          Left = 717
          Top = 6
          Width = 175
          Height = 30
          Caption = 'View/Add Process Improve. (00)'
          TabOrder = 8
          OnClick = btnViewPIClick
        end
      end
      object pcDeliveryInfo: TcxPageControl
        Left = 836
        Top = 47
        Width = 272
        Height = 158
        TabOrder = 1
        Properties.ActivePage = tsCabinets
        Properties.CustomButtons.Buttons = <>
        Properties.TabPosition = tpRight
        ClientRectBottom = 158
        ClientRectRight = 248
        ClientRectTop = 0
        object tsCabinets: TcxTabSheet
          Caption = 'Cabinets'
          ImageIndex = 0
          object pnlCabsDelivery: TJvCaptionPanel
            Left = 0
            Top = 0
            Width = 248
            Height = 158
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
            object Label69: TLabel
              Left = 77
              Top = 22
              Width = 51
              Height = 13
              Alignment = taRightJustify
              Caption = 'Job Status'
            end
            object Label68: TLabel
              Left = 3
              Top = 44
              Width = 125
              Height = 13
              Alignment = taRightJustify
              Caption = 'Cust. Exp. Cab. Del. Date'
              WordWrap = True
            end
            object Label18: TLabel
              Left = 6
              Top = 66
              Width = 122
              Height = 13
              Alignment = taRightJustify
              Caption = 'Cust. Exp. Cab. Del. Wks'
              WordWrap = True
            end
            object Label42: TLabel
              Left = 31
              Top = 89
              Width = 97
              Height = 13
              Alignment = taRightJustify
              Caption = 'Target Green Folder'
              WordWrap = True
            end
            object Label40: TLabel
              Left = 43
              Top = 111
              Width = 85
              Height = 13
              Alignment = taRightJustify
              Caption = 'Target Finalized $'
              WordWrap = True
            end
            object Label177: TLabel
              Left = 78
              Top = 135
              Width = 50
              Height = 13
              Alignment = taRightJustify
              Caption = 'Acct. Mgr.'
            end
            object edtJobStatus: TcxDBLookupComboBox
              Left = 134
              Top = 19
              DataBinding.DataField = 'JobStatus'
              DataBinding.DataSource = dsJobInfo
              Properties.Alignment.Horz = taCenter
              Properties.KeyFieldNames = 'JobStatus'
              Properties.ListColumns = <
                item
                  FieldName = 'JobStatus'
                end>
              Properties.ListSource = dsJobStatus
              TabOrder = 0
              OnEnter = edtCustomerExpectedDeliveryDateEnter
              Width = 90
            end
            object edtCustomerExpectedDeliveryDate: TcxDBDateEdit
              Tag = 1
              Left = 134
              Top = 41
              DataBinding.DataField = 'Customer_Expected_Delivery'
              DataBinding.DataSource = dsJobInfo
              Properties.Alignment.Horz = taCenter
              TabOrder = 1
              OnEnter = edtCustomerExpectedDeliveryDateEnter
              Width = 90
            end
            object edtCabLeadTime: TcxDBCurrencyEdit
              Left = 134
              Top = 63
              DataBinding.DataField = 'CustExpDelvWks'
              DataBinding.DataSource = dsJobInfo
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 1
              Properties.DisplayFormat = ',0.0 wks;-,0.0 wks'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 90
            end
            object edtTargetCabinetGFC: TcxDBDateEdit
              Left = 134
              Top = 86
              DataBinding.DataField = 'Target_GrnFldr_Complete_DT'
              DataBinding.DataSource = dsJobInfo
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              Properties.OnChange = edtTargetCabinetGFCPropertiesChange
              TabOrder = 3
              OnEnter = edtTargetCabinetGFCEnter
              Width = 90
            end
            object edtTargetCabinetFinalizedAmount: TcxDBCurrencyEdit
              Left = 134
              Top = 108
              DataBinding.DataField = 'Target_Finalized_Amount'
              DataBinding.DataSource = dsJobInfo
              Properties.Alignment.Horz = taCenter
              TabOrder = 4
              Width = 90
            end
            object edtCabAcctManager: TcxDBLookupComboBox
              Left = 134
              Top = 131
              DataBinding.DataField = 'AccountManagerID'
              DataBinding.DataSource = dsJobInfo
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'UserID'
                end>
              Properties.ListSource = dsAccountManagers
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              OnEnter = edtCabAcctManagerEnter
              Width = 91
            end
          end
        end
        object tsAppliance: TcxTabSheet
          Caption = 'Appliance'
          ImageIndex = 1
          object pnlAppDelivery: TJvCaptionPanel
            Left = 0
            Top = 0
            Width = 248
            Height = 158
            Align = alClient
            Buttons = []
            Caption = 'Appliance Delivery Information'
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
            object Label164: TLabel
              Left = 15
              Top = 22
              Width = 130
              Height = 13
              Alignment = taRightJustify
              Caption = 'Customer Expect Cab. Del.'
            end
            object Label165: TLabel
              Left = 46
              Top = 43
              Width = 99
              Height = 13
              Alignment = taRightJustify
              Caption = 'Committed Cab. Del.'
            end
            object Label166: TLabel
              Left = 7
              Top = 65
              Width = 138
              Height = 13
              Alignment = taRightJustify
              Caption = 'Wks from Cab Del to App Del'
            end
            object Label168: TLabel
              Left = 50
              Top = 109
              Width = 95
              Height = 13
              Alignment = taRightJustify
              Caption = 'Committed App. Del'
            end
            object Label167: TLabel
              Left = 12
              Top = 87
              Width = 133
              Height = 13
              Alignment = taRightJustify
              Caption = 'Customer App. Target Date'
            end
            object Label170: TLabel
              Left = 95
              Top = 131
              Width = 50
              Height = 13
              Alignment = taRightJustify
              Caption = 'Acct. Mgr.'
            end
            object edtCustomerExpectedDelivery: TcxDBDateEdit
              Left = 151
              Top = 19
              DataBinding.DataField = 'Customer_Expected_Delivery'
              DataBinding.DataSource = dsJobInfo
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 90
            end
            object edtCommittedDeliveryDate: TcxDBDateEdit
              Left = 151
              Top = 40
              DataBinding.DataField = 'Committed_Delivery_Date'
              DataBinding.DataSource = dsJobInfo
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 90
            end
            object edtAppDeliveryInstallScheduled: TcxDBDateEdit
              Left = 151
              Top = 106
              DataBinding.DataField = 'DeliveryInstall_Scheduled'
              DataBinding.DataSource = dsAppliance
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 90
            end
            object edtAppDelvWeeks: TcxDBCurrencyEdit
              Left = 151
              Top = 62
              DataBinding.DataField = 'WeeksFromCabDelvToAppDelv'
              DataBinding.DataSource = dsAppliance
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 1
              Properties.DisplayFormat = '0.0 Wks'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              OnExit = edtAppDelvWeeksExit
              Width = 90
            end
            object edtAppTargetDelivery: TcxDateEdit
              Left = 151
              Top = 84
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 90
            end
            object edtAppAcctManager: TcxDBLookupComboBox
              Left = 151
              Top = 128
              DataBinding.DataField = 'AccountManagerID'
              DataBinding.DataSource = dsAppliance
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'UserID'
                end>
              Properties.ListSource = dsAccountManagers
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              OnEnter = edtAppAcctManagerEnter
              Width = 91
            end
          end
        end
        object tsCounterTop: TcxTabSheet
          Caption = 'tsCounterTop'
          ImageIndex = 2
          object pnlSSDelivery: TJvCaptionPanel
            Left = 0
            Top = 0
            Width = 248
            Height = 158
            Align = alClient
            Buttons = []
            Caption = 'Solid Surface Information'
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
            object Label171: TLabel
              Left = 15
              Top = 22
              Width = 130
              Height = 13
              Alignment = taRightJustify
              Caption = 'Customer Expect Cab. Del.'
            end
            object Label172: TLabel
              Left = 46
              Top = 43
              Width = 99
              Height = 13
              Alignment = taRightJustify
              Caption = 'Committed Cab. Del.'
            end
            object Label173: TLabel
              Left = 14
              Top = 65
              Width = 131
              Height = 13
              Alignment = taRightJustify
              Caption = 'Wks from Cab Del to SS Del'
            end
            object Label174: TLabel
              Left = 57
              Top = 109
              Width = 88
              Height = 13
              Alignment = taRightJustify
              Caption = 'Committed SS. Del'
            end
            object Label175: TLabel
              Left = 19
              Top = 87
              Width = 126
              Height = 13
              Alignment = taRightJustify
              Caption = 'Customer SS. Target Date'
            end
            object Label176: TLabel
              Left = 95
              Top = 131
              Width = 50
              Height = 13
              Alignment = taRightJustify
              Caption = 'Acct. Mgr.'
            end
            object cxDBDateEdit1: TcxDBDateEdit
              Left = 151
              Top = 19
              DataBinding.DataField = 'Customer_Expected_Delivery'
              DataBinding.DataSource = dsJobInfo
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 90
            end
            object cxDBDateEdit2: TcxDBDateEdit
              Left = 151
              Top = 40
              DataBinding.DataField = 'Committed_Delivery_Date'
              DataBinding.DataSource = dsJobInfo
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 90
            end
            object cxDBDateEdit3: TcxDBDateEdit
              Left = 151
              Top = 106
              DataBinding.DataField = 'DeliveryInstall_Scheduled'
              DataBinding.DataSource = dsCounterTop
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 90
            end
            object cxDBCurrencyEdit1: TcxDBCurrencyEdit
              Left = 151
              Top = 62
              DataBinding.DataField = 'WeeksFromCabDelvToAppDelv'
              DataBinding.DataSource = dsCounterTop
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 1
              Properties.DisplayFormat = '0.0 Wks'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              OnExit = edtAppDelvWeeksExit
              Width = 90
            end
            object cxDateEdit1: TcxDateEdit
              Left = 151
              Top = 84
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 90
            end
            object edtSSAcctManager: TcxDBLookupComboBox
              Left = 151
              Top = 128
              DataBinding.DataField = 'AccountManagerID'
              DataBinding.DataSource = dsCounterTop
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'UserID'
                end>
              Properties.ListSource = dsAccountManagers
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              OnEnter = edtSSAcctManagerEnter
              Width = 91
            end
          end
        end
        object tsDesign: TcxTabSheet
          Caption = 'tsDesign'
          ImageIndex = 3
          object pnlDSDelivery: TJvCaptionPanel
            Left = 0
            Top = 0
            Width = 248
            Height = 158
            Align = alClient
            Buttons = []
            Caption = 'Design Service Information'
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
            object Label178: TLabel
              Left = 15
              Top = 22
              Width = 130
              Height = 13
              Alignment = taRightJustify
              Caption = 'Customer Expect Cab. Del.'
            end
            object Label179: TLabel
              Left = 46
              Top = 43
              Width = 99
              Height = 13
              Alignment = taRightJustify
              Caption = 'Committed Cab. Del.'
            end
            object Label180: TLabel
              Left = 13
              Top = 65
              Width = 132
              Height = 13
              Alignment = taRightJustify
              Caption = 'Wks from Cab Del to DS Del'
            end
            object Label181: TLabel
              Left = 56
              Top = 109
              Width = 89
              Height = 13
              Alignment = taRightJustify
              Caption = 'Committed DS. Del'
            end
            object Label182: TLabel
              Left = 18
              Top = 87
              Width = 127
              Height = 13
              Alignment = taRightJustify
              Caption = 'Customer DS. Target Date'
            end
            object Label183: TLabel
              Left = 95
              Top = 131
              Width = 50
              Height = 13
              Alignment = taRightJustify
              Caption = 'Acct. Mgr.'
            end
            object cxDBDateEdit4: TcxDBDateEdit
              Left = 151
              Top = 19
              DataBinding.DataField = 'Customer_Expected_Delivery'
              DataBinding.DataSource = dsJobInfo
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 90
            end
            object cxDBDateEdit5: TcxDBDateEdit
              Left = 151
              Top = 40
              DataBinding.DataField = 'Committed_Delivery_Date'
              DataBinding.DataSource = dsJobInfo
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 90
            end
            object cxDBDateEdit6: TcxDBDateEdit
              Left = 151
              Top = 106
              DataBinding.DataField = 'DeliveryInstall_Scheduled'
              DataBinding.DataSource = dsDesign
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 90
            end
            object cxDBCurrencyEdit2: TcxDBCurrencyEdit
              Left = 151
              Top = 62
              DataBinding.DataField = 'WeeksFromCabDelvToAppDelv'
              DataBinding.DataSource = dsCounterTop
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 1
              Properties.DisplayFormat = '0.0 Wks'
              StyleDisabled.Color = clBtnFace
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              OnExit = edtAppDelvWeeksExit
              Width = 90
            end
            object cxDateEdit2: TcxDateEdit
              Left = 151
              Top = 84
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 90
            end
            object edtDSAcctManager: TcxDBLookupComboBox
              Left = 151
              Top = 128
              DataBinding.DataField = 'AccountManagerID'
              DataBinding.DataSource = dsDesign
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'UserID'
                end>
              Properties.ListSource = dsAccountManagers
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              OnEnter = edtDSAcctManagerEnter
              Width = 91
            end
          end
        end
        object tsFlooring: TcxTabSheet
          Caption = 'tsFlooring'
          ImageIndex = 4
          object pnlFLDelivery: TJvCaptionPanel
            Left = 0
            Top = 0
            Width = 248
            Height = 158
            Align = alClient
            Buttons = []
            Caption = '              Flooring Information'
            CaptionColor = 553319357
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -13
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 0
            object Label184: TLabel
              Left = 15
              Top = 22
              Width = 130
              Height = 13
              Alignment = taRightJustify
              Caption = 'Customer Expect Cab. Del.'
            end
            object Label185: TLabel
              Left = 46
              Top = 43
              Width = 99
              Height = 13
              Alignment = taRightJustify
              Caption = 'Committed Cab. Del.'
            end
            object Label186: TLabel
              Left = 15
              Top = 65
              Width = 130
              Height = 13
              Alignment = taRightJustify
              Caption = 'Wks from Cab Del to FL Del'
            end
            object Label187: TLabel
              Left = 58
              Top = 109
              Width = 87
              Height = 13
              Alignment = taRightJustify
              Caption = 'Committed FL. Del'
            end
            object Label188: TLabel
              Left = 20
              Top = 87
              Width = 125
              Height = 13
              Alignment = taRightJustify
              Caption = 'Customer FL. Target Date'
            end
            object Label189: TLabel
              Left = 95
              Top = 131
              Width = 50
              Height = 13
              Alignment = taRightJustify
              Caption = 'Acct. Mgr.'
            end
            object cxDBDateEdit7: TcxDBDateEdit
              Left = 151
              Top = 19
              DataBinding.DataField = 'Customer_Expected_Delivery'
              DataBinding.DataSource = dsJobInfo
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 90
            end
            object cxDBDateEdit8: TcxDBDateEdit
              Left = 151
              Top = 40
              DataBinding.DataField = 'Committed_Delivery_Date'
              DataBinding.DataSource = dsJobInfo
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 90
            end
            object cxDBDateEdit9: TcxDBDateEdit
              Left = 151
              Top = 106
              DataBinding.DataField = 'DeliveryInstall_Scheduled'
              DataBinding.DataSource = dsFloor
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 90
            end
            object cxDBCurrencyEdit3: TcxDBCurrencyEdit
              Left = 151
              Top = 62
              DataBinding.DataField = 'WeeksFromCabDelvToAppDelv'
              DataBinding.DataSource = dsCounterTop
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 1
              Properties.DisplayFormat = '0.0 Wks'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              OnExit = edtAppDelvWeeksExit
              Width = 90
            end
            object cxDateEdit3: TcxDateEdit
              Left = 151
              Top = 84
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 90
            end
            object edtFLAcctManager: TcxDBLookupComboBox
              Left = 151
              Top = 128
              DataBinding.DataField = 'AccountManagerID'
              DataBinding.DataSource = dsFloor
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'UserID'
                end>
              Properties.ListSource = dsAccountManagers
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              OnEnter = edtFLAcctManagerEnter
              Width = 91
            end
          end
        end
        object tsWindows: TcxTabSheet
          Caption = 'tsWindows'
          ImageIndex = 5
          object pnlWCDelivery: TJvCaptionPanel
            Left = 0
            Top = 0
            Width = 248
            Height = 158
            Align = alClient
            Buttons = []
            Caption = 'Window Information'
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
            object Label190: TLabel
              Left = 15
              Top = 22
              Width = 130
              Height = 13
              Alignment = taRightJustify
              Caption = 'Customer Expect Cab. Del.'
            end
            object Label191: TLabel
              Left = 46
              Top = 43
              Width = 99
              Height = 13
              Alignment = taRightJustify
              Caption = 'Committed Cab. Del.'
            end
            object Label192: TLabel
              Left = 14
              Top = 65
              Width = 131
              Height = 13
              Alignment = taRightJustify
              Caption = 'Wks from Cab Del to SS Del'
            end
            object Label193: TLabel
              Left = 57
              Top = 109
              Width = 88
              Height = 13
              Alignment = taRightJustify
              Caption = 'Committed SS. Del'
            end
            object Label194: TLabel
              Left = 19
              Top = 87
              Width = 126
              Height = 13
              Alignment = taRightJustify
              Caption = 'Customer SS. Target Date'
            end
            object Label195: TLabel
              Left = 95
              Top = 131
              Width = 50
              Height = 13
              Alignment = taRightJustify
              Caption = 'Acct. Mgr.'
            end
            object cxDBDateEdit10: TcxDBDateEdit
              Left = 151
              Top = 19
              DataBinding.DataField = 'Customer_Expected_Delivery'
              DataBinding.DataSource = dsJobInfo
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 90
            end
            object cxDBDateEdit11: TcxDBDateEdit
              Left = 151
              Top = 40
              DataBinding.DataField = 'Committed_Delivery_Date'
              DataBinding.DataSource = dsJobInfo
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 90
            end
            object cxDBDateEdit12: TcxDBDateEdit
              Left = 151
              Top = 106
              DataBinding.DataField = 'DeliveryInstall_Scheduled'
              DataBinding.DataSource = dsWindow
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 90
            end
            object cxDBCurrencyEdit4: TcxDBCurrencyEdit
              Left = 151
              Top = 62
              DataBinding.DataField = 'WeeksFromCabDelvToAppDelv'
              DataBinding.DataSource = dsWindow
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 1
              Properties.DisplayFormat = '0.0 Wks'
              TabOrder = 3
              OnExit = edtAppDelvWeeksExit
              Width = 90
            end
            object cxDateEdit4: TcxDateEdit
              Left = 151
              Top = 84
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 90
            end
            object edtWCAcctManager: TcxDBLookupComboBox
              Left = 151
              Top = 128
              DataBinding.DataField = 'AccountManagerID'
              DataBinding.DataSource = dsWindow
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'UserID'
                end>
              Properties.ListSource = dsAccountManagers
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              OnEnter = edtWCAcctManagerEnter
              Width = 91
            end
          end
        end
        object tsTile: TcxTabSheet
          Caption = 'tsTile'
          ImageIndex = 6
          object pnlTLDelivery: TJvCaptionPanel
            Left = 0
            Top = 0
            Width = 248
            Height = 158
            Align = alClient
            Buttons = []
            Caption = 'Tile Information'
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
            object Label206: TLabel
              Left = 15
              Top = 22
              Width = 130
              Height = 13
              Alignment = taRightJustify
              Caption = 'Customer Expect Cab. Del.'
            end
            object Label207: TLabel
              Left = 46
              Top = 43
              Width = 99
              Height = 13
              Alignment = taRightJustify
              Caption = 'Committed Cab. Del.'
            end
            object Label208: TLabel
              Left = 15
              Top = 65
              Width = 130
              Height = 13
              Alignment = taRightJustify
              Caption = 'Wks from Cab Del to TL Del'
            end
            object Label209: TLabel
              Left = 58
              Top = 109
              Width = 87
              Height = 13
              Alignment = taRightJustify
              Caption = 'Committed TL. Del'
            end
            object Label210: TLabel
              Left = 20
              Top = 87
              Width = 125
              Height = 13
              Alignment = taRightJustify
              Caption = 'Customer TL. Target Date'
            end
            object Label211: TLabel
              Left = 95
              Top = 131
              Width = 50
              Height = 13
              Alignment = taRightJustify
              Caption = 'Acct. Mgr.'
            end
            object cxDBDateEdit13: TcxDBDateEdit
              Left = 151
              Top = 19
              DataBinding.DataField = 'Customer_Expected_Delivery'
              DataBinding.DataSource = dsJobInfo
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 90
            end
            object cxDBDateEdit14: TcxDBDateEdit
              Left = 151
              Top = 40
              DataBinding.DataField = 'Committed_Delivery_Date'
              DataBinding.DataSource = dsJobInfo
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 90
            end
            object cxDBDateEdit15: TcxDBDateEdit
              Left = 151
              Top = 106
              DataBinding.DataField = 'DeliveryInstall_Scheduled'
              DataBinding.DataSource = dsTile
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 90
            end
            object cxDBCurrencyEdit5: TcxDBCurrencyEdit
              Left = 151
              Top = 62
              DataBinding.DataField = 'WeeksFromCabDelvToAppDelv'
              DataBinding.DataSource = dsTile
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 1
              Properties.DisplayFormat = '0.0 Wks'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              OnExit = edtAppDelvWeeksExit
              Width = 90
            end
            object cxDateEdit5: TcxDateEdit
              Left = 151
              Top = 84
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 90
            end
            object edtTLAcctManager: TcxDBLookupComboBox
              Left = 151
              Top = 128
              DataBinding.DataField = 'AccountManagerID'
              DataBinding.DataSource = dsTile
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'UserID'
                end>
              Properties.ListSource = dsAccountManagers
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              OnEnter = edtTLAcctManagerEnter
              Width = 91
            end
          end
        end
        object tsWood: TcxTabSheet
          Caption = 'tsWood'
          ImageIndex = 7
          object pnlWDDelivery: TJvCaptionPanel
            Left = 0
            Top = 0
            Width = 248
            Height = 158
            Align = alClient
            Buttons = []
            Caption = 'Wood Information'
            CaptionColor = 551207116
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -13
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 0
            object Label212: TLabel
              Left = 15
              Top = 22
              Width = 130
              Height = 13
              Alignment = taRightJustify
              Caption = 'Customer Expect Cab. Del.'
            end
            object Label213: TLabel
              Left = 46
              Top = 43
              Width = 99
              Height = 13
              Alignment = taRightJustify
              Caption = 'Committed Cab. Del.'
            end
            object Label214: TLabel
              Left = 9
              Top = 65
              Width = 136
              Height = 13
              Alignment = taRightJustify
              Caption = 'Wks from Cab Del to WD Del'
            end
            object Label215: TLabel
              Left = 52
              Top = 109
              Width = 93
              Height = 13
              Alignment = taRightJustify
              Caption = 'Committed WD. Del'
            end
            object Label216: TLabel
              Left = 14
              Top = 87
              Width = 131
              Height = 13
              Alignment = taRightJustify
              Caption = 'Customer WD. Target Date'
            end
            object Label217: TLabel
              Left = 95
              Top = 131
              Width = 50
              Height = 13
              Alignment = taRightJustify
              Caption = 'Acct. Mgr.'
            end
            object cxDBDateEdit16: TcxDBDateEdit
              Left = 151
              Top = 19
              DataBinding.DataField = 'Customer_Expected_Delivery'
              DataBinding.DataSource = dsJobInfo
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 90
            end
            object cxDBDateEdit17: TcxDBDateEdit
              Left = 151
              Top = 40
              DataBinding.DataField = 'Committed_Delivery_Date'
              DataBinding.DataSource = dsJobInfo
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 90
            end
            object cxDBDateEdit18: TcxDBDateEdit
              Left = 151
              Top = 106
              DataBinding.DataField = 'DeliveryInstall_Scheduled'
              DataBinding.DataSource = dsWood
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 90
            end
            object cxDBCurrencyEdit6: TcxDBCurrencyEdit
              Left = 151
              Top = 62
              DataBinding.DataField = 'WeeksFromCabDelvToAppDelv'
              DataBinding.DataSource = dsWood
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 1
              Properties.DisplayFormat = '0.0 Wks'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              OnExit = edtAppDelvWeeksExit
              Width = 90
            end
            object cxDateEdit6: TcxDateEdit
              Left = 151
              Top = 84
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 90
            end
            object edtWDAcctManager: TcxDBLookupComboBox
              Left = 151
              Top = 128
              DataBinding.DataField = 'AccountManagerID'
              DataBinding.DataSource = dsWood
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'UserID'
                end>
              Properties.ListSource = dsAccountManagers
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              OnEnter = edtWDAcctManagerEnter
              Width = 91
            end
          end
        end
        object tsCarpet: TcxTabSheet
          Caption = 'tsCarpet'
          ImageIndex = 8
          object pnlCPDelivery: TJvCaptionPanel
            Left = 0
            Top = 0
            Width = 248
            Height = 158
            Align = alClient
            Buttons = []
            Caption = 'Carpet Information'
            CaptionColor = 542411668
            CaptionPosition = dpTop
            CaptionFont.Charset = DEFAULT_CHARSET
            CaptionFont.Color = clDefault
            CaptionFont.Height = -13
            CaptionFont.Name = 'Tahoma'
            CaptionFont.Style = [fsBold]
            OutlookLook = True
            Resizable = False
            TabOrder = 0
            object Label218: TLabel
              Left = 15
              Top = 22
              Width = 130
              Height = 13
              Alignment = taRightJustify
              Caption = 'Customer Expect Cab. Del.'
            end
            object Label219: TLabel
              Left = 46
              Top = 43
              Width = 99
              Height = 13
              Alignment = taRightJustify
              Caption = 'Committed Cab. Del.'
            end
            object Label220: TLabel
              Left = 13
              Top = 65
              Width = 132
              Height = 13
              Alignment = taRightJustify
              Caption = 'Wks from Cab Del to CP Del'
            end
            object Label221: TLabel
              Left = 56
              Top = 109
              Width = 89
              Height = 13
              Alignment = taRightJustify
              Caption = 'Committed CP. Del'
            end
            object Label222: TLabel
              Left = 18
              Top = 87
              Width = 127
              Height = 13
              Alignment = taRightJustify
              Caption = 'Customer CP. Target Date'
            end
            object Label223: TLabel
              Left = 95
              Top = 131
              Width = 50
              Height = 13
              Alignment = taRightJustify
              Caption = 'Acct. Mgr.'
            end
            object cxDBDateEdit19: TcxDBDateEdit
              Left = 151
              Top = 19
              DataBinding.DataField = 'Customer_Expected_Delivery'
              DataBinding.DataSource = dsJobInfo
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 0
              Width = 90
            end
            object cxDBDateEdit20: TcxDBDateEdit
              Left = 151
              Top = 40
              DataBinding.DataField = 'Committed_Delivery_Date'
              DataBinding.DataSource = dsJobInfo
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 1
              Width = 90
            end
            object cxDBDateEdit21: TcxDBDateEdit
              Left = 151
              Top = 106
              DataBinding.DataField = 'DeliveryInstall_Scheduled'
              DataBinding.DataSource = dsCarpet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 2
              Width = 90
            end
            object cxDBCurrencyEdit7: TcxDBCurrencyEdit
              Left = 151
              Top = 62
              DataBinding.DataField = 'WeeksFromCabDelvToAppDelv'
              DataBinding.DataSource = dsCarpet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 1
              Properties.DisplayFormat = '0.0 Wks'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 3
              OnExit = edtAppDelvWeeksExit
              Width = 90
            end
            object cxDateEdit7: TcxDateEdit
              Left = 151
              Top = 84
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              StyleDisabled.TextColor = clWindowText
              TabOrder = 4
              Width = 90
            end
            object edtCPAcctManager: TcxDBLookupComboBox
              Left = 151
              Top = 128
              DataBinding.DataField = 'AccountManagerID'
              DataBinding.DataSource = dsCarpet
              Enabled = False
              Properties.Alignment.Horz = taCenter
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'UserID'
                end>
              Properties.ListSource = dsAccountManagers
              StyleDisabled.TextColor = clWindowText
              TabOrder = 5
              OnEnter = edtCPAcctManagerEnter
              Width = 91
            end
          end
        end
      end
      object gbProjectInfo: TGroupBox
        Left = 566
        Top = 45
        Width = 266
        Height = 160
        Caption = 'Project Information'
        TabOrder = 2
        object lblMarket: TLabel
          Left = 11
          Top = 133
          Width = 61
          Height = 13
          Alignment = taRightJustify
          Caption = 'Project Type'
        end
        object Label20: TLabel
          Left = 30
          Top = 105
          Width = 42
          Height = 13
          Caption = 'Designer'
        end
        object Label4: TLabel
          Left = 29
          Top = 77
          Width = 43
          Height = 13
          Caption = 'Architect'
        end
        object lblcontractor: TLabel
          Left = 20
          Top = 21
          Width = 52
          Height = 13
          Caption = 'Contractor'
        end
        object Label7: TLabel
          Left = 13
          Top = 42
          Width = 55
          Height = 26
          Alignment = taCenter
          Caption = 'Contractor Job Status'
          WordWrap = True
        end
        object cbArchitect: TcxDBLookupComboBox
          Tag = 2
          Left = 78
          Top = 74
          DataBinding.DataField = 'ArchitectID'
          DataBinding.DataSource = dsJobInfo
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Name'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsBusiness
          TabOrder = 1
          Width = 175
        end
        object cbDesigner: TcxDBLookupComboBox
          Tag = 2
          Left = 78
          Top = 102
          DataBinding.DataField = 'DesignerID'
          DataBinding.DataSource = dsJobInfo
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Name'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsBusiness
          TabOrder = 2
          Width = 175
        end
        object cbContractor: TcxDBLookupComboBox
          Tag = 2
          Left = 78
          Top = 18
          DataBinding.DataField = 'ContractorID'
          DataBinding.DataSource = dsJobInfo
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Name'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsBusiness
          TabOrder = 0
          Width = 175
        end
        object edtCustomerJobStatus: TcxDBTextEdit
          Left = 78
          Top = 46
          DataBinding.DataField = 'CustomerJobStatus'
          DataBinding.DataSource = dsJobInfo
          Properties.Alignment.Horz = taCenter
          Properties.OnChange = edtCustomerJobStatusPropertiesChange
          TabOrder = 3
          OnEnter = edtCustomerJobStatusEnter
          Width = 175
        end
        object cbBidType: TcxDBLookupComboBox
          Left = 78
          Top = 129
          DataBinding.DataField = 'bidtype'
          DataBinding.DataSource = dsJobInfo
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'Description'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsProjectTypes
          TabOrder = 4
          Width = 175
        end
      end
      object gbJobSiteInfo: TGroupBox
        Left = 278
        Top = 45
        Width = 285
        Height = 160
        Caption = 'Job Site Information'
        TabOrder = 3
        object lblcity: TLabel
          Left = 46
          Top = 108
          Width = 19
          Height = 13
          Caption = 'City'
        end
        object lblstate: TLabel
          Left = 39
          Top = 136
          Width = 26
          Height = 13
          Caption = 'State'
        end
        object lblzip: TLabel
          Left = 119
          Top = 136
          Width = 14
          Height = 13
          Caption = 'Zip'
        end
        object lblsuitepobox: TLabel
          Left = 30
          Top = 75
          Width = 35
          Height = 26
          Alignment = taRightJustify
          Caption = 'Suite / PO Box'
          WordWrap = True
        end
        object lblstreetname: TLabel
          Left = 21
          Top = 53
          Width = 44
          Height = 13
          Caption = 'St. Name'
        end
        object lblstreetnum: TLabel
          Left = 24
          Top = 24
          Width = 41
          Height = 13
          Caption = 'Street #'
        end
        object edtStreetNum: TcxDBTextEdit
          Tag = 1
          Left = 71
          Top = 21
          DataBinding.DataField = 'Street_Num'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 62
        end
        object edtCity: TcxDBTextEdit
          Tag = 1
          Left = 71
          Top = 105
          DataBinding.DataField = 'job_location'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          Width = 200
        end
        object edtState: TcxDBTextEdit
          Tag = 1
          Left = 71
          Top = 133
          DataBinding.DataField = 'state'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Width = 35
        end
        object edtZip: TcxDBTextEdit
          Tag = 1
          Left = 139
          Top = 133
          DataBinding.DataField = 'zip'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 3
          Width = 50
        end
        object edtSuitePOBox: TcxDBTextEdit
          Tag = 1
          Left = 71
          Top = 77
          DataBinding.DataField = 'suitepobox'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 4
          Width = 62
        end
        object edtStreetName: TcxDBTextEdit
          Tag = 1
          Left = 71
          Top = 49
          DataBinding.DataField = 'Street_Name'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 5
          Width = 200
        end
      end
      object gbJobInfo: TGroupBox
        Left = 3
        Top = 45
        Width = 273
        Height = 160
        Caption = 'Job Information'
        TabOrder = 4
        object lbljobnum: TLabel
          Left = 29
          Top = 24
          Width = 28
          Height = 13
          Caption = 'Job #'
        end
        object lblpart: TLabel
          Left = 167
          Top = 24
          Width = 20
          Height = 13
          Caption = 'Part'
        end
        object lblJobOwner: TLabel
          Left = 25
          Top = 108
          Width = 32
          Height = 13
          Caption = 'Owner'
        end
        object lblBuyer: TLabel
          Left = 29
          Top = 136
          Width = 28
          Height = 13
          Caption = 'Buyer'
        end
        object lblSalesRep: TLabel
          Left = 12
          Top = 52
          Width = 45
          Height = 13
          Caption = 'Cab. Rep'
        end
        object lbljobname: TLabel
          Left = 10
          Top = 80
          Width = 47
          Height = 13
          Caption = 'Job Name'
        end
        object lbSalesRep: TLabel
          Left = 153
          Top = 52
          Width = 34
          Height = 13
          Alignment = taRightJustify
          Caption = 'SS Rep'
        end
        object edtOwner: TcxDBTextEdit
          Tag = 1
          Left = 64
          Top = 105
          DataBinding.DataField = 'Owner'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Style.TextColor = clWindowText
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 200
        end
        object edtBuyer: TcxDBTextEdit
          Tag = 1
          Left = 63
          Top = 133
          DataBinding.DataField = 'Buyer'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Style.TextColor = clWindowText
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          Width = 200
        end
        object edtSalesRep: TcxDBTextEdit
          Tag = 1
          Left = 64
          Top = 49
          DataBinding.DataField = 'Sales_Initial'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Style.TextColor = clWindowText
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Width = 60
        end
        object edtJobNum: TcxDBTextEdit
          Tag = 1
          Left = 64
          Top = 21
          DataBinding.DataField = 'JobNum'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          ParentShowHint = False
          Properties.Alignment.Horz = taCenter
          ShowHint = False
          Style.TextColor = clWindowText
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 3
          Width = 60
        end
        object edtPart: TcxDBTextEdit
          Tag = 1
          Left = 194
          Top = 21
          DataBinding.DataField = 'Part'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Style.TextColor = clWindowText
          StyleDisabled.TextColor = clWindowText
          TabOrder = 4
          Width = 70
        end
        object edtJobName: TcxDBTextEdit
          Tag = 1
          Left = 64
          Top = 77
          DataBinding.DataField = 'job_name'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Style.TextColor = clWindowText
          StyleDisabled.TextColor = clWindowText
          TabOrder = 5
          Width = 200
        end
        object edtPLSalesRep: TcxDBLookupComboBox
          Left = 194
          Top = 49
          DataBinding.DataField = 'SalesRep'
          DataBinding.DataSource = dsAppliance
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'SalesRep'
          Properties.ListColumns = <
            item
              FieldName = 'SalesRep'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsSalesReps
          TabOrder = 6
          Width = 70
        end
      end
    end
    object gbProductLines: TGroupBox
      Left = 1130
      Top = 1
      Width = 422
      Height = 210
      Align = alRight
      TabOrder = 1
      object grdPLSummary: TcxGrid
        Left = 11
        Top = 3
        Width = 398
        Height = 204
        TabOrder = 0
        object tvPLSummary: TcxGridDBTableView
          OnCellClick = tvPLSummaryCellClick
          DataController.DataModeController.GridMode = True
          DataController.DataSource = dsProductLineSummary
          DataController.KeyFieldNames = 'JobID'
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnHorzSizing = False
          OptionsCustomize.ColumnMoving = False
          OptionsCustomize.ColumnSorting = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.HideFocusRectOnExit = False
          OptionsSelection.HideSelection = True
          OptionsView.ScrollBars = ssNone
          OptionsView.ExpandButtonsForEmptyDetails = False
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          object tvPLSummaryJobID: TcxGridDBColumn
            Caption = 'Job ID'
            DataBinding.FieldName = 'JobID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvPLSummaryProductLineID: TcxGridDBColumn
            Caption = 'Product LineID'
            DataBinding.FieldName = 'ProductLineID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvPLSummaryProductLine: TcxGridDBColumn
            Caption = 'Product Line'
            DataBinding.FieldName = 'ProductLine'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvPLSummaryProductLineStylesGetContentStyle
            Width = 100
          end
          object tvPLSummarySortOrder: TcxGridDBColumn
            Caption = 'Sort Order'
            DataBinding.FieldName = 'SortOrder'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            SortIndex = 0
            SortOrder = soAscending
            VisibleForCustomization = False
            Width = 55
          end
          object tvPLSummaryProductSalesRep: TcxGridDBColumn
            Caption = 'Reps'
            DataBinding.FieldName = 'ProductSalesRep'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 50
          end
          object tvPLSummaryStageDate: TcxGridDBColumn
            Caption = 'Stage Date'
            DataBinding.FieldName = 'StageDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 60
          end
          object tvPLSummaryStageAmount: TcxGridDBColumn
            Caption = 'Stage Amount'
            DataBinding.FieldName = 'StageAmount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 72
          end
          object tvPLSummaryStage: TcxGridDBColumn
            Caption = 'Current Stage'
            DataBinding.FieldName = 'Stage'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvPLSummaryScheduledDeliveryDate: TcxGridDBColumn
            Caption = 'Cmitd Delv'
            DataBinding.FieldName = 'CommittedDeliveryDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 60
          end
        end
        object tvTWC: TcxGridDBTableView
          OnCellClick = tvPLSummaryCellClick
          DataController.DataSource = dsTWC
          DataController.DetailKeyFieldNames = 'ProductLine'
          DataController.KeyFieldNames = 'UniqueID'
          DataController.MasterKeyFieldNames = 'ProductLine'
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnHorzSizing = False
          OptionsCustomize.ColumnMoving = False
          OptionsCustomize.ColumnSorting = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.HideFocusRectOnExit = False
          OptionsSelection.HideSelection = True
          OptionsView.ExpandButtonsForEmptyDetails = False
          OptionsView.GroupByBox = False
          OptionsView.Header = False
          object tvTWCUniqueID: TcxGridDBColumn
            DataBinding.FieldName = 'UniqueID'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvTWCJobID: TcxGridDBColumn
            DataBinding.FieldName = 'JobID'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvTWCJobNum: TcxGridDBColumn
            Caption = 'Job#'
            DataBinding.FieldName = 'JobNum'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvTWCProductLine: TcxGridDBColumn
            Caption = 'Product Line'
            DataBinding.FieldName = 'ProductLine'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvTWCSubProductLine: TcxGridDBColumn
            Caption = 'Product Line'
            DataBinding.FieldName = 'SubProductLine'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvTWCSubProductLineStylesGetContentStyle
            Width = 85
          end
          object tvTWCProductSalesRep: TcxGridDBColumn
            Caption = 'Reps'
            DataBinding.FieldName = 'ProductSalesRep'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 50
          end
          object tvTWCStageDate: TcxGridDBColumn
            Caption = 'Stage Date'
            DataBinding.FieldName = 'StageDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 60
          end
          object tvTWCSortOrder: TcxGridDBColumn
            DataBinding.FieldName = 'SortOrder'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            VisibleForCustomization = False
            Width = 55
          end
          object tvTWCStage: TcxGridDBColumn
            DataBinding.FieldName = 'Stage'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvTWCCommittedDeliveryDate: TcxGridDBColumn
            Caption = 'Cmmit Delv Date'
            DataBinding.FieldName = 'CommittedDeliveryDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 60
          end
        end
        object lvPLSummary: TcxGridLevel
          GridView = tvPLSummary
          object lvTWC: TcxGridLevel
            GridView = tvTWC
            Visible = False
          end
        end
      end
    end
  end
  object qryJobContacts: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10#13#10';WITH JobContacts (JobID,ID,First' +
      '_Name,Last_Name,Phone,Cell,Email,Name,Title,RoleType,Sort,Billin' +
      'gContact) AS'#13#10#9'(SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9 +
      #9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name' +
      #13#10#9#9',LC.Title'#13#10#9#9','#39'Buyer'#39' AS RoleType'#13#10#9#9',2 AS Sort'#13#10#9#9',LC.Billi' +
      'ngContact'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts ' +
      'LC ON LC.ID = JD.Role_Buyer'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10 +
      #9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13 +
      #10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10 +
      #9#9','#39'Contractor'#39' AS RoleType'#13#10#9#9',1 AS Sort'#13#10#9#9',LC.BillingContact'#13 +
      #10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.I' +
      'D = JD.Role_Contractor'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELE' +
      'CT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',L' +
      'C.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'C' +
      'ustomerService'#39' AS RoleType'#13#10#9#9',7 AS Sort'#13#10#9#9',LC.BillingContact'#13 +
      #10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.I' +
      'D = JD.Role_CustomerService'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10 +
      #9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13 +
      #10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10 +
      #9#9','#39'Designer'#39' AS RoleType'#13#10#9#9',5 AS Sort'#13#10#9#9',LC.BillingContact'#13#10#9 +
      'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID ' +
      '= JD.Role_Designer'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13 +
      #10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Ph' +
      'one'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'JobSu' +
      'per'#39' AS RoleType'#13#10#9#9',6 AS Sort'#13#10#9#9',LC.BillingContact'#13#10#9'FROM PCJo' +
      'bData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role' +
      '_JobSuper'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID' +
      #13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',L' +
      'C.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Other'#39' AS Role' +
      'Type'#13#10#9#9',8 AS Sort'#13#10#9#9',LC.BillingContact'#13#10#9'FROM PCJobData JD'#13#10#9#9 +
      'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Other'#13#10#9'WHE' +
      'RE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',' +
      'LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.E' +
      'mail'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Owner'#39' AS RoleType'#13#10#9#9',3 AS S' +
      'ort'#13#10#9#9',LC.BillingContact'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN' +
      ' Leads_Contacts LC ON LC.ID = JD.Role_Owner'#13#10#9'WHERE JD.ID = @JOB' +
      'ID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10 +
      #9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Nam' +
      'e'#13#10#9#9',LC.Title'#13#10#9#9','#39'Owner 2'#39' AS RoleType'#13#10#9#9',4 AS Sort'#13#10#9#9',LC.Bi' +
      'llingContact'#13#10#9'FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN Leads_Contac' +
      'ts LC ON LC.ID = JD.Role_Owner_2'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9')'#13#10#13#10'S' +
      'ELECT * '#13#10'FROM JobContacts '#13#10'ORDER BY Sort'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 398913
      end>
    Left = 328
    Top = 580
  end
  object dsJobContacts: TDataSource
    DataSet = qryJobContacts
    Left = 328
    Top = 628
  end
  object pmClearContacts: TPopupMenu
    Left = 840
    Top = 593
    object Clear1: TMenuItem
      Caption = 'Clear'
      OnClick = Clear1Click
    end
  end
  object updJobRole: TADOCommand
    Connection = dmProductLines.conMPCS
    Parameters = <>
    Left = 928
    Top = 591
  end
  object dsFollowUp: TDataSource
    DataSet = datFollowUp
    Left = 412
    Top = 394
  end
  object alDB: TActionList
    Images = dmProductLines.imgLstNavButtons
    OnUpdate = alDBUpdate
    Left = 1044
    Top = 324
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
  object dsBusiness: TDataSource
    DataSet = qryBusiness
    Left = 553
    Top = 282
  end
  object qryBusiness: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'Select ID, Name'#13#10'From Contractor'#13#10'ORDER BY NAME'
    Parameters = <>
    Left = 552
    Top = 249
  end
  object datJobInfo: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    AfterOpen = datJobInfoAfterOpen
    BeforePost = datJobInfoBeforePost
    CommandText = 
      'SELECT '#13#10#9' JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Initial'#13#10#9',' +
      'JD.Sales_Initial AS SalesRep'#13#10#9',JD.PDSSalesRep'#13#10#9',JD.Job_Name'#13#10#9 +
      ',JD.Buyer'#13#10#9',JD.Owner'#13#10#9',JD.Contractor'#13#10#9',JD.ContractorID'#13#10#9',JD.' +
      'ArchitectID'#13#10#9',JD.DesignerID'#13#10#9',JD.Job_Location'#13#10#9',JD.Site_Ready' +
      '_Date'#13#10#9',JD.Target_GrnFldr_Complete_DT'#13#10#9',JD.Customer_Expected_D' +
      'elivery'#13#10#9',JD.Committed_Delivery_Date'#13#10#9',JD.Target_Finalized_Amo' +
      'unt'#13#10#9',JD.Target_Final_LF'#13#10#9',JD.JobStatus'#13#10#9',JD.RequestAppliance' +
      'Bid'#13#10#9',JD.NoApplianceBidReasonID'#13#10#9',JD.ReasonForNoApplianceBid'#13#10 +
      #9',JD.RequestCounterTopBid'#13#10#9',JD.NoCounterTopBidReasonID'#13#10#9',JD.Re' +
      'asonForNoCounterTopBid'#13#10#9',JD.RequestTileBid'#13#10#9',JD.NoTileBidReaso' +
      'nID'#13#10#9',JD.ReasonForNoTileBid'#13#10#9',JD.RequestFloorBid'#13#10#9',JD.NoFloor' +
      'BidReasonID'#13#10#9',JD.ReasonForNoFloorBid'#13#10#9',JD.RequestDesignBid'#13#10#9',' +
      'JD.NoDesignBidReasonID'#13#10#9',JD.ReasonForNoDesignBid'#13#10#9',JD.RequestW' +
      'indowBid'#13#10#9',JD.NoWindowBidReasonID'#13#10#9',JD.ReasonForNoWindowBid'#13#10#9 +
      ',JD.CabinetBudget'#13#10#9',JD.Deposit_Received'#13#10#9',JD.Deposit_Amount'#13#10#9 +
      ',JD.Sales_Amount'#13#10#9',JD.Approved_Sales'#13#10#9',JD.Green_Folder_Complet' +
      'ed'#13#10#9',JD.JobFolderLink'#13#10#9',JD.PriceScheduleID'#13#10#9',JD.BillingContac' +
      'tID'#13#10#9',JD.AccountManagerID'#13#10#9',JD.Role_Contractor'#13#10#9',JD.ProjectID' +
      #13#10#9',JD.pd_pctPM'#13#10#9',ROUND(CAST(DATEDIFF(DD, GETDATE(),JD.Customer' +
      '_Expected_Delivery) AS FLOAT)/ 7,1,1) AS CustExpDelvWks '#13#10#9',CTL.' +
      'bidtype'#13#10#9',CTL.bidlogtype'#13#10#9',CTL.Street_Num'#13#10#9',CTL.Street_Name'#13#10 +
      #9',CTL.SuitePOBox'#13#10#9',CTL.CustomerJobStatus'#13#10#9',CTL.State'#13#10#9',CTL.Zi' +
      'p'#13#10#9',CTL.Comments'#13#10#9',CTL.LFbid'#13#10#9',CTL.bidsubmitted'#13#10#9',CTL.BidBy'#13 +
      #10#9',CTL.bidamount'#13#10#9',CTL.Closet_Bid'#13#10#9',CTL.Closet_Bid_Amount'#13#10#9',C' +
      'TL.loggedin'#13#10#9',CTL.LoggedInBy'#13#10#9',CTL.LeadCompleteBy'#13#10#9',CTL.LeadC' +
      'ompleteDate'#13#10#9',CTL.AccountManagerNotes'#13#10#9',CTL.bidresultdate'#13#10#9',C' +
      'TL.Number_Of_Units'#13#10#9',CTL.LFBid '#13#10#9',COALESCE(JD.Final_Field_Meas' +
      'ure,FM.SecondMeasureCompletedDate, FM.FirstMeasureCompletedDate)' +
      ' AS FinalFieldMeasure'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN customteam' +
      'log CTL ON CTL.jobnum = JD.ID'#13#10#9'LEFT OUTER JOIN JobFieldMeasures' +
      ' FM ON FM.JobID = JD.ID'#13#10'WHERE JD.ID = :JobID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 3989130000c
      end>
    Left = 42
    Top = 350
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 42
    Top = 394
  end
  object datFollowUp: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    BeforePost = datFollowUpBeforePost
    AfterPost = datFollowUpAfterPost
    OnNewRecord = datFollowUpNewRecord
    CommandText = 
      'SELECT '#13#10#9' ID'#13#10#9',fielda'#13#10#9',JobID'#13#10#9',datelogged'#13#10#9',userlogged'#13#10#9',' +
      'chagefrom'#13#10#9',Contact'#13#10#9',why'#13#10#9',changeto'#13#10#9',wonum'#13#10#9',StatusID'#13#10#9',' +
      'Blank'#13#10#9',JobID_New'#13#10#9',ActionTaken'#13#10#9',FollowUpSource'#13#10#9',ProductTy' +
      'pe'#13#10'FROM ChangeLog'#13#10'WHERE JobID_New = :JobID'#13#10'ORDER BY datelogge' +
      'd DESC'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 398913
      end>
    Left = 415
    Top = 351
  end
  object datCabinet: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    AfterOpen = datCabinetAfterOpen
    OnNewRecord = datCabinetNewRecord
    CommandText = 
      'SELECT JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Contractor'#13#10#9',JD.Desc' +
      'ription'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.deposit_received' +
      #13#10#9',JD.sales_Field_Measure'#13#10#9',JD.final_Field_Measure'#13#10#9',JD.role_' +
      'contractor'#13#10#9',JD.role_Buyer'#13#10#9',JD.role_Owner'#13#10#9',JD.role_JobSuper' +
      #13#10#9',JD.Role_Designer'#13#10#9',JD.ContractorID'#13#10#9',JD.Sales_amount'#13#10#9',JD' +
      '.LF_Size'#13#10#9',JD.Customer_Expected_Delivery'#13#10#9',JD.Target_GrnFldr_C' +
      'omplete_DT'#13#10#9',JD.Target_Finalized_Amount'#13#10#9',JD.Target_Final_LF'#13#10 +
      #9',JD.Design_Deposit_Received'#13#10#9',JD.Design_Deposit_Amount'#13#10#9',JD.D' +
      'eposit_Invoiced'#13#10#9',JD.Deposit_Amount'#13#10#9',JD.Approved_Sales'#13#10#9',JD.' +
      'CabinetBudget'#13#10#9',JD.InstallScorecardDate'#13#10#9',JD.Shipped'#13#10#9',JD.Com' +
      'mitted_Delivery_Date'#13#10#9',JD.Mfg_Start'#13#10#9',JD.Finalized_Sales_Amoun' +
      't'#13#10#9',JD.Finalized_Sales'#13#10#9',JD.Green_Folder_Completed'#13#10#9',JD.Close' +
      'd_by_Mfg'#13#10#9',JD.ApplianceProviderID'#13#10#9',JD.PriceScheduleID'#13#10#9',JD.S' +
      'alesProbability'#13#10#9',JD.BillingContactID'#13#10#9',CTL.Comments'#13#10#9',CTL.bi' +
      'dlogtype'#13#10#9',CTL.BidBy'#13#10#9',CTL.BidDueDate'#13#10#9',CTL.bidsubmitted'#13#10#9',C' +
      'TL.bidamount'#13#10#9',CTL.LFbid'#13#10#9',CTL.Closet_Bid'#13#10#9',CTL.Closet_Bid_Am' +
      'ount'#13#10#9',CTL.LeadLoginDate'#13#10#9',CTL.LeadLoginBy'#13#10#9',CTL.LeadComplete' +
      'By'#13#10#9',CTL.LeadCompleteDate'#13#10#9',CTL.AccountManagerNotes'#13#10#9',CTL.log' +
      'gedin'#13#10#9',CTL.LoggedInBy'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN customte' +
      'amlog CTL ON CTL.jobnum = JD.ID'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 3989130000c
      end>
    Left = 98
    Top = 350
  end
  object dsCabinet: TDataSource
    DataSet = datCabinet
    Left = 98
    Top = 394
  end
  object datAppliance: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    BeforePost = datApplianceBeforePost
    OnNewRecord = datApplianceNewRecord
    CommandText = 'SELECT *'#13#10'FROM Appliance_Jobs'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 398913
      end>
    Left = 133
    Top = 350
  end
  object dsAppliance: TDataSource
    DataSet = datAppliance
    Left = 132
    Top = 394
  end
  object datPCJobDataCustomProcess: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    OnNewRecord = datPCJobDataCustomProcessNewRecord
    CommandText = 'SELECT *'#13#10'FROM PCJobData_Custom_Process'#13#10'WHERE JobID =  :JobID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 398913
      end>
    Left = 233
    Top = 792
  end
  object dsPCJobDataCustomProcess: TDataSource
    DataSet = datPCJobDataCustomProcess
    Left = 233
    Top = 824
  end
  object updCustomTeamLog: TADOCommand
    CommandText = 
      'UPDATE CustomTeamLog '#13#10#9'SET NextFollowupDate = :Date '#13#10'WHERE Job' +
      'Num = :JobID'
    Connection = dmProductLines.conMPCS
    Parameters = <
      item
        Name = 'Date'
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
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 49
    Top = 787
  end
  object qryReasonForNoApplianceBid: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT'#13#10#9'ID'#13#10#9',NoApplianceBidReason'#13#10'FROM NoApplianceBidReasons'
    Parameters = <>
    Left = 397
    Top = 496
  end
  object dsReasonForNoApplianceBid: TDataSource
    DataSet = qryReasonForNoApplianceBid
    Left = 429
    Top = 496
  end
  object qryProductLineRole: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @USERID VARCHAR(25) = :UserID'#13#10'SELECT '#13#10#9'CASE '#13#10#9#9'WHEN I' +
      'SNULL(U.AllowProductLine,0) = 1 THEN '#39'IsSupervisor'#39#13#10#9#9'WHEN SR.U' +
      'serID IS NOT NULL THEN '#39'IsSales'#39#13#10#9'END AS ProductLineRole'#13#10'FROM ' +
      'gasBinder.dbo.Users U'#13#10#9'LEFT OUTER JOIN mpcs.dbo.SalesReps SR ON' +
      ' SR.UserID = U.UserID'#13#10'WHERE U.UserID = @USERID AND U.Status = '#39 +
      'Enabled'#39#13#10#9'AND (CASE '#13#10#9#9'WHEN ISNULL(U.AllowProductLine,0) = 1 T' +
      'HEN '#39'IsSupervisor'#39#13#10#9#9'WHEN SR.UserID IS NOT NULL THEN '#39'IsSales'#39#13 +
      #10#9'END'#13#10') IS NOT NULL '
    Parameters = <
      item
        Name = 'UserID'
        DataType = ftString
        Size = 6
        Value = 'DavidT'
      end>
    Left = 184
    Top = 579
  end
  object qryReasonForNoCounterTopBid: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9'ID'#13#10#9',NoCounterTopBidReason'#13#10'FROM NoCounterTopBidReason' +
      's'
    Parameters = <>
    Left = 397
    Top = 592
  end
  object dsReasonForNoCounterTopBid: TDataSource
    DataSet = qryReasonForNoCounterTopBid
    Left = 429
    Top = 584
  end
  object datCounterTop: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    BeforePost = datCounterTopBeforePost
    OnNewRecord = datApplianceNewRecord
    CommandText = 
      'SELECT CT.*'#13#10#9',F.SSBidDue_Date'#13#10#9',F.SSPriceScheduleID'#13#10#9',F.SSReq' +
      'uested_By'#13#10#9',F.SSRequested_Date'#13#10#9',F.SSComplete_By'#13#10#9',F.SSComple' +
      'te_Date'#13#10#9',F.SSEstReview_By'#13#10#9',F.SSEstReview_Date'#13#10'FROM CounterT' +
      'op_Jobs CT'#13#10#9'LEFT OUTER JOIN'#13#10#9'(SELECT '#13#10#9#9'JobID'#13#10#9#9',SSBidDue_Da' +
      'te'#13#10#9#9',SSPriceScheduleID'#13#10#9#9',SSRequested_By'#13#10#9#9',SSRequested_Date' +
      #13#10#9#9',SSComplete_By'#13#10#9#9',SSComplete_Date'#13#10#9#9',SSEstReview_By'#13#10#9#9',SS' +
      'EstReview_Date'#13#10#9'FROM Floor_Jobs) F ON F.JobID = CT.JobID'#13#10'WHERE' +
      ' CT.JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 398913
      end>
    Left = 168
    Top = 350
  end
  object dsCounterTop: TDataSource
    DataSet = datCounterTop
    Left = 167
    Top = 394
  end
  object cmdInsAppliance: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @USERID VARCHAR(50) = :User' +
      'ID '#13#10#13#10'DECLARE @HASAPPLIANCE BIT'#13#10'DECLARE @ACCOUNTMANAGERID INT'#13 +
      #10'DECLARE @SALESREP VARCHAR(10)'#13#10#13#10'SET @SALESREP = (SELECT Applia' +
      'nceRep '#13#10#9#9#9#9' FROM AssignedProductReps'#13#10#9#9#9#9' WHERE SalesRep = (S' +
      'ELECT Sales_Initial FROM PCJobData WHERE ID = @JOBID))'#13#10#13#10'SET @A' +
      'CCOUNTMANAGERID = '#13#10#9'(SELECT C.AccountManagerID'#13#10#9' FROM PCJobDat' +
      'a JD'#13#10#9#9'LEFT OUTER JOIN (SELECT ID, AccountManagerID FROM Contra' +
      'ctor) C ON C.ID = JD.ContractorID'#13#10#9' WHERE JD.ID = @JOBID)'#13#10#13#10'SE' +
      'T @HASAPPLIANCE = ISNULL((SELECT 1 FROM Appliance_Jobs WHERE Job' +
      'ID = @JOBID),0)'#13#10#13#10'IF @HASAPPLIANCE = 0'#13#10'BEGIN'#13#10#9'INSERT INTO App' +
      'liance_Jobs (JobID, LoggedIn_By, LoggedIn_Date, AccountManagerID' +
      ', SalesRep)'#13#10#9'VALUES (@JOBID, @USERID, GETDATE(), @ACCOUNTMANAGE' +
      'RID, @SALESREP)'#13#10'END'
    Connection = dmProductLines.conMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 52
    Top = 519
  end
  object cmdInsCounterTop: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @USERID VARCHAR(50) = :User' +
      'ID '#13#10#13#10'DECLARE @HASCOUNTERTOP BIT'#13#10'DECLARE @ACCOUNTMANAGERID INT' +
      #13#10#13#10'DECLARE @SALESREP VARCHAR(10)'#13#10#13#10'SET @SALESREP = (SELECT Cou' +
      'nterTopRep '#13#10#9'FROM AssignedProductReps'#13#10#9'WHERE SalesRep = (SELEC' +
      'T Sales_Initial FROM PCJobData WHERE ID = @JOBID))'#13#10#13#10'SET @ACCOU' +
      'NTMANAGERID = '#13#10#9'(SELECT C.AccountManagerID'#13#10#9' FROM PCJobData JD' +
      #13#10#9#9'LEFT OUTER JOIN (SELECT ID, AccountManagerID FROM Contractor' +
      ') C ON C.ID = JD.ContractorID'#13#10#9' WHERE JD.ID = @JOBID)'#13#10#13#10'SET @H' +
      'ASCOUNTERTOP = ISNULL((SELECT 1 FROM CounterTop_Jobs WHERE JobID' +
      ' = @JOBID),0)'#13#10#13#10'IF @HASCOUNTERTOP = 0'#13#10'BEGIN'#13#10#9'INSERT INTO Coun' +
      'terTop_Jobs (JobID, LoggedIn_By, LoggedIn_Date, AccountManagerID' +
      ', SalesRep)'#13#10#9'VALUES (@JOBID, @USERID, GETDATE(), @ACCOUNTMANAGE' +
      'RID, @SALESREP)'#13#10'END'#13#10
    Connection = dmProductLines.conMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 52
    Top = 561
  end
  object qrySalesReps: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT *'#13#10'FROM dbo.SalesReps'#13#10'WHERE (Active = 1)'#13#10'ORDER BY Name'#13 +
      #10
    Parameters = <>
    Left = 944
    Top = 288
  end
  object dsSalesReps: TDataSource
    DataSet = qrySalesReps
    Left = 944
    Top = 336
  end
  object qryAppPOSummary: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'PO_Num'#13#10#9',CASE WHEN InstallPO =  1 THEN '#39'Install'#39' ELSE' +
      ' '#39'Product'#39' END AS POType'#13#10#9',SUM(Amount) AS Amount'#13#10'FROM _MTO_Pur' +
      'chaseOrders'#13#10'WHERE JobID = :JobID AND ProductLine = '#39'Appliance'#39#13 +
      #10'GROUP BY '#13#10#9'PO_Num'#13#10#9',CASE WHEN InstallPO =  1 THEN '#39'Install'#39' E' +
      'LSE '#39'Product'#39' END'#13#10'ORDER BY ISNULL(CASE WHEN InstallPO =  1 THEN' +
      ' '#39'Install'#39' ELSE '#39'Product'#39' END,0) DESC'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '396554'
      end>
    Left = 624
    Top = 528
  end
  object dsAppPOSummary: TDataSource
    DataSet = qryAppPOSummary
    Left = 624
    Top = 560
  end
  object qryPOInfo: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'AJ.JobID'#13#10#9',SUBSTRING((SELECT ISNULL(CAST(PO.OrderRefe' +
      'rence AS VARCHAR(10)),'#39#39')+'#39','#39' '#13#10#9'  FROM _MTO_PurchaseOrders PO'#13#10 +
      #9'  WHERE PO.JobID = AJ.JobID AND PO.ProductLine = '#39'Appliance'#39#13#10' ' +
      ' '#9'  GROUP BY ISNULL(CAST(PO.OrderReference AS VARCHAR(10)),'#39#39') F' +
      'OR XML PATH('#39#39')), 1, (LEN((SELECT ISNULL(CAST(PO.OrderReference ' +
      'AS VARCHAR(10)),'#39#39')+'#39','#39' '#13#10#9'  FROM _MTO_PurchaseOrders PO'#13#10#9'  WHE' +
      'RE PO.JobID = AJ.JobID AND PO.ProductLine = '#39'Appliance'#39#13#10'  '#9'  GR' +
      'OUP BY ISNULL(CAST(PO.OrderReference AS VARCHAR(10)),'#39#39') FOR XML' +
      ' PATH('#39#39')))-1)) AS OrderRefs'#13#10'FROM dbo.Appliance_Jobs AS AJ'#13#10'WHE' +
      'RE AJ.JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 399363
      end>
    Left = 129
    Top = 538
  end
  object dsPOInfo: TDataSource
    DataSet = qryPOInfo
    Left = 129
    Top = 570
  end
  object dsProductLineSummary: TDataSource
    DataSet = spViewProductLines
    Left = 1208
    Top = 89
  end
  object srProductLines: TcxStyleRepository
    Left = 1272
    Top = 272
    PixelsPerInch = 96
    object styAdmin: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
  end
  object spViewProductLines: TADOStoredProc
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    ProcedureName = 'spViewProductLineswithAM;1'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = 0
      end
      item
        Name = '@JOBID'
        Attributes = [paNullable]
        DataType = ftInteger
        Precision = 10
        Value = 40616
      end
      item
        Name = '@HIDEBLANK'
        Attributes = [paNullable]
        DataType = ftBoolean
        Value = False
      end>
    Prepared = True
    Left = 1208
    Top = 41
  end
  object qryAppPriceSchedule: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Appliance_Price_Schedule'#13#10'ORDER BY Name'
    Parameters = <>
    Left = 721
    Top = 631
  end
  object dsAppPriceSchedule: TDataSource
    DataSet = qryAppPriceSchedule
    Left = 721
    Top = 663
  end
  object qryCabLeadTime: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10#13#10'SELECT '#13#10#9'JD.ID, JD.JobNum, JD.Pa' +
      'rt'#13#10#9',JD.Customer_Expected_Delivery'#13#10#9',JLT.LeadTime AS JobLeadTi' +
      'me'#13#10#9',CLT.LeadTime AS CabinetsLeadTime'#13#10#9',COALESCE(JLT.LeadTime,' +
      'CLT.LeadTime) AS LeadTime'#13#10#9',ROUND(CAST(DATEDIFF(DD, GETDATE(),J' +
      'D.Customer_Expected_Delivery) AS FLOAT)/ 7,1,1) AS CustExpDelvWk' +
      's'#13#10#9',ROUND(CAST(DATEDIFF(DD, GETDATE(),JD.Customer_Expected_Deli' +
      'very) AS FLOAT)/ 7 - COALESCE(JLT.LeadTime,CLT.LeadTime),1,1) AS' +
      ' LeadDiff'#13#10'FROM PCJobData JD'#13#10#9'LEFT OUTER JOIN (SELECT TOP 1 * F' +
      'ROM Job_Lead_Time ORDER BY ID DESC)JLT ON JLT.JobID =JD.ID'#13#10#9'CRO' +
      'SS JOIN (SELECT TOP 1 * FROM Cabinet_Lead_Time ORDER BY ID DESC)' +
      ' CLT'#13#10'WHERE JD.ID = @JOBID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 588
    Top = 246
  end
  object dsCabLeadTime: TDataSource
    DataSet = qryCabLeadTime
    Left = 588
    Top = 278
  end
  object datDesign: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    BeforePost = datDesignBeforePost
    OnNewRecord = datDesignNewRecord
    CommandText = 'SELECT *'#13#10'FROM Design_Jobs'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 398913
      end>
    Left = 203
    Top = 350
  end
  object dsDesign: TDataSource
    DataSet = datDesign
    Left = 202
    Top = 394
  end
  object cmdInsDesign: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @USERID VARCHAR(50) = :User' +
      'ID '#13#10#13#10'DECLARE @HASDesign BIT'#13#10'DECLARE @ACCOUNTMANAGERID INT'#13#10'DE' +
      'CLARE @SALESREP VARCHAR(10)'#13#10#13#10'SET @SALESREP = (SELECT DesignRep' +
      ' '#13#10#9#9'FROM AssignedProductReps'#13#10#9#9'WHERE SalesRep = (SELECT Sales_' +
      'Initial FROM PCJobData WHERE ID = @JOBID))'#13#10#13#10'SET @ACCOUNTMANAGE' +
      'RID = '#13#10#9'(SELECT C.AccountManagerID'#13#10#9' FROM PCJobData JD'#13#10#9#9'LEFT' +
      ' OUTER JOIN (SELECT ID, AccountManagerID FROM Contractor) C ON C' +
      '.ID = JD.ContractorID'#13#10#9' WHERE JD.ID = @JOBID)'#13#10#13#10'SET @HASDesign' +
      ' = ISNULL((SELECT 1 FROM Design_Jobs WHERE JobID = @JOBID),0)'#13#10#13 +
      #10'IF @HASDesign = 0'#13#10'BEGIN'#13#10#9'INSERT INTO Design_Jobs (JobID, Logg' +
      'edIn_By, LoggedIn_Date, AccountManagerID, SalesRep)'#13#10#9'VALUES (@J' +
      'OBID, @USERID, GETDATE(),@ACCOUNTMANAGERID, @SALESREP)'#13#10'END'#13#10
    Connection = dmProductLines.conMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 52
    Top = 693
  end
  object datWindow: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    BeforePost = datWindowBeforePost
    OnNewRecord = datApplianceNewRecord
    CommandText = 'SELECT *'#13#10'FROM Window_Jobs'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 398913
      end>
    Left = 274
    Top = 350
  end
  object dsWindow: TDataSource
    DataSet = datWindow
    Left = 272
    Top = 394
  end
  object cmdInsWindow: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @USERID VARCHAR(50) = :User' +
      'ID '#13#10#13#10'DECLARE @HASWindow BIT'#13#10'DECLARE @ACCOUNTMANAGERID INT'#13#10'DE' +
      'CLARE @SALESREP VARCHAR(10)'#13#10#13#10'SET @SALESREP = (SELECT WindowRep' +
      ' '#13#10#9#9'FROM AssignedProductReps'#13#10#9#9'WHERE SalesRep = (SELECT Sales_' +
      'Initial FROM PCJobData WHERE ID = @JOBID))'#13#10'SET @ACCOUNTMANAGERI' +
      'D = '#13#10#9'(SELECT C.AccountManagerID'#13#10#9' FROM PCJobData JD'#13#10#9#9'LEFT O' +
      'UTER JOIN (SELECT ID, AccountManagerID FROM Contractor) C ON C.I' +
      'D = JD.ContractorID'#13#10#9' WHERE JD.ID = @JOBID)'#13#10#13#10'SET @HASWindow =' +
      ' ISNULL((SELECT 1 FROM Window_Jobs WHERE JobID = @JOBID),0)'#13#10#13#10'I' +
      'F @HASWindow = 0'#13#10'BEGIN'#13#10#9'INSERT INTO Window_Jobs (JobID, Logged' +
      'In_By, LoggedIn_Date,AccountManagerID, SalesRep)'#13#10#9'VALUES (@JOBI' +
      'D, @USERID, GETDATE(), @ACCOUNTMANAGERID, @SALESREP)'#13#10'END'#13#10
    Connection = dmProductLines.conMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 52
    Top = 744
  end
  object qryReasonForNoDesignBid: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT'#13#10#9'ID'#13#10#9',NoDesignBidReason'#13#10'FROM NoDesignBidReasons'
    Parameters = <>
    Left = 397
    Top = 624
  end
  object dsReasonForNoDesignBid: TDataSource
    DataSet = qryReasonForNoDesignBid
    Left = 429
    Top = 616
  end
  object qryReasonForNoWindowBid: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT'#13#10#9'ID'#13#10#9',NoWindowBidReason'#13#10'FROM NoWindowBidReasons'
    Parameters = <>
    Left = 397
    Top = 560
  end
  object dsReasonForNoWindowBid: TDataSource
    DataSet = qryReasonForNoWindowBid
    Left = 429
    Top = 552
  end
  object datFloor: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    BeforePost = datFloorBeforePost
    OnNewRecord = datApplianceNewRecord
    CommandText = 'SELECT *'#13#10'FROM Floor_Jobs'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 398189
      end>
    Left = 238
    Top = 350
  end
  object dsFloor: TDataSource
    DataSet = datFloor
    Left = 237
    Top = 394
  end
  object cmdInsFloor: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @USERID VARCHAR(50) = :User' +
      'ID '#13#10#13#10'DECLARE @HASFloor BIT'#13#10'DECLARE @ACCOUNTMANAGERID INT'#13#10'DEC' +
      'LARE @SALESREP VARCHAR(10)'#13#10#13#10'SET @SALESREP = (SELECT FloorRep '#13 +
      #10#9#9'FROM AssignedProductReps'#13#10#9#9'WHERE SalesRep = (SELECT Sales_In' +
      'itial FROM PCJobData WHERE ID = @JOBID))'#13#10#13#10'SET @ACCOUNTMANAGERI' +
      'D = '#13#10#9'(SELECT C.AccountManagerID'#13#10#9' FROM PCJobData JD'#13#10#9#9'LEFT O' +
      'UTER JOIN (SELECT ID, AccountManagerID FROM Contractor) C ON C.I' +
      'D = JD.ContractorID'#13#10#9' WHERE JD.ID = @JOBID)'#13#10#13#10'SET @HASFloor = ' +
      'ISNULL((SELECT 1 FROM Floor_Jobs WHERE JobID = @JOBID),0)'#13#10#13#10'IF ' +
      '@HASFloor = 0'#13#10'BEGIN'#13#10#9'INSERT INTO Floor_Jobs (JobID, LoggedIn_B' +
      'y, LoggedIn_Date, AccountManagerID, Salesrep)'#13#10#9'VALUES (@JOBID, ' +
      '@USERID, GETDATE(), @ACCOUNTMANAGERID, @SALESREP)'#13#10'END'#13#10
    Connection = dmProductLines.conMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 52
    Top = 603
  end
  object qryFLPOSummary: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'PO_Num'#13#10#9',CASE WHEN InstallPO =  1 THEN '#39'Install'#39' ELSE' +
      ' '#39'Product'#39' END AS POType'#13#10#9',SUM(Amount) AS Amount'#13#10'FROM _MTO_Pur' +
      'chaseOrders'#13#10'WHERE JobID = :JobID AND ProductLine IN ('#39'Flooring'#39 +
      ')'#13#10'GROUP BY '#13#10#9'PO_Num'#13#10#9',CASE WHEN InstallPO =  1 THEN '#39'Install'#39 +
      ' ELSE '#39'Product'#39' END'#13#10'ORDER BY ISNULL(CASE WHEN InstallPO =  1 TH' +
      'EN '#39'Install'#39' ELSE '#39'Product'#39' END,0) DESC'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '400385'
      end>
    Left = 726
    Top = 528
  end
  object dsFLPOSummary: TDataSource
    DataSet = qryWDPOSummary
    Left = 726
    Top = 560
  end
  object qryCanBid: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT JobID'#13#10#9',CAST('#13#10#9'  CASE WHEN RequestApplianceBid IS NOT N' +
      'ULL AND RequestCounterTopBid IS NOT NULL THEN 1 ELSE 0 END AS BI' +
      'T) '#13#10#9'  AS CanBid'#13#10'FROM ProductLineBids'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 848
    Top = 400
  end
  object datProductLineBids: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    AfterOpen = datProductLineBidsAfterOpen
    BeforePost = datProductLineBidsBeforePost
    OnNewRecord = datProductLineBidsNewRecord
    CommandText = 'SELECT *'#13#10'FROM ProductLineBids'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 488
    Top = 642
  end
  object dsProductLineBids: TDataSource
    DataSet = datProductLineBids
    Left = 488
    Top = 671
  end
  object qryApplianceProvider: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Appliance_Provider'#13#10'ORDER BY Name'
    Parameters = <>
    Left = 881
    Top = 807
  end
  object dsApplianceProvider: TDataSource
    DataSet = qryApplianceProvider
    Left = 881
    Top = 839
  end
  object qryMeetingCount: TADOQuery
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    SQL.Strings = (
      'SELECT COUNT(*) AS MeetingCount '
      'FROM ShowroomMeeting '
      'WHERE JobID = :JobID')
    Left = 217
    Top = 640
  end
  object qryAllowProductLines: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @USERID VARCHAR(50) = :UserID'#13#10'SELECT'#9#13#10#9'U.UserID'#13#10#9',U.S' +
      'tatus'#13#10#9',U.AllowProductLine'#13#10#9',ISNULL(UPL.AllowCabinets, 0) AS A' +
      'llowCabinets'#13#10#9',ISNULL(UPL.AllowAppliance, 0) AS AllowAppliance'#13 +
      #10#9',ISNULL(UPL.AllowSolidSurface, 0) AS AllowSolidSurface'#13#10#9',ISNU' +
      'LL(UPL.AllowFlooring, 0) AS AllowFlooring'#13#10#9',ISNULL(UPL.AllowDes' +
      'ignServices, 0) AS AllowDesignServices'#13#10#9',ISNULL(UPL.AllowWindow' +
      'Covering, 0) AS AllowWindowCovering'#13#10'FROM gasBinder.dbo.Users U'#13 +
      #10#9'LEFT OUTER JOIN gasBinder.dbo.UserProductLines UPL ON UPL.User' +
      'ID = U.UserID'#13#10'WHERE U.UserID = @USERID'
    Parameters = <
      item
        Name = 'UserID'
        DataType = ftString
        Size = 50
        Value = Null
      end>
    Left = 305
    Top = 680
  end
  object qryCttPriceSchedule: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM CounterTop_Price_Schedule'#13#10'ORDER BY ID DESC'
    Parameters = <>
    Left = 753
    Top = 631
  end
  object dsCttPriceSchedule: TDataSource
    DataSet = qryCttPriceSchedule
    Left = 753
    Top = 663
  end
  object qryCabPriceschedule: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Job_Price_Schedule'#13#10'ORDER BY Name'
    Parameters = <>
    Left = 689
    Top = 631
  end
  object dsCabPriceschedule: TDataSource
    DataSet = qryCabPriceschedule
    Left = 689
    Top = 663
  end
  object qryWCPriceschedule: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Window_Price_Schedule'#13#10'ORDER BY Name'
    Parameters = <>
    Left = 785
    Top = 631
  end
  object dsWCPriceschedule: TDataSource
    DataSet = qryWCPriceschedule
    Left = 785
    Top = 663
  end
  object qryBillingContacts: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10#13#10';WITH BillingContacts (JobID,ID,F' +
      'irst_Name,Last_Name,Phone,Cell,Email,Name,Title,ProductLine,Role' +
      'Type,BillingContact) AS'#13#10#9'(SELECT '#13#10#9#9' JD.ID'#13#10#9#9',LC.ID'#13#10#9#9',LC.Fi' +
      'rst_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13 +
      #10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Cabinets'#39' AS ProductLine'#13#10#9#9','#39'Bill' +
      'ing Contact'#39' AS RoleType'#13#10#9#9',JD.BillingContactID'#13#10#9'FROM PCJobDat' +
      'a JD'#13#10#9#9'INNER JOIN Leads_Contacts LC ON LC.ID = JD.BillingContac' +
      'tID'#13#10#9'WHERE JD.ID = @JOBID'#13#10#9'UNION ALL'#13#10#13#10#9'SELECT '#13#10#9#9' AJ.JobID'#13 +
      #10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC' +
      '.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Appliance'#39' AS P' +
      'roducLine'#13#10#9#9','#39'Billing Contact'#39' AS RoleType'#13#10#9#9',AJ.BillingContac' +
      'tID'#13#10#9'FROM Appliance_Jobs AJ'#13#10#9#9'INNER JOIN Leads_Contacts LC ON ' +
      'LC.ID = AJ.BillingContactID'#13#10#9'WHERE AJ.JobID = @JOBID'#13#10#9'UNION AL' +
      'L'#13#10#13#10#9'SELECT '#13#10#9#9' CJ.JobID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.La' +
      'st_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC' +
      '.Title'#13#10#9#9','#39'Solid Surface'#39' AS ProductLine'#13#10#9#9','#39'Billing Contact'#39' ' +
      'AS RoleType'#13#10#9#9',CJ.BillingContactID'#13#10#9'FROM CounterTop_Jobs CJ'#13#10#9 +
      #9'INNER JOIN Leads_Contacts LC ON LC.ID = CJ.BillingContactID'#13#10#9'W' +
      'HERE CJ.JobID = @JOBID'#13#10#9'UNION ALL'#13#10#13#10#9'SELECT '#13#10#9#9' FJ.JobID'#13#10#9#9',' +
      'LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cel' +
      'l'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Flooring'#39' AS Produc' +
      'tLine'#13#10#9#9','#39'Billing Contact'#39' AS RoleType'#13#10#9#9',FJ.BillingContactID'#13 +
      #10#9'FROM Floor_Jobs FJ'#13#10#9#9'INNER JOIN Leads_Contacts LC ON LC.ID = ' +
      'FJ.BillingContactID'#13#10#9'WHERE FJ.JobID = @JOBID'#13#10#13#10#9'UNION ALL'#13#10#9'SE' +
      'LECT '#13#10#9#9' DJ.JobID'#13#10#9#9',LC.ID'#13#10#9#9',LC.First_Name'#13#10#9#9',LC.Last_Name'#13 +
      #10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Email'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10 +
      #9#9','#39'Design Service'#39' AS ProductLine'#13#10#9#9','#39'Billing Contact'#39' AS Role' +
      'Type'#13#10#9#9',DJ.BillingContactID'#13#10#9'FROM Design_Jobs DJ'#13#10#9#9'INNER JOIN' +
      ' Leads_Contacts LC ON LC.ID = DJ.BillingContactID'#13#10#9'WHERE DJ.Job' +
      'ID = @JOBID'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' WJ.JobID'#13#10#9#9',LC.ID'#13#10#9#9',LC.' +
      'First_Name'#13#10#9#9',LC.Last_Name'#13#10#9#9',LC.Phone'#13#10#9#9',LC.Cell'#13#10#9#9',LC.Emai' +
      'l'#13#10#9#9',LC.Name'#13#10#9#9',LC.Title'#13#10#9#9','#39'Window Covering'#39' AS ProductLine'#13 +
      #10#9#9','#39'Billing Contact'#39' AS RoleType'#13#10#9#9',WJ.BillingContactID'#13#10#9'FROM' +
      ' Window_Jobs WJ'#13#10#9#9'INNER JOIN Leads_Contacts LC ON LC.ID = WJ.Bi' +
      'llingContactID'#13#10#9'WHERE WJ.JobID = @JOBID'#13#10#9')'#13#10#13#10'SELECT * '#13#10'FROM ' +
      'BillingContacts '#13#10
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 402105
      end>
    Left = 248
    Top = 532
  end
  object dsBillingContacts: TDataSource
    DataSet = qryBillingContacts
    Left = 248
    Top = 564
  end
  object pmClearBillContact: TPopupMenu
    Left = 568
    Top = 481
    object MenuItem1: TMenuItem
      Caption = 'Clear'
      OnClick = MenuItem1Click
    end
  end
  object qryJobStatus: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT JobStatus '#13#10'FROM JobStatus'#13#10'ORDER BY SortOrder'
    Parameters = <>
    Left = 861
    Top = 296
  end
  object dsJobStatus: TDataSource
    DataSet = qryJobStatus
    Left = 861
    Top = 344
  end
  object updAddApplianceProvider: TADOCommand
    CommandText = 
      'DECLARE @VENDOR VARCHAR(250) = :VendorName'#13#10'DECLARE @FOUND INT =' +
      ' 0'#13#13#13#10'SET @FOUND = (SELECT COUNT(*) FROM Appliance_Provider WHER' +
      'E [Name] = @VENDOR)'#13#13#13#10'IF @FOUND = 0'#13#13#10'BEGIN'#13#10#13#9'INSERT INTO Appl' +
      'iance_Provider ([Name]) VALUES (@VENDOR)'#13#13#10'END'
    Connection = dmProductLines.conMPCS
    Parameters = <
      item
        Name = 'VendorName'
        DataType = ftString
        Size = 250
        Value = Null
      end>
    Left = 49
    Top = 831
  end
  object qryApplianceDeliveries: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' ID'#13#10#9',AppID'#13#10#9',PONUm'#13#10#9',RequestDate'#13#10#9',AvailableDate'#13 +
      #10#9',CommittedSiteInspection'#13#10#9',SiteInspectionComplete'#13#10#9',Committe' +
      'dDeliveryDate'#13#10#9',ShipDate'#13#10#9',InstallCompleteDate'#13#10#9',Comments'#13#10'FR' +
      'OM Appliance_Delivery'#13#10'WHERE AppID = :ApplianceID'#13#10
    Parameters = <
      item
        Name = 'ApplianceID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 544
    Top = 328
  end
  object dsApplianceDeliveries: TDataSource
    DataSet = qryApplianceDeliveries
    Left = 544
    Top = 376
  end
  object datApplianceDelivery: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    AfterPost = datApplianceDeliveryAfterPost
    OnNewRecord = datApplianceDeliveryNewRecord
    CommandText = 'SELECT *'#13#10'FROM Appliance_Delivery'
    Parameters = <>
    Left = 360
    Top = 240
  end
  object dsApplianceDelivery: TDataSource
    DataSet = datApplianceDelivery
    Left = 464
    Top = 240
  end
  object qryAppCurrentPriceSchedule: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT TOP 1 ID'#13#10'FROM Appliance_Price_Schedule'#13#10'ORDER BY ID DESC'
    Parameters = <>
    Left = 657
    Top = 350
  end
  object qryAccountManagers: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT  * FROM AccountManagers'
    Parameters = <>
    Left = 273
    Top = 222
  end
  object dsAccountManagers: TDataSource
    DataSet = qryAccountManagers
    Left = 273
    Top = 253
  end
  object qryMethodOfContactJobs: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM MethodOfContactJobs'#13#10
    Parameters = <>
    Left = 488
    Top = 800
  end
  object dsMethodOfContactJobs: TDataSource
    DataSet = qryMethodOfContactJobs
    Left = 488
    Top = 848
  end
  object qryReasonForNoFloorBid: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT'#13#10#9'ID'#13#10#9',NoFloorBidReason'#13#10'FROM NoFloorBidReasons'
    Parameters = <>
    Left = 397
    Top = 528
  end
  object dsReasonForNoFloorBid: TDataSource
    DataSet = qryReasonForNoFloorBid
    Left = 429
    Top = 528
  end
  object qryContractorInfo: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Contractor'#13#10'WHERE ID = :ContractorID'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 1408
    Top = 273
  end
  object qryRecipients: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT eMail'#13#10'FROM gasBinder.dbo.Users '#13#10'WHERE Status = '#39'ENABLED' +
      #39' AND eMail IS NOT NULL '#13#10#9'AND ((UserInitials = :UserID) OR (Not' +
      'ifyNewJob = 1 )) '
    Parameters = <
      item
        Name = 'UserID'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 5
        Value = Null
      end>
    Left = 936
    Top = 225
  end
  object qryContactInfo: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM Leads_Contacts '#13#10'WHERE ID = :ContactID'
    Parameters = <
      item
        Name = 'ContactID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 976
    Top = 225
  end
  object datTile: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    BeforePost = datTileBeforePost
    OnNewRecord = datApplianceNewRecord
    CommandText = 'SELECT *'#13#10'FROM Tile_Jobs'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 398189
      end>
    Left = 309
    Top = 350
  end
  object dsTile: TDataSource
    DataSet = datTile
    Left = 307
    Top = 394
  end
  object datWood: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    BeforePost = datWoodBeforePost
    OnNewRecord = datApplianceNewRecord
    CommandText = 'SELECT *'#13#10'FROM Wood_Jobs'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 398189
      end>
    Left = 344
    Top = 350
  end
  object dsWood: TDataSource
    DataSet = datWood
    Left = 342
    Top = 394
  end
  object datCarpet: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    BeforePost = datCarpetBeforePost
    OnNewRecord = datApplianceNewRecord
    CommandText = 'SELECT *'#13#10'FROM Carpet_Jobs'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 398189
      end>
    Left = 379
    Top = 350
  end
  object dsCarpet: TDataSource
    DataSet = datCarpet
    Left = 377
    Top = 394
  end
  object qryTLPOSummary: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'PO_Num'#13#10#9',CASE WHEN InstallPO =  1 THEN '#39'Install'#39' ELSE' +
      ' '#39'Product'#39' END AS POType'#13#10#9',SUM(Amount) AS Amount'#13#10'FROM _MTO_Pur' +
      'chaseOrders'#13#10'WHERE JobID = :JobID AND ProductLine IN ('#39'Tile'#39')'#13#10'G' +
      'ROUP BY '#13#10#9'PO_Num'#13#10#9',CASE WHEN InstallPO =  1 THEN '#39'Install'#39' ELS' +
      'E '#39'Product'#39' END'#13#10'ORDER BY ISNULL(CASE WHEN InstallPO =  1 THEN '#39 +
      'Install'#39' ELSE '#39'Product'#39' END,0) DESC'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '400385'
      end>
    Left = 760
    Top = 528
  end
  object dsTLPOSummary: TDataSource
    DataSet = qryTLPOSummary
    Left = 760
    Top = 560
  end
  object qryWDPOSummary: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'PO_Num'#13#10#9',CASE WHEN InstallPO =  1 THEN '#39'Install'#39' ELSE' +
      ' '#39'Product'#39' END AS POType'#13#10#9',SUM(Amount) AS Amount'#13#10'FROM _MTO_Pur' +
      'chaseOrders'#13#10'WHERE JobID = :JobID AND ProductLine IN ('#39'Wood'#39')'#13#10'G' +
      'ROUP BY '#13#10#9'PO_Num'#13#10#9',CASE WHEN InstallPO =  1 THEN '#39'Install'#39' ELS' +
      'E '#39'Product'#39' END'#13#10'ORDER BY ISNULL(CASE WHEN InstallPO =  1 THEN '#39 +
      'Install'#39' ELSE '#39'Product'#39' END,0) DESC'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '400385'
      end>
    Left = 792
    Top = 528
  end
  object dsWDPOSummary: TDataSource
    DataSet = qryWDPOSummary
    Left = 792
    Top = 560
  end
  object qryCPPOSummary: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'PO_Num'#13#10#9',CASE WHEN InstallPO =  1 THEN '#39'Install'#39' ELSE' +
      ' '#39'Product'#39' END AS POType'#13#10#9',SUM(Amount) AS Amount'#13#10'FROM _MTO_Pur' +
      'chaseOrders'#13#10'WHERE JobID = :JobID AND ProductLine IN ('#39'Carpet'#39')'#13 +
      #10'GROUP BY '#13#10#9'PO_Num'#13#10#9',CASE WHEN InstallPO =  1 THEN '#39'Install'#39' E' +
      'LSE '#39'Product'#39' END'#13#10'ORDER BY ISNULL(CASE WHEN InstallPO =  1 THEN' +
      ' '#39'Install'#39' ELSE '#39'Product'#39' END,0) DESC'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '400385'
      end>
    Left = 824
    Top = 528
  end
  object dsCPPOSummary: TDataSource
    DataSet = qryCPPOSummary
    Left = 824
    Top = 560
  end
  object cmdInsTile: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @USERID VARCHAR(50) = :User' +
      'ID '#13#10#13#10'DECLARE @HASTILE BIT'#13#10'DECLARE @HASFLOOR BIT'#13#10'DECLARE @ACC' +
      'OUNTMANAGERID INT'#13#10'DECLARE @TILESALESREP VARCHAR(10)'#13#10'DECLARE @F' +
      'LOORSALESREP VARCHAR(10)'#13#10#13#10'SET @FLOORSALESREP = (SELECT FloorRe' +
      'p '#13#10#9#9'FROM AssignedProductReps'#13#10#9#9'WHERE SalesRep = (SELECT Sales' +
      '_Initial FROM PCJobData WHERE ID = @JOBID))'#13#10#13#10'SET @TILESALESREP' +
      ' = (SELECT TileRep '#13#10#9#9'FROM AssignedProductReps'#13#10#9#9'WHERE SalesRe' +
      'p = (SELECT Sales_Initial FROM PCJobData WHERE ID = @JOBID))'#13#10#13#10 +
      'SET @ACCOUNTMANAGERID = '#13#10#9'(SELECT C.AccountManagerID'#13#10#9' FROM PC' +
      'JobData JD'#13#10#9#9'LEFT OUTER JOIN (SELECT ID, AccountManagerID FROM ' +
      'Contractor) C ON C.ID = JD.ContractorID'#13#10#9' WHERE JD.ID = @JOBID)' +
      #13#10#13#10'SET @HASTILE = ISNULL((SELECT 1 FROM Tile_Jobs WHERE JobID =' +
      ' @JOBID),0)'#13#10#13#10'IF @HASTILE = 0'#13#10'BEGIN'#13#10#9'INSERT INTO Tile_Jobs (J' +
      'obID, LoggedIn_By, LoggedIn_Date, AccountManagerID, SalesRep)'#13#10#9 +
      'VALUES (@JOBID, @USERID, GETDATE(), @ACCOUNTMANAGERID, @TILESALE' +
      'SREP)'#13#10'END'#13#10#13#10'-- Check Floor Job Exists'#13#10'SET @HASFLOOR = ISNULL(' +
      '(SELECT 1 FROM Floor_Jobs WHERE JobID = @JOBID),0)'#13#10#13#10'IF @HASFLO' +
      'OR = 0'#13#10'BEGIN'#13#10#9'INSERT INTO Floor_Jobs (JobID, LoggedIn_By, Logg' +
      'edIn_Date, AccountManagerID, SalesRep)'#13#10#9'VALUES (@JOBID, @USERID' +
      ', GETDATE(), @ACCOUNTMANAGERID, @FLOORSALESREP)'#13#10'END'
    Connection = dmProductLines.conMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 52
    Top = 643
  end
  object cmdInsWood: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @USERID VARCHAR(50) = :User' +
      'ID '#13#10#13#10'DECLARE @HASWOOD BIT'#13#10'DECLARE @HASFLOOR BIT'#13#10'DECLARE @ACC' +
      'OUNTMANAGERID INT'#13#10'DECLARE @WOODSALESREP VARCHAR(10)'#13#10'DECLARE @F' +
      'LOORSALESREP VARCHAR(10)'#13#10#13#10'SET @FLOORSALESREP = (SELECT FloorRe' +
      'p '#13#10#9#9'FROM AssignedProductReps'#13#10#9#9'WHERE SalesRep = (SELECT Sales' +
      '_Initial FROM PCJobData WHERE ID = @JOBID))'#13#10#13#10'SET @WOODSALESREP' +
      ' = (SELECT WoodRep '#13#10#9#9'FROM AssignedProductReps'#13#10#9#9'WHERE SalesRe' +
      'p = (SELECT Sales_Initial FROM PCJobData WHERE ID = @JOBID))'#13#10#13#10 +
      'SET @ACCOUNTMANAGERID = '#13#10#9'(SELECT C.AccountManagerID'#13#10#9' FROM PC' +
      'JobData JD'#13#10#9#9'LEFT OUTER JOIN (SELECT ID, AccountManagerID FROM ' +
      'Contractor) C ON C.ID = JD.ContractorID'#13#10#9' WHERE JD.ID = @JOBID)' +
      #13#10#13#10'SET @HASWOOD = ISNULL((SELECT 1 FROM Wood_Jobs WHERE JobID =' +
      ' @JOBID),0)'#13#10#13#10'IF @HASWOOD = 0'#13#10'BEGIN'#13#10#9'INSERT INTO Wood_Jobs (J' +
      'obID, LoggedIn_By, LoggedIn_Date, AccountManagerID, SalesRep)'#13#10#9 +
      'VALUES (@JOBID, @USERID, GETDATE(), @ACCOUNTMANAGERID, @WOODSALE' +
      'SREP)'#13#10'END'#13#10#13#10'-- Check Floor Job Exists'#13#10'SET @HASFLOOR = ISNULL(' +
      '(SELECT 1 FROM Floor_Jobs WHERE JobID = @JOBID),0)'#13#10#13#10'IF @HASFLO' +
      'OR = 0'#13#10'BEGIN'#13#10#9'INSERT INTO Floor_Jobs (JobID, LoggedIn_By, Logg' +
      'edIn_Date, AccountManagerID, SalesRep)'#13#10#9'VALUES (@JOBID, @USERID' +
      ', GETDATE(), @ACCOUNTMANAGERID,@FLOORSALESREP)'#13#10'END'
    Connection = dmProductLines.conMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 92
    Top = 643
  end
  object cmdInsCarpet: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @USERID VARCHAR(50) = :User' +
      'ID '#13#10#13#10'DECLARE @HASCARPET BIT'#13#10'DECLARE @HASFLOOR BIT'#13#10'DECLARE @A' +
      'CCOUNTMANAGERID INT'#13#10'DECLARE @CARPETSALESREP VARCHAR(10)'#13#10'DECLAR' +
      'E @FLOORSALESREP VARCHAR(10)'#13#10#13#10'SET @CARPETSALESREP = (SELECT Ca' +
      'rpetRep '#13#10#9#9'FROM AssignedProductReps'#13#10#9#9'WHERE SalesRep = (SELECT' +
      ' Sales_Initial FROM PCJobData WHERE ID = @JOBID))'#13#10#13#10'SET @ACCOUN' +
      'TMANAGERID = '#13#10#9'(SELECT C.AccountManagerID'#13#10#9' FROM PCJobData JD'#13 +
      #10#9#9'LEFT OUTER JOIN (SELECT ID, AccountManagerID FROM Contractor)' +
      ' C ON C.ID = JD.ContractorID'#13#10#9' WHERE JD.ID = @JOBID)'#13#10#13#10'SET @HA' +
      'SCARPET = ISNULL((SELECT 1 FROM Carpet_Jobs WHERE JobID = @JOBID' +
      '),0)'#13#10#13#10'IF @HASCARPET = 0'#13#10'BEGIN'#13#10#9'INSERT INTO Carpet_Jobs (JobI' +
      'D, LoggedIn_By, LoggedIn_Date, AccountManagerID, SalesRep)'#13#10#9'VAL' +
      'UES (@JOBID, @USERID, GETDATE(), @ACCOUNTMANAGERID, @CARPETSALES' +
      'REP)'#13#10'END'#13#10#13#10'-- Check Floor Job Exists'#13#10'SET @HASFLOOR = ISNULL((' +
      'SELECT 1 FROM Floor_Jobs WHERE JobID = @JOBID),0)'#13#10#13#10'IF @HASFLOO' +
      'R = 0'#13#10'BEGIN'#13#10#9'INSERT INTO Floor_Jobs (JobID, LoggedIn_By, Logge' +
      'dIn_Date, AccountManagerID, SalesRep)'#13#10#9'VALUES (@JOBID, @USERID,' +
      ' GETDATE(), @ACCOUNTMANAGERID,@FLOORSALESREP )'#13#10'END'
    Connection = dmProductLines.conMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 132
    Top = 643
  end
  object qryReasonForNoTileBid: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT'#13#10#9'ID'#13#10#9',NoTileBidReason'#13#10'FROM NoTileBidReasons'
    Parameters = <>
    Left = 397
    Top = 664
  end
  object dsReasonForNoTileBid: TDataSource
    DataSet = qryReasonForNoTileBid
    Left = 429
    Top = 664
  end
  object qryReasonForNoWoodBid: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT'#13#10#9'ID'#13#10#9',NoWoodBidReason'#13#10'FROM NoWoodBidReasons'
    Parameters = <>
    Left = 397
    Top = 696
  end
  object dsReasonForNoWoodBid: TDataSource
    DataSet = qryReasonForNoWoodBid
    Left = 429
    Top = 696
  end
  object qryReasonForNoCarpetBid: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT'#13#10#9'ID'#13#10#9',NoCarpetBidReason'#13#10'FROM NoCarpetBidReasons'
    Parameters = <>
    Left = 397
    Top = 728
  end
  object dsReasonForNoCarpetBid: TDataSource
    DataSet = qryReasonForNoCarpetBid
    Left = 429
    Top = 728
  end
  object spTWC: TADOStoredProc
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    ProcedureName = 'spViewProductLinesTWC;1'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = 0
      end
      item
        Name = '@JOBID'
        Attributes = [paNullable]
        DataType = ftInteger
        Precision = 10
        Value = 406616
      end>
    Prepared = True
    Left = 1250
    Top = 121
  end
  object dsTWC: TDataSource
    DataSet = spTWC
    Left = 1250
    Top = 153
  end
  object qryTLPriceSchedule: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Tile_Price_Schedule'#13#10'ORDER BY Name'
    Parameters = <>
    Left = 673
    Top = 807
  end
  object dsTLPriceSchedule: TDataSource
    DataSet = qryTLPriceSchedule
    Left = 673
    Top = 839
  end
  object qryWDPriceSchedule: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Wood_Price_Schedule'#13#10'ORDER BY Name'
    Parameters = <>
    Left = 705
    Top = 807
  end
  object dsWDPriceSchedule: TDataSource
    DataSet = qryWDPriceSchedule
    Left = 705
    Top = 839
  end
  object qryCPPriceSchedule: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Carpet_Price_Schedule'#13#10'ORDER BY Name'
    Parameters = <>
    Left = 737
    Top = 807
  end
  object dsCPPriceSchedule: TDataSource
    DataSet = qryCPPriceSchedule
    Left = 737
    Top = 839
  end
  object qryCttCurrentPriceSchedule: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT TOP 1 ID'#13#10'FROM CounterTop_Price_Schedule'#13#10'ORDER BY ID DES' +
      'C'
    Parameters = <>
    Left = 681
    Top = 350
  end
  object qryTLCurrentPriceSchedule: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT TOP 1 ID'#13#10'FROM Tile_Price_Schedule'#13#10'ORDER BY ID DESC'
    Parameters = <>
    Left = 713
    Top = 350
  end
  object qryWDCurrentPriceSchedule: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT TOP 1 ID'#13#10'FROM Wood_Price_Schedule'#13#10'ORDER BY ID DESC'
    Parameters = <>
    Left = 745
    Top = 350
  end
  object qryCPCurrentPriceSchedule: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT TOP 1 ID'#13#10'FROM Carpet_Price_Schedule'#13#10'ORDER BY ID DESC'
    Parameters = <>
    Left = 777
    Top = 350
  end
  object qryFLPriceSchedule: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Floor_Price_Schedule'#13#10'ORDER BY Name'
    Parameters = <>
    Left = 641
    Top = 807
  end
  object dsFLPriceSchedule: TDataSource
    DataSet = qryFLPriceSchedule
    Left = 641
    Top = 839
  end
  object qryTlJobSchedule: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT * '#13#10'FROM ProductJobSchedule'#13#10'WHERE JobID = :JobID AND'#13#10#9'P' +
      'roductLineID = :ProductLineID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'ProductLineID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 160
    Top = 232
  end
  object dsTLJobSchedule: TDataSource
    DataSet = qryTlJobSchedule
    Left = 160
    Top = 264
  end
  object qryWDJobSchedule: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT * '#13#10'FROM ProductJobSchedule'#13#10'WHERE JobID = :JobID AND'#13#10#9'P' +
      'roductLineID = :ProductLineID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'ProductLineID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 32
    Top = 232
  end
  object dsWDJobSchedule: TDataSource
    DataSet = qryWDJobSchedule
    Left = 32
    Top = 264
  end
  object qryCPJobSchedule: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT * '#13#10'FROM ProductJobSchedule'#13#10'WHERE JobID = :JobID AND'#13#10#9'P' +
      'roductLineID = :ProductLineID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'ProductLineID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 64
    Top = 232
  end
  object dsCPJobSchedule: TDataSource
    DataSet = qryCPJobSchedule
    Left = 64
    Top = 264
  end
  object qryWCJobSchedule: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT * '#13#10'FROM ProductJobSchedule'#13#10'WHERE JobID = :JobID AND'#13#10#9'P' +
      'roductLineID = :ProductLineID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'ProductLineID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 96
    Top = 232
  end
  object dsWCJobSchedule: TDataSource
    DataSet = qryWCJobSchedule
    Left = 96
    Top = 264
  end
  object qrySSJobSchedule: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT * '#13#10'FROM ProductJobSchedule'#13#10'WHERE JobID = :JobID AND'#13#10#9'P' +
      'roductLineID = :ProductLineID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'ProductLineID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 128
    Top = 232
  end
  object dsSSJobSchedule: TDataSource
    DataSet = qrySSJobSchedule
    Left = 128
    Top = 264
  end
  object qryAppJobSchedule: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT * '#13#10'FROM ProductJobSchedule'#13#10'WHERE JobID = :JobID AND'#13#10#9'P' +
      'roductLineID = :ProductLineID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'ProductLineID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 192
    Top = 232
  end
  object dsAppJobSchedule: TDataSource
    DataSet = qryAppJobSchedule
    Left = 192
    Top = 264
  end
  object datOPSFollowUps: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    BeforePost = datOPSFollowUpsBeforePost
    OnNewRecord = datOPSFollowUpsNewRecord
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',JobID'#13#10#9',ProductLineID'#13#10#9',LoggedInBy'#13#10#9',LoggedIn' +
      'Date'#13#10#9',Contact'#13#10#9',FollowUpDate'#13#10#9',FollowUpNotes'#13#10#9',FollowUpSour' +
      'ce'#13#10#9',ActionTakenID'#13#10'FROM Operations_FollowUp'#13#10'WHERE JobID = :Jo' +
      'bID '
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 352
    Top = 807
  end
  object dsOPSFollowUps: TDataSource
    DataSet = datOPSFollowUps
    Left = 352
    Top = 855
  end
  object qryProductLines: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * FROM ProductLine'
    Parameters = <>
    Left = 665
    Top = 413
  end
  object dsProductLines: TDataSource
    DataSet = qryProductLines
    Left = 705
    Top = 413
  end
  object qryServicesProvided: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * FROM ServicesProvided'
    Parameters = <>
    Left = 1149
    Top = 324
  end
  object dsServicesProvided: TDataSource
    DataSet = qryServicesProvided
    Left = 1173
    Top = 324
  end
  object qryPOCount: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(*) AS POCount'#13#10'FROM _MTO_PurchaseOrders '#13#10'WHERE Job' +
      'ID = :JobID '#13#10#9'AND ProductLineID = :ProductLineID'#13#10#9'AND Cancelle' +
      'dDate IS NULL'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end
      item
        Name = 'ProductLineID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 674
    Top = 245
  end
  object qryWOCount: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @PRODUCTLINEID INT = :Produ' +
      'ctLineID'#13#10#13#10'IF @PRODUCTLINEID = 1'#13#10'BEGIN'#13#10#9'SELECT COUNT(*) AS WO' +
      'Count'#13#10#9'FROM workorder '#13#10#9'WHERE woJobID = @JOBID '#13#10#9#9'AND woCance' +
      'l IS NULL'#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10#9'SELECT COUNT(*) AS WOCount'#13#10#9'FROM ' +
      'ProductWorkOrders'#13#10#9'WHERE JobID = @JOBID '#13#10#9#9'AND ProductLineID =' +
      ' @PRODUCTLINEID'#13#10#9#9'AND CancelledDate IS NULL'#13#10'END'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'ProductLineID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 754
    Top = 245
  end
  object qryPICount: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(*) AS PICount'#13#10'FROM ProductReWorks'#13#10'WHERE JobID = :' +
      'JobID '#13#10#9'AND ProductLineID = :ProductLineID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'ProductLineID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 818
    Top = 245
  end
  object qrySpecHome: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM SpecHome'
    Parameters = <>
    Left = 1280
    Top = 327
  end
  object dsSpecHome: TDataSource
    DataSet = qrySpecHome
    Left = 1312
    Top = 327
  end
  object qryPaidAmount: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT SUM(Amount) AS PaidAmount'#13#10'FROM CustomerPayments'#13#10'WHERE P' +
      'roductLineID = :ProductLineID AND ProductID = :ProductID'
    Parameters = <
      item
        Name = 'ProductLineID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'ProductID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 1408
    Top = 340
  end
  object dsStages: TDataSource
    DataSet = qryStages
    Left = 696
    Top = 108
  end
  object qryStages: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT Name '#13#10'FROM Production_Reference '#13#10'WHERE Step is NULL '#13#10'O' +
      'RDER BY Stage, Step'
    Parameters = <>
    Left = 664
    Top = 108
  end
  object qryProjectList: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',ProjectName'#13#10#9',BuilderID'#13#10'FROM ProductProjects'#13#10 +
      'WHERE BuilderID = :ContractorID'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 665
    Top = 168
  end
  object dsProjectList: TDataSource
    DataSet = qryProjectList
    Left = 696
    Top = 168
  end
  object datProductionProcess: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    CommandText = 'SELECT * '#13#10'FROM Production_Process '#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 664
    Top = 76
  end
  object dsProductionProcess: TDataSource
    DataSet = datProductionProcess
    Left = 696
    Top = 76
  end
  object datProjectData: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    OnNewRecord = datProjectDataNewRecord
    CommandText = 'SELECT *'#13#10'FROM PCProjectData'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 398913
      end>
    Left = 450
    Top = 350
  end
  object dsProjectData: TDataSource
    DataSet = datProjectData
    Left = 450
    Top = 394
  end
  object qryProjectTypes: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM ProjectType'#13#10'ORDER BY Description'
    Parameters = <>
    Left = 777
    Top = 413
  end
  object dsProjectTypes: TDataSource
    DataSet = qryProjectTypes
    Left = 776
    Top = 448
  end
  object qryAllFollowUps: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'SELECT ID, JobID_New AS JobID, date' +
      'logged AS LoggedDate , userlogged AS LoggedBy, Contact, why AS C' +
      'omments, changeto AS FollowUpDate, NULL AS WoNum, '#39'ChangeLog'#39' AS' +
      ' SourceTable '#13#10'FROM ChangeLog'#13#10'WHERE JobID_New = @JOBID'#13#10'UNION A' +
      'LL'#13#10#13#10'SELECT ID, JobID, LoggedInDate, LoggedInBy, Contact, Follo' +
      'wUpNotes,FollowUpDate, NULL AS WoNum, '#39'Operations'#39' '#13#10'FROM Operat' +
      'ions_FollowUp'#13#10'WHERE JobID = @JOBID'#13#10'UNION ALL'#13#10#13#10'SELECT ID, Job' +
      'ID, LogInDate, LoggedInBy, Contact, Comments,FollowUpDate, NULL ' +
      'AS WoNum, '#39'Accounting'#39' '#13#10'FROM ChangeLog_Accounting'#13#10'WHERE JobID ' +
      '= @JOBID'#13#10'UNION ALL'#13#10#13#10'SELECT ID, JobID_New, LogInDate, LoggedIn' +
      'By, Contact, Comment, NewWorkOrderDate ,wonum, '#39'WorkOrder'#39#13#10'FROM' +
      ' ChangeLog_WorkOrder'#13#10'WHERE JobID_New = @JOBID'#13#10'UNION ALL'#13#10#13#10'SEL' +
      'ECT ID, JobID, LogInDate, LoggedInBy, Contact, Comment,FollowUpD' +
      'ate, NULL AS WoNum, '#39'ChangeLogMaster'#39' '#13#10'FROM ChangeLog_Master'#13#10'W' +
      'HERE JobID = @JOBID'#13#10#13#10
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 352372
      end>
    Left = 1002
    Top = 811
  end
  object dsAllFollowUps: TDataSource
    DataSet = qryAllFollowUps
    Left = 1042
    Top = 811
  end
  object datJobFieldMeasure: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    AfterOpen = datJobFieldMeasureAfterOpen
    BeforePost = datJobFieldMeasureBeforePost
    OnNewRecord = datJobFieldMeasureNewRecord
    CommandText = 'SELECT *'#13#10'FROM JobFieldMeasures'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 1437
    Top = 478
  end
  object dsJobFieldMeasure: TDataSource
    DataSet = datJobFieldMeasure
    Left = 1469
    Top = 478
  end
end
