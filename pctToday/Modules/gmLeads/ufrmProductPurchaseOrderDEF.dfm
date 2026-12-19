object frmProductPurchaseOrderDEF: TfrmProductPurchaseOrderDEF
  Left = 0
  Top = 0
  Caption = 'Purchase Order'
  ClientHeight = 950
  ClientWidth = 1180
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
    Width = 1180
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 192
      Height = 39
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Images = dmProductLines.imgLstNavButtons
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acSave
        Enabled = False
      end
      object btnCancel: TToolButton
        Left = 41
        Top = 0
        Action = acCancel
        Enabled = False
      end
      object ToolButton1: TToolButton
        Left = 82
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 14
        Style = tbsSeparator
      end
      object btnSilver: TToolButton
        Left = 90
        Top = 0
        Caption = 'Admin (Silver)'
        ImageIndex = 11
        Style = tbsCheck
        OnClick = btnSilverClick
      end
      object ToolButton2: TToolButton
        Left = 131
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 12
        Style = tbsSeparator
      end
      object btnPlatinum: TToolButton
        Left = 139
        Top = 0
        Caption = 'Admin (Gold)'
        ImageIndex = 18
        Style = tbsCheck
        OnClick = btnPlatinumClick
      end
    end
    object pnlProductLine: TPanel
      Left = 994
      Top = 1
      Width = 185
      Height = 39
      Align = alRight
      Caption = 'Window Covering'
      Color = clBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 1
    end
    object btnJobFolderLink: TButton
      Left = 389
      Top = 8
      Width = 200
      Height = 25
      Caption = 'Job Folder Link'
      TabOrder = 2
      OnClick = btnJobFolderLinkClick
    end
    object btnInputForm: TButton
      Left = 213
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Input Form'
      TabOrder = 3
      OnClick = btnInputFormClick
    end
    object btnImport: TButton
      Left = 641
      Top = 8
      Width = 137
      Height = 25
      Caption = 'Import Appliance Details'
      TabOrder = 4
      OnClick = btnImportClick
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1180
    Height = 177
    Align = alTop
    Buttons = []
    Caption = 'Job Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label8: TLabel
      Left = 50
      Top = 27
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job #'
    end
    object Label17: TLabel
      Left = 184
      Top = 27
      Width = 20
      Height = 13
      Caption = 'Part'
    end
    object Label13: TLabel
      Left = 26
      Top = 123
      Width = 52
      Height = 13
      Alignment = taRightJustify
      Caption = 'Contractor'
    end
    object Label11: TLabel
      Left = 31
      Top = 51
      Width = 47
      Height = 13
      Alignment = taRightJustify
      Caption = 'Sales Rep'
      WordWrap = True
    end
    object Label18: TLabel
      Left = 214
      Top = 51
      Width = 62
      Height = 13
      Caption = 'Product  Rep'
    end
    object Label15: TLabel
      Left = 383
      Top = 75
      Width = 32
      Height = 13
      Alignment = taRightJustify
      Caption = 'Owner'
    end
    object Label12: TLabel
      Left = 31
      Top = 75
      Width = 47
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Name'
    end
    object Label16: TLabel
      Left = 387
      Top = 99
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Buyer'
    end
    object Label14: TLabel
      Left = 19
      Top = 99
      Width = 60
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Location'
    end
    object Label5: TLabel
      Left = 387
      Top = 27
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Stage'
    end
    object Label6: TLabel
      Left = 378
      Top = 51
      Width = 37
      Height = 13
      Alignment = taRightJustify
      Caption = 'Amount'
    end
    object Label21: TLabel
      Left = 565
      Top = 27
      Width = 23
      Height = 13
      Alignment = taRightJustify
      Caption = 'Date'
    end
    object Label22: TLabel
      Left = 728
      Top = 29
      Width = 113
      Height = 13
      Alignment = taRightJustify
      Caption = 'Product Job Description'
    end
    object Label29: TLabel
      Left = 50
      Top = 147
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Plan#'
    end
    object Label30: TLabel
      Left = 371
      Top = 147
      Width = 44
      Height = 13
      Alignment = taRightJustify
      Caption = 'Elevation'
    end
    object Label33: TLabel
      Left = 694
      Top = 147
      Width = 33
      Height = 13
      Alignment = taRightJustify
      Caption = 'Layout'
    end
    object edtJobNum: TcxDBTextEdit
      Left = 84
      Top = 24
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 78
    end
    object edtPart: TcxDBTextEdit
      Left = 210
      Top = 24
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 47
    end
    object edtContractor: TcxDBTextEdit
      Left = 84
      Top = 120
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 250
    end
    object edtSalesInitials: TcxDBTextEdit
      Left = 84
      Top = 48
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 45
    end
    object edtPDSSalesRep: TcxDBTextEdit
      Left = 282
      Top = 48
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 45
    end
    object edtOwner: TcxDBTextEdit
      Left = 421
      Top = 72
      DataBinding.DataField = 'Owner'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 250
    end
    object edtJobName: TcxDBTextEdit
      Left = 84
      Top = 72
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 250
    end
    object edtBuyer: TcxDBTextEdit
      Left = 421
      Top = 96
      DataBinding.DataField = 'Buyer'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 250
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 84
      Top = 96
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 250
    end
    object edtStage: TcxDBTextEdit
      Left = 421
      Top = 24
      DataBinding.DataField = 'Stage'
      DataBinding.DataSource = dsProductInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 128
    end
    object edtStageAmount: TcxDBCurrencyEdit
      Left = 421
      Top = 48
      DataBinding.DataField = 'StageAmount'
      DataBinding.DataSource = dsProductInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;($,0)'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 110
    end
    object edtStageDate: TcxDBDateEdit
      Left = 594
      Top = 24
      DataBinding.DataField = 'StageDate'
      DataBinding.DataSource = dsProductInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 77
    end
    object mProductDescription: TcxDBMemo
      Left = 733
      Top = 48
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsProductInfo
      Properties.ReadOnly = True
      Properties.ScrollBars = ssVertical
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Height = 90
      Width = 388
    end
    object edtPlan: TcxDBTextEdit
      Left = 84
      Top = 144
      DataBinding.DataField = 'Plan'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 250
    end
    object edtElevation: TcxDBTextEdit
      Left = 421
      Top = 144
      DataBinding.DataField = 'Elevation'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 250
    end
    object edtLayout: TcxDBTextEdit
      Left = 733
      Top = 144
      DataBinding.DataField = 'Layout'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 388
    end
  end
  object pnlLeft: TPanel
    Left = 0
    Top = 218
    Width = 713
    Height = 732
    Align = alLeft
    TabOrder = 2
    object pnlPOInfo: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 711
      Height = 221
      Align = alTop
      Buttons = []
      Caption = 'Purchase Order Info'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      OutlookLook = True
      ParentFont = False
      Resizable = False
      TabOrder = 0
      object Label10: TLabel
        Left = 53
        Top = 52
        Width = 25
        Height = 13
        Caption = 'PO #'
      end
      object Label7: TLabel
        Left = 44
        Top = 100
        Width = 34
        Height = 13
        Caption = 'Vendor'
      end
      object Label1: TLabel
        Left = 9
        Top = 124
        Width = 69
        Height = 13
        Caption = 'Vendor Ref. #'
      end
      object Label4: TLabel
        Left = 37
        Top = 76
        Width = 41
        Height = 13
        Alignment = taRightJustify
        Caption = 'PO Type'
      end
      object Label2: TLabel
        Left = 41
        Top = 148
        Width = 37
        Height = 13
        Caption = 'Amount'
      end
      object Label32: TLabel
        Left = 219
        Top = 52
        Width = 20
        Height = 13
        Caption = 'Part'
      end
      object lbCancelDate: TLabel
        Left = 89
        Top = 183
        Width = 72
        Height = 13
        Alignment = taRightJustify
        Caption = 'PO Cancelled'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label37: TLabel
        Left = 468
        Top = 183
        Width = 107
        Height = 13
        Alignment = taRightJustify
        Caption = 'Estimated Arrival Date'
      end
      object edtPONum: TcxDBTextEdit
        Left = 84
        Top = 49
        DataBinding.DataField = 'PO_Num'
        DataBinding.DataSource = dsPurchaseOrder
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 72
      end
      object edtVendor: TcxDBLookupComboBox
        Left = 84
        Top = 97
        DataBinding.DataField = 'VendorID'
        DataBinding.DataSource = dsPurchaseOrder
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.GridMode = True
        Properties.KeyFieldNames = 'VendorID'
        Properties.ListColumns = <
          item
            FieldName = 'VendorName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsVendors
        Properties.OnChange = edtVendorPropertiesChange
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 200
      end
      object edtOrderRef: TcxDBTextEdit
        Left = 84
        Top = 121
        DataBinding.DataField = 'OrderReference'
        DataBinding.DataSource = dsPurchaseOrder
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 200
      end
      object edtInstallPO: TcxDBImageComboBox
        Left = 84
        Top = 73
        DataBinding.DataField = 'InstallPO'
        DataBinding.DataSource = dsPurchaseOrder
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Labor'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'Material'
            Value = False
          end>
        Properties.OnChange = edtInstallPOPropertiesChange
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 200
      end
      object edtAmount: TcxDBCurrencyEdit
        Left = 84
        Top = 145
        DataBinding.DataField = 'Amount'
        DataBinding.DataSource = dsPurchaseOrder
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 106
      end
      object edtPONumMain: TcxDBTextEdit
        Left = 84
        Top = 49
        DataBinding.DataField = 'PONumMain'
        DataBinding.DataSource = dsPurchaseOrder
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 72
      end
      object edtSplitNumber: TcxDBTextEdit
        Left = 243
        Top = 49
        DataBinding.DataField = 'SplitNumber'
        DataBinding.DataSource = dsPurchaseOrder
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Width = 41
      end
      object btnPOSplits: TButton
        Left = 71
        Top = 21
        Width = 110
        Height = 25
        Caption = 'View / Add Parts'
        TabOrder = 7
        OnClick = btnPOSplitsClick
      end
      object edtPartCount: TcxTextEdit
        Left = 244
        Top = 49
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Width = 41
      end
      object btnCancelPO: TButton
        Left = 71
        Top = 178
        Width = 110
        Height = 25
        Caption = 'Cancel PO'
        TabOrder = 9
        OnClick = btnCancelPOClick
      end
      object edtCancelledDate: TcxDBDateEdit
        Left = 191
        Top = 180
        DataBinding.DataField = 'CancelledDate'
        DataBinding.DataSource = dsPurchaseOrder
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 10
        Width = 92
      end
      object lbCancelBy: TcxLabel
        Left = 293
        Top = 181
        Caption = 'By'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 11
        AnchorX = 309
      end
      object edtCancelledBy: TcxDBTextEdit
        Left = 315
        Top = 180
        DataBinding.DataField = 'CancelledBy'
        DataBinding.DataSource = dsPurchaseOrder
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 12
        Width = 90
      end
      object edtEstimatedArrivalDate: TcxDBDateEdit
        Left = 581
        Top = 180
        DataBinding.DataField = 'EstimatedArrivalDate'
        DataBinding.DataSource = dsPurchaseOrder
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        TabOrder = 13
        Width = 101
      end
      object btnItems: TButton
        Left = 187
        Top = 21
        Width = 110
        Height = 25
        Caption = 'Items (00)'
        TabOrder = 14
        OnClick = btnItemsClick
      end
      object cxPageControl1: TcxPageControl
        Left = 315
        Top = 24
        Width = 374
        Height = 145
        TabOrder = 15
        Properties.ActivePage = tsPOComments
        Properties.CustomButtons.Buttons = <>
        ClientRectBottom = 145
        ClientRectRight = 374
        ClientRectTop = 24
        object tsPOComments: TcxTabSheet
          Caption = 'PO Comments'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ImageIndex = 0
          ParentFont = False
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object mDescription: TcxDBMemo
            Left = 0
            Top = 0
            Align = alClient
            DataBinding.DataField = 'Description'
            DataBinding.DataSource = dsPurchaseOrder
            Properties.ScrollBars = ssVertical
            StyleDisabled.TextColor = clWindowText
            TabOrder = 0
            Height = 121
            Width = 374
          end
        end
        object tsLatePO: TcxTabSheet
          Caption = 'Late PO'
          ImageIndex = 1
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Label34: TLabel
            Left = 13
            Top = 4
            Width = 36
            Height = 13
            Alignment = taRightJustify
            Caption = 'Reason'
          end
          object Label36: TLabel
            Left = 26
            Top = 28
            Width = 23
            Height = 13
            Alignment = taRightJustify
            Caption = 'Date'
          end
          object Label35: TLabel
            Left = 255
            Top = 28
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
            Left = 4
            Top = 52
            Width = 45
            Height = 13
            Alignment = taRightJustify
            Caption = 'Comment'
          end
          object mLatePOReason: TcxDBMemo
            Left = 55
            Top = 49
            DataBinding.DataField = 'LatePOReason'
            DataBinding.DataSource = dsPurchaseOrder
            Properties.ReadOnly = True
            Properties.ScrollBars = ssVertical
            Style.Color = clBtnFace
            StyleDisabled.TextColor = clWindowText
            TabOrder = 0
            OnDblClick = mLatePOReasonDblClick
            Height = 66
            Width = 312
          end
          object cbLatePOReasonID: TcxDBLookupComboBox
            Left = 55
            Top = 1
            DataBinding.DataField = 'LatePOReasonID'
            DataBinding.DataSource = dsPurchaseOrder
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.DropDownListStyle = lsFixedList
            Properties.KeyFieldNames = 'ID'
            Properties.ListColumns = <
              item
                FieldName = 'Description'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsLateReasons
            StyleDisabled.TextColor = clWindowText
            TabOrder = 1
            Width = 312
          end
          object edtLatePODate: TcxDBDateEdit
            Left = 55
            Top = 25
            DataBinding.DataField = 'LatePODate'
            DataBinding.DataSource = dsPurchaseOrder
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
            Width = 102
          end
          object edtLatePOBy: TcxDBTextEdit
            Left = 279
            Top = 25
            DataBinding.DataField = 'LatePOBy'
            DataBinding.DataSource = dsPurchaseOrder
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
            Width = 88
          end
        end
      end
    end
    object pnlVendor: TJvCaptionPanel
      Left = 1
      Top = 222
      Width = 711
      Height = 234
      Align = alTop
      Buttons = []
      Caption = 'Vendor Info'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object Label24: TLabel
        Left = 36
        Top = 26
        Width = 27
        Height = 13
        Alignment = taRightJustify
        Caption = 'Name'
        FocusControl = edtVendorName
      end
      object Label28: TLabel
        Left = 297
        Top = 26
        Width = 19
        Height = 13
        Alignment = taRightJustify
        Caption = 'City'
      end
      object Label31: TLabel
        Left = 11
        Top = 53
        Width = 46
        Height = 13
        Alignment = taRightJustify
        Caption = 'License #'
        FocusControl = edtLisence
      end
      object Label19: TLabel
        Left = 290
        Top = 53
        Width = 26
        Height = 13
        Alignment = taRightJustify
        Caption = 'State'
      end
      object Label20: TLabel
        Left = 382
        Top = 53
        Width = 14
        Height = 13
        Alignment = taRightJustify
        Caption = 'Zip'
      end
      object edtVendorName: TcxDBTextEdit
        Tag = 1
        Left = 69
        Top = 23
        DataBinding.DataField = 'CompanyName'
        DataBinding.DataSource = dsVendorInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 211
      end
      object edtVendorCity: TcxDBTextEdit
        Left = 322
        Top = 23
        DataBinding.DataField = 'City'
        DataBinding.DataSource = dsVendorInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 155
      end
      object edtVendorState: TcxDBTextEdit
        Left = 322
        Top = 50
        DataBinding.DataField = 'State'
        DataBinding.DataSource = dsVendorInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 27
      end
      object edtVendorZip: TcxDBTextEdit
        Left = 402
        Top = 50
        DataBinding.DataField = 'Zip'
        DataBinding.DataSource = dsVendorInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.BorderColor = clBtnShadow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 75
      end
      object edtLisence: TcxDBTextEdit
        Tag = 1
        Left = 69
        Top = 50
        DataBinding.DataField = 'LicenseNumber'
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 121
      end
      object GroupBox3: TGroupBox
        Left = 1
        Top = 79
        Width = 703
        Height = 148
        Align = alBottom
        Caption = 'Contact Infomation'
        TabOrder = 5
        object grdContact: TcxGrid
          Left = 2
          Top = 15
          Width = 699
          Height = 131
          Align = alClient
          Enabled = False
          TabOrder = 0
          object tvContact: TcxGridDBTableView
            DataController.DataSource = dsContact
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.KeyFieldNames = 'ID'
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
            NewItemRow.InfoText = 'Click here to add a new Contact'
            NewItemRow.Visible = True
            OptionsBehavior.FocusCellOnTab = True
            OptionsBehavior.FocusFirstCellOnNewRecord = True
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsView.GroupByBox = False
            Styles.ContentOdd = dmProductLines.styOdd
            object tvContactID: TcxGridDBColumn
              DataBinding.FieldName = 'ID'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 48
            end
            object tvContactVendorID: TcxGridDBColumn
              Caption = 'Vendor ID'
              DataBinding.FieldName = 'VendorID'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 69
            end
            object tvContactFirst_Name: TcxGridDBColumn
              Caption = 'First Name'
              DataBinding.FieldName = 'First_Name'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 80
            end
            object tvContactLast_Name: TcxGridDBColumn
              Caption = 'Last Name'
              DataBinding.FieldName = 'Last_Name'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 80
            end
            object tvContactTitle: TcxGridDBColumn
              DataBinding.FieldName = 'Title'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 120
            end
            object tvContactPhone: TcxGridDBColumn
              DataBinding.FieldName = 'Phone'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvContactCell: TcxGridDBColumn
              DataBinding.FieldName = 'Cell'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvContactFax: TcxGridDBColumn
              DataBinding.FieldName = 'Fax'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 135
            end
            object tvContactEmail: TcxGridDBColumn
              DataBinding.FieldName = 'Email'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 177
            end
          end
          object lvContact: TcxGridLevel
            GridView = tvContact
          end
        end
      end
    end
    object pnlFollowUps: TJvCaptionPanel
      Left = 1
      Top = 456
      Width = 711
      Height = 275
      Align = alClient
      Buttons = []
      Caption = 'Follow-Ups'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 2
      object grdFollowUps: TcxGrid
        Left = 1
        Top = 24
        Width = 703
        Height = 244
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
            end>
          Filtering.ColumnFilteredItemsList = True
          NewItemRow.InfoText = 'Click here to add a new FollowUp'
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
          object tvFollowUpsID: TcxGridDBColumn
            Caption = 'FollowUp ID'
            DataBinding.FieldName = 'ID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
          end
          object tvFollowUpsPONum: TcxGridDBColumn
            Caption = 'PO#'
            DataBinding.FieldName = 'PO_Num'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
          end
          object tvFollowUpsLoggedInDate: TcxGridDBColumn
            Caption = 'Logged In Date'
            DataBinding.FieldName = 'LoggedIn_Date'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 88
          end
          object tvFollowUpsLoggedInBy: TcxGridDBColumn
            Caption = 'Logged In By'
            DataBinding.FieldName = 'LoggedIn_By'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 77
          end
          object tvFollowUpsContact: TcxGridDBColumn
            DataBinding.FieldName = 'Contact'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 79
          end
          object tvFollowUpsComments: TcxGridDBColumn
            DataBinding.FieldName = 'Comments'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 178
          end
          object tvFollowUpsActionTakenID: TcxGridDBColumn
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
            Properties.ListSource = dsMethodOfContact
            HeaderAlignmentHorz = taCenter
            Width = 139
          end
          object tvFollowUpsNextFollowUp: TcxGridDBColumn
            Caption = 'Next Follow Up Date'
            DataBinding.FieldName = 'NextFollowUp'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 101
          end
        end
        object lvFollowUps: TcxGridLevel
          GridView = tvFollowUps
        end
      end
    end
  end
  object pnlRight: TPanel
    Left = 713
    Top = 218
    Width = 467
    Height = 732
    Align = alClient
    TabOrder = 3
    object ScrollBox1: TScrollBox
      Left = 1
      Top = 1
      Width = 465
      Height = 730
      Align = alClient
      TabOrder = 0
      object pnlIssued: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 461
        Height = 60
        Align = alTop
        Buttons = []
        Caption = 'PO Issued'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        object Label3: TLabel
          Left = 79
          Top = 28
          Width = 75
          Height = 13
          Alignment = taRightJustify
          Caption = 'PO Issued Date'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object edtDateIssued: TcxDBDateEdit
          Left = 160
          Top = 25
          DataBinding.DataField = 'Date_Issued'
          DataBinding.DataSource = dsPurchaseOrder
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 92
        end
        object cxLabel15: TcxLabel
          Left = 268
          Top = 26
          Caption = 'By'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 1
          AnchorX = 284
        end
        object edtIssuedBy: TcxDBTextEdit
          Left = 290
          Top = 25
          DataBinding.DataField = 'Issued_By'
          DataBinding.DataSource = dsPurchaseOrder
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Width = 90
        end
      end
      object pnlSendtoVendor: TJvCaptionPanel
        Left = 0
        Top = 60
        Width = 461
        Height = 60
        Align = alTop
        Buttons = []
        Caption = 'PO Sent to Vendor'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 1
        object cxLabel1: TcxLabel
          Left = 35
          Top = 26
          Caption = 'PO Sent to Vendor Date'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 0
          AnchorX = 154
        end
        object edtSentToVendorDate: TcxDBDateEdit
          Left = 160
          Top = 25
          DataBinding.DataField = 'SentToVendorDate'
          DataBinding.DataSource = dsPurchaseOrder
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.OnCloseUp = edtSentToVendorDatePropertiesCloseUp
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          OnExit = edtSentToVendorDatePropertiesCloseUp
          Width = 92
        end
        object cxLabel2: TcxLabel
          Left = 268
          Top = 26
          Caption = 'By'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 2
          AnchorX = 284
        end
        object edtSentToVendorBy: TcxDBTextEdit
          Left = 290
          Top = 25
          DataBinding.DataField = 'SentToVendorBy'
          DataBinding.DataSource = dsPurchaseOrder
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 3
          Width = 90
        end
      end
      object pnlAckByVendor: TJvCaptionPanel
        Left = 0
        Top = 120
        Width = 461
        Height = 60
        Align = alTop
        Buttons = []
        Caption = 'PO Ack. by Vendor Date'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 2
        object cxLabel3: TcxLabel
          Left = 34
          Top = 26
          Caption = 'PO Ack. by Vendor Date'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 0
          AnchorX = 154
        end
        object edtAckByVendorDate: TcxDBDateEdit
          Left = 160
          Top = 25
          DataBinding.DataField = 'AckByVendorDate'
          DataBinding.DataSource = dsPurchaseOrder
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.OnCloseUp = edtAckByVendorDatePropertiesCloseUp
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          OnExit = edtAckByVendorDatePropertiesCloseUp
          Width = 92
        end
        object cxLabel4: TcxLabel
          Left = 268
          Top = 26
          Caption = 'By'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 2
          AnchorX = 284
        end
        object edtAckByVendorBy: TcxDBTextEdit
          Left = 290
          Top = 25
          DataBinding.DataField = 'AckByVendorBy'
          DataBinding.DataSource = dsPurchaseOrder
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 3
          Width = 90
        end
      end
      object pnlOrderComplete: TJvCaptionPanel
        Left = 0
        Top = 180
        Width = 461
        Height = 60
        Align = alTop
        Buttons = []
        Caption = 'PO Order Complete'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 3
        object cxLabel13: TcxLabel
          Left = 31
          Top = 26
          Caption = 'PO Order Complete Date'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 0
          AnchorX = 154
        end
        object edtCompleteDate: TcxDBDateEdit
          Left = 160
          Top = 25
          DataBinding.DataField = 'CompleteDate'
          DataBinding.DataSource = dsPurchaseOrder
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.OnCloseUp = edtCompleteDatePropertiesCloseUp
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          OnExit = edtCompleteDatePropertiesCloseUp
          Width = 92
        end
        object cxLabel14: TcxLabel
          Left = 268
          Top = 26
          Caption = 'By'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 2
          AnchorX = 284
        end
        object edtCompleteBy: TcxDBTextEdit
          Left = 290
          Top = 25
          DataBinding.DataField = 'CompleteBy'
          DataBinding.DataSource = dsPurchaseOrder
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 3
          Width = 90
        end
      end
      object pnlMaterialsDeltoJob: TJvCaptionPanel
        Left = 0
        Top = 326
        Width = 461
        Height = 86
        Align = alTop
        Buttons = []
        Caption = 'PO Materials Del. to Job'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 4
        object cxLabel11: TcxLabel
          Left = 9
          Top = 26
          Caption = 'PO Materials Del. to Job Date'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 0
          AnchorX = 154
        end
        object edtMaterialDeliveredDate: TcxDBDateEdit
          Left = 160
          Top = 25
          DataBinding.DataField = 'MaterialDeliveredDate'
          DataBinding.DataSource = dsPurchaseOrder
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.OnCloseUp = edtMaterialDeliveredDatePropertiesCloseUp
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          OnExit = edtMaterialDeliveredDatePropertiesCloseUp
          Width = 92
        end
        object cxLabel12: TcxLabel
          Left = 268
          Top = 26
          Caption = 'By'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 2
          AnchorX = 284
        end
        object edtMaterialDeliveredBy: TcxDBTextEdit
          Left = 290
          Top = 25
          DataBinding.DataField = 'MaterialDeliveredBy'
          DataBinding.DataSource = dsPurchaseOrder
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 3
          Width = 90
        end
        object lblItemsDelivered: TcxLabel
          Left = 334
          Top = 52
          Caption = 'Items Delivered 25%'
          TabOrder = 4
        end
      end
      object pnlMaterialReceived: TJvCaptionPanel
        Left = 0
        Top = 240
        Width = 461
        Height = 86
        Align = alTop
        Buttons = []
        Caption = 'Material Received'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 5
        object cxLabel9: TcxLabel
          Left = 17
          Top = 26
          Caption = 'PO Materials Received Date'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 0
          AnchorX = 154
        end
        object edtMaterialReceivedDate: TcxDBDateEdit
          Left = 160
          Top = 25
          DataBinding.DataField = 'MaterialReceivedDate'
          DataBinding.DataSource = dsPurchaseOrder
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.OnCloseUp = edtMaterialReceivedDatePropertiesCloseUp
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          OnExit = edtMaterialReceivedDatePropertiesCloseUp
          Width = 92
        end
        object cxLabel10: TcxLabel
          Left = 268
          Top = 26
          Caption = 'By'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 2
          AnchorX = 284
        end
        object edtMaterialReceivedBy: TcxDBTextEdit
          Left = 290
          Top = 25
          DataBinding.DataField = 'MaterialReceivedBy'
          DataBinding.DataSource = dsPurchaseOrder
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 3
          Width = 90
        end
        object edtLocation: TcxDBTextEdit
          Left = 160
          Top = 52
          DataBinding.DataField = 'Location'
          DataBinding.DataSource = dsPurchaseOrder
          Properties.Alignment.Horz = taCenter
          TabOrder = 4
          Width = 121
        end
        object cxLabel16: TcxLabel
          Left = 110
          Top = 53
          Caption = 'Location'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 5
          AnchorX = 154
        end
        object lblItemsReceived: TcxLabel
          Left = 336
          Top = 53
          Caption = 'Items Received 25%'
          TabOrder = 6
        end
      end
      object pnlCost: TJvCaptionPanel
        Left = 0
        Top = 624
        Width = 461
        Height = 60
        Align = alTop
        Buttons = []
        Caption = 'Cost Approval'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 6
        object Label26: TLabel
          Left = 108
          Top = 28
          Width = 46
          Height = 13
          Alignment = taRightJustify
          Caption = 'Paid Date'
        end
        object Label27: TLabel
          Left = 272
          Top = 28
          Width = 12
          Height = 13
          Alignment = taRightJustify
          Caption = 'By'
          WordWrap = True
        end
        object btnViewPayments: TButton
          Left = 5
          Top = 23
          Width = 92
          Height = 25
          Caption = 'View Payments'
          TabOrder = 0
          OnClick = btnViewPaymentsClick
        end
        object edtPaidDate: TcxDBDateEdit
          Left = 160
          Top = 25
          DataBinding.DataField = 'PaidDate'
          DataBinding.DataSource = dsPurchaseOrder
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.OnCloseUp = edtPaidDatePropertiesCloseUp
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          OnExit = edtPaidDatePropertiesCloseUp
          Width = 90
        end
        object edtPaidBy: TcxDBTextEdit
          Left = 290
          Top = 25
          DataBinding.DataField = 'PaidBy'
          DataBinding.DataSource = dsPurchaseOrder
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Width = 90
        end
      end
      object pnlAccural: TJvCaptionPanel
        Left = 0
        Top = 532
        Width = 461
        Height = 92
        Align = alTop
        Buttons = []
        Caption = 'Accural Approval'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 7
        object Label23: TLabel
          Left = 93
          Top = 28
          Width = 61
          Height = 13
          Alignment = taRightJustify
          Caption = 'Accrual Date'
        end
        object Label25: TLabel
          Left = 272
          Top = 28
          Width = 12
          Height = 13
          Alignment = taRightJustify
          Caption = 'By'
          WordWrap = True
        end
        object btnUseInstallDate: TButton
          Left = 28
          Top = 52
          Width = 137
          Height = 25
          Caption = 'Use Install Complete Date'
          TabOrder = 0
          OnClick = btnUseInstallDateClick
        end
        object edtAccrualDate: TcxDBDateEdit
          Left = 160
          Top = 25
          DataBinding.DataField = 'CostDate'
          DataBinding.DataSource = dsPurchaseOrder
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.OnCloseUp = edtAccrualDatePropertiesCloseUp
          Properties.OnValidate = edtAccrualDatePropertiesValidate
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          OnExit = edtAccrualDatePropertiesCloseUp
          Width = 90
        end
        object edtCostBy: TcxDBTextEdit
          Left = 290
          Top = 25
          DataBinding.DataField = 'CostBy'
          DataBinding.DataSource = dsPurchaseOrder
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.Color = clBtnFace
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Width = 90
        end
        object btnUsePaidDate: TButton
          Left = 28
          Top = 52
          Width = 137
          Height = 25
          Caption = 'Use Paid Date'
          TabOrder = 3
          OnClick = btnUsePaidDateClick
        end
      end
      object pnlLaborStart: TJvCaptionPanel
        Left = 0
        Top = 412
        Width = 461
        Height = 60
        Align = alTop
        Buttons = []
        Caption = 'PO Labor Start'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 8
        object edtInstallStartBy: TcxDBTextEdit
          Left = 290
          Top = 25
          DataBinding.DataField = 'InstallStartBy'
          DataBinding.DataSource = dsPurchaseOrder
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 90
        end
        object cxLabel7: TcxLabel
          Left = 268
          Top = 26
          Caption = 'By'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 1
          AnchorX = 284
        end
        object edtInstallStartDate: TcxDBDateEdit
          Left = 160
          Top = 25
          DataBinding.DataField = 'InstallStartDate'
          DataBinding.DataSource = dsPurchaseOrder
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.OnCloseUp = edtInstallStartDatePropertiesCloseUp
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          OnExit = edtInstallStartDatePropertiesCloseUp
          Width = 92
        end
        object cxLabel5: TcxLabel
          Left = 53
          Top = 26
          Caption = 'PO Labor Start Date'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 3
          AnchorX = 154
        end
      end
      object pnlLaborComplete: TJvCaptionPanel
        Left = 0
        Top = 472
        Width = 461
        Height = 60
        Align = alTop
        Buttons = []
        Caption = 'PO Labor Complete'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 9
        object cxLabel6: TcxLabel
          Left = 32
          Top = 28
          Caption = 'PO Labor Complete Date'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 0
          AnchorX = 154
        end
        object edtInstallCompleteDate: TcxDBDateEdit
          Left = 160
          Top = 25
          DataBinding.DataField = 'InstallCompleteDate'
          DataBinding.DataSource = dsPurchaseOrder
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.OnCloseUp = edtInstallCompleteDatePropertiesCloseUp
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          OnExit = edtInstallCompleteDatePropertiesCloseUp
          Width = 92
        end
        object cxLabel8: TcxLabel
          Left = 268
          Top = 26
          Caption = 'By'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 2
          AnchorX = 284
        end
        object edtInstallCompleteBy: TcxDBTextEdit
          Left = 290
          Top = 25
          DataBinding.DataField = 'InstallCompleteBy'
          DataBinding.DataSource = dsPurchaseOrder
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 3
          Width = 90
        end
      end
    end
  end
  object alDB: TActionList
    Images = dmProductLines.imgLstNavButtons
    OnUpdate = alDBUpdate
    Left = 288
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
  object datPurchaseOrder: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    BeforePost = datPurchaseOrderBeforePost
    OnNewRecord = datPurchaseOrderNewRecord
    CommandText = 'SELECT *'#13#10'FROM _MTO_PurchaseOrders'#13#10'WHERE PO_Num = :PONum'
    Parameters = <
      item
        Name = 'PONum'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 92869
      end>
    Left = 136
    Top = 296
  end
  object dsPurchaseOrder: TDataSource
    DataSet = datPurchaseOrder
    Left = 168
    Top = 296
  end
  object qryVendors: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @SQL VARCHAR(MAX)'#13#10'DECLARE @WHERE VARCHAR(MAX)'#13#10'DECLARE ' +
      '@PRODUCTLINEID VARCHAR(2) = :ProductLineID'#13#10'DECLARE @MATERIAL BI' +
      'T = :Material'#13#10#13#10'SET @SQL = '#13#10#9#39'SELECT '#13#10#9#9'V.VendorID'#13#10#9#9',Compan' +
      'yName AS VendorName'#13#10#9#9',PL.ID AS ProducLineID'#13#10#9#9',PL.Material'#13#10#9 +
      #9',PL.Labor'#13#10#9'FROM Vendor V'#13#10#9#9'INNER JOIN '#13#10#9#9#9'(SELECT VendorID, ' +
      'ID, Material, Labor'#13#10#9#9#9' FROM VendorProductLines VP '#13#10#9#9#9#9'INNER ' +
      'JOIN ProductLine PT ON PT.ID = VP.ProductLineID) PL ON PL.Vendor' +
      'ID = V.VendorID '#39#13#10#13#10'IF @MATERIAL = 1'#13#10'BEGIN'#13#10#9'SET @WHERE = '#39' WH' +
      'ERE PL.ID = '#39'+@PRODUCTLINEID+'#39' AND Material = 1 '#39#13#10'END'#13#10'ELSE'#13#10'BE' +
      'GIN'#13#10#9'SET @WHERE = '#39' WHERE PL.ID = '#39'+@PRODUCTLINEID+'#39' AND Labor ' +
      '= 1 '#39#13#10'END'#13#10#13#10'SET @SQL = @SQL + @WHERE + '#39' ORDER BY CompanyName'#39 +
      #13#10#13#10'EXEC (@SQL)'#13#10
    Parameters = <
      item
        Name = 'ProductLineID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'Material'
        DataType = ftBoolean
        NumericScale = 255
        Precision = 255
        Size = 2
        Value = Null
      end>
    Left = 528
    Top = 464
  end
  object dsVendors: TDataSource
    DataSet = qryVendors
    Left = 560
    Top = 464
  end
  object qryAllowPO: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT ISNULL(AllowPO,0) AS AllowPO'#13#10'FROM gasBinder.dbo.Users'#13#10'W' +
      'HERE UserID = :UserID'
    Parameters = <
      item
        Name = 'UserID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 320
    Top = 1
  end
  object datFollowUp: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    BeforePost = datFollowUpBeforePost
    OnNewRecord = datFollowUpNewRecord
    CommandText = 
      'SELECT *'#13#10'FROM _MTO_PO_Followup'#13#10'WHERE PO_Num = :PONum'#13#10'ORDER BY' +
      ' LoggedIn_Date DESC'#13#10
    Parameters = <
      item
        Name = 'PONum'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 93368
      end>
    Left = 287
    Top = 835
  end
  object dsFollowUp: TDataSource
    DataSet = datFollowUp
    Left = 316
    Top = 835
  end
  object dsMethodOfContact: TDataSource
    DataSet = qryMethodOfContact
    Left = 424
    Top = 600
  end
  object qryMethodOfContact: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM MethodOfContactJobs'#13#10
    Parameters = <>
    Left = 392
    Top = 600
  end
  object qryJobInfo: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Job_Name'#13#10#9',JD.Jo' +
      'b_Location'#13#10#9',C.Name AS Contractor'#13#10#9',JD.Committed_Delivery_Date' +
      #13#10#9',JD.Shipped'#13#10#9',JD.JobFolderLink'#13#10#9',JD.Sales_Initial'#13#10#9',JD.Own' +
      'er'#13#10#9',JD.Buyer'#13#10#9',PP.[Plan]'#13#10#9',JD.Elevation'#13#10#9',JD.Layout'#13#10#9',CTL.' +
      'Street_Num'#13#10#9',CTL.Street_Name'#13#10#9',CTL.SuitePOBox'#13#10#9',CTL.State'#13#10#9',' +
      'CTL.Zip'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN customteamlog CTL ON CTL' +
      '.jobnum = JD.ID'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.Cont' +
      'ractorID'#13#10#9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.' +
      'ID'#13#10#9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PD.PlanID AND PP' +
      '.ProjectID = JD.ProjectID'#13#10'WHERE JD.ID = :JobID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 3981130000c
      end>
    Left = 440
    Top = 145
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 480
    Top = 145
  end
  object qryVendorInfo: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Vendor'#13#10'WHERE VendorID = :VendorID'#13#10
    Parameters = <
      item
        Name = 'VendorID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 182
    Top = 480
  end
  object dsVendorInfo: TDataSource
    DataSet = qryVendorInfo
    Left = 214
    Top = 480
  end
  object datContact: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    CommandText = 'SELECT * '#13#10'FROM Leads_Contacts '#13#10'WHERE VendorID = :VendorID'
    Parameters = <
      item
        Name = 'VendorID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 1
      end>
    Left = 152
    Top = 607
  end
  object dspContact: TDataSetProvider
    DataSet = datContact
    Left = 184
    Top = 607
  end
  object cdsContact: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspContact'
    BeforePost = cdsContactBeforePost
    OnNewRecord = cdsContactNewRecord
    Left = 216
    Top = 607
  end
  object dsContact: TDataSource
    DataSet = cdsContact
    Left = 248
    Top = 607
  end
  object qryProductInfo: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @PRODUCTLINEID INT = :ProductLineID'#13#10'DECLARE @JOBID INT ' +
      '=  :JobID'#13#10'DECLARE @SQL VARCHAR(MAX)'#13#10'DECLARE @WHERE VARCHAR(50)' +
      #13#10'DECLARE @PRODUCT VARCHAR(50)'#13#10'SET @PRODUCT = '#13#10#9'CASE '#13#10#9#9'WHEN ' +
      '@PRODUCTLINEID = 2 THEN '#39'Appliance'#39#13#10#9#9'WHEN @PRODUCTLINEID = 3 T' +
      'HEN '#39'CounterTop'#39#13#10#9#9'WHEN @PRODUCTLINEID = 4 THEN '#39'Floor'#39#13#10#9#9'WHEN' +
      ' @PRODUCTLINEID = 5 THEN '#39'Tile'#39#13#10#9#9'WHEN @PRODUCTLINEID = 6 THEN ' +
      #39'Wood'#39#13#10#9#9'WHEN @PRODUCTLINEID = 7 THEN '#39'Carpet'#39#13#10#9#9'WHEN @PRODUCT' +
      'LINEID = 8 THEN '#39'Window'#39#13#10#9#9'WHEN @PRODUCTLINEID = 9 THEN '#39'Design' +
      #39#13#10#9'ELSE '#39'PCJobData'#39#13#10#9'END'#13#10#13#10'IF @PRODUCTLINEID > 1'#13#10'BEGIN'#13#10#9'SET' +
      ' @SQL = '#13#10#9#9#39'SELECT P.Description, P.InstallInspected_Complete ,' +
      ' S.<Product>Stage AS Stage'#13#10#9#9#9',S.<Product>StageAmount AS StageA' +
      'mount'#13#10#9#9#9',S.<Product>StageDate AS StageDate'#13#10#9#9' FROM <Product>_' +
      'Jobs P'#13#10#9#9#9'INNER JOIN v<Product>Stage S ON S.ID = P.ID'#13#10#9#9' WHERE' +
      ' P.JobID = '#39' + CAST(@JOBID AS VARCHAR(10))'#13#10#13#10#9'SET @SQL = REPLAC' +
      'E(@SQL,'#39'<Product>'#39', @PRODUCT)'#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10#9'SET @SQL = '#13#10#9 +
      #9#39'SELECT P.Description, P.InstallScorecardDate AS InstallInspect' +
      'ed_Complete, S.CabinetJobStage AS Stage'#13#10#9#9#9',S.CabinetJobStageAm' +
      'ount AS StageAmount'#13#10#9#9#9',S.CabinetJobStageDate AS StageDate'#13#10#9#9' ' +
      'FROM PCJobData P'#13#10#9#9#9'INNER JOIN vCabinetStage S ON S.ID = P.ID'#13#10 +
      #9#9' WHERE P.ID = '#39' + CAST(@JOBID AS VARCHAR(10))'#13#10'END'#13#10#13#10'EXEC (@S' +
      'QL)'#13#10#13#10
    Parameters = <
      item
        Name = 'ProductLineID'
        DataType = ftInteger
        Size = -1
        Value = 6
      end
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 405843
      end>
    Left = 328
    Top = 569
  end
  object dsProductInfo: TDataSource
    DataSet = qryProductInfo
    Left = 360
    Top = 569
  end
  object qrySplitCount: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @PONUM INT = :PONum'#13#10'DECLARE @PONUMMAIN INT '#13#10#13#10'SET @PON' +
      'UMMAIN = (SELECT ISNULL(PONumMain,PO_Num) FROM _MTO_PurchaseOrde' +
      'rs WHERE PO_Num = @PONUM)'#13#10#13#10'SELECT'#13#10#9'CASE '#13#10#9#9'WHEN PO.PONumMain' +
      ' IS NULL THEN 1'#13#10#9#9'ELSE '#13#10#9#9#9'(SELECT COUNT(T.SplitNumber)'#13#10#9#9#9' F' +
      'ROM _MTO_PurchaseOrders T'#13#10#9#9#9' WHERE ISNULL(T.PONumMain, T.PO_Nu' +
      'm) = ISNULL(PO.PONumMain, PO.PO_Num)'#13#10#9#9#9')'#13#10#9#9'END AS SplitCount'#13 +
      #10'FROM _vMTO_PurchaseOrders PO'#13#10'WHERE PO.PONumMain = @PONUMMAIN A' +
      'ND PO.SPlitNumber = 1'
    Parameters = <
      item
        Name = 'PONum'
        Size = -1
        Value = Null
      end>
    Left = 432
    Top = 805
  end
  object qryPartCount: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10'CAST(PO.SplitNumber AS VARCHAR(10)) + '#39' of '#39' + CAST(ISN' +
      'ULL(('#13#10#9#9#9#9'SELECT MAX(SplitNumber) AS Expr1'#13#10#9#9#9#9'FROM dbo._MTO_P' +
      'urchaseOrders AS P1'#13#10#9#9#9#9'WHERE (ISNULL(PONumMain, PO_Num) = ISNU' +
      'LL(PO.PONumMain, PO.PO_Num))'#13#10#9#9#9#9'), 1) AS VARCHAR(5)) AS SplitC' +
      'ount'#13#10'FROM _MTO_PurchaseOrders PO'#13#10'WHERE PO_NUM = :PONum'#13#10
    Parameters = <
      item
        Name = 'PONum'
        DataType = ftInteger
        Size = -1
        Value = 84384
      end>
    Left = 128
    Top = 570
  end
  object qryPaidDate: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID'#13#10#9',JobID'#13#10#9',ProductID'#13#10#9',ProductLineID'#13#10#9',PaidDate '#13#10'F' +
      'ROM ProductWorkOrders'#13#10'WHERE JobID = :JobID'#13#10#9'AND ProductLineID ' +
      '= :ProductLineID'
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
    Left = 192
    Top = 802
  end
  object qryIsGoldPlatinum: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT UserID'#13#10#9',ISNULL(AllowPOGold,0) AS AllowGold'#13#10#9',ISNULL(Al' +
      'lowPOPlatinum,0) AS AllowPlatinum'#13#10'FROM gasBinder.dbo.Users'#13#10'WHE' +
      'RE UserID = :UserID'
    Parameters = <
      item
        Name = 'UserID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 129
    Top = 801
  end
  object qryItemCount: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @PONUM INT = :PONum'#13#10#13#10'SELECT '#13#10#9'ItemCount'#13#10#9',FORMAT((CA' +
      'SE WHEN ItemCount = 0 THEN 0 ELSE (CAST(ReceivedCount AS FLOAT)/' +
      'CAST(ItemCount AS FLOAT)) END) * 100.00,'#39'0'#39') AS Received'#13#10#9',FORM' +
      'AT((CASE WHEN ItemCount = 0 THEN 0 ELSE (CAST(DeliveredCount AS ' +
      'FLOAT)/CAST(ItemCount AS FLOAT)) END) * 100.00,'#39'0'#39') AS Delivered' +
      #13#10'FROM '#13#10#9'(SELECT COUNT(*) AS ItemCount'#13#10#9#9',SUM(CASE WHEN ScanIn' +
      'Date IS NULL THEN 0 ELSE 1 END) AS ReceivedCount '#13#10#9#9',SUM(CASE W' +
      'HEN ScanOutDate IS NULL THEN 0 ELSE 1 END) AS DeliveredCount'#13#10#9'F' +
      'ROM _MTO_PurchaseOrders_Items'#13#10#9'WHERE PO_Num = @PONUM AND Cancel' +
      'ledDate IS NULL) I'
    Parameters = <
      item
        Name = 'PONum'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 633
    Top = 467
  end
  object qryLateReasons: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10' FROM _MTO_LateReason'#13#10'ORDER By Description'
    Parameters = <>
    Left = 464
    Top = 529
  end
  object dsLateReasons: TDataSource
    DataSet = qryLateReasons
    Left = 464
    Top = 577
  end
end
