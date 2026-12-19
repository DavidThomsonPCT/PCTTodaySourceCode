inherited frmJobInfo: TfrmJobInfo
  Left = 1920
  Top = 46
  Caption = 'Job Data Entry (Read Only)'
  ClientHeight = 961
  ClientWidth = 682
  OnMouseWheel = FormMouseWheel
  ExplicitWidth = 700
  ExplicitHeight = 1002
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 941
    Width = 682
    Height = 20
    ExplicitTop = 941
    ExplicitWidth = 682
    ExplicitHeight = 20
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 682
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmJobSearch.imgList
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object PCTPrint1: TPCTPrint
      Left = 8
      Top = 0
      Hint = 'Print'
      Caption = 'PCTPrint1'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPrintPreview1: TPCTPrintPreview
      Left = 47
      Top = 0
      Hint = 'Print Preview'
      Caption = 'PCTPrintPreview1'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPageSetup1: TPCTPageSetup
      Left = 86
      Top = 0
      Hint = 'Page Setup'
      Caption = 'PCTPageSetup1'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object ToolButton2: TToolButton
      Left = 125
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 0
      Style = tbsSeparator
    end
  end
  object pnlBasicJobInfo: TJvCaptionPanel [2]
    Left = 0
    Top = 39
    Width = 682
    Height = 189
    Align = alTop
    Buttons = []
    Caption = 'Basic Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    ParentShowHint = False
    Resizable = False
    ShowHint = True
    TabOrder = 2
    object lblLeadType: TLabel
      Left = 474
      Top = 80
      Width = 50
      Height = 13
      Caption = 'Lead Type'
    end
    object lblJobNum: TcxLabel
      Left = 35
      Top = 28
      Caption = 'Job #'
    end
    object lblPart: TcxLabel
      Left = 43
      Top = 52
      Caption = 'Part'
    end
    object lblContractor: TcxLabel
      Left = 11
      Top = 78
      Caption = 'Contractor'
    end
    object lblJobName: TcxLabel
      Left = 14
      Top = 130
      Caption = 'Job Name'
    end
    object lblProjectType: TcxLabel
      Left = 2
      Top = 156
      Caption = 'Project Type'
    end
    object cbProjectType: TcxDBComboBox
      Left = 73
      Top = 156
      BeepOnEnter = False
      DataBinding.DataField = 'bidtype'
      DataBinding.DataSource = dmJobSearch.dsJobInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsEditFixedList
      Properties.Items.Strings = (
        'Production'
        'Infill'
        'Multi-Family'
        'Custom'
        'Remodel'
        'Additional'
        'Commercial'
        'Samples'
        '?????')
      Style.Color = clWhite
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 121
    end
    object edJobName: TcxDBTextEdit
      Left = 73
      Top = 129
      BeepOnEnter = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dmJobSearch.dsJobInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Color = clWhite
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 121
    end
    object cbContractor: TcxDBComboBox
      Left = 73
      Top = 77
      BeepOnEnter = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dmJobSearch.dsJobInfo
      Enabled = False
      ParentFont = False
      ParentShowHint = False
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsEditFixedList
      Properties.Sorted = True
      ShowHint = True
      Style.Color = clWhite
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 121
    end
    object lblStreetAddress: TcxLabel
      Left = 246
      Top = 28
      Caption = 'Street #'
    end
    object lblJobLocation: TcxLabel
      Left = 227
      Top = 104
      Caption = 'Job Location'
    end
    object lblLead_Provider: TcxLabel
      Left = 454
      Top = 52
      Caption = 'Lead Provider'
    end
    object lblLead_Category: TcxLabel
      Left = 449
      Top = 104
      Caption = 'Lead Category'
    end
    object lblLead_Source: TcxLabel
      Left = 461
      Top = 130
      Caption = 'Lead Source'
    end
    object edLead_Provider: TcxDBTextEdit
      Left = 528
      Top = 51
      BeepOnEnter = False
      DataBinding.DataField = 'Lead_Provider'
      DataBinding.DataSource = dmJobSearch.dsJobInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Color = clWhite
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 121
    end
    object cbJobLocation: TcxDBComboBox
      Left = 297
      Top = 103
      BeepOnEnter = False
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dmJobSearch.dsJobInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsEditFixedList
      Properties.Sorted = True
      Style.Color = clWhite
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 121
    end
    object edStreetNum: TcxDBTextEdit
      Left = 297
      Top = 27
      BeepOnEnter = False
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dmJobSearch.dsJobInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Color = clWhite
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 121
    end
    object lblNumberOfUnits: TcxLabel
      Left = 472
      Top = 28
      Caption = '# of Units'
    end
    object edNumberOfUnits: TcxDBMaskEdit
      Left = 528
      Top = 27
      BeepOnEnter = False
      DataBinding.DataField = 'Number_Of_Units'
      DataBinding.DataSource = dmJobSearch.dsJobInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.MaskKind = emkRegExpr
      Properties.EditMask = '\d+'
      Properties.MaxLength = 0
      Style.Color = clWhite
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 121
    end
    object edSalesInitial: TcxDBTextEdit
      Left = 73
      Top = 103
      BeepOnEnter = False
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dmJobSearch.dsJobInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Color = clWhite
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 121
    end
    object lblSalesInitial: TcxLabel
      Left = 9
      Top = 104
      Caption = 'Sales Initial'
    end
    object lblSiteReady: TcxLabel
      Left = 235
      Top = 130
      Caption = 'Site Ready'
    end
    object edSiteReadyDate: TcxDBDateEdit
      Left = 297
      Top = 129
      BeepOnEnter = False
      DataBinding.DataField = 'Site_Ready_Date'
      DataBinding.DataSource = dmJobSearch.dsJobInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Properties.ShowTime = False
      Style.Color = clWhite
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 121
    end
    object edFollowUpDate: TcxDBDateEdit
      Left = 297
      Top = 155
      BeepOnEnter = False
      DataBinding.DataField = 'nextfollowupdate'
      DataBinding.DataSource = dmJobSearch.dsJobInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.ShowTime = False
      Style.Color = clWhite
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 121
    end
    object lblFollowUpDate: TcxLabel
      Left = 215
      Top = 156
      Caption = 'Follow Up Date'
    end
    object lblLogInDate: TcxLabel
      Left = 463
      Top = 157
      Caption = 'Log In Date'
    end
    object edLogInDate: TcxDBDateEdit
      Left = 528
      Top = 156
      TabStop = False
      BeepOnEnter = False
      DataBinding.DataField = 'loggedin'
      DataBinding.DataSource = dmJobSearch.dsJobInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Properties.ShowTime = False
      Style.Color = clWhite
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 121
    end
    object cbLeadType: TcxDBLookupComboBox
      Left = 528
      Top = 77
      BeepOnEnter = False
      DataBinding.DataField = 'Lead_Type'
      DataBinding.DataSource = dmJobSearch.dsJobInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'TypeID'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Style.Color = clWhite
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 121
    end
    object cbLeadCategory: TcxDBLookupComboBox
      Left = 528
      Top = 103
      BeepOnEnter = False
      DataBinding.DataField = 'Lead_Category'
      DataBinding.DataSource = dmJobSearch.dsJobInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'CatID'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Style.Color = clWhite
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 121
    end
    object cbLeadSource: TcxDBComboBox
      Left = 528
      Top = 129
      BeepOnEnter = False
      DataBinding.DataField = 'Lead_Source'
      DataBinding.DataSource = dmJobSearch.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 121
    end
    object cxLabel4: TcxLabel
      Left = 227
      Top = 52
      Caption = 'Street Name'
    end
    object edStreetName: TcxDBTextEdit
      Left = 297
      Top = 51
      BeepOnEnter = False
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dmJobSearch.dsJobInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Color = clWhite
      StyleDisabled.TextColor = clWindowText
      TabOrder = 30
      Width = 121
    end
    object cxLabel5: TcxLabel
      Left = 218
      Top = 78
      Caption = 'Suite / PO Box'
    end
    object edSuitePOBox: TcxDBTextEdit
      Left = 297
      Top = 77
      BeepOnEnter = False
      DataBinding.DataField = 'SuitePOBox'
      DataBinding.DataSource = dmJobSearch.dsJobInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Color = clWhite
      StyleDisabled.TextColor = clWindowText
      TabOrder = 32
      Width = 121
    end
    object cbPart: TcxDBComboBox
      Left = 73
      Top = 51
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dmJobSearch.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 33
      Width = 121
    end
    object edJobNum: TcxDBTextEdit
      Left = 73
      Top = 27
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dmJobSearch.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 34
      Width = 121
    end
  end
  object ScrollBox1: TScrollBox [3]
    Left = 0
    Top = 228
    Width = 682
    Height = 713
    Align = alClient
    Color = clBtnFace
    ParentColor = False
    TabOrder = 3
    object pnlNewBid: TJvCaptionPanel
      Left = 0
      Top = 0
      Width = 661
      Height = 83
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Bid Information'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Locked = True
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      DesignSize = (
        655
        77)
      object lblBidAmount: TcxLabel
        Left = 10
        Top = 26
        Caption = 'Bid Amount'
      end
      object edBidAmount: TcxDBCurrencyEdit
        Left = 73
        Top = 26
        BeepOnEnter = False
        DataBinding.DataField = 'bidamount'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.UseDisplayFormatWhenEditing = True
        Properties.UseThousandSeparator = True
        Style.Color = clWhite
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 121
      end
      object cbBidLogType: TcxDBComboBox
        Left = 73
        Top = 49
        BeepOnEnter = False
        DataBinding.DataField = 'bidlogtype'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsEditFixedList
        Properties.Items.Strings = (
          'Draw'
          'LF'
          'Measure-Draw')
        Properties.Sorted = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 121
      end
      object lblBidType: TcxLabel
        Left = 23
        Top = 49
        Caption = 'Bid Type'
      end
      object lblBidFootage: TcxLabel
        Left = 259
        Top = 26
        Caption = 'LF Bid'
      end
      object edBidFootage: TcxDBMaskEdit
        Left = 297
        Top = 25
        BeepOnEnter = False
        DataBinding.DataField = 'LFbid'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.MaskKind = emkRegExpr
        Properties.EditMask = '\d+'
        Properties.MaxLength = 0
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 121
      end
      object lblBidDate: TcxLabel
        Left = 481
        Top = 26
        Anchors = [akTop, akRight]
        Caption = 'Bid Date'
      end
      object edBidDate: TcxDBDateEdit
        Left = 529
        Top = 25
        Anchors = [akTop, akRight]
        BeepOnEnter = False
        DataBinding.DataField = 'bidsubmitted'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.SaveTime = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 120
      end
      object cbContrJobStatus: TcxDBComboBox
        Left = 529
        Top = 49
        Anchors = [akTop, akRight]
        BeepOnEnter = False
        DataBinding.DataField = 'CustomerJobStatus'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsEditFixedList
        Properties.Items.Strings = (
          'Bidding'
          'Awarded')
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 120
      end
      object lblContrJobStatus: TcxLabel
        Left = 416
        Top = 50
        Anchors = [akTop, akRight]
        Caption = 'Contractor Job Status'
      end
    end
    object pnlNewSales: TJvCaptionPanel
      Left = 0
      Top = 83
      Width = 661
      Height = 112
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Sales Information'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Locked = True
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      DesignSize = (
        655
        106)
      object lblBuyer: TcxLabel
        Left = 37
        Top = 28
        Caption = 'Buyer'
      end
      object lblOwner: TcxLabel
        Left = 33
        Top = 52
        Caption = 'Owner'
      end
      object lblWoodType: TcxLabel
        Left = 8
        Top = 77
        Caption = 'Wood Type'
      end
      object edWoodType: TcxDBTextEdit
        Left = 73
        Top = 76
        BeepOnEnter = False
        DataBinding.DataField = 'Wood_Type'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 121
      end
      object edOwner: TcxDBTextEdit
        Left = 73
        Top = 51
        BeepOnEnter = False
        DataBinding.DataField = 'Owner'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 121
      end
      object edBuyer: TcxDBTextEdit
        Left = 73
        Top = 28
        BeepOnEnter = False
        DataBinding.DataField = 'Buyer'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 121
      end
      object lblPercentOfFinish: TcxLabel
        Left = 235
        Top = 28
        Caption = '% of Finish'
      end
      object lblSalesAmount: TcxLabel
        Left = 228
        Top = 52
        Caption = 'Sold Amount'
      end
      object lblInstall: TcxLabel
        Left = 259
        Top = 77
        Caption = 'Install'
      end
      object cbInstall: TcxDBComboBox
        Left = 297
        Top = 76
        BeepOnEnter = False
        DataBinding.DataField = 'Install'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsEditFixedList
        Properties.Items.Strings = (
          'Y'
          'N')
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Width = 121
      end
      object edSoldAmount: TcxDBCurrencyEdit
        Left = 297
        Top = 52
        BeepOnEnter = False
        DataBinding.DataField = 'Sales_Amount'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.UseDisplayFormatWhenEditing = True
        Properties.UseThousandSeparator = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 121
      end
      object edPercentOfFinish: TcxDBMaskEdit
        Left = 297
        Top = 28
        BeepOnEnter = False
        DataBinding.DataField = 'Percent_Finish'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.MaskKind = emkRegExpr
        Properties.EditMask = '[01]|([0][.]\d\d)|([0][.]\d)|([.]\d\d)|([.]\d)'
        Properties.MaxLength = 0
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Width = 121
      end
      object lblSalesFootage: TcxLabel
        Left = 489
        Top = 29
        Anchors = [akTop, akRight]
        Caption = 'LF Sold'
      end
      object lblSalesDate: TcxLabel
        Left = 472
        Top = 53
        Anchors = [akTop, akRight]
        Caption = 'Sales Date'
      end
      object lblTeam: TcxLabel
        Left = 497
        Top = 77
        Anchors = [akTop, akRight]
        Caption = 'Team'
      end
      object edTeam: TcxDBComboBox
        Left = 528
        Top = 76
        Anchors = [akTop, akRight]
        BeepOnEnter = False
        DataBinding.DataField = 'team'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsEditFixedList
        Properties.Items.Strings = (
          '1'
          '10'
          '11'
          '12'
          '13'
          '14'
          '15'
          '16'
          '17'
          '18'
          '20'
          '22'
          '23')
        StyleDisabled.TextColor = clWindowText
        TabOrder = 11
        Width = 121
      end
      object edSalesDate: TcxDBDateEdit
        Left = 528
        Top = 52
        Anchors = [akTop, akRight]
        BeepOnEnter = False
        DataBinding.DataField = 'Approved_Sales'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 10
        Width = 121
      end
      object edSoldFootage: TcxDBMaskEdit
        Left = 528
        Top = 28
        Anchors = [akTop, akRight]
        BeepOnEnter = False
        DataBinding.DataField = 'LF_SIZE'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.MaskKind = emkRegExpr
        Properties.EditMask = '\d+'
        Properties.MaxLength = 0
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 121
      end
    end
    object pnlCompletedSales: TJvCaptionPanel
      Left = 0
      Top = 195
      Width = 661
      Height = 58
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Completed Sales'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Locked = True
      OutlookLook = True
      Resizable = False
      TabOrder = 2
      DesignSize = (
        655
        52)
      object lblCompSalesDate: TcxLabel
        Left = 410
        Top = 25
        Anchors = [akTop, akRight]
        Caption = 'Green Folder Completed'
      end
      object edCompSalesDate: TcxDBDateEdit
        Left = 534
        Top = 24
        Anchors = [akTop, akRight]
        BeepOnEnter = False
        DataBinding.DataField = 'Green_Folder_Completed'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 115
      end
    end
    object pnlFieldMeasure: TJvCaptionPanel
      Left = 0
      Top = 253
      Width = 661
      Height = 70
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Field Measure'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Locked = True
      OutlookLook = True
      Resizable = False
      TabOrder = 3
      DesignSize = (
        655
        64)
      object lblSalesFieldMeasure: TcxLabel
        Left = 10
        Top = 29
        AutoSize = False
        Caption = 'Sales Field Measure'
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        Height = 30
        Width = 57
        AnchorX = 67
      end
      object edSalesFieldMeasure: TcxDBDateEdit
        Left = 73
        Top = 34
        BeepOnEnter = False
        DataBinding.DataField = 'Sales_Field_Measure'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 121
      end
      object lblScheduledForMeasure: TcxLabel
        Left = 226
        Top = 28
        AutoSize = False
        Caption = 'Scheduled For Measure'
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        Height = 30
        Width = 65
        AnchorX = 291
      end
      object edScheduledForMeasure: TcxDBDateEdit
        Left = 297
        Top = 34
        BeepOnEnter = False
        DataBinding.DataField = 'Scheduled_For_Measure'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 121
      end
      object lblFinalFieldMeasure: TcxLabel
        Left = 474
        Top = 26
        Anchors = [akTop, akRight]
        AutoSize = False
        Caption = 'Final Field Measure'
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        Height = 30
        Width = 57
        AnchorX = 531
      end
      object edFinalFieldMeasure: TcxDBDateEdit
        Left = 532
        Top = 34
        Anchors = [akTop, akRight]
        BeepOnEnter = False
        DataBinding.DataField = 'Final_Field_Measure'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 117
      end
    end
    object pnlSalesEng: TJvCaptionPanel
      Left = 0
      Top = 323
      Width = 661
      Height = 86
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Sales Engineering'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Locked = True
      OutlookLook = True
      Resizable = False
      TabOrder = 4
      DesignSize = (
        655
        80)
      object lblDesignEngineeringDate: TcxLabel
        Left = 1
        Top = 25
        AutoSize = False
        Caption = 'Design Eng. Date'
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        Height = 30
        Width = 65
        AnchorX = 66
      end
      object edDesignEngineering: TcxDBDateEdit
        Left = 73
        Top = 28
        BeepOnEnter = False
        DataBinding.DataField = 'Design_Engineering'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 121
      end
      object lblConstructionEngineeringDate: TcxLabel
        Left = 226
        Top = 23
        AutoSize = False
        Caption = 'Construction Eng. Date'
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        Height = 30
        Width = 65
        AnchorX = 291
      end
      object edConstructionEngineering: TcxDBDateEdit
        Left = 297
        Top = 28
        BeepOnEnter = False
        DataBinding.DataField = 'Const_Engineering'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 121
      end
      object lblSalesIssuesCompleted: TcxLabel
        Left = 465
        Top = 23
        Anchors = [akTop, akRight]
        AutoSize = False
        Caption = 'Sales Issues Completed'
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        Height = 30
        Width = 65
        AnchorX = 530
      end
      object edSalesIssuesCompleted: TcxDBDateEdit
        Left = 530
        Top = 28
        Anchors = [akTop, akRight]
        BeepOnEnter = False
        DataBinding.DataField = 'Sales_Issues_Completed'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 119
      end
      object edImplementSalesIssues: TcxDBDateEdit
        Left = 530
        Top = 52
        Anchors = [akTop, akRight]
        BeepOnEnter = False
        DataBinding.DataField = 'Implement_Sales_Issues'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 119
      end
      object lblImplementSalesIssues: TcxLabel
        Left = 405
        Top = 55
        Anchors = [akTop, akRight]
        AutoSize = False
        Caption = 'Implement Sales Issues'
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        Height = 17
        Width = 124
        AnchorX = 529
      end
    end
    object pnlFinalizedSales: TJvCaptionPanel
      Left = 0
      Top = 409
      Width = 661
      Height = 289
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Finalized Sales'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Locked = True
      OutlookLook = True
      Resizable = False
      TabOrder = 5
      DesignSize = (
        655
        283)
      object lblPaintLF: TLabel
        Left = 489
        Top = 55
        Width = 38
        Height = 13
        Anchors = [akTop, akRight]
        Caption = 'Paint LF'
      end
      object lblFinalizedDate: TcxLabel
        Left = 14
        Top = 28
        Caption = 'Final Date'
      end
      object edFinalizedDate: TcxDBDateEdit
        Left = 70
        Top = 25
        BeepOnEnter = False
        DataBinding.DataField = 'Finalized_Sales'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 121
      end
      object edFinalizedAmount: TcxDBCurrencyEdit
        Left = 70
        Top = 52
        BeepOnEnter = False
        DataBinding.DataField = 'Finalized_Sales_Amount'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.UseDisplayFormatWhenEditing = True
        Properties.UseThousandSeparator = True
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 121
      end
      object lblFinalizedAmount: TcxLabel
        Left = 3
        Top = 44
        AutoSize = False
        Caption = 'Finalized Amount'
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        Height = 30
        Width = 63
        AnchorX = 66
      end
      object lblCommittedDelivery: TcxLabel
        Left = 2
        Top = 72
        AutoSize = False
        Caption = 'Committed Delivery'
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        Height = 30
        Width = 64
        AnchorX = 66
      end
      object edCommittedDelivery: TcxDBDateEdit
        Left = 70
        Top = 76
        BeepOnEnter = False
        DataBinding.DataField = 'Committed_Delivery_Date'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 121
      end
      object edSiteReadyDate2: TcxDBDateEdit
        Tag = -3
        Left = 70
        Top = 102
        BeepOnEnter = False
        DataBinding.DataField = 'Site_Ready_Date'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.ShowTime = False
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 121
      end
      object lblSiteReadyDate2: TcxLabel
        Left = 10
        Top = 103
        Caption = 'Site Ready'
      end
      object lblProjectSuper: TcxLabel
        Left = 22
        Top = 122
        AutoSize = False
        Caption = 'Project Super'
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        Height = 30
        Width = 44
        AnchorX = 66
      end
      object edProjectSupervisor: TcxDBTextEdit
        Left = 70
        Top = 126
        BeepOnEnter = False
        DataBinding.DataField = 'ProjectSuper'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 121
      end
      object edOfficePhone: TcxDBMaskEdit
        Left = 70
        Top = 149
        BeepOnEnter = False
        DataBinding.DataField = 'OfficePhone'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.MaskKind = emkRegExprEx
        Properties.EditMask = '\d\d\d-\d\d\d-\d\d\d\d'
        Properties.MaxLength = 0
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Width = 121
      end
      object lblOfficePhone: TcxLabel
        Left = 0
        Top = 150
        Caption = 'Office Phone'
      end
      object lblCellPhone: TcxLabel
        Left = 12
        Top = 172
        Caption = 'Cell Phone'
      end
      object edCellPhone: TcxDBMaskEdit
        Left = 70
        Top = 173
        BeepOnEnter = False
        DataBinding.DataField = 'CellPhone'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.MaskKind = emkRegExprEx
        Properties.EditMask = '\d\d\d-\d\d\d-\d\d\d\d'
        Properties.MaxLength = 0
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 121
      end
      object lblComments2: TcxLabel
        Left = 12
        Top = 200
        Anchors = [akLeft, akBottom]
        Caption = 'Comments'
      end
      object memFinalizedSalesComments: TcxDBMemo
        Left = 1
        Top = 219
        Align = alBottom
        DataBinding.DataField = 'Comments'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.ScrollBars = ssVertical
        StyleDisabled.TextColor = clWindowText
        TabOrder = 29
        Height = 63
        Width = 653
      end
      object lblDeposit2: TcxLabel
        Left = 251
        Top = 28
        Caption = 'Deposit'
      end
      object edFinalSalesDeposit: TcxDBDateEdit
        Tag = -3
        Left = 297
        Top = 28
        BeepOnEnter = False
        DataBinding.DataField = 'Deposit_Received'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Width = 121
      end
      object edFinalSalesCutDate: TcxDBDateEdit
        Left = 297
        Top = 52
        BeepOnEnter = False
        DataBinding.DataField = 'Cut_Job'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.ShowTime = False
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 121
      end
      object lblCutDate2: TcxLabel
        Left = 244
        Top = 52
        Caption = 'Cut Date'
      end
      object lblFinalSalesAmount: TcxLabel
        Left = 212
        Top = 70
        AutoSize = False
        Caption = 'Final Sales Amount'
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        Height = 30
        Width = 79
        AnchorX = 291
      end
      object edFinalSalesAmount: TcxDBCurrencyEdit
        Left = 297
        Top = 75
        BeepOnEnter = False
        DataBinding.DataField = 'Final_Sales_Amount'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.UseDisplayFormatWhenEditing = True
        Properties.UseThousandSeparator = True
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 10
        Width = 121
      end
      object edWoodTypeFinal: TcxDBTextEdit
        Left = 297
        Top = 102
        BeepOnEnter = False
        DataBinding.DataField = 'Wood_Type_Final'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 11
        Width = 121
      end
      object lblWoodTypeFinal: TcxLabel
        Left = 209
        Top = 98
        AutoSize = False
        Caption = 'Wood Type Final'
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        Height = 30
        Width = 82
        AnchorX = 291
      end
      object lblFinalizedFootage: TcxLabel
        Left = 251
        Top = 127
        Caption = 'LF Final'
      end
      object edFinalizedFootage: TcxDBMaskEdit
        Left = 297
        Top = 126
        BeepOnEnter = False
        DataBinding.DataField = 'LF_Size_Final'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.MaskKind = emkRegExpr
        Properties.EditMask = '\d+'
        Properties.MaxLength = 0
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 12
        Width = 121
      end
      object edNoFinish: TcxDBMaskEdit
        Left = 297
        Top = 149
        BeepOnEnter = False
        DataBinding.DataField = 'No_Finish'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.MaskKind = emkRegExpr
        Properties.EditMask = '\d+'
        Properties.MaxLength = 0
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 13
        Width = 121
      end
      object lblNoFinish: TcxLabel
        Left = 244
        Top = 150
        Caption = 'No Finish'
      end
      object lblClearFinish: TcxLabel
        Left = 232
        Top = 172
        Caption = 'Clear Finish'
      end
      object edClearFinish: TcxDBMaskEdit
        Left = 297
        Top = 173
        BeepOnEnter = False
        DataBinding.DataField = 'Clear_Finish'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.MaskKind = emkRegExpr
        Properties.EditMask = '\d+'
        Properties.MaxLength = 0
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 14
        Width = 121
      end
      object lblStainFinish: TcxLabel
        Left = 469
        Top = 28
        Anchors = [akTop, akRight]
        Caption = 'Stain Finish'
      end
      object edStainFinish: TcxDBMaskEdit
        Left = 528
        Top = 28
        Anchors = [akTop, akRight]
        BeepOnEnter = False
        DataBinding.DataField = 'Stain_Finish'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.MaskKind = emkRegExpr
        Properties.EditMask = '\d+'
        Properties.MaxLength = 0
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 15
        Width = 121
      end
      object edPercentFinishFinal: TcxDBMaskEdit
        Left = 528
        Top = 76
        Anchors = [akTop, akRight]
        BeepOnEnter = False
        DataBinding.DataField = 'Percent_Finish_Final'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.MaskKind = emkRegExpr
        Properties.EditMask = '[01]|([0][.]\d\d)|([0][.]\d)|([.]\d\d)|([.]\d)'
        Properties.MaxLength = 0
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 17
        Width = 121
      end
      object lblPercentFinishFinal: TcxLabel
        Left = 427
        Top = 77
        Anchors = [akTop, akRight]
        AutoSize = False
        Caption = 'Percent Finish Final'
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        Height = 17
        Width = 100
        AnchorX = 527
      end
      object lblFinishType: TcxLabel
        Left = 469
        Top = 103
        Anchors = [akTop, akRight]
        Caption = 'Finish Type'
      end
      object edFinishType: TcxDBTextEdit
        Left = 528
        Top = 102
        Anchors = [akTop, akRight]
        BeepOnEnter = False
        DataBinding.DataField = 'Finish_Type'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 18
        Width = 121
      end
      object cbInstalled: TcxDBComboBox
        Left = 528
        Top = 126
        Anchors = [akTop, akRight]
        BeepOnEnter = False
        DataBinding.DataField = 'Installed'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsEditFixedList
        Properties.Items.Strings = (
          'Y'
          'N')
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 19
        Width = 121
      end
      object lblInstalled: TcxLabel
        Left = 482
        Top = 127
        Anchors = [akTop, akRight]
        Caption = 'Installed'
      end
      object lblPlannedShipped: TcxLabel
        Left = 438
        Top = 150
        Anchors = [akTop, akRight]
        AutoSize = False
        Caption = 'Planned Shipped'
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        Height = 17
        Width = 89
        AnchorX = 527
      end
      object edPlannedShipped: TcxDBDateEdit
        Left = 528
        Top = 149
        Anchors = [akTop, akRight]
        BeepOnEnter = False
        DataBinding.DataField = 'Planned_Shipped_Date'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 20
        Width = 121
      end
      object edPlannedInstall: TcxDBDateEdit
        Left = 528
        Top = 173
        Anchors = [akTop, akRight]
        BeepOnEnter = False
        DataBinding.DataField = 'Planned_Install_Date'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 21
        Width = 121
      end
      object lblPlannedInstall: TcxLabel
        Left = 453
        Top = 174
        Anchors = [akTop, akRight]
        Caption = 'Planned Install'
      end
      object edPaintLF: TcxDBMaskEdit
        Left = 528
        Top = 52
        Anchors = [akTop, akRight]
        BeepOnEnter = False
        DataBinding.DataField = 'Paint_LF'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.MaskKind = emkRegExpr
        Properties.EditMask = '\d+'
        Properties.MaxLength = 0
        Style.TextColor = clWindowText
        StyleDisabled.TextColor = clWindowText
        TabOrder = 16
        Width = 121
      end
    end
    object pnlShopEng: TJvCaptionPanel
      Left = 0
      Top = 785
      Width = 661
      Height = 74
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Shop Engineering'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Locked = True
      OutlookLook = True
      Resizable = False
      TabOrder = 6
      DesignSize = (
        655
        68)
      object lblShopEngineeringReview: TcxLabel
        Left = -2
        Top = 20
        AutoSize = False
        Caption = 'Shop Engineering Review'
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        Height = 43
        Width = 65
        AnchorX = 63
      end
      object edShopEngineeringReview: TcxDBDateEdit
        Left = 70
        Top = 33
        BeepOnEnter = False
        DataBinding.DataField = 'Shop_Engineering_Review'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 121
      end
      object lblShopEngineeringCompleted: TcxLabel
        Left = 227
        Top = 20
        AutoSize = False
        Caption = 'Shop Engineering Completed'
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        Height = 43
        Width = 64
        AnchorX = 291
      end
      object edShopEngineeringCompleted: TcxDBDateEdit
        Left = 297
        Top = 33
        BeepOnEnter = False
        DataBinding.DataField = 'Shop_Engineering_Completed'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 121
      end
      object lblFinalizedEngineering: TcxLabel
        Left = 466
        Top = 27
        Anchors = [akTop, akRight]
        AutoSize = False
        Caption = 'Finalized Engineering'
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        Height = 30
        Width = 64
        AnchorX = 530
      end
      object edFinalizedEngineering: TcxDBDateEdit
        Left = 533
        Top = 33
        Anchors = [akTop, akRight]
        BeepOnEnter = False
        DataBinding.DataField = 'Finalized_Engineering'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 121
      end
    end
    object pnlDoorOrdering: TJvCaptionPanel
      Left = 0
      Top = 698
      Width = 661
      Height = 87
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Door Ordering'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Locked = True
      OutlookLook = True
      Resizable = False
      TabOrder = 7
      DesignSize = (
        655
        81)
      object lblDoorSupplier: TcxLabel
        Left = 1
        Top = 27
        Caption = 'Door Supplier'
      end
      object edDoorSupplier: TcxDBTextEdit
        Left = 71
        Top = 27
        BeepOnEnter = False
        DataBinding.DataField = 'Door_Vendor'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 121
      end
      object edDoorAndFinishLeadTime: TcxDBTextEdit
        Left = 71
        Top = 54
        BeepOnEnter = False
        DataBinding.DataField = 'DoorAndFinishLeadtime'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 121
      end
      object lblDoorAndFinishLeadTime: TcxLabel
        Left = 4
        Top = 46
        AutoSize = False
        Caption = 'Door/Finish Lead Time'
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        Height = 30
        Width = 65
        AnchorX = 69
      end
      object lblDoorOrderDate: TcxLabel
        Left = 208
        Top = 27
        Caption = 'Door Order Date'
      end
      object edDoorOrderDate: TcxDBDateEdit
        Left = 297
        Top = 27
        BeepOnEnter = False
        DataBinding.DataField = 'Doors_Needed'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 121
      end
      object lblConfirmedDoorsDue: TcxLabel
        Left = 465
        Top = 22
        Anchors = [akTop, akRight]
        AutoSize = False
        Caption = 'Confirmed Doors Due'
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        Height = 30
        Width = 57
        AnchorX = 522
      end
      object edConfirmedDoorsDue: TcxDBDateEdit
        Left = 528
        Top = 27
        Anchors = [akTop, akRight]
        BeepOnEnter = False
        DataBinding.DataField = 'Doors_Due'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 121
      end
    end
    object pnlScheduling: TJvCaptionPanel
      Left = 0
      Top = 859
      Width = 661
      Height = 57
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Scheduling'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Locked = True
      OutlookLook = True
      Resizable = False
      TabOrder = 8
      DesignSize = (
        655
        51)
      object lblCutDate: TcxLabel
        Left = 17
        Top = 26
        Anchors = [akTop, akRight]
        Caption = 'Cut Date'
      end
      object edCutDate: TcxDBDateEdit
        Tag = -1
        Left = 70
        Top = 25
        Anchors = [akTop, akRight]
        BeepOnEnter = False
        DataBinding.DataField = 'Cut_Job'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.SaveTime = False
        Properties.ShowTime = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 119
      end
    end
    object pnlMfg: TJvCaptionPanel
      Left = 0
      Top = 916
      Width = 661
      Height = 88
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Manufacturing'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Locked = True
      OutlookLook = True
      Resizable = False
      TabOrder = 9
      DesignSize = (
        655
        82)
      object lblDoorPercentDelivered: TcxLabel
        Left = 5
        Top = 21
        AutoSize = False
        Caption = 'Door % Delivered'
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        Height = 30
        Width = 57
        AnchorX = 62
      end
      object edDoorPercentDelivered: TcxDBMaskEdit
        Left = 71
        Top = 25
        BeepOnEnter = False
        DataBinding.DataField = 'Door_Delivered_Percentage_Here'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.MaskKind = emkRegExpr
        Properties.EditMask = '[0,1,5]|([0][.]\d\d)|([0][.]\d)|([.]\d\d)|([.]\d)'
        Properties.MaxLength = 0
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 121
      end
      object lblOrder: TcxLabel
        Left = 259
        Top = 25
        Caption = 'Order'
      end
      object edOrder: TcxDBTextEdit
        Left = 297
        Top = 25
        BeepOnEnter = False
        DataBinding.DataField = 'Orders'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 121
      end
      object edNailedDate: TcxDBDateEdit
        Left = 297
        Top = 49
        BeepOnEnter = False
        DataBinding.DataField = 'Manuf_Nailed'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 121
      end
      object lblNailedDate: TcxLabel
        Left = 232
        Top = 50
        Caption = 'Nailed Date'
      end
      object lblFinish: TcxLabel
        Left = 502
        Top = 26
        Anchors = [akTop, akRight]
        Caption = 'Finish'
      end
      object edFinish: TcxDBDateEdit
        Tag = -3
        Left = 534
        Top = 25
        Anchors = [akTop, akRight]
        BeepOnEnter = False
        DataBinding.DataField = 'Finish'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 121
      end
      object edPercentOfJobComplete: TcxDBMaskEdit
        Left = 534
        Top = 49
        Anchors = [akTop, akRight]
        BeepOnEnter = False
        DataBinding.DataField = 'Percent_Complete_of_Job'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.MaskKind = emkRegExpr
        Properties.EditMask = '[01]|([0][.]\d\d)|([0][.]\d)|([.]\d\d)|([.]\d)'
        Properties.MaxLength = 0
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Width = 121
      end
      object lblPercentOfJobComplete: TcxLabel
        Left = 446
        Top = 50
        Anchors = [akTop, akRight]
        AutoSize = False
        Caption = '% Job Complete'
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        Height = 17
        Width = 83
        AnchorX = 529
      end
    end
    object pnlShipping: TJvCaptionPanel
      Left = 0
      Top = 1004
      Width = 661
      Height = 129
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Shipping'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Locked = True
      OutlookLook = True
      Resizable = False
      TabOrder = 10
      DesignSize = (
        655
        123)
      object lblPlannedShipDate: TcxLabel
        Left = 2
        Top = 23
        AutoSize = False
        Caption = 'Planned Ship Date'
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        Height = 30
        Width = 65
        AnchorX = 67
      end
      object edPlannedShippedDate: TcxDBDateEdit
        Tag = -3
        Left = 74
        Top = 27
        BeepOnEnter = False
        DataBinding.DataField = 'Planned_Shipped_Date'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 121
      end
      object lblDateShipped: TcxLabel
        Left = 227
        Top = 27
        Anchors = [akTop, akRight]
        Caption = 'Date Shipped'
      end
      object edDateShipped: TcxDBDateEdit
        Left = 295
        Top = 27
        Anchors = [akTop, akRight]
        BeepOnEnter = False
        DataBinding.DataField = 'Shipped'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 121
      end
      object memShippingComments: TcxDBMemo
        Tag = -3
        Left = 1
        Top = 83
        Align = alBottom
        DataBinding.DataField = 'Comments'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.ScrollBars = ssVertical
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Height = 39
        Width = 653
      end
      object lblComments: TcxLabel
        Left = 2
        Top = 65
        Anchors = [akLeft, akBottom]
        Caption = 'Comments'
      end
    end
    object pnlAccounting: TJvCaptionPanel
      Left = 0
      Top = 1133
      Width = 661
      Height = 88
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Accounting'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Locked = True
      OutlookLook = True
      Resizable = False
      TabOrder = 11
      DesignSize = (
        655
        82)
      object lblDeposit: TcxLabel
        Left = 20
        Top = 28
        Caption = 'Deposit'
      end
      object edDepositReceived: TcxDBDateEdit
        Tag = -3
        Left = 70
        Top = 25
        BeepOnEnter = False
        DataBinding.DataField = 'Deposit_Received'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 121
      end
      object lblFinalInvoiceDate: TcxLabel
        Left = 242
        Top = 21
        AutoSize = False
        Caption = 'Final Invoice'
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        Height = 30
        Width = 49
        AnchorX = 291
      end
      object edFinalInvoice: TcxDBDateEdit
        Left = 297
        Top = 25
        DataBinding.DataField = 'Final_Invoice'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 121
      end
      object lblDateShipped2: TcxLabel
        Left = 459
        Top = 25
        Anchors = [akTop, akRight]
        Caption = 'Date Shipped'
      end
      object edDateShipped2: TcxDBDateEdit
        Tag = -3
        Left = 533
        Top = 25
        Anchors = [akTop, akRight]
        BeepOnEnter = False
        DataBinding.DataField = 'Shipped'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 121
      end
      object edClosedByPayment: TcxDBDateEdit
        Left = 533
        Top = 49
        Anchors = [akTop, akRight]
        BeepOnEnter = False
        DataBinding.DataField = 'Closed_by_payment'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Width = 121
      end
      object lblClosedByPaymentDate: TcxLabel
        Left = 471
        Top = 43
        Anchors = [akTop, akRight]
        AutoSize = False
        Caption = 'Closed By Payment'
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        Height = 30
        Width = 57
        AnchorX = 528
      end
    end
    object pnlInstall: TJvCaptionPanel
      Left = 0
      Top = 1221
      Width = 661
      Height = 72
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Install'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Locked = True
      OutlookLook = True
      Resizable = False
      TabOrder = 12
      DesignSize = (
        655
        66)
      object lblPlannedInstallDate: TcxLabel
        Left = 191
        Top = 26
        Caption = 'Planned Install Date'
      end
      object edPlannedInstallDate: TcxDBDateEdit
        Tag = -3
        Left = 297
        Top = 26
        BeepOnEnter = False
        DataBinding.DataField = 'Planned_Install_Date'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 121
      end
      object lblInstallCompleteDate: TcxLabel
        Left = 482
        Top = 22
        Anchors = [akTop, akRight]
        AutoSize = False
        Caption = 'Install Complete'
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        Height = 30
        Width = 49
        AnchorX = 531
      end
      object edInstallCompleteDate: TcxDBDateEdit
        Left = 533
        Top = 26
        Anchors = [akTop, akRight]
        BeepOnEnter = False
        DataBinding.DataField = 'New_1'
        DataBinding.DataSource = dmJobSearch.dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 121
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 302
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 588
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 498
    Top = 65532
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 385
    Top = 3
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 40105.355861215280000000
      ReportTitle.Text = 'Job Entry Data'
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
end
