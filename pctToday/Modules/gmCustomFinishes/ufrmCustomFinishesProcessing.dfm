object frmCustomFinishesProcessing: TfrmCustomFinishesProcessing
  Left = 2156
  Top = 281
  Caption = 'Process Custom Finish'
  ClientHeight = 859
  ClientWidth = 1085
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object Label35: TLabel
    Left = 22
    Top = 106
    Width = 52
    Height = 26
    Alignment = taRightJustify
    Caption = 'Mfg Spray Out'
    WordWrap = True
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1085
    Height = 43
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 266
      Height = 41
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmCustomFinishes.imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnPost: TToolButton
        Left = 8
        Top = 0
        Action = acSave
        ImageIndex = 11
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
        ImageIndex = 12
      end
      object ToolButton4: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnCancelFinish: TToolButton
        Left = 94
        Top = 0
        Caption = 'btnCancelFinish'
        ImageIndex = 14
        OnClick = btnCancelFinishClick
      end
      object btnAdmin: TToolButton
        Left = 133
        Top = 0
        Caption = 'btnAdmin'
        ImageIndex = 18
        Style = tbsCheck
        OnClick = btnAdminClick
      end
      object ToolButton3: TToolButton
        Left = 172
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 20
        Style = tbsSeparator
      end
      object btnPrint: TToolButton
        Left = 180
        Top = 0
        Caption = 'Print'
        ImageIndex = 3
        OnClick = btnPrintClick
      end
      object ToolButton2: TToolButton
        Left = 219
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 19
        Style = tbsSeparator
      end
      object btnAddImages: TToolButton
        Left = 227
        Top = 0
        Hint = 'Add Sample / Signature Images'
        Caption = 'Add Sample / Signature Images'
        ImageIndex = 19
        ParentShowHint = False
        ShowHint = True
        OnClick = btnAddImagesClick
      end
    end
    object btnLabels: TcxButton
      Left = 312
      Top = 10
      Width = 129
      Height = 25
      Caption = 'Sales && Signed Label'
      TabOrder = 1
      OnClick = btnLabelsClick
    end
  end
  object pnlLeftRight: TPanel
    Left = 0
    Top = 43
    Width = 1085
    Height = 613
    Align = alClient
    TabOrder = 0
    object pnlRight: TPanel
      Left = 550
      Top = 1
      Width = 536
      Height = 611
      Align = alLeft
      TabOrder = 1
      object pnlFinalize: TJvCaptionPanel
        Left = 1
        Top = 386
        Width = 534
        Height = 224
        Align = alBottom
        AutoDrag = False
        Buttons = []
        Caption = 'Finalize'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -11
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        object lblFinalized: TLabel
          Left = 329
          Top = 182
          Width = 49
          Height = 13
          Caption = 'Finalized'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblCancelledDate: TLabel
          Left = 215
          Top = 182
          Width = 108
          Height = 13
          Caption = 'Cancelled Approval'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          Visible = False
        end
        object Label20: TLabel
          Left = 6
          Top = 145
          Width = 72
          Height = 13
          Caption = 'Link to Formula'
        end
        object dbFinalizedDate: TcxDBDateEdit
          Left = 384
          Top = 179
          DataBinding.DataField = 'Finalized_Date'
          DataBinding.DataSource = dsApproval
          Properties.DateButtons = [btnClear, btnToday]
          TabOrder = 0
          Width = 121
        end
        object GroupBox1: TGroupBox
          Left = 17
          Top = 32
          Width = 250
          Height = 102
          Caption = 'Edge Banding'
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentBackground = False
          ParentColor = False
          ParentFont = False
          TabOrder = 1
          object Label5: TLabel
            Left = 19
            Top = 48
            Width = 37
            Height = 13
            Caption = 'Code/#'
          end
          object Label6: TLabel
            Left = 31
            Top = 21
            Width = 25
            Height = 13
            Caption = 'Color'
          end
          object Label7: TLabel
            Left = 18
            Top = 76
            Width = 38
            Height = 13
            Caption = 'Supplier'
          end
          object edEBColor: TcxDBTextEdit
            Left = 62
            Top = 18
            DataBinding.DataField = 'EB_Color_NEW'
            DataBinding.DataSource = dsApproval
            TabOrder = 0
            Width = 163
          end
          object edEBProductCode: TcxDBTextEdit
            Left = 62
            Top = 45
            DataBinding.DataField = 'EB_ProductCode_NEW'
            DataBinding.DataSource = dsApproval
            TabOrder = 1
            Width = 163
          end
          object edEBSupplier: TcxDBTextEdit
            Left = 62
            Top = 72
            DataBinding.DataField = 'EB_Supplier_NEW'
            DataBinding.DataSource = dsApproval
            TabOrder = 2
            Width = 163
          end
        end
        object dbCancelledDate: TcxDBDateEdit
          Left = 384
          Top = 179
          DataBinding.DataField = 'Cancelled_Approval'
          DataBinding.DataSource = dsApproval
          TabOrder = 2
          Visible = False
          Width = 121
        end
        object cxDBHyperLinkEdit1: TcxDBHyperLinkEdit
          Left = 84
          Top = 142
          DataBinding.DataField = 'Formula_Link'
          DataBinding.DataSource = dsCCMain
          Properties.Prefix = ''
          TabOrder = 3
          Width = 421
        end
        object GroupBox3: TGroupBox
          Left = 273
          Top = 32
          Width = 232
          Height = 102
          Caption = 'Pricing'
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentBackground = False
          ParentColor = False
          ParentFont = False
          TabOrder = 4
          object Label21: TLabel
            Left = 44
            Top = 47
            Width = 49
            Height = 13
            Caption = 'Setup Fee'
          end
          object Label22: TLabel
            Left = 19
            Top = 20
            Width = 72
            Height = 13
            Caption = 'New Finish Fee'
          end
          object Label23: TLabel
            Left = 61
            Top = 74
            Width = 30
            Height = 13
            Caption = 'Per LF'
          end
          object edSetupPrice: TcxDBTextEdit
            Left = 97
            Top = 44
            DataBinding.DataField = 'Pricing_Setup'
            DataBinding.DataSource = dsApproval
            TabOrder = 0
            Width = 100
          end
          object edDeposit: TcxDBTextEdit
            Left = 97
            Top = 17
            DataBinding.DataField = 'Pricing_Deposit'
            DataBinding.DataSource = dsApproval
            TabOrder = 1
            Width = 100
          end
          object edLFPrice: TcxDBTextEdit
            Left = 97
            Top = 71
            DataBinding.DataField = 'Pricing_LF'
            DataBinding.DataSource = dsApproval
            TabOrder = 2
            Width = 100
          end
        end
      end
      object pnlCustomerApproval: TJvCaptionPanel
        Left = 1
        Top = 1
        Width = 534
        Height = 385
        Align = alClient
        AutoDrag = False
        Buttons = []
        Caption = 'Customer Approval'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -11
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 1
        object Label10: TLabel
          Left = 3
          Top = 220
          Width = 75
          Height = 26
          Alignment = taRightJustify
          BiDiMode = bdLeftToRight
          Caption = 'Job Contact for Approval'
          ParentBiDiMode = False
          WordWrap = True
        end
        object Label14: TLabel
          Left = 244
          Top = 197
          Width = 134
          Height = 13
          Caption = 'Sent for Customer Approval'
        end
        object Label31: TLabel
          Left = 314
          Top = 224
          Width = 64
          Height = 13
          Alignment = taRightJustify
          Caption = 'Approved Via'
          WordWrap = True
        end
        object Label15: TLabel
          Left = 265
          Top = 251
          Width = 113
          Height = 13
          Caption = 'Customer Approved'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label27: TLabel
          Left = 17
          Top = 141
          Width = 61
          Height = 13
          Alignment = taCenter
          Caption = 'Construction'
          WordWrap = True
        end
        object Label26: TLabel
          Left = 218
          Top = 141
          Width = 50
          Height = 13
          Alignment = taCenter
          Caption = 'Door Style'
          WordWrap = True
        end
        object Label18: TLabel
          Left = 15
          Top = 106
          Width = 63
          Height = 26
          Alignment = taRightJustify
          Caption = 'Request Submitted By'
          WordWrap = True
        end
        object Label8: TLabel
          Left = 261
          Top = 113
          Width = 117
          Height = 13
          Caption = 'Request Submitted Date'
        end
        object Label12: TLabel
          Left = 22
          Top = 170
          Width = 56
          Height = 13
          Caption = 'Room Nums'
        end
        object Label16: TLabel
          Left = 207
          Top = 170
          Width = 62
          Height = 13
          Caption = 'Room Names'
        end
        object cbPrimaryContact: TcxDBLookupComboBox
          Left = 84
          Top = 222
          DataBinding.DataField = 'PrimaryContact'
          DataBinding.DataSource = dsApproval
          Properties.DropDownListStyle = lsFixedList
          Properties.ImmediatePost = True
          Properties.KeyFieldNames = 'Type'
          Properties.ListColumns = <
            item
              FieldName = 'Type'
            end
            item
              MinWidth = 0
              Width = 0
              FieldName = 'Contacts'
            end>
          Properties.ListSource = dsLookupContact
          Properties.OnValidate = cbPrimaryContactPropertiesValidate
          TabOrder = 0
          Width = 128
        end
        object dbSentApproval: TcxDBDateEdit
          Left = 384
          Top = 194
          DataBinding.DataField = 'Cust_Sample_Sent'
          DataBinding.DataSource = dsApproval
          Properties.DateButtons = [btnClear, btnToday]
          TabOrder = 1
          Width = 120
        end
        object cbSampleSentVia: TcxDBComboBox
          Left = 384
          Top = 221
          DataBinding.DataField = 'SampleSentVia'
          DataBinding.DataSource = dsApproval
          Properties.Items.Strings = (
            'FedEx'
            'Sales Person')
          TabOrder = 2
          Width = 120
        end
        object dbCustomerApproved: TcxDBDateEdit
          Left = 384
          Top = 248
          DataBinding.DataField = 'Cust_Sample_Approved'
          DataBinding.DataSource = dsApproval
          Properties.DateButtons = [btnClear, btnToday]
          TabOrder = 3
          Width = 120
        end
        object cxGrid1: TcxGrid
          Left = 31
          Top = 252
          Width = 214
          Height = 21
          TabOrder = 4
          object gvContractor: TcxGridDBTableView
            DataController.DataSource = dsContact
            DataController.KeyFieldNames = 'ID'
            OptionsData.Appending = True
            OptionsData.Deleting = False
            OptionsView.NoDataToDisplayInfoText = '<No Contact Chosen>'
            OptionsView.ScrollBars = ssNone
            OptionsView.CellAutoHeight = True
            OptionsView.ColumnAutoWidth = True
            OptionsView.GroupByBox = False
            OptionsView.Header = False
            Preview.AutoHeight = False
            object cxGridDBColumn1: TcxGridDBColumn
              DataBinding.FieldName = 'ID'
              Visible = False
            end
            object cxGridDBColumn2: TcxGridDBColumn
              DataBinding.FieldName = 'Name'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = False
              HeaderAlignmentHorz = taCenter
              Width = 85
              IsCaptionAssigned = True
            end
            object cxGridDBColumn3: TcxGridDBColumn
              DataBinding.FieldName = 'Phone'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = False
              Width = 85
            end
            object cxGridDBColumn4: TcxGridDBColumn
              DataBinding.FieldName = 'FullAddress'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              Width = 95
            end
            object cxGridDBColumn5: TcxGridDBColumn
              DataBinding.FieldName = 'Email'
              PropertiesClassName = 'TcxHyperLinkEditProperties'
              Properties.ReadOnly = False
              Properties.SingleClick = True
              Properties.UsePrefix = upOnlyOnExecute
              Properties.Prefix = 'MailTo:'
              Visible = False
              Width = 175
            end
          end
          object cxGridLevel1: TcxGridLevel
            GridView = gvContractor
          end
        end
        object edConstructionStyle: TcxDBComboBox
          Left = 84
          Top = 138
          DataBinding.DataField = 'ConstructionStyle'
          DataBinding.DataSource = dsApproval
          Properties.DropDownListStyle = lsEditFixedList
          Properties.Items.Strings = (
            'Framed'
            '(Euro) Frameless'
            'Mixed (Framed & Frameless)')
          TabOrder = 5
          Width = 113
        end
        object lcDoorStyle: TcxDBLookupComboBox
          Left = 274
          Top = 138
          DataBinding.DataField = 'DoorStyle'
          DataBinding.DataSource = dsApproval
          Properties.KeyFieldNames = 'Terminology'
          Properties.ListColumns = <
            item
              FieldName = 'Terminology'
            end>
          Properties.ListSource = dsDoorStyle
          TabOrder = 6
          Width = 230
        end
        object edSubmittedBy: TcxDBTextEdit
          Left = 84
          Top = 110
          DataBinding.DataField = 'Submitted_By'
          DataBinding.DataSource = dsApproval
          Enabled = False
          StyleDisabled.TextColor = clWindowText
          TabOrder = 7
          Width = 113
        end
        object dbSubmittedDate: TcxDBDateEdit
          Left = 384
          Top = 110
          DataBinding.DataField = 'Submitted_Date'
          DataBinding.DataSource = dsApproval
          Enabled = False
          StyleDisabled.TextColor = clWindowText
          TabOrder = 8
          Width = 120
        end
        object GroupBox5: TGroupBox
          Left = 14
          Top = 27
          Width = 499
          Height = 77
          Align = alCustom
          Caption = 'Job Information'
          Color = clBtnFace
          ParentBackground = False
          ParentColor = False
          TabOrder = 9
          object Label19: TLabel
            Left = 190
            Top = 19
            Width = 47
            Height = 13
            Caption = 'Sales Rep'
          end
          object lblCustExpected: TLabel
            Left = 265
            Top = 42
            Width = 73
            Height = 26
            Alignment = taRightJustify
            Caption = 'Cust Expected Delivery'
            WordWrap = True
          end
          object lblPart: TcxLabel
            Left = 117
            Top = 17
            Caption = 'Part'
            TabOrder = 0
          end
          object edJobNum: TcxDBTextEdit
            Left = 65
            Top = 16
            DataBinding.DataField = 'JobNum'
            DataBinding.DataSource = dsPCJobData
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 1
            Width = 46
          end
          object edJobName: TcxDBTextEdit
            Left = 344
            Top = 16
            TabStop = False
            DataBinding.DataField = 'Job_Name'
            DataBinding.DataSource = dsPCJobData
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            Style.BorderColor = clBtnShadow
            Style.BorderStyle = ebsUltraFlat
            Style.Color = clBtnFace
            Style.Edges = [bLeft, bTop, bRight, bBottom]
            Style.TextColor = clBtnShadow
            Style.TransparentBorder = True
            StyleDisabled.TextColor = clWindowText
            TabOrder = 2
            Width = 146
          end
          object edCustExpected: TcxDBDateEdit
            Left = 344
            Top = 43
            TabStop = False
            DataBinding.DataField = 'Customer_Expected_Delivery'
            DataBinding.DataSource = dsPCJobData
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            Style.BorderColor = clBtnShadow
            Style.BorderStyle = ebsUltraFlat
            Style.Color = clBtnFace
            Style.Edges = [bLeft, bTop, bRight, bBottom]
            Style.TextColor = clBtnShadow
            Style.TransparentBorder = True
            StyleDisabled.TextColor = clWindowText
            TabOrder = 3
            Width = 146
          end
          object edContractor: TcxDBTextEdit
            Left = 65
            Top = 43
            TabStop = False
            DataBinding.DataField = 'Contractor'
            DataBinding.DataSource = dsPCJobData
            Enabled = False
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            Style.BorderColor = clBtnShadow
            Style.BorderStyle = ebsUltraFlat
            Style.Color = clBtnFace
            Style.Edges = [bLeft, bTop, bRight, bBottom]
            Style.TextColor = clBtnShadow
            Style.TransparentBorder = True
            StyleDisabled.TextColor = clWindowText
            TabOrder = 4
            Width = 170
          end
          object cbPart: TcxDBTextEdit
            Left = 143
            Top = 16
            DataBinding.DataField = 'Part'
            DataBinding.DataSource = dsPCJobData
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 5
            Width = 40
          end
          object cbSalesInitial2: TcxDBTextEdit
            Left = 241
            Top = 16
            DataBinding.DataField = 'Sales_Initial'
            DataBinding.DataSource = dsPCJobData
            Enabled = False
            Properties.Alignment.Horz = taCenter
            StyleDisabled.TextColor = clWindowText
            TabOrder = 6
            Width = 29
          end
          object cxLabel1: TcxLabel
            Left = 287
            Top = 17
            Caption = 'Job Name'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 7
            AnchorX = 338
          end
          object cxLabel2: TcxLabel
            Left = 27
            Top = 17
            Caption = 'Job #'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 8
            AnchorX = 59
          end
          object cxLabel3: TcxLabel
            Left = 3
            Top = 44
            Caption = 'Contractor'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 9
            AnchorX = 59
          end
        end
        object edRoomNums: TcxDBTextEdit
          Left = 84
          Top = 167
          DataBinding.DataField = 'Room_Nums'
          DataBinding.DataSource = dsApproval
          TabOrder = 10
          Width = 113
        end
        object edRoomNames: TcxDBTextEdit
          Left = 274
          Top = 167
          DataBinding.DataField = 'Room_Names'
          DataBinding.DataSource = dsApproval
          TabOrder = 11
          Width = 230
        end
      end
    end
    object pnlLeft: TPanel
      Left = 1
      Top = 1
      Width = 549
      Height = 611
      Align = alLeft
      TabOrder = 0
      object pnlRequestInfo: TJvCaptionPanel
        Left = 1
        Top = 1
        Width = 547
        Height = 609
        Align = alLeft
        AutoDrag = False
        Buttons = []
        Caption = 'Finish Information'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -11
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        object lblCancelledFinish: TLabel
          Left = 94
          Top = 465
          Width = 89
          Height = 13
          Caption = 'Cancelled Finish'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          Visible = False
        end
        object lblApproval: TLabel
          Left = 307
          Top = 402
          Width = 105
          Height = 13
          Alignment = taRightJustify
          Caption = 'Approve to Formulate'
          WordWrap = True
        end
        object Label17: TLabel
          Left = 8
          Top = 360
          Width = 104
          Height = 13
          Alignment = taRightJustify
          Caption = 'Door Sample 999 Part'
        end
        object Label25: TLabel
          Left = 64
          Top = 383
          Width = 48
          Height = 13
          Alignment = taRightJustify
          Caption = 'MFG Start'
        end
        object Label28: TLabel
          Left = 19
          Top = 406
          Width = 93
          Height = 13
          Alignment = taRightJustify
          Caption = 'Committed Delivery'
        end
        object Label29: TLabel
          Left = 12
          Top = 430
          Width = 100
          Height = 13
          Alignment = taRightJustify
          Caption = 'Target Delivery Date'
        end
        object GroupBox4: TGroupBox
          Left = 11
          Top = 27
          Width = 310
          Height = 307
          Caption = 'Finish Details'
          Color = clBtnFace
          ParentBackground = False
          ParentColor = False
          TabOrder = 0
          object Label1: TLabel
            Left = 46
            Top = 173
            Width = 55
            Height = 13
            Caption = 'Wood Type'
          end
          object Label3: TLabel
            Left = 48
            Top = 42
            Width = 53
            Height = 26
            Alignment = taRightJustify
            Caption = 'Color Description'
            WordWrap = True
          end
          object Label2: TLabel
            Left = 5
            Top = 119
            Width = 96
            Height = 13
            Caption = 'Finish/Material Type'
          end
          object Label4: TLabel
            Left = 34
            Top = 17
            Width = 67
            Height = 13
            Alignment = taRightJustify
            Caption = 'Request Type'
            WordWrap = True
          end
          object lblMatchCC: TLabel
            Left = 77
            Top = 259
            Width = 115
            Height = 13
            Alignment = taRightJustify
            Caption = 'Existing Custom Color #'
            WordWrap = True
          end
          object Label9: TLabel
            Left = 71
            Top = 92
            Width = 30
            Height = 13
            Caption = 'Sheen'
          end
          object Label34: TLabel
            Left = 19
            Top = 146
            Width = 82
            Height = 13
            Caption = 'Sample Category'
          end
          object lblApprovePreDevelop: TLabel
            Left = 83
            Top = 286
            Width = 111
            Height = 13
            Alignment = taRightJustify
            Caption = 'Approved to Formulate'
            WordWrap = True
          end
          object Label24: TLabel
            Left = 57
            Top = 227
            Width = 44
            Height = 13
            Caption = 'Cut Type'
            Visible = False
          end
          object Label30: TLabel
            Left = 21
            Top = 195
            Width = 80
            Height = 26
            Alignment = taRightJustify
            Caption = 'Custom Material Name'
            WordWrap = True
          end
          object edColorDescription: TcxDBMemo
            Left = 107
            Top = 41
            DataBinding.DataField = 'Color_Description'
            DataBinding.DataSource = dsCCMain
            TabOrder = 1
            Height = 42
            Width = 189
          end
          object lcWoodTypeNew: TcxDBLookupComboBox
            Left = 107
            Top = 170
            DataBinding.DataField = 'WoodTypeID'
            DataBinding.DataSource = dsCCMain
            Properties.DropDownRows = 9
            Properties.KeyFieldNames = 'WoodTypeID'
            Properties.ListColumns = <
              item
                FieldName = 'Description'
              end>
            Properties.ListSource = dsWoodType
            Properties.OnChange = lcWoodTypeNewPropertiesChange
            TabOrder = 5
            Width = 189
          end
          object cbSampleType: TcxDBComboBox
            Left = 107
            Top = 14
            DataBinding.DataField = 'SampleType'
            DataBinding.DataSource = dsApproval
            Properties.Alignment.Horz = taLeftJustify
            Properties.Items.Strings = (
              'New Finish/Material'
              'Predeveloped Color')
            Properties.OnChange = cbSampleTypePropertiesChange
            Properties.OnValidate = cbSampleTypePropertiesValidate
            TabOrder = 0
            Width = 189
          end
          object lcCustomColor: TcxDBLookupComboBox
            Left = 200
            Top = 256
            DataBinding.DataField = 'PCT_CC_Num'
            DataBinding.DataSource = dsCCMain
            Properties.ImmediatePost = True
            Properties.KeyFieldNames = 'PCT_CC_Num'
            Properties.ListColumns = <
              item
                FieldName = 'PCT_CC_Num'
              end
              item
                MinWidth = 0
                Width = 0
                FieldName = 'CC_ID'
              end>
            Properties.ListSource = dsCustomColor
            Properties.OnValidate = lcCustomColorPropertiesValidate
            TabOrder = 8
            Width = 96
          end
          object cbFinishType: TcxDBComboBox
            Left = 107
            Top = 116
            DataBinding.DataField = 'finishcategory'
            DataBinding.DataSource = dsCCMain
            Properties.DropDownListStyle = lsEditFixedList
            Properties.Items.Strings = (
              'Paint'
              'Stain'
              'Custom Material')
            Properties.OnChange = cbFinishTypePropertiesChange
            TabOrder = 3
            Width = 189
          end
          object cbSheen: TcxDBComboBox
            Left = 107
            Top = 89
            DataBinding.DataField = 'Sheen'
            DataBinding.DataSource = dsCCMain
            Properties.DropDownListStyle = lsEditFixedList
            Properties.Items.Strings = (
              '20 (Standard)'
              '40'
              '10'
              'Unfinished')
            TabOrder = 2
            Width = 189
          end
          object cbFinishCategory: TcxDBComboBox
            Left = 107
            Top = 143
            DataBinding.DataField = 'Price_Group'
            DataBinding.DataSource = dsApproval
            Properties.DropDownListStyle = lsEditFixedList
            Properties.Items.Strings = (
              'Fan Deck'
              'Custom Paint/Stain')
            TabOrder = 4
            Width = 189
          end
          object dbApprovedDate: TcxDBDateEdit
            Left = 200
            Top = 283
            DataBinding.DataField = 'Approved_Date'
            DataBinding.DataSource = dsCCMain
            Enabled = False
            Properties.DateButtons = [btnClear, btnToday]
            TabOrder = 9
            Width = 96
          end
          object lcCutTypeID: TcxDBLookupComboBox
            Left = 107
            Top = 224
            DataBinding.DataField = 'CutTypeID'
            DataBinding.DataSource = dsCCMain
            Properties.DropDownRows = 9
            Properties.KeyFieldNames = 'ID'
            Properties.ListColumns = <
              item
                FieldName = 'Description'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsCutType
            TabOrder = 7
            Visible = False
            Width = 189
          end
          object edtCustomMaterialName: TcxDBTextEdit
            Left = 107
            Top = 197
            DataBinding.DataField = 'CustomMaterialName'
            DataBinding.DataSource = dsCCMain
            Enabled = False
            StyleDisabled.TextColor = clWindowText
            TabOrder = 6
            Width = 189
          end
        end
        object gbDistressing: TGroupBox
          Left = 327
          Top = 189
          Width = 187
          Height = 102
          Caption = 'Distressing'
          Color = clBtnFace
          ParentBackground = False
          ParentColor = False
          TabOrder = 1
          object cbDistressingWH: TcxDBCheckBox
            Left = 6
            Top = 15
            Caption = 'Worm Hole'
            DataBinding.DataField = 'Distress_WH'
            DataBinding.DataSource = dsCCMain
            Properties.NullStyle = nssUnchecked
            TabOrder = 0
          end
          object cbDistressingGouge: TcxDBCheckBox
            Left = 6
            Top = 35
            Caption = 'Gouge'
            DataBinding.DataField = 'Distress_Gouge'
            DataBinding.DataSource = dsCCMain
            Properties.NullStyle = nssUnchecked
            TabOrder = 1
          end
          object cbDistressingDent: TcxDBCheckBox
            Left = 90
            Top = 15
            Caption = 'Dent'
            DataBinding.DataField = 'Distress_Dent'
            DataBinding.DataSource = dsCCMain
            Properties.NullStyle = nssUnchecked
            TabOrder = 2
          end
          object cbDistressingRub: TcxDBCheckBox
            Left = 90
            Top = 35
            Caption = 'Rub'
            DataBinding.DataField = 'Distress_Rub'
            DataBinding.DataSource = dsCCMain
            Properties.NullStyle = nssUnchecked
            TabOrder = 3
          end
          object cbDistressingKO: TcxDBCheckBox
            Left = 6
            Top = 56
            Caption = 'Knife-Outs'
            DataBinding.DataField = 'Distress_KO'
            DataBinding.DataSource = dsCCMain
            Properties.NullStyle = nssUnchecked
            TabOrder = 4
          end
          object cbDistressingCracks: TcxDBCheckBox
            Left = 90
            Top = 56
            Caption = 'Cracks'
            DataBinding.DataField = 'Distress_Cracks'
            DataBinding.DataSource = dsCCMain
            Properties.NullStyle = nssUnchecked
            TabOrder = 5
          end
          object cbDistressingHoned: TcxDBCheckBox
            Left = 6
            Top = 78
            Caption = 'Honed'
            DataBinding.DataField = 'Distress_Honed'
            DataBinding.DataSource = dsCCMain
            Properties.NullStyle = nssUnchecked
            TabOrder = 6
          end
          object cbDistressingWB: TcxDBCheckBox
            Left = 90
            Top = 77
            Caption = 'Wire Brushed'
            DataBinding.DataField = 'Distress_WireBrushed'
            DataBinding.DataSource = dsCCMain
            Properties.NullStyle = nssUnchecked
            TabOrder = 7
          end
        end
        object gbGlazingType: TDBRadioGroup
          Left = 327
          Top = 27
          Width = 187
          Height = 72
          Align = alCustom
          BiDiMode = bdLeftToRight
          Caption = 'Glazing Type'
          Color = clBtnFace
          Columns = 2
          DataField = 'GlazeType'
          DataSource = dsCCMain
          Items.Strings = (
            'Accented'
            'Full Brush'
            'Full Wipe'
            'Custom'
            'None')
          ParentBackground = False
          ParentBiDiMode = False
          ParentColor = False
          TabOrder = 2
          Values.Strings = (
            'Accented'
            'Full Brush'
            'Full Wipe'
            'Custom'
            'None')
        end
        object gbGlazingColor: TDBRadioGroup
          Left = 327
          Top = 99
          Width = 187
          Height = 90
          Align = alCustom
          BiDiMode = bdLeftToRight
          Caption = 'Glazing Color'
          Color = clBtnFace
          Columns = 2
          DataField = 'GlazeColor'
          DataSource = dsCCMain
          Items.Strings = (
            'Black'
            'Graphite'
            'Pewter'
            'Umber'
            'VD Brown'
            'Custom'
            'None')
          ParentBackground = False
          ParentBiDiMode = False
          ParentColor = False
          TabOrder = 3
          Values.Strings = (
            'Black'
            'Graphite'
            'Pewter'
            'Umber'
            'VD Brown'
            'Custom'
            'None')
        end
        object BitBtn2: TBitBtn
          Left = 275
          Top = 368
          Width = 147
          Height = 25
          Caption = 'Assign New Custom Color #'
          TabOrder = 4
          OnClick = BitBtn2Click
        end
        object GroupBox2: TGroupBox
          Left = 14
          Top = 497
          Width = 500
          Height = 92
          Caption = 'Sample Info'
          TabOrder = 5
          object Label38: TLabel
            Left = 45
            Top = 56
            Width = 73
            Height = 26
            Alignment = taRightJustify
            Caption = 'Mfg Spray Out Complete'
            WordWrap = True
          end
          object Label11: TLabel
            Left = 291
            Top = 30
            Width = 61
            Height = 13
            Alignment = taRightJustify
            Caption = 'Sample Type'
            WordWrap = True
          end
          object Label13: TLabel
            Left = 305
            Top = 62
            Width = 75
            Height = 13
            Caption = 'Admin Approval'
          end
          object dbPrelimApproved: TcxDBDateEdit
            Left = 127
            Top = 59
            DataBinding.DataField = 'SprayOut_Approved'
            DataBinding.DataSource = dsCCMain
            Enabled = False
            Properties.DateButtons = [btnClear, btnToday]
            StyleDisabled.TextColor = clWindowText
            TabOrder = 0
            Width = 100
          end
          object btnSample: TBitBtn
            Left = 62
            Top = 22
            Width = 165
            Height = 25
            Caption = 'Launch Sample Data Entry Form'
            TabOrder = 1
            OnClick = btnSampleClick
          end
          object cbSampleDescription: TcxDBComboBox
            Left = 358
            Top = 27
            DataBinding.DataField = 'SampleType'
            DataBinding.DataSource = dsCCMain
            Enabled = False
            Properties.Items.Strings = (
              'Board'
              'Door')
            Properties.OnEditValueChanged = cbSampleDescriptionPropertiesEditValueChanged
            Style.Color = clWhite
            StyleDisabled.TextColor = clWindowText
            TabOrder = 2
            Width = 131
          end
          object dbMfgSprayOutBoard: TcxDBDateEdit
            Left = 389
            Top = 59
            DataBinding.DataField = 'SprayOut_Date'
            DataBinding.DataSource = dsCCMain
            Enabled = False
            Properties.DateButtons = [btnClear, btnToday]
            StyleDisabled.TextColor = clWindowText
            TabOrder = 3
            Width = 100
          end
        end
        object dbCancelledFinish: TcxDBDateEdit
          Left = 191
          Top = 462
          DataBinding.DataField = 'Cancelled_Finish'
          DataBinding.DataSource = dsCCMain
          Properties.DateButtons = [btnClear, btnToday]
          TabOrder = 6
          Visible = False
          Width = 130
        end
        object rgSpecialProcess: TDBRadioGroup
          Left = 392
          Top = 293
          Width = 128
          Height = 41
          Align = alCustom
          BiDiMode = bdLeftToRight
          Caption = 'Special Formula Process?'
          Color = clBtnFace
          Columns = 2
          DataField = 'SpecialProcess'
          DataSource = dsCCMain
          Items.Strings = (
            'Yes'
            'No')
          ParentBackground = False
          ParentBiDiMode = False
          ParentColor = False
          TabOrder = 7
          Values.Strings = (
            'True'
            'False')
          OnChange = rgSpecialProcessChange
        end
        object edCCNum: TcxDBCurrencyEdit
          Left = 431
          Top = 370
          DataBinding.DataField = 'PCT_CC_Num'
          DataBinding.DataSource = dsCCMain
          Properties.DisplayFormat = '0'#39'-P'#39
          TabOrder = 8
          Width = 83
        end
        object dbApproval: TcxDBDateEdit
          Left = 418
          Top = 399
          DataBinding.DataField = 'Approved_Date'
          DataBinding.DataSource = dsCCMain
          Properties.DateButtons = [btnClear, btnToday]
          TabOrder = 9
          Width = 96
        end
        object cbSampleJobID: TcxDBLookupComboBox
          Left = 118
          Top = 357
          DataBinding.DataField = 'SampleJobID'
          DataBinding.DataSource = dsCCMain
          Properties.Alignment.Horz = taCenter
          Properties.ClearKey = 46
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Part'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = ds999Jobs
          Properties.OnChange = cbSampleJobIDPropertiesChange
          TabOrder = 10
          Width = 92
        end
        object edtMfgStart: TcxDBDateEdit
          Left = 118
          Top = 380
          DataBinding.DataField = 'Mfg_Start'
          DataBinding.DataSource = ds999JobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          StyleDisabled.TextColor = clWindowText
          TabOrder = 11
          Width = 92
        end
        object edtCommittedDeliveryDate: TcxDBDateEdit
          Left = 118
          Top = 403
          DataBinding.DataField = 'Committed_Delivery_Date'
          DataBinding.DataSource = ds999JobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          StyleDisabled.TextColor = clWindowText
          TabOrder = 12
          Width = 92
        end
        object edtCustomer_Expected_Delivery: TcxDBDateEdit
          Left = 118
          Top = 427
          DataBinding.DataField = 'Customer_Expected_Delivery'
          DataBinding.DataSource = ds999JobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          StyleDisabled.TextColor = clWindowText
          TabOrder = 13
          Width = 92
        end
      end
    end
  end
  object pnlFollowUpInfo: TJvCaptionPanel
    Left = 0
    Top = 656
    Width = 1085
    Height = 203
    Align = alBottom
    AutoDrag = False
    Buttons = []
    Caption = 'Follow-Up Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdFollowUp: TcxGrid
      Left = 1
      Top = 24
      Width = 1077
      Height = 172
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvFollowUp: TcxGridDBTableView
        OnEditing = tvFollowUpEditing
        OnEditKeyDown = tvFollowUpEditKeyDown
        DataController.DataSource = dsFollowUps
        DataController.KeyFieldNames = 'ID'
        NewItemRow.InfoText = 'Click here to add a new Follow Up entry'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsSelection.InvertSelect = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmCustomFinishes.styOddRow
        OnColumnHeaderClick = tvFollowUpColumnHeaderClick
        OnCustomDrawColumnHeader = tvFollowUpCustomDrawColumnHeader
        object tvFollowUpLoggedInDate: TcxGridDBColumn
          Caption = 'Log In Date'
          DataBinding.FieldName = 'LoggedInDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 130
        end
        object tvFollowUpLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 117
        end
        object tvFollowUpContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 151
        end
        object tvFollowUpFollowUpNotes: TcxGridDBColumn
          Caption = 'Follow-Up Comments'
          DataBinding.FieldName = 'FollowUpNotes'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 524
        end
        object tvFollowUpFollowUpDate: TcxGridDBColumn
          Caption = 'Next Follow-Up'
          DataBinding.FieldName = 'FollowUpDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 115
        end
      end
      object lvFollowUp: TcxGridLevel
        GridView = tvFollowUp
      end
    end
  end
  object qryCCMain: TADOQuery
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'sCCID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    SQL.Strings = (
      'SELECT *'
      'FROM CC_Main'
      'WHERE CC_ID = :sCCID')
    Left = 860
    Top = 6
  end
  object dsCCMain: TDataSource
    DataSet = qryCCMain
    Left = 908
    Top = 6
  end
  object dsDoorStyle: TDataSource
    DataSet = qryDoorStyle
    Left = 328
    Top = 54
  end
  object qryDoorStyle: TADOQuery
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT Terminology'
      'FROM OptionsPricing'
      'WHERE Type LIKE '#39'Doors'#39' '
      #9'AND Discontinued IS NULL'
      'ORDER BY Terminology')
    Left = 388
    Top = 54
  end
  object cmdFinishes: TADOCommand
    Connection = dmCustomFinishes.dbMPCS
    Parameters = <>
    Left = 648
    Top = 7
  end
  object qryContact: TADOQuery
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'sPrimaryContact'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    SQL.Strings = (
      'SELECT *, Street_Number+'#39' '#39'+Street_Name as FullAddress'
      'FROM leads_contacts'
      'WHERE ID = :sPrimaryContact')
    Left = 481
    Top = 244
  end
  object dsContact: TDataSource
    DataSet = qryContact
    Left = 285
    Top = 196
  end
  object qryApproval: TADOQuery
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'sCAID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    SQL.Strings = (
      'SELECT *'
      'FROM CC_CustomerApproval'
      'WHERE CA_ID = :sCAID')
    Left = 572
    Top = 29
  end
  object dsApproval: TDataSource
    DataSet = qryApproval
    Left = 504
    Top = 29
  end
  object dsPCJobData: TDataSource
    DataSet = qryPCJobData
    Left = 472
    Top = 77
  end
  object qryPCJobData: TADOQuery
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'sJobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    SQL.Strings = (
      'SELECT ID, Jobnum, Part, Sales_Initial, Contractor, Job_Name, '
      'Job_Location, ContractorID, Approved_Sales, '
      
        'Customer_Expected_Delivery, role_Contractor, Role_Buyer, Role_Ow' +
        'ner,'
      
        'Role_Designer, Construction_type, LF_Size_Final, Finalized_Sales' +
        ', Target_GrnFldr_Complete_DT'
      'FROM PCJobData'
      'WHERE ID = :sJobID')
    Left = 532
    Top = 77
  end
  object dsSampleJob: TDataSource
    DataSet = qrySampleJob
    Left = 476
    Top = 2
  end
  object qrySampleJob: TADOQuery
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'sSampleJobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    SQL.Strings = (
      'SELECT ID, Jobnum, Part'
      'FROM PCJobData'
      'WHERE ID = :sSampleJobID')
    Left = 532
    Top = 2
  end
  object qryWoodType: TADOQuery
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      'FROM _MfgWoodType'
      
        'WHERE WoodtypeID IN('#39'8'#39','#39'11'#39','#39'13'#39','#39'37'#39','#39'41'#39','#39'50'#39','#39'53'#39','#39'98'#39','#39'163'#39 +
        ')')
    Left = 388
    Top = 102
  end
  object dsWoodType: TDataSource
    DataSet = qryWoodType
    Left = 324
    Top = 102
  end
  object qryCustomColor: TADOQuery
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT CC_ID, PCT_CC_Num'
      'FROM CC_MAIN'
      'WHERE Cancelled_Finish IS NULL and PCT_CC_NUM is not null'
      'ORDER BY PCT_CC_Num')
    Left = 520
    Top = 98
  end
  object dsCustomColor: TDataSource
    DataSet = qryCustomColor
    Left = 472
    Top = 122
  end
  object alDB: TActionList
    OnUpdate = alDBUpdate
    Left = 340
    Top = 4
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
  end
  object qryLookupContact: TADOQuery
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    SQL.Strings = (
      
        'SELECT ID, Contacts, Right(Contacttest, LEN(Contacttest)-5) as T' +
        'ype'
      'FROM'
      ''
      
        '(SELECT        ID, Role_Buyer, Role_Owner, Role_Contractor, Role' +
        '_Designer'
      'FROM            PCJobData) AS P'
      ''
      'UNPIVOT'
      '(Contacts for contacttest in'
      '(Role_Buyer, Role_Owner, Role_Contractor, Role_Designer))'
      'AS unpvt'
      'WHERE ID = :JobID')
    Left = 489
    Top = 196
  end
  object dsLookupContact: TDataSource
    DataSet = qryLookupContact
    Left = 421
    Top = 196
  end
  object qrySearch: TADOQuery
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'sPrimaryContact'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    SQL.Strings = (
      'SELECT *, Street_Number+'#39' '#39'+Street_Name as FullAddress'
      'FROM leads_contacts'
      'WHERE ID = :sPrimaryContact')
    Left = 585
    Top = 396
  end
  object dsSearch: TDataSource
    DataSet = qrySearch
    Left = 589
    Top = 452
  end
  object frxPDFExport1: TfrxPDFExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    InteractiveFormsFontSubset = 'A-Z,a-z,0-9,#43-#47 '
    OpenAfterExport = False
    PrintOptimized = False
    Outline = False
    Background = False
    Quality = 95
    Transparency = False
    Author = 'FastReport'
    Subject = 'FastReport PDF export'
    Creator = 'FastReport'
    ProtectionFlags = [ePrint, eModify, eCopy, eAnnot]
    HideToolbar = False
    HideMenubar = False
    HideWindowUI = False
    FitWindow = False
    CenterWindow = False
    PrintScaling = False
    PdfA = False
    PDFStandard = psNone
    PDFVersion = pv17
    PDFColorSpace = csDeviceRGB
    Left = 712
    Top = 8
  end
  object qryCutType: TADOQuery
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <
      item
        Name = 'WoodType'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 150
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CT.ID'
      #9',CT.Description'
      #9',CT.WoodTypeID'
      #9',WT.Description AS WoodType'
      'FROM CC_CutType CT'
      #9'INNER JOIN _MfgWoodType WT ON WT.WoodTypeID = CT.WoodTypeID'
      'WHERE WT.Description = :WoodType')
    Left = 591
    Top = 323
  end
  object dsCutType: TDataSource
    DataSet = qryCutType
    Left = 639
    Top = 323
  end
  object qry999Jobs: TADODataSet
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID'#13#10#9',JobNum'#13#10#9',Part'#13#10#9',Mfg_Start'#13#10#9',Committed_Delivery_D' +
      'ate '#13#10#9',Customer_Expected_Delivery'#13#10'FROM PCJobData '#13#10'WHERE JobNU' +
      'm = 999'#13#10'ORDER BY ID DESC'
    Parameters = <>
    Left = 225
    Top = 464
  end
  object ds999Jobs: TDataSource
    DataSet = qry999Jobs
    Left = 256
    Top = 464
  end
  object qry999JobInfo: TADODataSet
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID'#13#10#9',JobNum'#13#10#9',Part'#13#10#9',Mfg_Start'#13#10#9',Committed_Delivery_D' +
      'ate '#13#10#9',Customer_Expected_Delivery'#13#10'FROM PCJobData '#13#10'WHERE ID = ' +
      ':JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 401
    Top = 440
  end
  object ds999JobInfo: TDataSource
    DataSet = qry999JobInfo
    Left = 433
    Top = 440
  end
  object datFollowUps: TADODataSet
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    OnNewRecord = datFollowUpsNewRecord
    CommandText = 
      'SELECT * '#13#10'FROM CustomFinish_FollowUp'#13#10'WHERE JobID = :JobID AND ' +
      'PCTCCNum = :PCTCCNum'#13#10'ORDER BY ID DESC'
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
        Name = 'PCTCCNum'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 1021
    Top = 647
  end
  object dsFollowUps: TDataSource
    DataSet = datFollowUps
    Left = 1021
    Top = 703
  end
  object qryStainLabel: TADODataSet
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'CASE WHEN LEN(S.Part) = 0 THEN CAST(S.JobNum AS VARCHA' +
      'R(10)) ELSE CAST(S.JobNum AS VARCHAR(10))+'#39'-'#39'+S.Part END AS Jobn' +
      'umPart '#13#10#9',C.Name AS Client'#13#10#9',S.CustomMaterialName'#13#10#9',S.PCT_CC_' +
      'Num AS CustomColor'#13#10#9',S.Color_Description AS Finish'#13#10#9',S.Sheen'#13#10 +
      #9',S.DoorStyle'#13#10'FROM CC_Finishes_Job_View S'#13#10#9'INNER JOIN PCJobDat' +
      'a JD ON JD.ID = S.JobID'#13#10#9'INNER JOIN Contractor C ON C.ID = JD.C' +
      'ontractorID'#13#10'WHERE CC_ID = :CCID'
    Parameters = <
      item
        Name = 'CCID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 1621
      end>
    Left = 791
    Top = 349
  end
  object frxStainLabel: TfrxReport
    Version = '2024.1.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection, pbWatermarks]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 46150.461843287000000000
    ReportOptions.LastChange = 46150.605617199100000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 903
    Top = 349
    Datasets = <
      item
        DataSet = frxDBStainLabel
        DataSetName = 'frxDBStainLabel'
      end>
    Variables = <>
    Style = <>
    Watermarks = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'hack'
      Font.Style = []
      PaperWidth = 88.900000000000000000
      PaperHeight = 127.000000000000000000
      PaperSize = 256
      LeftMargin = 2.540000000000000000
      RightMargin = 2.540000000000000000
      TopMargin = 2.540000000000000000
      BottomMargin = 2.540000000000000000
      Frame.Typ = []
      MirrorMode = []
      object Picture1: TfrxPictureView
        AllowVectorExport = True
        Left = 6.999999240000000000
        Top = 5.600000760000000000
        Width = 144.000002290000000000
        Height = 38.400000000000000000
        Frame.Typ = []
        Picture.Data = {
          0954506E67496D61676589504E470D0A1A0A0000000D49484452000002140000
          009108060000009B9821A7000000017352474200AECE1CE90000000467414D41
          0000B18F0BFC6105000000097048597300002E2300002E230178A53F7600007C
          864944415478DAEC5D056014E7129E040BEE16DC358ABB052BEEEEEEF5424BA1
          4A296DA9012DEEEEEEEEEEEEEE094E2021BCF926B779073DDB93BD83ECF7DE15
          4BB2FBDBCCF78F7ABD66900E1D3A74E8D0A1438703F0D209850E1D3A74E8D0A1
          C351E88442870E1D3A74E8D0E1307442A143870E1D3A74E870183AA1D0A14387
          0E1D3A74380C9D50E8D0A143870E1D3A1C864E2874E8D0A143870E1D0E432714
          3A74E8D0A143870E87E110A1781DF59AE4DBBD347C612F2FF9B81318B3D63CCC
          13C6EDCEF1DB0B4F9A3705515151F42A329222235F51E4AB488A888888F944F2
          DF1BCF6D1CEF3814375E5C8A172F1EC58F1F9FE2C58DCB7F8E4771E2C4918F3B
          A066FDDD39FFAF5EF1FC46F0FC4646CF2BFE8C39C6AF5803C0DBDB5B3E32AFFC
          F1E6398D6BF8BD3EC78E03F31C297B3D327A2D78FE5F46BCE4DFF33AF0BF2963
          C4FBC7C13AF0DE8E67D8E771E246EF7B5917FE374F849A7572F71854EDA9E817
          56ADDAED2614F8B69B376ED2EDDBB7E5E95A6C672FC3C1F749989092254B4629
          52A490CDA6255EBE7C49B76FDDA6070FC2E4807879BB7EE4326E562A891225E6
          7127A7E43CF63871DD23E85EF0F8AF5DB94A0F1F3EE4F7C2BA7B9E207B6DF80F
          F649DA346928759AD41E23701FF0BC5DBD7285AE5EBE4CD7AE5DA71B376E5058
          58183D7BF64CF656242BBFA85751315F0F85062281B1244F9E9C3266CC4059B3
          65A3ECF8E4CC296740B379E533FFFCF973BA75EB163DE077F632237030FFF87B
          1F9F84FCBE1929798AE49ACE31DEF3D6CD1B74F1C225BAC2737DFDFA35BA73E7
          2E3D79F2985EBE7829CACD98504071C5E74F42CC71CA1494365D7A796FDF4CBE
          94356B564A9F3EBDA6FB07EF7FF7CE1DBA77EF9E9C3722D3F2156380FC4B953A
          35A5E17DEEE3E3A3E93C5B03DEFF32EF73ECF76B57AFD12DD617612C37C35FBC
          105201528D4BA98C8FE7372ECBB4F8F1A2F73AF67506DEEB993367A12CD9B2CA
          7E4FCD63F424801C618C77EEDCE6B1BC324B18B09E58AB3469D3F27832BB85A4
          E21D1E3E78C0EF7A879E3E7D8A09377D76F9EB308E24499252FA0CE9F9D724AA
          9E6337A1C0042D5EB48856AF5A25124426D3C5674E361D046C021F4A9C38B190
          8AE4C993513A16005979D365CB9E8D37624A97BE0336D09AD5ABE9C0BEFDF4E8
          D1A36842A3C5B841A47C30EE24B2C8FF3F709929478E1C9494E7420BDCE7F14F
          9F369D8E1E3922EFA405A1520B5116BC2733F1DC54AC58914A9529AD39F15480
          E3758585EAB973E7E8D2A54BD1249C15F2EDDBB75869DC95FDF4F8312B3ADCD8
          0C8ACEF84846EFF968AB44A244892875EA54949ED73D6306FEF866A22CACF072
          E5CA49F9F2E5A374ACF85C3DAF50D02B97AFA0FDFBF7C97B79C7F9AF10052182
          3CC8E8EB4B75EBD7A38080000DE6398ACE9FBF40674E9FA64B172FD2F56BD7E8
          E6CD5B72E1B97BF7AE10209021C53A617C33165201D2CEC44DCE56CA94A2BCD2
          3011CD903E03CF6B3ACA94291365CF9153E63AB98B491C08CF8675EB69CB96CD
          B23F0053CA0A0414EF5BBA74692ACFFB3C03EF09772292E7F6E2858B7481F7FA
          E52B97E9C6F51B4C3E6FD21D5E833BB7EFD0FDFBF799D43D91AF8BB112BD618D
          F3160B11AC124958BE8328A54D974E145BC60C0AC1CB46B972E7A21C4CA6DD65
          3D5200F9BF79D3265ABB7A0D3D7BFE4C88BF2960AF817CE0DD2B55A94C254B96
          94316A093CFF08CBEC0DEBD6D1D93367E5DC9ADA53D87BD033F9F2E5A7EA356B
          50EEDCB9553DC76E42810DF1F34F4369D488113261585CCD583C4C37147DC812
          F1C6C3612F5CB830F9F9FB53818205281BB359085757281108D47F468EA4E54B
          9789A0C2C6D06ADCC6423049D2A4727B2A58A020050406507E1E77962C5945F8
          B9F2A0E1B6D1FFF32F68DDDAB57280DC6DC63305EC4DA0408102D4AE43076AD6
          A2B9E60718B7815BB76EB3923B47870F1DA2FD4C404F9D3A458F1E3E947FC7BC
          29FBE6EDFD63FCE7B78FA762B6546ED810BA7EBCF74B962A45414582985CE672
          D91EC0334124FFFCFD0F5AB674698C39FA3FF3CF42C99BC946DE7C79E9B3FE5F
          50F5EAD55D36CFE1E1E162E5397DF224EDDEBD87F6ECDE2D0AEDE9B3673173AC
          C625A0CCB732C7F815FB1CC4DD9F8951509160DE570599C865A1747CE38C9F20
          81D3C704A2307EEC389A3A790ACB9BCBF277A6D613042965AA94D4AC79736AD3
          AE1DE5C993C765F36C090F78AFDFBC7993CEB0A23AB07F3F1DDCB78FCE9D3F4F
          4F98281BCF7FF412FC7F1DA2FF68F8F36BFCDF68AF1B64BCB2DFF149CA322F57
          AE5C145CB4080517294A79F2E6114B9296563A63DCBB7787264D9844FF8EFA47
          C8052C5CA6807787A24E913C058554AF463D7AF5A47CF9F393B78656AF172F5E
          D09A356B68FC9831B46BE7AE1897DEDB8821A965CA50EFBE7DA858F1E2AA9EF3
          CE110AE3032F9BD4E0774BC0873E21DFE070AB8070AD51B3A6100C58329C0977
          110AE37103710C4C3E010BB404CC28713B29C53795EA356A907FA03FCF87F305
          1D10432878734298EA84E24D28B7F8AD9B37D3C60D1BF93670861EB2B079C18A
          0F871AEFA6DC8ADF10B6F8660BFBC894A253CE1DD601D68B0C7C8B2B53A634D5
          ACF501156292E16C13F81B8462C912B9D1BB93504088EFDEB54BC8CDA1030729
          34345408068422DE55898F302614E6CEAAF1FCBEF10171E3EFC1FEC17CE283CB
          4A91A24529A46A080505078BA5D4993240211453264F96F3069824144C9A52A6
          4EE53642A1EC75DCD237ACDF207B1DD6B6178635C05E57E6DFDB20AB2DADC17F
          D6827F7E9411818E71FFF11A40E9E5CE9B97424242A842850AE216D15A16BD41
          28F8A200FD63694C113C275973E4A0D6AD5B53A3264DC8D737A366EFFA06A1D8
          B14BE2B23C8E50FC3AEC179ECC51DA5B288CA06C3625A00DEF912E5D3A16A885
          9858B070FDE0033191390B57AF5EA5D1FFFC23665FAD2D146F8F5B82CE22A303
          9DF01EBEBEBE949B854A854A1599507D40D9F890391BD778FC5F0DF892D6AF5B
          E7F1168AFC7C0B80A06DD2ACA92684023EE28D1B37D2F6EDDBE9D4C91374E5F2
          15517AD81FF10DCAD7D97B4531A7C265021744FAF4E9844C942B5F9EAA56AB46
          D9736477DAB370CE8E1D3D4A23FEFA9B962F5B66D542811BE4279F7F4655AB56
          75FA5C9F387192D6AC5A455B5899C1F2833814E37976F61C2BC18510B81837FC
          E1B9F3E4A680C040AA54A99298B1E33A698FE11913C74FA0E9D3A6592614060B
          4593A64DA9559B36AACDD38E00311E20CC5BB66EA193BC16972F5EA2C74F1E8B
          DB026BE00A7DA0C83C2866B84DE0E7CF91233BE5E38B43F90AE5A972E5CAE222
          D10AF7EEDD152BD2987F475BB45028C039C59C4046F7ECDD9BEAD5AFA799DB06
          84621DCBEC89E3C63109DF6DD54281CB292C29458B1553F59C779E50BC0DBC4B
          F8F370B1A72178AD1ADF8E1A356A44FE01FE166F80B6C25308C5DB5048153EF0
          2FD6AE5387EAD6AB4B050A1674AA80D509C57F01F33A14ED46BEA5C14779FAF4
          6959075728374B508226B11F73E5CACD84A22A55FFA0260505053965FC9E4028
          30AF070F1CA0258B97D0EA952BE53C2A19305ABA1E156B53AAD4A9A878F11242
          DECA942B2BEE5647E1C98402E33E7EEC186D62E2BC66D56A3A79F22445F07AC7
          37B3175C8948039146803AE45CCD9A35A942C54A42A8132488EFF803AC402DA1
          C0FE54AC67554242A83B2B6C10512DA0130A07106316E6DF27F4F1A12A5543A8
          53E7CEE2037594117A2AA150C6ADDC5893254F4E356AD4104183180B6731619D
          50BC89D0FBA1B46DDB569A3F6F9E98DF9F3F7BFEC659D07A6FFCDF54FF9A7C12
          25A492A54A52DBB6EDA864E95256059E35B89B5040D8EDDFB78F264F9C48DBB7
          6D974C23646878BB216D52119B98137C240095097CDDFAF545B13BE26EF25442
          017706FCEFF3E7CEA5AD5BB6D06304A51BC93F77ED7500320FB11465CA961577
          02F63D622E5C09B584427967EC17C8CEBAF5EA519F0FFB51962C595C3E77EF25
          A170A47681971DB9A94ADE39D2D62A56AA4C3D7AF6A0C27E7E76BF03600FA170
          68DC766C3425EF1B991F75EAD6A5761DDA534166F0CED8B4F6100AAD6B5618C7
          50B89250C0C5318F89C4CA152BC47F8CD44F25B6C556BC1D1B630E6A8536947A
          84988513939F9F3FB56BDF81AAD7A84EF1E2DB3F0FEE261408B8840087CF1EF1
          124ABD0867CCB1F1BCAA39278A6510DF83CC1028B4860D1B8AB522819D019B9E
          482840DE962C5A4C8B162DA213C78E09B950B3D78DE7DED6BDFEF6EF2DFC70B1
          9220BB2869B2A472EEEB356840F5791D9225731DA9B0875028E347AC0F2CC988
          EF6ADAAC99A426BB12EF1DA1302E26A3EA05637EE3F546309BADC033C3F9E0A5
          4E9B960F5E136AD5B60DE5CA697F4C851A42F176009D5D637760DC5070882769
          C21BB64BB76E942183E39B560DA150C66FCFBA3B022D82322F9CBF20373528D6
          F3E7CE89350C0A444D36C12B43FADC2BA3343A7C627E86148DF38A29B08494E9
          38660481B9674040E0EB8B162D46ED3B769054307BE7C29D8402F12853264FA2
          593366465B260C05A86C9963296A850FCEA2C172A9CCAD72B694D4516FC33C7B
          A93C6F780E944482043E12B705618C382E7B2C839E462890F6B9186462E14259
          7FCC67021501D94A96C3DB7B5D5903325A0F590765BF1BF6BAADEB20E48EE70E
          6B58B050216AD4B831D56F505FE25D5C017B090580F900F09EBDFAF4A6CA55AA
          386C41B484F78A5078196D14B5781D9D4F4451AFB15922627C97710D55D494E7
          5A1A86A26090CFDCB547776ADEBC8544C5DB033584C2585879A10A14A99B6A45
          21639151900773A0443A2B04C3D2B8F16FC8FBCE9B2F1FF5EED3876AD5AE25E9
          A68E400DA1F0322843ADDD229186F5466D86561251DDD8A98402421EB538E631
          A1B8CBC216CAC7D69B32F6E24B43B1226420C14C0BF7140E31F6A48F4F02FE59
          D17B0A5FFBE24538AFE153312FA32850586898282EE37D6069FE8D952A22B7BB
          74EB2A51F1F1E2ABF731BB8B50A010CF4C2612D3A64C11F216D70AA952621CF0
          2BE63565AA5432CF986F1F5684710CC1B14A805F38CF315C554F9FF13C3F7E22
          11FBF87EB852E21AC6688B15327A9E23A842A54AF4D1C79F506050A05D71059E
          442820E3962E59228AF3E2850B324E5BCE92E27A459C0314BC5288105653AC09
          94A7909238DE627D46C558C838ACC393A7D16B8074D4C78F1FF1BE7B1D23EF6D
          211752B88C9F8F14D376EDDB8995D61545B11C211400CE31CE7C45DE2F5DBA76
          A56225D46554A8C17B4328946A6EB978B32BBE22358F5408050EEAE3478FC5D4
          8934BCE786CA82C6A94996808D8D4D1652ADAADCD64B94286197A2B39550E0BD
          20C032F39891D2099FAADA9BBA72C38479318CC78D4D0B2182CDA1A4C5591B37
          BE1FCF2E5AAC28F5FDF04349A9750436110A7E27CC378448DEFCF92875AAD431
          E3D1024220795A503BA052E52A54AE5C39A7551645A5B94913263099982791EE
          B658E78CD31095545F1447CA9E3DBB28DD1C3973C9D900E14D9532A5DC72F1E3
          222222F936FE40EA2C5CBC7851B2194E9D38296BF09889E2CBF0173124D3DAF3
          31277876A9D2A5641F041729A27AFFBB8350A060D5B1A3C7E9A7214368E3860D
          D184C00A99C00744202D323158A9142C5C98DF25AFA4E9A56272810A9E982F9C
          2354CF844C4191B11B376FD0954B9765AE5110EB292B3604784331C2B2E16D81
          1C637EF15CD4C369D1BA15D5AB5F5F759541059E4228A0F0E6CE99C3446E2A9D
          3B7B5614B53572655C2305F2014A36559AD4BC0EB9E562933D470ECA94399358
          4E93254D26158065CC3CC79073288075EDDA35BA70E13C9D397D46484CE8FDFB
          422A15D79235B9A7584444EFF0FAC332D798E728BE1D24DA121C251452829FF7
          0DE4332E3ED04B195D944AFADE100A0C042CAC63A74E54AF610331E3AB7EA0C1
          4211F932829EF12142B1973D86223610AE8AB0B40425ED0BB795E62D5B529FBE
          7DEC3AF0B6100AE5868488EFDA75EB88390B153C5FAB1D39C61D151D07024B03
          2A2DEEDFBB4F82FFF01E5E86FC788B3FC2404A703B405E718B56AD44D1DB0B5B
          2D14785F58087AF6E94D818181CA70B481614BA33E43CA94B89D26774AFC08AA
          84CE9D3B9766CF9A456759D8D96A9255CCBCA8178268F4F24C700283832843C6
          8CB216D887F89813781106610B533F2A3EA2D21D82E2766CDF2195088D2D7596
          106E5040356BD7A6F61D3A485C8D1AB8835080B42D58B05048DCF9F3E72929CF
          93B9712AEE45C89BB2E5CB538D9A35282F130954BEC43CE3EF4D09519C5528CF
          E7CF9FD153588378AE515E1C63DDCBE70D590D6146311B6F3F5F796EEAD4A9C5
          C5D68A09050A8ED90B4F2014988FCD1B37D2C4891369D78E9DD124CD064B8D52
          D61C96D0C08000A9E059D8AFB0B81DD032007F6F6E1D009C93A74F9F09D1C37E
          BF77F71E1D397498366FDE24951E9F31B1F0B66211542EAD7817FCBE385F1EDB
          B66F4FD5AA5773AAA5D25142A18C17640AD58EDBB46D4BADDBB6717AED24E0BD
          2114F0E323DAF69BEFBE6365D6D22993838D72F2C4093A7CF8306DD9BC85F6B0
          82857257D2F4CC0D097F0FA60B13D3C0C183C4C7AED60D632BA1C0B8F1F33B74
          E92C4137099CC08E71C84FF32D15697318F7CE1D3B44F8598B287FC99B09665E
          A4B6C1E4ADB65889316C25143057E2163CECB75F6308C5BB0CEC9B4D1B36D2C8
          117FB3A2396655A80112BFC36B0641032221D52C9948040606C92DCD5EC0F507
          E1BA6FEF5E2116C87CC03E5014BCA9FD2F267E04EB22D5314D1A6ADBAE1D356B
          D6947C336552E5A3D69A501CE2BD3E8CE5CC7E1E2BE6D2925283D08455A266AD
          5A52F2BB68D1A20E6537E1A67CEAE4293A79F2041D3A785014DBCD1B37C40267
          1C2F83B30ED2D2A06143EAD8B993DC8A1D81BB0905F6CFF163C7E9EF3FFFA40D
          EBD7CBBC5A7337606FE07DA08C904D0785145C2498028382C42AE408402A30FF
          FBF7EFA75D3B774A71359C47101353EFA4FC9D728984B5AA0A5FEAFA7EF4A15D
          32DFEC7B398150C87B1A2E7D45585EA23E45B9F2E5EC76C99BC37B4328944DF6
          E5C081926DE06CECDEB387664F9F2193F5D85044C85293166C446C2A1CFC3AF5
          EAA92EDB6A2BA1C0B8713B6AD3BE9D081A470F95317050609D99C29B19857DB0
          992D1DF8287101785186F4E9A923139CCE5DBBDAFD6C5B09056E1728FAF3FD90
          1FA994836E164F002C62E3C68C910C03EC216B244EE91A0A8B187CE91FB09203
          A14B99D279BD66F00C582916CC9BC7BF6E970658E8AD622A8D52717BC0848FAF
          414555904B080E5B5D1F5A130AB83B962D5D46DF0EFE866EB122F7B120B061C5
          81F502F9FDBDFBF593673B6D9E79DE0EB3425BBB662DEDD8B62DA6AC34E64DE9
          7D50B65C39FAF0E38F44813A0A77138AEBD7AFD38CA9D368C6F4E95252DB9A25
          373AE0324AFACC9428595262162A56AE64B7CBC71C1E3D7C441B366C902AAD7B
          58EEA3BCBDB5D83CE57287F60C8D9940C30A80DF3B03CE221400F62FE60B5942
          DD7AF6A0E0E060A7A692BE778462C0575F892FCBD9C06646FDF8197CF830610F
          C21E5814F698589826114BD1BD674FD5875035A168D756D297523B60023537EE
          23870ED13FFC2EAB57AEB2DAE257496F83E9EFEBC183ECCE93574B28BEFBF107
          695EF42E038190E3C78EA509E3C78B2BC7EA5C23388F3F69D3A6A30F6AD7E2F5
          6F2024D6D9B70E006B7AF9D2259A3573262BF9E5D27CCCDBFBFFA4DA387E0340
          35CDD469D34855C1464D9B48D12B4F2514B0BA40A9FE39FC77D94F30059B1257
          8A25A84C9932D137BC0AE59D5E6409F20E4A033D5916CC9F2FA5D56185C33984
          E5A95B8FEE5231338113CA9DBB9B502C5AB0907E1F3E5C9AAC0196DC041207C0
          7300170F5235915981757755E75310E233674ED39C59B32558146B602DF05B21
          F748D3FCECF3CFE54C3A43593B8B50282E1AE826CC23484FF3962D2406CC59D0
          09850A20527BE3A68D34FC975FE9F8B113ACE8CCDFD6A59702FF5AC8AF300DFE
          E65B2A5A5CDD84A92514AD9950347001A1007098E7CE994B13789320FA5D0944
          32376EDCAC514CA5FF575F4AEAAC3D9D42631BA1C09CA257047A2B1C64E20AF3
          29D6DC925B0D3722546945819DBA7C5BCB5F20BFCBDF13818448A95CB86081EC
          4B32F8BCA534FBCB08C9444109FA3265CAF22DB204E5CC9553BAB1C242E7A92E
          8F8B172F4911AB9933668845C094C056C812F677CB56AD68C0C0AF1C8A11B206
          085CB85B972D592A6994C8C869DFA9833CDB598594DC492810F83B6EF41829D4
          A6A4875A02644A265F5FD9EB20A890795A00AE5F048CCE63F987406973645301
          142AC652BF7E7D5EAF8E0ED723029C69A150AA6802085CEDD2B50B356FD1C269
          E5DC7542A11288CA1EF1E75F6222BD7FFF9E591780287B98C03267A1213FFF24
          666835F02442015CBB7A8D264E98202975B83D9BDBD4D129882F44B9A3E42B7A
          3DD8537827B6110ACCEFD09F86D0CA152B63823D2D9155580CD001B121DFD420
          E4B366CDA2D9BBA2453A22F217CE5F40376FDE90B58172458615BAF006051791
          52BFF6BA03B42614FBF71F9060CCD5AB56C99935B55F8D3B5176ECDC99FA7DF4
          A126738DEC83A58B9750A2C489A80A8F0F4175CE82BB0805F6EE8471E369F2A4
          49E262220BEE63259D1DE99820CD1D3A751292AA257089821B129639B4468755
          C452C02E80189B4E70FB76E922593B8EC09984C2F83D616D431C458F5EBDA83C
          CB6947DF13D009854AE03908201AFDCFBF12AC86CD6529030151C730FDE330AA
          499FF3149787316082FDEE9B6F25E52A5122D39B5A1100486B6BDBBE1DD56621
          60CF4D2E36118A674F9FD19AD5AB69E48811120866C927AC449543A834E6DB1A
          A2FD9DE9C7B715470E1F16858F3300055CD8DF9F2A57A94C152A5694E6718E40
          6B4281F2DA13C78FA72D9B378B90359505A314024307506492212E440BE0B970
          C928A991CE843B0805D2622F5FBE4C437EF8515C09E6021EE56B0D1621FC7BAD
          DAB5A5B64FE1C27EE26AD312CA7E1C3562A4904E107E6F0BD94E7045BEE0B96D
          D0B0017DF2D967942D7B76876AE4A825144A3690A5B457656E71762B8754A17E
          1F7E28E9B68ED6F2D109854AE01D50FEF8A71F87D08AE5CBC504666E1160A643
          B01C16AB656B75A64A4FB3500010BCDF0E1A446778FC4A212D53F3A3340E6BD6
          AC99A4CEA2B1915AC4264271EEEC39519EEBD6AE115FAD39BFB062AE44FBE212
          C58B53A7AE5D2448CF1D7D4EE06E415AF1A18387A4F328FCFB69D3A5E53DEEB8
          1B406B42810C96F17C634620A435428160D70E9D3A4A0C85A7F4D6B117EE2014
          2824052B1C6285904104F9696E1E15D76AFE8205A447128230B56E0C66FC2E8B
          172E12AB0AF6A652F7C814944B15D2A591E58432068EB8A9D4100AC802A54687
          2D45D2B0DF3365C94C4D9B36A3A6CD9B51D6AC8E758ED609851D80D96BD0C081
          3477F61C79A639810EF3290A0B21DB01A5B8D3AB6879EB89160ADC4A7FE3B5D8
          BD7BB73CD7541095728386DF1C04077508A068D42236110A44F57FFFCDB774F1
          E20599534B0401020026DF3E7DFB518D0F6ABABC319125A0DEC4FDD050B14039
          F33DB42614DBB66E93F8A06D5BB79A25148ACB036710710C5F0CE8EF70355877
          C31D840281BDC37EFA99366DDA20172EC48698039E0B79D6B95B576AD1B28504
          1FBB1388A180AB6FEC983192E9678EF8C734E68A175FDC5403BF1944BE19ED2F
          246513A1C0DE64B9813D9932650AA9FA8952E620FE96489852C42B67AE5CE2FA
          A85DA7B64396309D50D801540FFCAA7F7F094EB385502038A7351F4435A6604F
          2414081283D90F2D85A1C8CD095E100A1453427D7BDC2CD2D9D19026B6100A14
          909A36751A8DFC7B043D781066B6D88C62F9499E3CB9A462227510D551DF4768
          4D28F6EED92B31146BD7AC314B2800E54687BA13707954A9569512FAB8AE2F82
          ABA135A1C0FCEDDCBE9D067EF9159D3A75D2908D643E4E288E771C0A080A9400
          58CCB92760E78E9DF4CBB09FE9E8E123721E2D296BE889A0A060FA9E65136A65
          D85B97C2164201571208052CE2E52B94A7F41932D0F2A54BA5389DB5AC2FEC03
          C857B82B5145B36CB9B276CF8F4E28EC0094D8C02FBFA4593367494EBA354281
          5A1420141954B0544F7479A092DFDF7FFE2537396C6C738402070DE409698CF0
          37EB84C23C50E703016A28F78CB534A7CC94823E702DE02651A16205BBBB4C7A
          3AB4261428BD3C65D224E99982B8274BA9884AB5DC2056101DF9A250BA6C394A
          CC02DB1D6E2747A135A180CC58387F3EFDF5C79F5283C25CAC9022D772E4C84E
          CD5BB692A67BE95458775D095829B04FA64E9A2C15852D559B7CF2F4A994BDEF
          CA4ABA1E5FAEEC95CDB6100A2518149642C49A848484D098D1A325A0174ADE52
          A136A55920F6352EA5A8748CEACBF640271476003D0FBE193C98162E5848492D
          C450C0DC049F6BF79E3DA486BA9A32B99E68A140A544F43A387CF09059760EA6
          8C12AF92CED8B831B5E5F7B2A70B5F6C2114B367CEA47F468E926A89722B3371
          F8626A3C44BD9616E9FD99CCDA1397F2AE406B42111A1A26D94B5807F434B176
          A39334479F04942F5F7EB9D5A1E4BD7F80BFD32A236A05AD09C5E9D3A7253D17
          1D45619933675AC75E87E2C44DFBEB4183C9CF83E6166714D53407F37BE13260
          A944FBF3F070293458AD7A75C9F64006943D504328407010DFD3B57B3791D7BF
          FDF2ABC40825B0D29B06DF0F329085E53662DFA04FD2D8D1E84C271476BC0F36
          14166AFDFAF5166F27F01162437DF6C517E20354538CC6130905C68BD891CB97
          2E4B896F93E9B20642812649C86F86108230528BD84028B097FEF86D388D1A39
          D262133625C02A73E62C1210E86AC2EC6E684D28501C0C37E71FBEF98EEEB2F0
          B6A53098D2E1126EA7E02245A9B05F2129858DDCFE2C59B3BAA44F82B3A135A1
          D8B87E038DFCFB6F09C654CA6CBF0D6335018B2B32E492ABAC32EC6AA0EFCB8F
          3FFC2841F911067781A9730BE2896EBB2836876C0F5815ED815A42D189C90B5C
          A2C836993A759A04C02276056F68A9DE84625DCECFEFDBAB772FAA1C12A23A36
          4A27142AF1E8F1639A3B7B364D9F325518B7B4C6B590368ACE8EDFF3E643CD7F
          35F03497077CC7F0F5FFFEEBAF14CAB78BC46684AEC274838283C5DD017F7FE2
          24EA85AB1A428132C43F0EFD898A3BD03BC41D40EF80614387D294C993651F99
          AB1488438E7FC34D07B9ED453CC49FEC2AB8A397C7CE9D3B69C8F73FD0F1E3C7
          C41264CB8D5809BE838C0209C99D27370504044A31BB1CD9B34B2F13DC60131B
          9AB279CA2D5B81D6840285C310D48DA07673AD0B14C508933B1A0CA28D82A7B9
          F6D0D80D8DFB306FC8F83357D156892783BB66E0A041E2F6B0076A09055CEC1F
          7DF289FC196E99D93366D20C9E7BCC3B8A317A7B9996A54A675CEC6528FACEDD
          BAF025AD8CAA6C269D50A8042ABC41096CDBB25526C55AEA50CEDCB9E8C72143
          A4C0931A789A85023D26E0EBDFB07E9D3CD3DC21973E0E4C3E2A55AE4CFD3EFA
          481AD1C48DA73ED54BB585E2871FA8749977C74281793A72F8082BCDBF68E58A
          15310DE74C01871442A47B8F1E922A8AC0CCF719EE201470394D9F3A552A37A2
          C818E6DB1641AAE4F30310D668098F188C24499390AF6F2679B77CF9F38B1286
          1B1015431505E4EEB453AD09C5DFBCD787B32C8F34D43F3005286000E9D008E8
          2ECFB77A4F23627847A44CFF3BEA1F897D52BAC39A02E60E4A1E7A09D6457B60
          0FA1F8F0E38F657FE1EFD1F86EE4C891D28F0795602D1134850425E29FD3AC79
          332924A6269E4227142A801B258A3BA1080E0E60020B15D394663EC54B9690BA
          EE7EFEFEAA9EE549160AD44618FBEF18163C53A5C88E5234C5145EF10646EC48
          D3664DE9EBC183291D52BDEC909B6ADA97E766A1DDA97317F163E37649F66D35
          D578F51AAE086F6902E4EB9B417E6F2B5E30E9820B09240D9D0D95D6E026BF96
          0F1F48C4C0AF074A5D8FF71DEE2014107070650E1DF29334404BA432D0522116
          911191D14AD12B5AB823EA3E0D9F4928E454A95253BAF4E9C4259233674EA92C
          8ABDE3AE804E2D0905E4C69FBFFF41A3598E2B5D544D01D6389CDF26ACCC7AF6
          EA25F56CDC4DBCDE06D6FA3A1350B460983D7BB6EC4D73D6452858C82F5C063A
          F36520A51DCD1B1D2114002E789B366D920ACF07F6EDA78489CC9365FC3D5C79
          207DE8F181A693EDDBB71782610B74426123EEDDBB2F37C93933678A95021362
          A9990D942A0447E326D1A591D5560FF414428167AF58B642C80484BCA5CAA062
          02E60F6E6A60B69F7FF185DDC2D2564221A994295350C10205294DDA34D18442
          23205604FBB14E9DBA54E383EAFC7BDB2D314F9908CD67728A6E8B274E9C909F
          63EAE049D53BFE150567BE1CF895B890DE77B88350005893C993268B0B0AA662
          1F831BCA1ED165EC0E89EE92F94ABAB3C2279D9149044A6867CF915DE26290FD
          9529932F65CE9259D35A0B5A120A54C71C356204CD9C3E43FE6C2E9B090A0952
          AE57DF3ED4A76F5F9B1599D680921EFAE310A949618950608E3156F420415610
          AC556AE128A10010CF879F318D3F972E5F8A7967B3BD827031E475877B150ABF
          7295107EAEF518C0F78E50E056DCBA6D1B7B1E65125808A40A6DDCB05102B78E
          1D39CA02FEB5C5FC63BC276ECE98A48F3EF958CC776ABBE2A92114F9F2E56312
          D5911A366944499338A7D80EDEFFD6AD5B1248850E93E7CE9EB5987A0440B943
          F1FBF9FB496050BDFAF6F90C015B0905A074D1B3738BD90D0815ACCB279F7E4A
          DDF936154F856B07AE9AC91327493CCE1516E6E63A19466714F850505020F5FD
          F0432A5DA68CA6637407DC45280028BE2993A6D0EC5933A56D35D6C591EA8CE6
          F6A5B26711B487BE0F050B15945A0B850A17968B48CA1429296932D716CED28A
          50609C58CF7FFFF997962E5E2C63B774A3C77C7F31608064C779327EF9799890
          2428DF386664A372F1ACC61701B83CEC89F37206A10020536111452C4B745131
          0BDD8C11A06928F18F56F1BD99DCD9524BE33D231449E9AB8103A96D8776F63C
          EA3F1373F3E64DDAB3670F6DD9B4898E1C3A2CE9A24ABAA4A51AE9CAED047D2C
          BEFA7A2065CC9881D4DAFDD55A28DA76E8400D1B35141FAD238092C4B331EEED
          5BB6D0611E37E641C9BFB7F6BD204E103AD8D4F6E632036A0885E2F77317A1F8
          EC8BCFF946D597E2A9503C6161A12C8C46D12243D7CE38F0A99B1823F661B2E4
          C9A942850A920A8600D4F71DEE2414D843274E9C94780AF49A080B0D15F3BCB3
          CCEE8A6C50AC17422A787C500410B050DCD973E494E66A65CB9713D788AB5C22
          5A110A8C13D575916DB07EED3AF93B53EBA9CC09AC38A844DAA69DE372DC95F8
          8775D2A8BF47C8E5CB5C906984C18A8918BA0E7CE9AB50A9A2EABDE42C4201C0
          9D3761EC38DABA75AB58D121AF2D753486FC81D51B6B0F772B028F2DE1BD2114
          58B8F87CF0AB57AF4E254B9762F5ED259604359040CA172FE9E9B3A7F4E8E123
          BAC782FEC2850B723B470D7AB05073A63AE3F7C564152A54486EE98D9A34B6EB
          86630BA150160651C4C54B94A0C0C04029BD1AF53A4AF5B8B111D0A4EAC1C307
          D2FCEBC2F9F3D2E9502960656D0C8A7044231CDCD86BD5AE25F3652FD4100A77
          4121141F7FFA49B48542C5781171FDFB6FC36909DFD850C6D75C901E9E814E8B
          35F886032B94BDB9ECEF12DC4928A29FFF5A2A392E5EB850BA0AE31C40EE582B
          8BEEC8784188710601943247FA69BEFCF9C83F2040D2A19DD106FB6D68452830
          36345E9B307EBC04B30326D7D310DC0A7986344BF496F064C03586DA25B76FDD
          8AD14DA6C68E3D03CB04CE6FB51AD555EF2167120AB8F5D6AD5D2B957991A568
          CE326AFCFED0DC88A7E8DCA5B31419B3E4867A6F08C56B432D731CC6241830BE
          46E523115088603998839E327B83C0524C9E78A63566A9306CDC6870F03A77EE
          2C8D57EC81AD8402E3C6FB612321900C4AFC75943A42F1CAD0CA169B0DAC3552
          CADE7ADB2C40F10E9833F8829B346D226347853847F0BE130AD43BF865E83051
          98CF78EE2C118AB42C60D1BA19993CB9F368DF59546BB89B5028C01E5CC1E70F
          BD56CE9E3B4BF7EEDC31F4688867D6C4ED28140B86C45D44BD92A0CD8A152B51
          A52A55282838485AD63B0B5A110A5CF6D0A119CFDAB96387CC9B3942817FC398
          71A61A346AE4F4F97526903A0A198DBA3C58334B840269F488ED43D75477120A
          003D3EA64F9B2E45F52EF3BA27B292D11419F98AD7F0A5B85B6125AD12126276
          0CEF0DA150E0A8D93BA62AA1E1E728A62C5B3AB74927485E9C2252EBBF1B55AE
          5C299AD8D8015B0985278C1B51C168E75BB152251104B84D392A6CDF7B42C16B
          8AF4E3E5CB964B897673730D618ED2E5F5EBD797D8A05C0E34667A57E0298402
          C01AEFDFB75FDE03A982882B7AC942134AD2B845B42D170E5B115D15354A029C
          0198A5B364CB4AB56BD76125DB90B264C9E29467694928E0EA98386182CC2160
          8E50603E711B46EC19D2E03D1973E7CC11197DF1E245DE8BAF4C8E4921147055
          A25162EDBA75DC4E2800041D23EB066EBD4843EC9BA560FBE82ABE7129A46A08
          7DC86B933F7F7E933FFFBD23144A2F787B612C18D41C5A25921B51BC287D5AB5
          5A55873A30AA2514EE18B7B2D12030CA307BEDCC240AF527D404279AC3FB4E28
          A4A8D5CF4C28962E13AB90450B45DA7454B75E5DC9E4C9A35B2862A005A10070
          B6519BE2FCF9F3125BB463DB763A7BE6B4E4F4E3C28075F7325A3F675A2E30C6
          0883A5D4976FEE385F6D58A9172854D0E19FAD25A1D8B86E3D4D9C38512C1480
          250B8542283CDD423167F66CA945812A94562D14458A50FBF61DA8569D5A1E41
          28802D9B364B96CAE64D9BE4CFD6DCF990534A8FA6B6EDDA53D66CFF6D75FEDE
          110AAD11639EE4F72C58A89004AE2038123D3C1C815A42A135A480150B1A1FDE
          DCC57833205F398405BA23AD6F8DA13628138237EA1D0ACABC7FEF3E0DFFED37
          B921588BA14893262DD5A859434CA6288BFBBEC3D30885319091838264E7CF9D
          A30B17CED3A58B97E4EF4010C35F844B6AA8E212B174EB530B8CF5B9C1FD8534
          E5761DDAD99582680CCD6328C68D97C68280C5188AF4E9E9D3CF3EA526CD3C3B
          8662EA94A9F4CFC89174EBE64DAB3114C50C3114D5DD1C43618CE7CF9ED3A245
          8B58CF8C128B05420E2DC5CA617DF01CA4B077EBD9836AD7A9F39F24009D50D8
          09A5EE39DE0F711BF06DA31956C3C68DE4CF8EC2130985924D1169B831215830
          3838989A356F2E15EDD4A6C65A82AD8442313B4BBC87B271352216E1867E047D
          FBF515EB8C1A42111A1A2A3D3C162D5828C1BFE6F6F54B4351ABF2862C0F5405
          7DDFE1C984C2F81D61EA461BEBA3C78ED2652616482F47733144FDA33CB3C423
          F13B625D1193E46D0880B3976428315A08BC6ED5AA157560C5E1484C8596591E
          BB76EFA2F1A3C7CA793617431193E5C1F253B23CDAB675E692391DA347FD4323
          468CA027ACE4BDCCAC6B4C9647B97242282A56AEE4D62C8FB78134E9D9B367D1
          DC59B3E9C6F51B22C32D7D9F92065BAC447169AD804BA4F1B87542A1026FC719
          E057087B04DCA03264854A959CD614C8930845D4AB28C91C51DC225803044E55
          E1CDD4A04103CA9B2F1FC54F10DFF107194155612B5E0398804170E8B5E3F124
          B64211167047D4A85953558960D4A1804F79DEEC39B2D696EA50E090638FF5E9
          D7EF9D2A2F6E2FDE0542A10016247C401E6EDEB841674E9F96426517CE9D17CB
          05AACC42C82A2EC928A380697B622F220D963834224307E396AD5BD9D4CCCC14
          B4AC438186605088CB962C91BFB354080AEFF02ED4A1805E42B3334B7528D03C
          2CAEA10F8FD4A1285142F5735C4928F07DD8AF7FFDFE87B83EB0572DE958C5CD
          8DF3883A432003C681E23AA1B001C6B525E4860E16CD9381942E0422962C5552
          0AD2D87BB04DC1530805C60D8129961856DCF9F2E595C5478F8EC2FEFE0E6773
          98839AD2DBE86C0AE183F5887E696DE646215919D2A71753B49AF5C17BCF9B3B
          97664C9B4EA74E9EB4582913403A2EAAC056AB5E4D9BC1B911EF12A1781B2886
          75F7DE3D7A101A2629D8B76FDFA14B172F884919BE76C462806428F527A4B810
          F68D8AB825CC0FC86C95902AF479FFFE54A06041BBAC1E5A56CA8435E79F1123
          A5481E60CE5F8F77C2185148A94FBFBE4E95A9CE44F8F3701AFAD34F3476F468
          9B2A65221E048ABE801D2E4B57120A007B09F11423478CA05D3B76924F421F8B
          FB29CA900D898AAFD8136822963A557485E6F78E50E045C10AF1307BD5AFF2A2
          72781128C4938B5B22DAE8A667E581A0A19C7C43C02494285922A6DCB5A4AE3A
          49E9DB4C285071CF206010AD8BDB8BB937903931981B15256D6959B071507B1E
          24020161080ECCCBBF879B239B8B8884025B0905847330939BA1BF0C93F77A57
          0092867C70087444BE5BECE5C1871431395F0DFA5ADC4BEF3BDE6542610A683C
          76E5F265F95CBF7E5D4CCB376E5CE7BFBF2EFE77F4B9F036C8185B89010829AC
          14ED3A7490F2FEA9EC28B9AF25A1405D9F3F7EFF9D95E2BF22832CF6F260609F
          F7ECDD4BE48CBB5DBDA670FDEA75FAEDD75F8420617F5AEBE581ACBF2E5DBB52
          EA34EAD7C9D58442DE33FC85EC03F4A9821B4471239BD20F8A9E538A2AF6E8DD
          5B2CB4C99225953D8534EB89E3DF7142A10C128C168182F80A79A0AD4FF57AF3
          B79236891A14FCC102A660C59A354B16B144040605CAADD859EE0D5350538702
          73026124ADD4F9F726FB5978458F4B6A4EF0468042C326B4149B10F13282F2E6
          CFC707A10B8554AB264A4DAB6C0BB5DD46BF1FF223952A554A93777306B0AF0F
          1D3C2426D3552B5752021EA3B942604AB7510858144B73247BE85DC0FB46288C
          817385EA9B3033EFDFB74F2AF09EBF7041E26850FB26CA604EB6A60CA07871E6
          4BF29E4750B03D85AFB424149049D26DF4D75F636AF59882D26D143143E8368A
          6AA19ED86D74EFEE3D522913F2C9DCFE0420677176FB7FF9A5C41C7879AB2747
          5A100A0084177B0156535CD420772D3511C3FEC13A06F245AE279302AC19F6F7
          EA55AB69C2D8B1521DF59D25143860181CE21850954C2114363FD6E847C20489
          1AFB891327A1D44C245231ABC44225F4492893801AFBAE56ACB696DE8655224D
          DAB4929654B850214A962285FCDD7F8667A82B819B0D84196EC5F7EFDDB3D8CA
          1651C0D9B26793465FA85AA765DB6CD5EDCB7FFC412A0ABE4B40853DF4039836
          75AAAC83B95B0E2C6ED88F356B7D205D554168DF67BCCF844201D614CAE1E183
          8774E6EC596983BD75F36629EFAFC429598252761F2E479069141B520BADDB97
          4F9F3A8D65F9300A0B0B331B9CAAC49AA0CB286244507BC5928C720750886ECE
          EC39AC78A749A348733D31942076C4760D1C3448B2FFEC8156840296EEDD7BF6
          48B0E9CE9D3B24B0D85AAB73EC213C1315A171D94106C886F51B680CEBAE779A
          50800962607DFAF6A3E6AD5A185928D4138AE8031D5726D35969906A612BA1C0
          B8E17E69DCA489281CA41846BD8A34313E2F69AFFDE245389D38769CFEFCF34F
          3AC037244B51BD0A490B0A0AA6DEFDFA483D7AAD101B0805881F5247478D8CDE
          DB71CDEC6DA5E00F944707BEB5B56ED3DADDAFEE52C40642F1C6385E454930E7
          EEDDBB680DDFEEF6B02056FAE258022E07B84CF4FF72809C7FB559565A138A75
          6BD6F29AFE45C78F9FE067BF3049A0957835585A1B366AC48AF86BA764CD3913
          77EFDCA1213F0E61D9BC5CE6D05C60AD12BC88A0755891106F670FB42214002A
          1E6F60723B92D7E9C891A3D271D75A696E8C33A36F46EADCB52B356CD8880E1D
          3AC8BAEB5FDAB573E7BB4B28946EA303BF1E446DDA7B76BA912D50DB6DB46D87
          F672006DB1223C79FC84468F1E2DA55711996EA9C436CCED10546DF8A6D0A57B
          77A796FEB584D840280094C045C742AC83B95C7645C862FD9BB5682129755A5A
          8BB4466C23140A10E8B66EDD7A9A3C7182B8C3948C07738A01673F45CA14D274
          0A8A5EEDD9D49A509C3C7182264E9828C5DC1E3C08337B59C3FA832C55AC5891
          BEFEE61BE9C4EA296E0FBCDB91C38769D0C0AFC5CA6BC9FD08D9893A0D95AB54
          91188AC27E85ED7AA6968402804C9DC4EB3463FA74D917B854E2FC9953E17836
          B29C509ABB45CB9614276E1C5A307F016DDEB8F1DD27145F0E1C48ED58B9BEEB
          50DB6D1485A540286C2DA875826F0928CA82E65450D6E60EACD2F40B259FD1FD
          AF65AB96562BAA3903B18550ECD8BE43BA306EDDB245625BE29B3131CAA1E57F
          473E3BD24771109D5191D413115B0905803A166B56AF912250470E1D92D6F5E6
          F63EAC1870BF3668D890DAB66F2FE590D5406B4211161A46F3E7CF17027DE3FA
          7591D7A6A0C835049DB6E4E721E8142DDE3D01F7EEDD6365395F14EEA58B172D
          66A18014A1E372C7CE9D4536A74D67DF18B42614007A7CFC3B7214CD9B3D9B5E
          5AE9B00DC09A8DF52C50A81005F8FB8B5B7DFBB66D66B3D7DE194281D43A5414
          7CD7A19A50B46B2BB5EF53DB18ED0D53152C14A379935EBF76CD6CE9D8987459
          5E077472FDF8B34FA940FE02760517A9416C211477EEDC9556D9483F7B101666
          B6939FE2AFC4FAA2425DCF3E7DC8D7571B6B91D688CD84024081AC1FBEFD8E16
          2E581073EECDF54D8002A95E33BA136D90CAD6F65A130AD4B3D9B66D2B0DFCF2
          2B71F198231400E4130AC505B3A2814B47EDD85C85BDBB77D3AFBFFC42070F1C
          94F933178C89F30A4211101840DF7DFF03152D5ECCAEAED3803B0805804BCEB8
          316398186C97BD662D9605BA1AEF8626918833C13E36B7777542A1315C4D2800
          E4C543A0CC9A31831E3D7E6C966DE339B81D67CE944982331118982A752A978E
          3FB6100AB4CA5EB36A157DF7EDB712658D436B4910E0560A9F2C1AF4848484B8
          354F1F421F421342CC5C40A97D7312BB090500993779D22411CC4A35D8B7A110
          8A2A5543A843C74E2C948BAA7A86D68402403F94A13F0E89B6C8F15EB6A464F1
          5C5826BAF5E821CF4E93368D56D36F1208629FC9B212FD3B900561296645C9A0
          83BB63F0B7DF50A6CCF6759D06DC452870B657AF5C25157DCF9D3D6BD1920D18
          176EB3D6585227141A432DA140E3A8062A090580822628D0729C0538EA6D983B
          E062A58888905E129F0FE82F019AAE8CBE8E2D840238CDB7B5E1BFFEC66BB149
          0EB1B979C5FA4308A3F472858A15C4948A8C267700CAECE0C18374F2C44971B3
          A1B576BA74E99C12C4EC6E4201E50AC18D606777046543E68D1F3B4E0885D227
          C212A1A85ABD9AC451A01E8B1AB8835040112F5DBC44AAC49E387E5CDEDF5250
          38D6DECFDF9F3A77E92241E7EE6A12883D89BD3889E70BFB1E6B648E44A31610
          3AD2422E63BE9A346BEA5060A9BB080570FDDA75D91FF3E7CE957A2AB69C07E3
          8ED5E6A0130A8DA1858502B873FB36B3EE99E2FE40353F6C18731B01CA0C07A3
          66ED5AD4AE7D7BF2E783EE2AC4264201218136E6707B5813B24AE95B7C4D8B56
          AD64AF6776E0F6632F4E9F3A45FF8C1C45DBB76F170254A25449AA56AD9A3441
          42209A2382DF9D8402952EC78E1E43274F9E90F92D53B6ACE6A402EB8BB99DC2
          84023E7BC0D47C4A0C0593CB3A75EB485076E1C2EA6A51B8835060FF9E3D7396
          860E19422B962FB769AF63ECF5EA37906AB8F9F2E7D36C1D8C71EAE429C950C1
          7E042CDDC0A5D60FAF4DDDBA75A513312C8A8E287777120AACC1B9B3E7E88FE1
          C369D5AA555227C59AF5C116E88442636865A1C0FC9E39755AAC14A2BC912664
          EEA0180234617AECDEB3979098042E0AD08C4D8402379ACB972ED34F3FFC406B
          56AFB6D8400A7B00AE06DCDEB264C922591FC8D7B737E0CB1E606FCE9D338766
          4D9B4E17F9BD111C8A0A803973E6A242850A33B92841254A96A20C19D2DB371F
          6E2214107268D6866A8E172E5C902AB898DFCA2121944CC36262788F1FBFFB5E
          EA9328D93DE6641EC81B02A55BB56DABBA0CBE3B080580AA8CC8329B36658A14
          F402CCED77EC05BC274ADB23B011C5A13265CEA4C532C4E0CAE52B346EEC585A
          B26891C8624BA9F68A624F9132A5588D40821C7507BA935000D883A893825450
          748B552A833AD2334927141A432B4201403941A82072196D9931C7A604B8521D
          0D6B52B15265EAD1BB27952953C625E38F4D84020049983B67AED4C03F7EFCB8
          8CD952AA96B2F63973E5A6162D5BF02DB52E65CD96D5E5EF79EBC64D5AB06081
          100AC4E04090E13D9592F7899324A542850B89A0080C0E12E5E3EBEBAB2AD6C3
          1D84223232820E1E3C447FFEFE076DDBB245CE049E59A46811AA5DB71E55AC58
          415C20AE0656FB0CDF8687FCF823ADE61B21E6CDDCDE477C054A6EF7FDF0436A
          C1A4426D055577110AE0E891A3349A89DBD2C58B652F5BCB1C437D04144D6ADA
          BC3935E6F7C8A6C15E07D083049D38E7CC9E2DEE271F2BD62A582630960F6AD5
          A24E5D3B4B0D1F47E16E4221E3E23D80333F66F49898BD626F9029A0130A8DA1
          95CB43013A23C2D43B73FAF4E816B528BB6AE2EBB071F1413642FDFAF5253830
          5DDA74F6374E3183D84628809B2CB090420AE181753557814F81D2AC0E0ABB61
          E3C6D2F534478E1C926AE86CE059F0A7A25B24D2E6CE9C39F39F202DA55E8652
          5A396BB66C54BD664D31C9E75361F67507A13877EE2C4D9A3889562C5D46B76F
          DF965BA852B53173962CE2CEA95DA7B674564CE6C21A2078F6EC99B3682E2B30
          28334B41BACF9E3EA38C997C69D037DF50BDFAF5543FCB9D840298CD8AFACFDF
          7F972C33732DCD15604F613D60A968D2A409EFF746D2E7C35529EC884FB974F1
          921089454CA043434363AA0D5B7A479C47ECFB4F3EFB8CEA35A84771BC1DAF9F
          E1098402C07E846B1C5542E12AB716406E093AA1D0185A5A28006CC8552B564A
          6F09280BE586660A92F5F1EC99C45074EBD99342AA8638BD9ADDFBDECBC324F8
          846CD9B299C631B1DBB56B97ACADB5C057E97DC0EB912A4D1A2654A5A82E93BC
          B265CB31E1736EF6C7E1C34768C1BC79B469C306D99B4A9AB1C972F0FC4E0A29
          AD5CB932B5E3F358BE7C799B8B13694D2820A417CE5F20BD19A0DC94623CCA58
          B0F752A54C29FD7B50E2BA6AF5EA943D4776A7CE2F80F58655025904E8406BC9
          F5154DEC5F53818205248BA0A41D7BDFDD84020A0A8A7221135494A14F64A537
          92422A20E3D0370217A812254BB282752E81866CDBB97D8758E2B66FDD2AE9DC
          5E56321C947942F3C83AF5EA890E02B977063C855060FE0F1F3A24E712352694
          2C1D7B9EA3130A8DA1B58502404959A4458D1F375E0EB8A53C71A58266D972E5
          E8E34F3E21BF00E70668AAED363AECD75F28D04372D51DC12326486BD6ACA151
          2346D2592676F1E2C663A56939C0116704873B798AE442F28A172F2179EFE8BE
          EAE86D1A2E30D4E4DFB47113EDDFBB5772CB954E84E600E186774ACA24B355AB
          56D4BC554B29F0636BA0A6D68462E5CA95A2C40FED3FC09CEEB59038E3487521
          48BCDFE3F27BE4CC999302789F050404F09EF7936681E8F1E328AE5CB94C1BD6
          6DA0654B97C4D438B04426F1EF50F255AB55A39EBD7BCB7BA985BB0905E6150A
          EAAF3FFE143793D49EB0627150F6BA6416F1B9479653C95225A5BF4D82048E11
          0B1009542845E97354C13CB07F7F8C02B7B47795AED4686F80ECB77E1F7D247B
          237E3CE7584F3C85500098FB8D1B36B27CFA9BF6EDD94B092DB8E42C4127141A
          C31D84024059D99F86FC44BB77ECA4A8D751564BFFA6E19B71976E5DA965EBD6
          942A95F36A53D84A28906609737ACF5EBD58D04737CDB23F5448250CED6CE162
          808043809C330E3194F634A46ACD9E2366D7F809E2DB74BB8F8C88A4C8579194
          82494470D12292A180EA89E9F8D684B541B96E6B3E60AC296E6477EFDD93BA18
          FB98446CDAB891CE9F3D1793566C4D8028C182D56BD490D456B52587B5221420
          C5C78F1DA77FF99CC132E06DA52917DE4BDA6BF31223B3A648D1A2FC2926CA3C
          4D9AD412888739B694B9A02082D70AE411591CD7AE5D9556CF68678F824F18AB
          25F3BF144D7AFC84FC5969F5EEDB972A55A9629785D0DD8442F9D9A875803452
          2870A5B2A2D5F9E377870A85FC2951A2B8ECF55CB9F34870321A3A82CC5A0B86
          C45AA2AD7A68E87D293077E6CC69DAB1753BEDDDB7576A4E5823CECA5A8008E1
          57C40CB56BDF415C7CCE74C57812A10050936832AFD7E44993C5A287F5521BA4
          A9130A8DA1B5CB43015C084B162FA1C913274A0AA38F85D2BF8A5B04B5F6D118
          A66EBD7A4EDBC4B6100A3C0BEF00215EA040014A6D28CFEB48F4B11AE01063B4
          993265A2F2952A4A80AAB37A0EA0EB246A11CC9F372FDAE40A65077FAC85E935
          2E2C83FD022292366D3ACACF84AB60E142A20832FAFA0AF99192CE5EDE86EF8B
          8EA487B5E7EA95ABD241110D7ECE9E3E237F07C5AB641B58BBA941C9E3265FA2
          5429EAF7613F2A56ACB8EAAAAA5A118AFBF7EED3B871E368DE9C39520A3A8195
          4648CABB29EE1EBC13F626941A622BF23179CB913387C4B4E0EF105029EFAD9C
          099E9F08140363328078990BE7CFF33C1FA2A3478FD0DDDB77E4F6A71444B296
          4A09325BAB4E2D1A3070A0DD69C39E4028949F8F7780D2048955027D2DC91265
          AF2B713C986BECED82850A51E1C285297BF66C943E63462116F1E346CB4E589F
          B0062825FDF8F16309B2BC78E1229D38768C8E9F3821FD7410E8FACA103B632D
          3D522113787EE6AC5924ABA3798B164E4F33F6344201202B0D7552501411973A
          53FAC9127442A131DC65A1C0CF8432439BE1850B16CAADCD5CDADAFFF3C4BDA8
          7193A6D4B3772FCAEE24BFA1AD160AC05BB9396BDC400863E79991F96FD1BAA5
          A4B539B362245217A7F02D60C17C908A07D28DD496312AC19AF8605E707B853B
          045900891226122B85D22E1DEBFAEA552493869762F27DCAC2E1210BADB0D050
          111400BECE9676DACA0DBE240B89AE5DBB51C5CA15EDBAA9694528D03A7CFAF4
          E912888C4A8010D44AEC842DEF88B12A25A2516C0CEEA5A44993F0CF492444DC
          C727018F1F8D95E2C49C95172C48C39F87D3739E6B28B550268BA87DA1144AB2
          1639AF04FEF9FB07889CABDFB081DD7BCE5308050019376FF61C9A3A750A9FFD
          6B3167DA9675503A5E621EC44A94220525618201733CF6BA4F4C73AB2883CBE4
          8590378CEB09AF014833143588B372DBB6462C1557981284D9B67D3B6AD4B8B1
          104967C3130905F6F3AE9DBBA476CE8E6DDB240B474D30B84E283486BB088582
          A54B9648D6C7A18307E5B9E68416D607FE65A4D4E150B56EDBD6290C5D0DA100
          70B09543A5158450F0DCE4CF5F40F65CB316CD9D4A280098C0E7CC9A45CB58B1
          5EB97C9549857774068E8A8C0945F049501B6EB704D33EDFEC0CB740FC5DA4A1
          C68822C8A124E318B9372C1D5FFC1B8431BE166E80F69D3A508DEA3559C0D857
          49552B42014270FEDC795AB962052D5EB488CEA2BC30CF87DA0AB04ACC8832C7
          32CF905586B9C4AF983D659E8D6FD6CAD86CF1432B3F1B16263440849B314386
          0C76CD31E0498402808500CDC316CC9B2FD563B116F16DD8EB627D30C4314428
          EBC06B8B3510379651C74BF91A838BC29E350014CB04D612B217953041261090
          E90A7822A1006069DBB07E3D8DFC7B049D387E4CE492AD73A8130A8DE12E9787
          02F876674C9D16BD891F3F326BD2525205A36FA6A5A8FF8001E41F18280AC911
          A82514EE80989E198853402756081667130A00C27E36938A55AB56D3A5F31728
          FC45B8553FFBDB78FBF8993A8EC6EB6BAB30C21C60ED21E4FC03FCA5EB65F51A
          D5F9766E3FA9D43A2813E9B0780E48052A802AD1EBB6F8F2D5CEB123F32CCDE1
          D2A4A6101E27C87B60A06341C89E462880FBF7EF0BA1C05A20A601A9B171798D
          E3DAD859D7A67D2EFF7973DE6D5D07212BFC81E2CE95270FD56FD0801A376D62
          7397677BE0A9840240AC09D2ADE13684CEB25556EB844263B8DB4201ECDCB183
          46B250DFBB77AF3CC792F9FAD9B3E79421630626350D44E8D813756E0C9D50BC
          0908DAD54C285003027D57101865EC8EB24778D85273DFD2F7BE32C490A0BA6A
          311608B83523EBC7510B953BEA50C0C5B36DEB369AC5C4EDC0BE7D6271318E67
          7044383B3ACFCAED1B6E15041F22081A194D8E1416023C91500070B5E1DCA390
          D2C1FD07E4CF881F526271DCB1D795EF97EC255E8740BE34A1C856E5902A16B3
          E19C014F261400DAB8E3ACA23B2EE6C71622AE130A8DE16E0B05001F2F2AD9FD
          FDE75F124096D44224B952961BC566B0995164C99100459D50FC1788A33874F8
          106D5ABF81D6F1BC5CBA702126F3C259C1A0B6407171E040FB66CA248A1C01B9
          48DDF37142512D7795DE861F18554AD7AE5ECDFB6EBDA4ED2A45BAB49C5F6320
          9B01A6F5F4E9D251B51A35A85193C614181CECB00510F054420180441C397284
          36AE5F2FE5E8CF9F3D2F8442EBBD0E28EE2C64BDE5CA958BAA55AF4195AB5496
          D4E1C42E261380A7130A60CBE6CD3466F468DAB6656BCC99B1049D50680C4F20
          1400CA2B0FFBF9675AB7668D0433998BBE563A6122C2FF830F3EA06E3DBA933F
          1F387BA1130AF300B9DBBC6933EDDCB1539A5821325E31D32B73654BEC831A28
          4185100424FD5CD252613F3F2A55A6B4D442C01C380BEEEE368AAAB19B376DA2
          3DBBF7D0F163C7E40CC82D99650FE657AD2BC45628B100CA3C637C08F42C50B0
          20952B578EAAD7AC219D379D054F26140A2E5FBE247B1D3D249075862C24EC75
          A59F84331A5519033F09274671E5E1E363A8FA8A6CB632BC0EE5CB5770496133
          737817080502BA972D5D46FF8C1C4917F9A20358B2A0B99550FCFCD350A9E0A8
          100A53CDAB600286296AE0A04132A1EF3A20D4B038CB79915097400ECF5BE38E
          32100AD46180B9B95193264E271438BC08BC1937660CEDD8BE232678E93F2B60
          08EEC3B6461A67EB36ADA5E00E320CEC21031070FD3FFF82D632911121EE8184
          22D2402890B2DABE63479704659A0304083A20A276015C53507A1036D80F38AC
          4A8AE7DB2E115B848C62E2352EA5ED650856841040AE7FD162C5A9E607352508
          534D9F0E5BC776946FA7E8AB81E060511E26845374CA1E138A7C79E9F301FDA9
          7AF5EA4E7D07CC298AF8E0F60521896C00084ECCAFA40C9B9863B53117312E0D
          43AA2280626609132514BF3C485BCD5AB5A85CF9724EF7D3631CE3C68CA5A953
          A2D33581B8260805646BAAD4A9A859F3E6429CF3E4C9E3D4F7B0659E4E9E3C29
          968A5D4CA2D115F9F1A3C7BCD79F45D705218A21D16AD7E18DBD6E4809862CC3
          C50805CB92254B2A45D94A952D23FB0B01D8CE6E33600D77EFDEA1C9132749F1
          35A4F52732412814F7232C269DBB7691D2DF5A120AE0F2E52B529A1BADCEF1FB
          F8F1A365A1A9B740B613F475E93265A877DF3ED2A5580D1C2214C386FE2CCAD5
          160BC5575F7F4D1D3A75D474225D01582830E615CB96DB64A140FB62A42D3A9B
          5000D8C423FEFC4B5218C3C39FCB81B3D81DF0C54B2A59A614F5E8D1437CEAD6
          4AEA9A022C1403BEE82F0AD3D32D1405F876DEB643076ADABC99668402C0FAA3
          C700EAEA1F3B7A4C2A5A1E3E7890AE5DBB26FB02BB052E11B97239205B405C13
          3369C8952737952C594AAC12A86D913A4D1A97F4525008055C6DCB962EB56AA1
          C89B370F7DDAFF0BE9B7E16C8044DCBD73573240F6EEDE45070E1C9062637007
          1A8B3467C45860DC7019A1AE44507030952D5F9E0202FC297D860C4E276D0008
          C58471E38550D862A168DAAC996471694D289439421C112E57A8AEB973DB0E3A
          72F488A4B84B86910AC26C0958031067D4B4F0F7F3A7D24C2460694D9F21BD4B
          64AB2D8085028402DD3E6DB15074EAD2993EFEF453CD090548CD9953A7E8F7E1
          BF8B653992C99E3972A758284028506E405342B168E1425ABD72A521D5270E99
          9A276C2A304A74A243A0CCBB0E6459ACE2311FD8B75F147AB4ABE1CDAFC18CBE
          7CF9420AE954AC5C59EAF9ABED38682B9073BC6AE50ABA79E3A6A1B08F69058F
          7782DF3779CA1462CE02AB475EB83DE39F3665AA54EE441EBF27120AE51067CA
          94992AF1FC43F8381A28672F7073C62D1AAD966FDCB82E8567F0FB9BB76E4A8B
          68EC212806A930882255F826A3C3AE14E9C2FB239F1C96A574E9D2498C046A8B
          E0836EA6B972E5A61C39B2BB7C5E71635ECE647AFFDE3D6FA4FD19E3D5AB2821
          4CD8FFA8C7804039572132F215DF8C2F8AD5020591AE5FBF2EE677FC8A92F561
          6161128311CE720882F4EDB6E322FCA25E4B7125250D5B2C3E7C5E51BB00E99F
          30AB636ED18C0C7D20502C4B6D0AAB1AE076BF61DD7ADAB46913DDBF67BE8D38
          642B6EBE0808AD58A91265CC98D165EF640BE07E42E5D62B57AFC8FC634DB0D7
          B12E901B4A4D0971CF11BDB90E066B44CC1A60AF630DD2A69535803502FB3C53
          E62C9495D7016B903889FA0B913381F1A0870EAAB9E29C9BDA1362E1E25F7D12
          F850D56A55A5A78F3B007DBD71FD06DE531B653DCCF5A3C11949C0FA3A7F8102
          62E9CCAD92A4DA4D28F06DB8ADA2B21CB4959719C58281C05C97853743FAF4F6
          E7667B0A702090971D161A462F235E9AB708F0B8C158515E19374657DD90E1FA
          B8C537E17B2C3CA38B599953F05EB24E28010D069A2B776EBB6E57D1DDFE2ECA
          0DD1D1287B5741D9D2181FE63F2D0B254F79CF1BD76F481F8ECB572ED3ED5BB7
          C59281BC7198895FBC7C2165BAA30C1616A5F111AC0DB8214380A64C998A1575
          4611B079F3E717A5ADE5BC423963FF87F2AD54D6DFC47E93F9E77FC3FEC7ADDE
          95A97B6FE3310B79141EBBC4C44D1419481BFF1D04FE0B3E2B109811AF2263AA
          5A62A728752994794603B71429524AFD02BC3F9A8FC137AFD51E821242775358
          B870DE0053CF16D9CAEF9D86092682439D5D09D211600F5C66F289C264288875
          EBD62D2677A1926EAAB8FF94D2D8805297024A1985C712254E22FB0664227396
          4C94274F5E21769E728E01103FAC1174A05299D3D43C00C88641B65D263BABA7
          3A039873584941B463ACA46FBF2F32A8781CB8B8C01AA4F6226C37A150262B26
          ED872CF76AF054E563EFB8955F4D8D5BF93B35FE7167BC93A5A544E548FC5FB9
          BD3B123465ED599E022DE75F0D94A256C6859760A180A0855FFCA5213512CA02
          1505E1D680B243811A259A5EF9B803B6AEBFBBE65F892F897AC5F31BF52AA680
          18C8C48BF017F42CFC794CFAA997A14813C867422613E2C6312AA8E4AE793696
          31B6CCB3A7ED71054AD12FE5833578F93282F7F933A94A8ADE2940BCB871A482
          26DCB0F151CBC5B0D7DDB906D610635521EB7D8ADEB63CBA13B6141AB4774F39
          442874E8D0A143870E1D3A009D50E8D0A143870E1D3A1C864E2874E8D0A14387
          0E1D0E4327143A74E8D0A143870E87A1130A1D3A74E8D0A14387C3D009850E1D
          3A74E8D0A1C361E88442870E1D3A74E8D0E1307442A143870E1D3A74E870183A
          A1D0A143870E1D3A74380C9D50E8D0A143870E1D3A1C864E2874E8D0A143870E
          1D0E4327143A74E8D0A143870E87A1130A1D1E0269A7E6EE97D0A143870E1D76
          C281F6E55174E7D133BAFF385C5ACF92461D3581F4291253129F78749F9FFF38
          3C82A2A25E6BF2FCF7019843B46B4E9A303E25E74F784424DD7BFC9C5EF11C6A
          DA09EF75F4F37CE2C7A554497C28A90FDABBBF7B6BF8EA555474EBF1F0707A19
          11211D15D10218FB111D12D1BD122D9913274EEC911D1375E8D0F17E00B2E7D9
          B36714CEB228E2658474DA15396BE8D88AAEBA3E3E3ED259D755B2DE6E4211C9
          2F3F7FF7195A73E412C58BE32D4ACAD588E067A20D778B3205A870D6B4B4E2E0
          793A74E90E3D635211278EEB9FFF3E007398D4273E05E5484FC57365A4ABF71F
          D3B283E7E8F1F39794206E5CCDDE038A386E5C6FCA9E360555F5CF4E01D9D2BA
          7B6A6C86D27EFC41D803BA72E50A5DBB7A856EDDBA4561FCE7674F9F52446404
          936C6F69C79C22450A4A9F213D65CB968DB2E7C8412953A61492E1AE36C6103A
          B76EDEA4478F1EC938BC59D024499C8452A7492D82464BA05D7BE8FD507AF0F0
          81FCD9DE3981B044EBF124499248FB6BA5C5BBABE618F386F9BB7BE70E3D67E1
          9D949F9B266D5A218DDE0ECA41CCC94D5E1FFC0AD19C346952F2F5F5953DE34A
          603C782EDABA631CA952A5A2E4C9933B349E972F5F526868289F8B30D9778ECE
          8D39609EF0BEE9D3A757FD0CBCDBFD7BF7E432F0FAB576972A3C07EF9C2E5D3A
          879F095984715CBA78892E5DBA28EB08D914CE7B087B157B2731EF51C89E0C19
          33B02CCA4E59B264A164C993C95971E6981D221463D71FA179BB4F537C560C71
          3520142F235FC9E07B550FA662AC0C67EE38493B4F5F6765F882E2EA84C22660
          0E5324F2A132F93353C58259E9C2ED309ABEED04853D0BA784F1B42314914C28
          E2C58D43F932A6A68625F252A9BCBEEE9E1A9B70830FEBE18387E8E891C374F9
          F2155688F7E9D1C387F4F8E9137AFEEC39DF0C5E8AF0F46242113F7E3C4A9830
          2125499A8492254B4EA9D3A6A11CD9B3537091A2141C1C4C2953A5D4FEFD6FDC
          A07163C6D2B1A347281EDF58E2C4894B993265A27A0DEA53C99225357B0F889D
          8B172ED0CAE52B69E7CE1DD19633DE0F64A3343216825E066B106E5F98D32C59
          B392BF9F3FF9F9F9519264499DFEEE50F67B76EFA605F3E7F3182E52507010D5
          AD5B8FFC02FCE516E808CE9F3F4F13274CA48BFC2B1472F69C39A971E3C6BC67
          825D4A2A76EFD94D53264EA6EBD7AE51C1420529A46A352A55BA94EC5F7B0192
          BD66F56ADAB861A358F1E2C7736C6EDEC66BFC8FF7CBEBA8D7FCBE55A8559B36
          AAE77FFDBA75B472C54ABA7DFB96FC1C5584C4580FDBB86FF1CEF83FAC9695AA
          54A6264D9BDABD675EB12C3F74E810EDDAB993CE9C3E4D776EDF61721E468F1F
          3F8E9645069224D6097E1E2E0CB83C8048A465029C33572E2A52B40805040452
          52279D13070845144DD9728C96EC3BC78A415B42D1B9B23F05E7C840F3F79CA6
          3DE76ED213BE5DEB84C236600E93274A4025F2F852D97C99E9D2DD873477D729
          7AF8EC05F9B88150E44E9F92EA14CDCD043183BBA7C622AE5CBE4C470E1FA6C3
          878FD0A18307E9D8B163A29C4120E278F30D395142B92143A9E100E366101EFE
          829E3E7942CF5898E216012102E51D101848C58A15A7E0A2C1E41F1020560C2D
          10CEB7CF6D5BB6D2378306D1FEBD7BE5D602A44A9D9A3EFAF863EAD2ADABDC58
          B400C4CEA1030769E48811B470C1028AE2FD10F53A8A5EBE7829EE546B00618B
          89BB310876BC3BE6324B96ACA214838B14A162C58BC91C63EE9D0508ECA58B17
          D1D02143E9E8C9131452B112CFDF275429A4B2430A183870E0007DFAD1C77490
          7FC59E499F2103D5AB578FBA76EF46F9F2E777D97A2C5EBC98FA7FF6399D3A7B
          86CA962A4D9DBA74A1868D1A32114E66F7CF04391A37660C4D993C859E3C7A24
          E7027B308A09B733803DF4EAB5D00AEADEAD3BFDFAFB70D5F33FFADF7FE9CFE1
          BFCBBBC24510D7DBB25B12DAD29B750D2C62710D96465C209E3F8B3EE3D66EFB
          51785FFEC00A84F3F6DD0F3FD8B5672E5EBC483BB7EFA0ED5BB7D29E3D7B849C
          C3D58139C6B9862CC28501EF13C9C40224F809CB2258A0E09285F5346BB66C4C
          2602A868B162422CFCFCFDE5BD1C814E2862197442A10E4F9F3EA5D3A74ED3AA
          952B692DDFB62E5DBA2487D2C727DAF20073377E4D993215A54E938692F2EFE3
          F24DEC150B9727AC78EEDFBFC79F507AF4E831FFF99128237C7FB2A4C9E4465B
          AF7E7DBE5D8550868C195D6E6EC5BB4F65E10E057EE3FA75213F10821001CD9A
          37A73E7DFBC88D580BB32F9E09823666F4685ABC7091C461A548958A05616221
          6856E1E5253C02C2EBB5C10505A1293EE4E7E1424E60E22D5EB204B568D58ACA
          9429E334970E04F38A65CB68F8AFBFD161BE2156AD568D7AF5E943152A559439
          7504470E1FA22FBF18C0C4F5B0DC96A1ACD2F0BEEAD0B913B569DB56CCE4AEC0
          F265CB69F0C08174EAD4292ACD73D5AE4307AA5BAFAEB85CEC0594DEE4891369
          C6B4E97216405C93F0CF8BE724D28A3D04E28E5F1B346A44FD3EFA5035715C38
          7F01CD9A3993AEF17978CD736D2DCE096B02F7C8632648CF0D2E053C33798AE4
          B2F620C69680AF07F0B5F51A34A06E3DBAAB7A67EC8733A7CFD0DC397368D992
          25728EE3F07C8208804CE303F71B6411888AB7B797108D870F1F8A6BE7C18387
          2C831EF17A3C61D9F68C22225ECA3929C2E41B7358B152255E27FBF7984E2862
          197442613BE0975CBF769DDCDE0E1F3C288712C20407356FDEBC54B254290A0C
          0AA4ECCCF493254F2E3782B8F0DDF35990DB13CF35CCD68811387FF61CEDE59B
          04CC9310B4100CB825E0065AA37A756AD6A205DF40F3B9743C9B376DA29F7F1A
          2AE6510846DCE8E1678D60658C9B4ADB76EDA86E83FA0E2B455B80F9397AE408
          8DE51BECBC3973E599B5EAD4A12A2155C4772F5F136549387B491C36A417E638
          2C2C94CEF21C1F61057FE2C409169C0F648CF85985FC0A53878E1DE9835AB59C
          F2EE4F9E3CA595CB97D3EFBFFD26A428A46A55EAD9BB3795AF58C10984E2300D
          1CF0A5100A28B768F79917E5E6FDD691C7D0B47933975891562C5F41DF7CFD35
          9DE6BD51BA74696ADBBE3DD5A95B470880BDC03E9F3269124D9B325588749590
          10AAF9C1079431630689DD7186A5420825FF277396CC942F5F3ED53114D7AE5D
          A3CB972F8B85017BD2DB0A994E9830115DBF7983162D5848FBF6EE15029B3B77
          6E6ADDAE2D152A585062A82CA954E55FF09E993267A63C79F2D8FCCE483E3875
          F2244D9F3A8D962E59CC1795FB425060F52CC96B56AE7C79CA5F203F254F968C
          E2F1A50696142FFA7FCC17880548C5C91327C5C5B56FEF3EB1B2E2E95867BC0F
          2E388D9B36919F690F744211CBA0130ADB70F5EA555AB562252D5BBA545C1C61
          A1A1C2FA8398C9E3B6EBEFEF4F39F8369F256B169B6E18B0745CBE7489CE9D3B
          4FBB77EDA22D9B37B3023C4B2F58A12358B346CD9AD4BC654BF2F3F77349F01A
          9E3F73C60CFA75D82F72BB0A0C0AA214295308D1B9C78209E70AA6F52F59A9A4
          D220B6C39850CC99355B82297BB1526EDFA923A5E19BAC1A40E9627C77EEDCA1
          6BBC6EF02BAF5EB9927FFE51F18B83E8D5A95787BA76EB46050A1512D2E7085C
          49280E1F3A4C5F7FF925FFDC2372BB7C4DFFBF8997AF5081BAF7EC49254A9670
          7A3C852B09C594499325E8138415F3942B772EA7BEBBD6406CC8AFC3868955E7
          2113D7A2458BD24FC37EA642850BBBF4B9B76FDD1117D2DC39B3E90ACB92A44C
          968B172F4E55AB57A3E2254A32E9CC2D3112D680B82FACCDE9D36768EBD6ADB4
          73FB76BAC9C4027B2C67AE9C54BF4143EAC0E7304306F532592714B10C3AA1B0
          0E04372D58B08066B1023E7BE68CB82F3267CDCA82B6148554AB2682DD91B887
          0B172E325959210161C758A9DEE55B436A56A2B8BDB5EFD88182838B383D8316
          CA75DCD8B1B470DE3CB148E0C60EBF2902E6B66DDB469758C0C0DC39F8DB6FC4
          97EAEA588AFF108A4489A877DFBE2CC83A394C681E3C7C488B172EA499D3A68B
          091F168CCC7CFB8215A85BF7EEE2A272045A110A9F843EBC0EF1E845F873893D
          48CE7BAE1AEFBFEEBD7A8A85CC99D08250B4E39FD9AB6F1FCAC104FA5D0688EB
          2F3FFF4CCB972E134B1808C5CFBFFE42050A1674D9336109C1591DFECB2F72C1
          819B02CFC33AD5FCA0A6DDEBB47FFF7E719DE067C3728900D1DA75EBD2E75F7C
          4159B36555FDF3744211CBA0130ACB808058306F3ECD9E358B8E1F3B26FB0D4C
          BD7EC386D4AC7933B1263843D93E7AF88815F956F12F6FE35B02B2A6A0F4FAF4
          E9432D5BB7262F6FE7328AA953A6D2782614E7CE9E15A5F7E5C0AFA86EFDFAB4
          71FD06FA77D43FB467CF6E2AECE7476DDAB5A5C64D9A483A9B2B618A50200E01
          8422B5033E5C0548E19D3B7B368F6D14DDBE7D5B6E5F8875F8EEFBEF295B8EEC
          0EC589B89A500C644281D80CC41C60EFC10C7FFDFA7549F78555AC1D93CE868D
          1A499AA4B3A09585028422278FE15D06F61308C58A65CB6308C5D05F8651C142
          855CF64C10E3F163C68AE5EDFA8D1B1268DCBA4D1B3EC3F52463C35EE01C220E
          63F1A245349FE51ECE7DE72E5DA84CB9B276ED659D50C432E884C23C1064B563
          EB361A397214EDDDBD4B6A7640C9B76205DFA84963CA9A553D63B704DC3AD6AF
          5D4B73E6CCA5DBB76E51854A95A8093F276FDE7C4EB55040E80DFD7108938A29
          923E963F7F7EFAE4D34F29A45A55BA70FE027DD57F00AD59BD4A5C3A254A96A4
          4FF9761210E0EFD2B9364728DA77EC4869D2A8737998036E72C359E9EFD9B55B
          9440B1E2C5E9B3CF3FA77215CA3BA4F85D1D4381F538C8EF0E4251BA6C19316B
          C39AB57AE52A09BE43B647CF5EBDA87E83064EDB279AB93CFAF4A65CB9DE0F97
          8731A170B5CB631DAFFF90EF7FA0F3E7CE8985B1769DDA34E0ABAF9C66EDC198
          E08AC5FE2AC5EB6F6FB6874E2862197442611E48051DF5F7085ACB4AFE0E1FB0
          5C79F25083860DA95D87F64E27130A50C3E220DF461F848589AB033119CE04D2
          5AF7EDDB477FFC369C56AC5821351A90FB0EF333FCA5C8571FC6B7AD7973E648
          901782B1104751BB4E1D8AE7C2FDA005A1B873F78EB83DF0F34F1C3F2EC19918
          376EF7204FF642134271E0A0D40BA8C7FBAF4BD72EB47DDB361A3562A4B8A610
          D008D747B71E3DA86429E7D40ED10985ED7007A180C5F4DB4183A5501802B95B
          B66A451F7FFA8953636910708E0857476AA9E8842296412714A6F19495C48C19
          D3E9AFDFFF10C59A20810FD5A859833EFCF8E398EC0BE4BB7BBD63E5C111D53D
          71FC049A3F6F9E288BFC050AC8CD06815C3E091248F4376EBFE3C68CA34D1B37
          48DD01A40CE293CD0E1FAAADD08250C0E2B461ED3AFAFBAFBF68E7CE9D629969
          D4A4110BE3D694398BFDC44D2B4281580F10DACFFA7F21FB137305370E94330A
          11D5A95B57E60C55581D4DF5D50985EDD09A50E0AC4C9A38917EFCEE7B4959C6
          73E0EE68D5A6B5C385D49C0D9D50C432E884C234B66CDE4213C68DA38D1B3688
          922D5AACB8582620545D5DF6D895408AD86056143B77EC903444D41818FCDDB7
          9262A700A57A47FCF5374D183F5E6A0404B380ECD2B52BD5AAED9C344B53D082
          5020FB03E346AA2C52663166F89CA1D8B265CF6EF7CFD59250D4AD578FFA7FF5
          A504E16DDBBA8D46FDFDB7589C90C20C828434D226CD9A391C4FA1130ADBA135
          A140FAF9C40913E8A71F7F946C26C44FA02649F3162D285E7CCF924D3AA18865
          D0098589776102F1D71F7F30A198C002228C12B052406012AA13A65699C2E849
          408CC6DA356B68E8909F98589C90A870DC783B75ED4CA953FD7F5C085844C1AB
          BFFEFC93EEDDBD4BF11224A06EDDBA8A75C655644A0B421115F58A7680500C89
          261450C00D1A3594DB5D16075C585A120A44DCF71F3080D2A44D23B7D335AB56
          09F93B7AF4A8CC59A1C285A84FBF7E54B94A1587AA81EA84C276684D28703E31
          873F7EFFBDD4F3406078EB36ADA97B8F1E52ADD393A0138A58069D50BC091C56
          14B6193A6408CD9F3B4F4CFE79F2E6A58F3EF9586A43BCCB3873E68CB83B962E
          5E2C75359096DAEFE38FA48FC8DBCA07818B63FEFD97366FDE4CF7EEDDA3264D
          9BD0C79F7E2A73E18A2EA99AB93CD6AFA7BFFFFC4B4A14FB070646C750346E24
          D527ED85D684E28BFE5F505A43D60D8AAD8D1F3B8EE76C169D3B774ED297F1FC
          2EDDBA4999717BA1130ADBE18E180A54C6FC063114F7EFCB5981E5EA8B01FDA5
          C2AE27412714B10C3AA17813302122D362FCB871B475CB56094A44D05E1B167E
          B9F3E476CB3B390BC893FF63F8F098C8708C69C0575F9A2CA77CF7EE5D4997FD
          67E448BA72F90A05150992F45594E44E92C4B1BA0DA6A04950E69D3B3463EA34
          9A337BB6DCE8E1EEF9F4F3CFA4A2A0C76779C4108A3A4C28FAC7100AE0DCD973
          52B27CFEDCB952C61D7387F2E2B0A8D95BE1502714B6C31D8462E3C68D62693C
          7DF2A454F50C080AA2F61D3A50B51AD51D22C7CE864E2862197442F126A04827
          F08D6FD1C28592EB0D3FFBE72CC06BD5A9EDD486525A03E6F171A3C74840E24B
          563AB9981C75ECDC5984BA29C052B373C74E1A34F02B3A71EC84F4D4A8C28A72
          E0378329B39D4ACA12B4201448BD1CF6D350DABB772F3D79F4986AD6FA40E247
          1C0D627437A1C05A6D58BF81268E1F4FBB76ECA0A752FE390F938A964C04DAD9
          D57F432714B6C31D84E2C2850B328F4B162D929A245817C82AC451D4A85593D2
          A5756DDD185BA1138A58069D50BC09B83BBE1BFC8DF8D821F48298F9FFFCCB30
          0A0C0E76CBFB3803E868886E9563FFFD9789D22229C4D5A87163EADCAD0BF9F9
          99AF2F81B9809244FF1214BB419BF5AF9950A067497C27077FB99A50C03A317B
          D64C265563A5F153BEBCF9A86D8776E2F270B423A8BB090580A04C58A0605142
          D3B7577C9E8A162B4A3D7AF5A2F215CAABAE23A0130ADBE10E42813E1C08C6FD
          FD975F69D7AE5D727E5052BE40FEFC523B061D43038202286BD66C6E9D1B9D50
          C432E884E24DA03E01DA45E3168B9B5DD972E5E8DBEFBF938A84EF2A904F8E9A
          FFD3A74C15A18E06592864D5B24D2B56DCE6150D02BED6AC5E4363FEF9478219
          F3E4C94B2D5BB7929C77DF4CBE4E7D475384A21F5AA877EDCACAD0FEAEA02053
          D7AE5CA155AB57D3BCD9B3E9D8D16342209AB568CE64A203E5C96B7B332673F0
          044201A06FC9A4091369C1FCF9420651E5B00CEFDFEE3D7B889253032D0805CA
          BD2386C75EB78CA7C01D8402C0F9449C175C7808B2468C10CE11E2BE50A5133D
          5EF02B8AF1A5499356BA863AD27EDE1EE88422964127146F62E7CE1DD4FFD3CF
          A5D4315209ABD7A849FD3EEA279DF7DE5540E07D3B78B0B466863245ED09B871
          2A55AE64F57B513913D1E4E8859132552A6922860055C41F3813C68462EEEC39
          F29E5DBB77A7D66DDBAA2FBD8DCEAE5151D2B30381A8EBD6AC6562B49A2E9E3F
          4F2952A6140B0B5C01889D70466B764F2114C029562CBFFF369CD6AC5923B758
          F8D35BB56D2359009933DB5E6B430B420162DAB54777A7F7F2503AE7BABAFF8C
          0277110A00F308B7C7DC397325360A962AB156C48B272EDA444CC6B367CF21DD
          83D1080F04DAD7D79712336187452341FC044EEF13640C9D50C432E884E2FFC0
          D65FBB760D0BD2C174FCE85139800D1A34904E7BE99CD827414B48F9F01D3BE8
          8FE1BFD1E68D9B4578D7A9578F3AF29872DA606A8652FAF38F3F2498F1FEFD7B
          943C454AEA3FA0BF941FF77662B6874228C68D192B376C084458878AB0704E9C
          24B1F245167E024B4543FFF2888897141A1A26F534706B474B6A9432C78DBD7A
          CD9A52A2DACFBFB045EB8C1A7812A140AD8D756BD74AE3B7AD9BB6501C3E5358
          73A406B76ADDC6E6C2472E21141798504C9E4C33A64D134588D2E725CB94966E
          B25E4AEF7907006B14742388AF5F613FCA5720BF5308A335B8935000C8F4417B
          FB8DEBD6D3A64D9B789E2F0899466C0DC815DC5DA9784E92254F2E56D774E9D3
          49FF145C2C0A162C28172757C587E9842296412714FF474444840852A48CC2F5
          11101048CD5A34A3162D5B4A1F85771168438C0C80A54B96D0D9336729283898
          BE1830802AB0B2835BC116A07605521311570212D1866FBC5DBB76A39C4E6C3B
          6D4C28962C5E2CE71ADD34E1EE88E31D47AA925AE613FFAF598A6EB008424559
          62085614812A5ABC98A4C9C22A81204C67C2930805F098C78E0A9A70735DBD72
          558270CBF2B8D195B472E5CA36A5FDBA9250A06B2FCCF550FC208BF10C960407
          F904BD8A7A45DE5EDEA22C514E1E73E5A83BCB16B89B502840276434933B7AF4
          889C759465BFC1E71FE4ED35930B00530CAB45C68CBE720ED042003558E0D2CD
          9B2FAF04763AB3D68CDD84228215C2840D8759A99FA1F8AC18B420142F5870A0
          F35E8FAA41AC8032D2AC9D2769E7991B3AA15001CC618A443E543A5F26AA5830
          2B5DB9F728D6120ADCC697B35040E740F824519F0191F2104E107EEF22F6EDD9
          43DF7DF32D1D3A74486E2C95AA54A1EF7FF881B2E7C86EF3CFC04D1F375E6489
          E006ECE7E727C192884370168C0905C80FFEAC14E9F132FCBB4518DF44E1F2E0
          F7440A25BE0F9689AA35AA539D3A75A8408182724373263C8D5000E8223B7DFA
          749A3F67AE04A4C2775EB17225EAF7E1477C33CD6F9554B89A5080F0BD3137AF
          5F93837C423AF482404029A2AA6DD366CD6215A150805601870F1E12ABC599D3
          A7E8C6F51BE20A0189C30705EE50BC0FA41DE703170B582910C88946607E7E85
          C5C56BEB85C3121C2014AF68E6F693B4FCC0798D2D1444ED2BFA5370F6F4B470
          EF19DA77FE163D09771EA1C06C6042BC0C9F77AC75835588852261022A9A3B23
          95CA93892EDE79106B0905141084C2B0A143E904130A6478B4680D42D14C4C86
          EF1A505363D18205F4DB2FBFD2952B57C47F8A56E49DBA74910248B6024464DE
          DCB9927209E504DF348233D103C4DE2E846FC3388662F1C245A20870734A9721
          0325E0E7BD8EFE22D3DF1C7330857A88850263BF1F1A4A0F59C02B3E65084958
          28EA35A84F850A15729A39DC13094514CBE3FD070E4813B8DDBB77CB2D351BCF
          676326C7A825628D50BA2E866232CD64A203C586FE29197D7D2921CF914DA4D1
          0A1037E3857DC33F17D6A8CA552AC70A978729C032870B123E2014A74E9EA493
          FCC1AF972F5D92F7C4D78058E07CE34C8340807806040652BDFAF5A5653902B8
          1D81DD8422EA75145D0F7D42771E3E6361E0A549D3A4A8A8D77863CA992E05A5
          48EC43D7421F53E893E7A29C60FA72185ED8A4AF0D3F8F280E6F566F0D36A896
          80DF311E93AF1489130881D871FA062DD8738A1E3D7F19EB08056EB52B59900E
          E11BFCF1E3C7C9CFDF9F6F394DA5A09327158BB115E8968A025DCB972C95FA1A
          B56AD7164557BC4471D5016B07F6EF97EE96E87289D6DF6894F6E9E79FCB1C39
          C3446A4C28E6F1AD1A8A18CAAF66AD5A9422B9AD91E9D18422CA109009450F7F
          F2EEDDBB68EBE62D52463C7BCE9C1294094254AE5C39A7CCB327120A209C09F2
          DAD56BFED7DEB58045596DED55C020A2E58D0405455241D0F068262A79E9F983
          D4047FCDBCA5E728667532D34A4B143D65A6D6A9BC5FF296099AE51D538FD704
          442E0ADE5050505114450512111490B3DF3533FD1C7FE530DF373332B05F1F1E
          1F7D986F66F6F7EDB5DEB5F65AEFE25652900A14E241A6F9DDBFFF9DFA0A5255
          5E046A4A4211FAD34F4C28A003F2BFFDFB73978731ACAAD6753DC505BDC84299
          6BCF564642F1304028A1787BEBE62DAE85C251D8D9B3299474F214A5A6A56989
          B78E90E9BB442092D55B103357151D6E8A09055E76EB4E21DD16912D58A1D9FC
          6E29D2F625EC9034C88C08E7C86446E5FB63114058E068EBD7B2E3F7C811DFEF
          EEFD22EDF733D3D7333570B7AD045BB2B7B5E17B1679268336C6A6505E61F523
          14C0FEFDFB2924385838B793E4EEE121987A20B72E6244B0A561FDCFEB69C1DC
          B92CB38DE82D282888C67FF289883A0C6F1D83C4EFB6ADDB68C1BC7974EEDC39
          7A411089818307D3D0E16F51DD3A75557FD6B28462FDBA9F598D73FCC71FB384
          748D1ACA0BC6EEE6DFA5C4C404BEAF7B8573459486C244CCF0C07C160C56521B
          C5565642A1FD6C7768D5CA55ECC471A60E22D9B55B3756D1ECF1CA2B8F7D9D29
          09053A3DE0E0468E0AA271E21E3B59E0DE2A0B4B20140F03C5DA698248E06817
          FB39E54CB2D81BA7E95AE635CE6A2043E8F6BC1BD78F81D837746CA82848574C
          284A4A4A69D7F10B742825839D3A9C94A9A17F8707BA8FACCD7C3EA58B53D401
          CB705F38396F1707EAD8C2896E0A3291703E932E67DF212B264C558352C091D7
          AA61439E8D1B502BE706947CE526FD1A9342B70BAADF910700B1984F3EFA88CF
          209D9C9CD839605CB48B8AF1D64F0279C260CFF9EE7B5ABA783117526A23D3F7
          B8554F298E1E394A219383E948FC118E627C7D7D29786A08B56CD952F5E77D94
          0EC598B16369842041F5EAA9272C30FA90A6864E039405EB8BE81583D1C68CFD
          806B2CD4A032130A00D2DCA85DC0BC0F100C8D8D865E0FEC4363C78DA3E6CD1F
          2D276F8EB651888ABD2FD6DFD86DA3E68625128AB200813875F224B75647FC7E
          90354CEEE4E5B13C7FEB366D68C8B0B7A87FFFFE8A8E3F54D55084469EA67033
          767998122029C84A747177267F6F57BA967387F6275DA2D4EBB94C28AACAD107
          D750D8DB52C7E68DA873CBC6D5BACB03389B72963E9D3081620E1FE6C2359FCE
          9DE8AB59B38CE234CD058C37867A1E867BC1D1D516CEBF779F3E14346A1479B7
          F5567C5D1C75C069C2D9A07B04C56F53A64EA557FDFD540F0C3387F4369CE3EA
          553F8ACFFF1B47EBD0D218FFD178EE8050A39659D909C503B1B722232368E992
          A55CA48BF476D366AE3CA30684ED51A3CEA55266C561E98402C0712F8A390F1F
          8AA68D1B3650ACB01F28E444617417B14FB0CFDBBCD0C6E0EBAA2214AB0F9EA2
          2D71E7C8C6A68A108AFB25F4722B17EAF9173726147B4E5EA4739939C2785621
          425154C2C73A3E824CBCECEE42E937AB37A1B89271858B32D1CB0F43814DF4E5
          CC99BCA92C252B8534FFC2850B3922BD9C7E89552D8385737863C01BAAAF0D91
          A845E2DA98DA89B36FD49760C8589326EA3238E6201428408B160613F7F7C0FE
          FD1C9DA3F80C334D0CE97A7918959D500070E0FFDAB98B162D58C0240129ED96
          1EEE2CCDFDAA9F1FD57928FA9484A2E2A80A84420F7480602ECC8A65CBE894D8
          8FD0B8407613D9AC3E010154D7C06CA145E95098124C2884B3F5F570A6D7DABA
          51A62014FB4EA553EAB51C3ECEA9328442EA50FC0772B27368DDDA30766A68BB
          C239228C2E665F40CFC01200C33D2D64AA70FEBBC9CADA9AA577A13AD9A1C38B
          EC540DC7FF3DEBE9E917296C4D286B52A0CE01C55B63C78FA357851355037310
          0AE046D60D9A26A22D287FA296A275EB3634796A08F974F2517C4D4B2014008A
          52972F5BCE1D3B2856856A28E63E8C7E673475EBDEFD3F08B324141547552214
          000A66437F5AC3EDBDA8B180A89F9FBF3F05BD3DCAE0EF2409850E9250544F42
          81D6511C77209243348ECD84FE7D1407B6B38001618830F6EDDD47F3E6CC6167
          04A70F2700019B3A759EE5D4A6A128D5110A44B5C5C545EC1850BC45BA1E7610
          8A7704615173EC612E42912F9CFF82F9F3F83D504BD1A871639A259C819FBF9F
          E26B5A0AA100504FB170FE7C9EA68B4E181CF5406765D4E8B7E9F932F5149250
          541C558D500049A79268F6CC99F4DBF6EDDC320FC97DEC73433BA324A1D04112
          8AEA4928F0F8A3BD0A6A99EB42C3F80C111D1EE838183274C813F94C8600B337
          A090B873E74E118D67B1A46ED9C8B3B4F481E16BA223142877B6B27A9A4909D6
          097A0F28828694356632B46AD54AB19090B9084541412185ADF989A5C44F9C3C
          450D1C1AD057B366723D81525812A1C03A43A279F98A15141511C1041A64137A
          2B6F8F7EE7CF51E73B7608423145128A8AA02A120A6429264F0AA6B0D035FC4C
          346FDE828BD3FDFDFD0DBA8E24143A4842513D09851EAB56AE64C77CF1C24576
          C888E2E024200E5599F1FBFE0334E3CB2FB9150CCFA8BD7D2DAA53F759E1E8AD
          04112856D5FE84974263C6C6DA860D0E080BFEAF798B163C7C0AB5144A073299
          8F5014D02FEBD651A8201489898954BF7E7DFA62C6972CF6A414964428007400
          6DDB164E4B162EA2F44BE95428D604226ED0A7F0EFF91AAFBD24141547552414
          381AFDECD3CFE847610731F30635469F054FA25EBD7A19741D4928749084A27A
          130A085B6133613C30DAAA9AB9BAD29B8306D388A0113C64A73222FFCE1DE128
          D7D0DCEFE7F01C0BA7464EF482775B61E0DA530D3B3BED7187CA7E6AB4A25B59
          59B3E21E449350098EAC4440DFBE34252484237E253027A158B67829AD5BB796
          52535359FC684635CA50E871F1226A61D6D0A68D9B78BC3B9E69482F8F1DF721
          FF7D401053E8B12427274B42F15F501509053257C1E2B94357148E4D9B8B406A
          E2A713B996C2104842A1832414D59B5080A16F0F0FA76FBFFE868D6F715111F9
          08C3FA9E88E28CE128CA03080C9C3FDEC390BA8423F171B462D90AEE2787F474
          175F5F7A6BF8302EB8B3D568546BB3E8818C4D6242022D9CBF8015347144F472
          B76EF4C9C409D4B1634745CA99E622147FE4FE415F4D9F4E9B366DE25E7B483F
          C3F8FBBFF69AE26B5A22A1809AE819DDA87374BCA0F606E4AA6FBF7EAC220A31
          B46982209E493ACD8402D927BC776D4928FE1F9E04A1C02043387DD4C0A86DD9
          7E14D022FE8F90A9B4FEE79FA95EBDFAD4AE7D3B269BBEB286421924A1A8DE84
          0240D11E8CDFFAB56B995438346CC8EDA3EFBCF72E0FD13105D22FA6D39E3D7B
          E8E68D2C260488162BAA9180015E3F2C59CA1A11701823843346ED477D233A64
          3DD0B38EB5591B16C6C72B1EEEEE3460E04026300D158C7A3717A1C044C6CFA7
          4EA3DDBB77935D0D3B72F770A7699F7FCE730B94C2120905A01F750E7D0AD453
          A0DE0645AA18AC052732E7BBEF282539993A75EA24094539781284E2D0A14314
          137D58D8A3CEF4928F8F5187A021788A8B8DE3FB0F5B846742DFE5D15A767928
          8324149250602B9C3E9D448BE62FE4A81FC3A650F18CC2A4818306F2463666A6
          020466D3868DF4CBFAF51CF5BFF4D24B346AF4681115F896AB81C1B2F7E2F767
          CF9E4DA1ABD7F03A367070A071E3C7D370E11C4C017408C4C7C5D38C2FA6536C
          5C2CEB18B46BDF9E26874CE18A70256B6D6A42012786563838340C7F737474A4
          EEAFBC4263C4FB787A792ABEAEA5120A00998975624D562E5F4E97D22FD17DE1
          4C9091707472A2E8A8287696EDC57D9584E2F13027A140A0909090C0937F6363
          62C9A753471A347830DB2235E26C659175FD3A0726DBB66E65028EEE1FECC580
          BE815C73640824A1D041120A4928787D84E38C8C88A4B050ADF642417E3ED90A
          27D1B55B57AEA9E8D0A103CB385BA9986E8BD4E5A5F4741E4CB679F3663A9394
          44361A5B6AD1A239BDFBFEFB34E0CD01E5120A7CC6DF0F1CA065C2C8E06F48E4
          223509ED89CE5D4C934901AE0B438AD1E8BB76EE124E358FF52E8205A108080C
          34F8D8E371D2DB109DAA5BB7E293511F071C01A12E00EAA1A7C5FAA2F6C3D3D3
          93AFDFBBCFEBAA06495932A10030D301440BEB8ECC13CECC515CAB9F5689B92D
          A6201490DE1EF3E15872757535DA7779123027A1C0512CF6C80AB1D7AF5CBDCA
          935ABBF6E8CEF336608B1C4420A1265B817D82E069FEDC799C9DC2BEC43126B2
          786DDB191E284842A18324149250E88142BE888307995444471DE20E071856C8
          71A33EC1BF674F56D4547296890AFBE8E8688E06E244C4812C050802DAB4D039
          81624714579607388105C200E01A18538EBA001CCB0C1A3488C98EA9A08F6ED7
          8A75C13035087FBD31F04D1A367C3879787818742D53CEF280918791DCF0EB06
          3A96984805770BB85BC5CFEF559A382998C5CBD49C435B3AA1C0D1C7D1A347F9
          198A8B8DA5BBC2A958EB086191781631CF41CEF2783CCC4928B04F705CB76AC5
          4A8A117603F60305B5E8B47AB96B57EAF57A6F6A23EE97125281392F086A708C
          89E70EFF767BFE7916F5FBDBC8118A48B724143A4842210945596073C5C7C5D1
          964D9B69DFDEBD7459386E3BE1F49A366DCA0617532BBDBCBCB8ADB4B188D4CB
          6B9F449471E9523A259F49A153C2111F3D1ACF0E1923C631C80B2966B431F6EA
          DD5B380E87FFFAD920428302BAE8438738938129A9FF98FE058BD098522E1C8E
          28253985E6CEF99E366FDCC42400240B59957EFDFB1974ADB284E2D7F5BF70FA
          1629F17E03DEA0FAF5EAE97EA79C0B94F99A985D51585840376EDEE434FED994
          149E618116C83BC259624C33142221E6D4B3572FC5ADAE7A583AA10058106DCF
          5E5ABC681117DCE25EE29E189F50ACA635ABB584028E0A35374D9A3465078874
          BE7A9472F131B22C20B8E690CB37770D05028898C3313CEC2E322282B2B2B2C8
          DEDE9E0718B6F17E81DAB66DCB0AB62DC45E843C7EF9E4A294322E5FE149A328
          B08E381821ECC929BA7FEF1ED98B35D44FE505B150B24F24A1D041120A49281E
          060CDE3161D8B76FDF4E519191AC51919D7D8B1D2BCE9CDB825408E38B880B85
          9030CA1A8D2D1F87E0B5C83CC070A33E028A85C78F1DA393C74F082291C56D9D
          B846EB36AD85E10EA4DEBD7B55C87843F9F1B7F0709A3B772E9D399D444E4E8D
          782CF5C71326503337D3477E38AE9937671EFDB06431677220670D55D10FC78F
          E3EF5F519425142027305EED8561F66AED4535ED6A3261287D508E697A8850DC
          2DB8CB861EEB0C47969F97C7C730CFD6A9C3025C83870EE5A30E381EB5284B28
          704F311BC3E884E26802D57A068422C024840240E60DD358D17A9C71F932676D
          F0DC22E21D26084580910805325A2014DEC2F1798B3D5347DC1310E9070A545C
          1F06EC369EA5F62FB66762A7A4E3C850942514987D81A307531765E2282A5690
          8AF06DDBE8707434656464F07105BE7BA3468D7808A057EB36AC1F81BA2FAD2D
          D268899BD81F45C5456C8B727373E842DA054A3C96C8CF18EA27608B50888902
          F48183077171B8524842A183241492503C0AD81ED078403D45F8B670CE0EE4E4
          646B552389D8086B8411439D454D11352072B0B5D55051513167390AC42686E3
          BD27C8051B50713D183D27B18151EF00D5C9BFB46B57614378421012D405ECD9
          BD9B323333B92B0453455FEFD347384FF3E865C0A82D59BC988E27260A2355C0
          934DDFFF600C7578B103595957EC2801EB0AE7B974F112DABA650BFFDBD0B659
          0011A9DE84C119E207C71BD0CE80E342260943D2901EB637029900EEE8481D9C
          0A08052AE2715C03C976B58402D7FB6CC2441E1D5FFB99DAD4273090822707B3
          24BC298029ACCB7F58C6ED82785E41965143F1B7A0200AEC1BA8AA86E2FCF9F3
          4C584028405EB037E0E070CFCADE37A5C0EB71BFF1F7D061C368CAD41093B677
          EB714DECBBD9B366D176610F4028504CFDF5B7FFE4CC8E29817B03E2B773C74E
          DAB57327DF3BAC2BFE1FEB0A526EA3B1A11AB65A5B544BFCE028AB4817D8C00E
          151416D0FD7BF7396B8A75B316FB0D64026DE00306BEC95D1D6A8E0355138AAD
          F1A9556ADAA86F2B67EAA923147B4128AAE0B4518C2FF72943287E01A1C81784
          42634642512C08858D965004546242A1078A102F5E4CE7943FF41F8EC4C7B3EC
          358AFD303E1C8E141B1A3FFA48AF58908AE29262DEBC4F5B3D4D758583736BDE
          823A77EE443E9D3A9387873BB9347161E757516C11D1FCCCAF66D2E5CB97D830
          F4090C6081A9666E6EFC1EE60004A256FFF823AD0B0BA35BB7B2C9DDDD8386BC
          3584468E0CE2347D45F027A1D05597970AA30827A33574BA5F2A6FCBE97E07DB
          12AF43C4ABB1B5156BFC2C39BBB850AB569E4CD49012766BD68C8FAB8C0538DE
          1DE1DBE9DB6FFE49C78E6B331463C67E40DD7B1887504C9AF8291D4D48A0DAB5
          6AF3FD9D044261820C85FE3E44454472A6282A2A8A728583C411DC5F478C1484
          2240909A67145FFB4F42219E136880D888BD51A473647C9355DA541C65E93314
          238246D2F419338CD6F9501E90A1F85A4728F8C84390FAD9DF7CA368DCB712DC
          BC7193D2D252E9C48993141713C3430DAF5EBD4A858234603D607FF476487FB4
          041B055B04F2815547E60936C3C7C787BAF876A1D68244E238576D3BAA2A42F1
          C3BE63B4212685234D1B0B2714259CA128A61E5E4D3962BE722B8F761DBF4029
          57B3394361554508C5BD62EDF87264627A7836A1B4EBB9141A9544B9F9856467
          8674A11E45E2F9D188E7C6DDA91EF5F771A74E2D1B3DE9A5A910E0F052CF9DE3
          F3F92B19193CCD32EB7A1665E764B3A3C191001308F1CCD88A48C1DEBE269FED
          3ED7D0919C9C1CC9B94913AEBD50D23A87AD8A34E5810307A8A8E8BE20B9566C
          C4FEC7CF3CA95E3D0AEF15720D0852AF28E8B3B3AB491EAD3CA86BD76EC27157
          CCA0E3BBC0301F39728452CE24E37F582EDC5030A1C01F41A634361AB2AF65CF
          95EF4D5D5D798DA1B5606CE0280B751AA861B976ED3ABF4F479F8E3CF6596D7D
          06A25F6801645ECDE49435EA63D06184E8DE54C8BB9DC7AD892078B7F36E9373
          63676E05C63D55B37E88DE13F9BA27C49ADD136B63EC67B494B4DCA49453FE38
          FA53BBFE1501F63948186C006A7758B7C1CF9F1A3A9A268BF438E4FE91CB7B27
          2D358DB39590C6475D16821C6424B0E60F1E6809069E251C83E008F0398706E4
          E8E8448D5D9CC9D3D38B5ABAB7349A58966242512258CF8EC4F314792683AC45
          046F65E18402CB705F44CDDE4D1DC84738B75B7985149F768D32B26F33993047
          B18F395024186AAD1A1AF2726940DE4D9EA3CC5CEDD14E7E61113B787301CF0F
          D26DCEF56A7356C8B3B1F1C598CC016C5EA421112140951169454CE87C4AEC07
          444BCF88080FB51218C864684FF7C328BB552BD3F358AA8B120D8D6EF09ACAF4
          3D24B4891F79472A803F17AA72AC18320F68EBCEB89CC1459BC8A8EA8F594116
          70248BE32B87E71A7256D4D14447688A09056A6B6FDFBD47F9F78AABCC71009F
          E3DA5893BDAD35159794D25D4E591BA312B9F2406FC4ED34D6FC0382915750C4
          A9327DB4674ED888C8D2BE868D58779019CB7C8E503C88A227FD544EFD968283
          C50FB207C654B6939090907814F4471B5C5B821FD265F05007A8ABB3308574B7
          1E8A098584848484848484841E92503C1295238D659EEF4995E0BB5697F59690
          9090A8BA908442424242424242423524A190909090909090500D492824242424
          2424245443120A09090909090909D5908442424242424242423524A190909090
          909090500D4928242424242424245443120A09090909090909D5908442424242
          4242424235FE0D9E46A6DF952FC6510000000049454E44AE426082}
        HightQuality = False
        Transparent = False
        TransparentColor = clWhite
      end
      object Memo1: TfrxMemoView
        AllowVectorExport = True
        Left = 156.399996950000000000
        Top = 3.600000380000000000
        Width = 153.600015260000000000
        Height = 38.399998860000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = []
        Frame.Typ = []
        HAlign = haRight
        Memo.UTF8W = (
          'PrecisionCabinets.com'
          '925-634-5552'
          '145 Middlefield Court')
        ParentFont = False
      end
      object Memo2: TfrxMemoView
        AllowVectorExport = True
        Left = 10.600000380000000000
        Top = 60.200003050000000000
        Width = 52.800000000000000000
        Height = 19.199996950000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        AutoWidth = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = [fsBold]
        Frame.Typ = []
        Memo.UTF8W = (
          'Job #:')
        ParentFont = False
      end
      object MemofrxDBStainLabelJobnumPart: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 64.200000000000000000
        Top = 60.200000000000000000
        Width = 115.200000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'JobnumPart'
        DataSet = frxDBStainLabel
        DataSetName = 'frxDBStainLabel'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBStainLabel."JobnumPart"]')
        ParentFont = False
      end
      object Memo3: TfrxMemoView
        AllowVectorExport = True
        Left = 10.600000000000000000
        Top = 82.000000000000000000
        Width = 52.800000000000000000
        Height = 19.199996950000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        AutoWidth = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = [fsBold]
        Frame.Typ = []
        Memo.UTF8W = (
          'Client:')
        ParentFont = False
      end
      object Memo4: TfrxMemoView
        AllowVectorExport = True
        Left = 10.600000000000000000
        Top = 104.200000000000000000
        Width = 72.000000000000000000
        Height = 19.199996950000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        AutoWidth = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = [fsBold]
        Frame.Typ = []
        Memo.UTF8W = (
          'Material:')
        ParentFont = False
      end
      object Memo5: TfrxMemoView
        AllowVectorExport = True
        Left = 10.600000000000000000
        Top = 126.400000000000000000
        Width = 112.320000000000000000
        Height = 19.199996950000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        AutoWidth = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = [fsBold]
        Frame.Typ = []
        Memo.UTF8W = (
          'Cusom Color:')
        ParentFont = False
      end
      object Memo6: TfrxMemoView
        AllowVectorExport = True
        Left = 10.600000000000000000
        Top = 148.600000000000000000
        Width = 53.760000000000000000
        Height = 19.199996950000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        AutoWidth = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = [fsBold]
        Frame.Typ = []
        Memo.UTF8W = (
          'Finish:')
        ParentFont = False
      end
      object Memo7: TfrxMemoView
        AllowVectorExport = True
        Left = 10.600000000000000000
        Top = 170.800000000000000000
        Width = 57.600000000000000000
        Height = 19.199996950000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        AutoWidth = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = [fsBold]
        Frame.Typ = []
        Memo.UTF8W = (
          'Sheen:')
        ParentFont = False
      end
      object Memo9: TfrxMemoView
        AllowVectorExport = True
        Left = 10.600000000000000000
        Top = 215.000000000000000000
        Width = 46.080000000000000000
        Height = 19.199996950000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        AutoWidth = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = [fsBold]
        Frame.Typ = []
        Memo.UTF8W = (
          'Date:')
        ParentFont = False
      end
      object MemofrxDBStainLabelClient: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 81.800000000000000000
        Top = 104.200000000000000000
        Width = 230.400000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'CustomMaterialName'
        DataSet = frxDBStainLabel
        DataSetName = 'frxDBStainLabel'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBStainLabel."CustomMaterialName"]')
        ParentFont = False
      end
      object MemofrxDBStainLabelClient1: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 63.200000000000000000
        Top = 82.000000000000000000
        Width = 259.200000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'Client'
        DataSet = frxDBStainLabel
        DataSetName = 'frxDBStainLabel'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBStainLabel."Client"]')
        ParentFont = False
      end
      object MemofrxDBStainLabelCustomColor: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 122.800000000000000000
        Top = 126.400000000000000000
        Width = 192.000000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'CustomColor'
        DataSet = frxDBStainLabel
        DataSetName = 'frxDBStainLabel'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBStainLabel."CustomColor"]')
        ParentFont = False
      end
      object MemofrxDBStainLabelFinish: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 64.200000000000000000
        Top = 148.600000000000000000
        Width = 249.600000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'Finish'
        DataSet = frxDBStainLabel
        DataSetName = 'frxDBStainLabel'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBStainLabel."Finish"]')
        ParentFont = False
      end
      object MemofrxDBStainLabelSheen: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 68.200000000000000000
        Top = 170.800000000000000000
        Width = 244.800000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'Sheen'
        DataSet = frxDBStainLabel
        DataSetName = 'frxDBStainLabel'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBStainLabel."Sheen"]')
        ParentFont = False
      end
      object MemofrxDBStainLabelDoorStyle: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 99.600000000000000000
        Top = 193.000000000000000000
        Width = 211.200000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataField = 'DoorStyle'
        DataSet = frxDBStainLabel
        DataSetName = 'frxDBStainLabel'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBStainLabel."DoorStyle"]')
        ParentFont = False
      end
      object Memo10: TfrxMemoView
        AllowVectorExport = True
        Left = 10.600000000000000000
        Top = 193.000000000000000000
        Width = 89.280000000000000000
        Height = 19.199996950000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        AutoWidth = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = [fsBold]
        Frame.Typ = []
        Memo.UTF8W = (
          'Door Style:')
        ParentFont = False
      end
      object Memo11: TfrxMemoView
        AllowVectorExport = True
        Left = 13.000000380000000000
        Top = 248.600000000000000000
        Width = 297.599998090000000000
        Height = 76.800012210000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -8
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          
            'As both wood and finish are affected by age, light, and heat, th' +
            'e door samples from which you make your stain selection may vary' +
            ' in color. '
          
            'Varying grain patterns are normal and certain wood species can e' +
            'xperience greater variation than others. These variations may ca' +
            'use noticeable color or grain differences between different comp' +
            'onents of your finished cabinets. It is these variations and dif' +
            'ferences that make real hardwood so much more interesting and be' +
            'autiful than the consistency of plastic imitations.')
        ParentFont = False
      end
      object Memo12: TfrxMemoView
        AllowVectorExport = True
        Left = 1.000000000000000000
        Top = 347.600000000000000000
        Width = 303.360000000000000000
        Height = 19.199996950000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        AutoWidth = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = [fsBold]
        Frame.Typ = []
        Memo.UTF8W = (
          'Please sign below for custom finish approval.')
        ParentFont = False
      end
      object Memo13: TfrxMemoView
        AllowVectorExport = True
        Top = 384.600000000000000000
        Width = 44.160000000000000000
        Height = 19.199996950000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        AutoWidth = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          'Print:')
        ParentFont = False
      end
      object Memo14: TfrxMemoView
        AllowVectorExport = True
        Top = 422.400000000000000000
        Width = 44.160000000000000000
        Height = 19.199996950000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        AutoWidth = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          'Sign:')
        ParentFont = False
      end
      object Line1: TfrxLineView
        AllowVectorExport = True
        Left = 2.000000000000000000
        Top = 402.799987790000000000
        Width = 297.600006100000000000
        Color = clBlack
        Frame.Typ = [ftTop]
      end
      object Line2: TfrxLineView
        AllowVectorExport = True
        Top = 441.600000000000000000
        Width = 297.600006100000000000
        Color = clBlack
        Frame.Typ = [ftTop]
      end
      object MemoDate: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 56.600000000000000000
        Top = 214.800000000000000000
        Width = 76.800000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[Date]')
        ParentFont = False
      end
    end
  end
  object frxDBStainLabel: TfrxDBDataset
    UserName = 'frxDBStainLabel'
    CloseDataSource = False
    DataSet = qryStainLabel
    BCDToCurrency = False
    DataSetOptions = []
    Left = 847
    Top = 349
    FieldDefs = <
      item
        FieldName = 'JobnumPart'
        FieldType = fftString
        Size = 21
      end
      item
        FieldName = 'Client'
        FieldType = fftString
        Size = 50
      end
      item
        FieldName = 'CustomMaterialName'
        FieldType = fftString
        Size = 250
      end
      item
        FieldName = 'CustomColor'
      end
      item
        FieldName = 'Finish'
        FieldType = fftString
        Size = 100
      end
      item
        FieldName = 'Sheen'
        FieldType = fftString
        Size = 50
      end
      item
        FieldName = 'DoorStyle'
        FieldType = fftString
        Size = 50
      end>
  end
  object qryPaintLabel: TADODataSet
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'CASE WHEN LEN(S.Part) = 0 THEN CAST(S.JobNum AS VARCHA' +
      'R(10)) ELSE CAST(S.JobNum AS VARCHAR(10))+'#39'-'#39'+S.Part END AS Jobn' +
      'umPart '#13#10#9',JD.Job_Name AS JobNum'#13#10#9',C.Name AS Client'#13#10#9',S.Descri' +
      'ption AS Wood'#13#10#9',S.PCT_CC_Num AS CustomColor'#13#10#9',Color_Descriptio' +
      'n AS BaseColor'#13#10#9',S.DoorStyle'#13#10'FROM CC_Finishes_Job_View S'#13#10#9'INN' +
      'ER JOIN PCJobData JD ON JD.ID = S.JobID'#13#10#9'INNER JOIN Contractor ' +
      'C ON C.ID = JD.ContractorID'#13#10'WHERE CC_ID =  :CCID'
    Parameters = <
      item
        Name = 'CCID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 1621
      end>
    Left = 791
    Top = 405
  end
  object frxDBPaintLabel: TfrxDBDataset
    UserName = 'frxDBPaintLabel'
    CloseDataSource = False
    DataSet = qryPaintLabel
    BCDToCurrency = False
    DataSetOptions = []
    Left = 847
    Top = 405
    FieldDefs = <
      item
        FieldName = 'JobnumPart'
        FieldType = fftString
        Size = 21
      end
      item
        FieldName = 'JobNum'
        FieldType = fftString
        Size = 125
      end
      item
        FieldName = 'Client'
        FieldType = fftString
        Size = 50
      end
      item
        FieldName = 'Wood'
        FieldType = fftString
        Size = 150
      end
      item
        FieldName = 'CustomColor'
      end
      item
        FieldName = 'BaseColor'
        FieldType = fftString
        Size = 100
      end
      item
        FieldName = 'DoorStyle'
        FieldType = fftString
        Size = 50
      end>
  end
  object frxPaintLabel: TfrxReport
    Version = '2024.1.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection, pbWatermarks]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 46150.461843287000000000
    ReportOptions.LastChange = 46153.316481203710000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 903
    Top = 405
    Datasets = <
      item
        DataSet = frxDBPaintLabel
        DataSetName = 'frxDBPaintLabel'
      end>
    Variables = <>
    Style = <>
    Watermarks = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'hack'
      Font.Style = []
      PaperWidth = 88.900000000000000000
      PaperHeight = 127.000000000000000000
      PaperSize = 256
      LeftMargin = 2.540000000000000000
      RightMargin = 2.540000000000000000
      TopMargin = 2.540000000000000000
      BottomMargin = 2.540000000000000000
      Frame.Typ = []
      MirrorMode = []
      object Picture1: TfrxPictureView
        AllowVectorExport = True
        Left = 6.999999240000000000
        Top = 5.600000760000000000
        Width = 144.000002290000000000
        Height = 38.400000000000000000
        Frame.Typ = []
        Picture.Data = {
          0954506E67496D61676589504E470D0A1A0A0000000D49484452000002140000
          009108060000009B9821A7000000017352474200AECE1CE90000000467414D41
          0000B18F0BFC6105000000097048597300002E2300002E230178A53F7600007C
          864944415478DAEC5D056014E7129E040BEE16DC358ABB052BEEEEEEF5424BA1
          4A296DA9012DEEEEEEEEEEEEEE094E2021BCF926B779073DDB93BD83ECF7DE15
          4BB2FBDBCCF78F7ABD66900E1D3A74E8D0A1438703F0D209850E1D3A74E8D0A1
          C351E88442870E1D3A74E8D0E1307442A143870E1D3A74E870183AA1D0A14387
          0E1D3A74380C9D50E8D0A143870E1D3A1C864E2874E8D0A143870E1D0E432714
          3A74E8D0A143870E87E110A1781DF59AE4DBBD347C612F2FF9B81318B3D63CCC
          13C6EDCEF1DB0B4F9A3705515151F42A329222235F51E4AB488A888888F944F2
          DF1BCF6D1CEF3814375E5C8A172F1EC58F1F9FE2C58DCB7F8E4771E2C4918F3B
          A066FDDD39FFAF5EF1FC46F0FC4646CF2BFE8C39C6AF5803C0DBDB5B3E32AFFC
          F1E6398D6BF8BD3EC78E03F31C297B3D327A2D78FE5F46BCE4DFF33AF0BF2963
          C4FBC7C13AF0DE8E67D8E771E246EF7B5917FE374F849A7572F71854EDA9E817
          56ADDAED2614F8B69B376ED2EDDBB7E5E95A6C672FC3C1F749989092254B4629
          52A490CDA6255EBE7C49B76FDDA6070FC2E4807879BB7EE4326E562A891225E6
          7127A7E43CF63871DD23E85EF0F8AF5DB94A0F1F3EE4F7C2BA7B9E207B6DF80F
          F649DA346928759AD41E23701FF0BC5DBD7285AE5EBE4CD7AE5DA71B376E5058
          58183D7BF64CF656242BBFA85751315F0F85062281B1244F9E9C3266CC4059B3
          65A3ECF8E4CC296740B379E533FFFCF973BA75EB163DE077F632237030FFF87B
          1F9F84FCBE1929798AE49ACE31DEF3D6CD1B74F1C225BAC2737DFDFA35BA73E7
          2E3D79F2985EBE7829CACD98504071C5E74F42CC71CA1494365D7A796FDF4CBE
          94356B564A9F3EBDA6FB07EF7FF7CE1DBA77EF9E9C3722D3F2156380FC4B953A
          35A5E17DEEE3E3A3E93C5B03DEFF32EF73ECF76B57AFD12DD617612C37C35FBC
          105201528D4BA98C8FE7372ECBB4F8F1A2F73AF67506DEEB993367A12CD9B2CA
          7E4FCD63F424801C618C77EEDCE6B1BC324B18B09E58AB3469D3F27832BB85A4
          E21D1E3E78C0EF7A879E3E7D8A09377D76F9EB308E24499252FA0CE9F9D724AA
          9E6337A1C0042D5EB48856AF5A25124426D3C5674E361D046C021F4A9C38B190
          8AE4C993513A16005979D365CB9E8D37624A97BE0336D09AD5ABE9C0BEFDF4E8
          D1A36842A3C5B841A47C30EE24B2C8FF3F709929478E1C9494E7420BDCE7F14F
          9F369D8E1E3922EFA405A1520B5116BC2733F1DC54AC58914A9529AD39F15480
          E3758585EAB973E7E8D2A54BD1249C15F2EDDBB75869DC95FDF4F8312B3ADCD8
          0C8ACEF84846EFF968AB44A244892875EA54949ED73D6306FEF866A22CACF072
          E5CA49F9F2E5A374ACF85C3DAF50D02B97AFA0FDFBF7C97B79C7F9AF10052182
          3CC8E8EB4B75EBD7A38080000DE6398ACE9FBF40674E9FA64B172FD2F56BD7E8
          E6CD5B72E1B97BF7AE10209021C53A617C33165201D2CEC44DCE56CA94A2BCD2
          3011CD903E03CF6B3ACA94291365CF9153E63AB98B491C08CF8675EB69CB96CD
          B23F0053CA0A0414EF5BBA74692ACFFB3C03EF09772292E7F6E2858B7481F7FA
          E52B97E9C6F51B4C3E6FD21D5E833BB7EFD0FDFBF799D43D91AF8BB112BD618D
          F3160B11AC124958BE8328A54D974E145BC60C0AC1CB46B972E7A21C4CA6DD65
          3D5200F9BF79D3265ABB7A0D3D7BFE4C88BF2960AF817CE0DD2B55A94C254B96
          94316A093CFF08CBEC0DEBD6D1D93367E5DC9ADA53D87BD033F9F2E5A7EA356B
          50EEDCB9553DC76E42810DF1F34F4369D488113261585CCD583C4C37147DC812
          F1C6C3612F5CB830F9F9FB53818205281BB359085757281108D47F468EA4E54B
          9789A0C2C6D06ADCC6423049D2A4727B2A58A020050406507E1E77962C5945F8
          B9F2A0E1B6D1FFF32F68DDDAB57280DC6DC63305EC4DA0408102D4AE43076AD6
          A2B9E60718B7815BB76EB3923B47870F1DA2FD4C404F9D3A458F1E3E947FC7BC
          29FBE6EDFD63FCE7B78FA762B6546ED810BA7EBCF74B962A45414582985CE672
          D91EC0334124FFFCFD0F5AB674698C39FA3FF3CF42C99BC946DE7C79E9B3FE5F
          50F5EAD55D36CFE1E1E162E5397DF224EDDEBD87F6ECDE2D0AEDE9B3673173AC
          C625A0CCB732C7F815FB1CC4DD9F8951509160DE570599C865A1747CE38C9F20
          81D3C704A2307EEC389A3A790ACB9BCBF277A6D613042965AA94D4AC79736AD3
          AE1DE5C993C765F36C090F78AFDFBC7993CEB0A23AB07F3F1DDCB78FCE9D3F4F
          4F98281BCF7FF412FC7F1DA2FF68F8F36BFCDF68AF1B64BCB2DFF149CA322F57
          AE5C145CB4080517294A79F2E6114B9296563A63DCBB7787264D9844FF8EFA47
          C8052C5CA6807787A24E913C058554AF463D7AF5A47CF9F393B78656AF172F5E
          D09A356B68FC9831B46BE7AE1897DEDB8821A965CA50EFBE7DA858F1E2AA9EF3
          CE110AE3032F9BD4E0774BC0873E21DFE070AB8070AD51B3A6100C58329C0977
          110AE37103710C4C3E010BB404CC28713B29C53795EA356A907FA03FCF87F305
          1D10432878734298EA84E24D28B7F8AD9B37D3C60D1BF93670861EB2B079C18A
          0F871AEFA6DC8ADF10B6F8660BFBC894A253CE1DD601D68B0C7C8B2B53A634D5
          ACF501156292E16C13F81B8462C912B9D1BB93504088EFDEB54BC8CDA1030729
          34345408068422DE55898F302614E6CEAAF1FCBEF10171E3EFC1FEC17CE283CB
          4A91A24529A46A080505078BA5D4993240211453264F96F3069824144C9A52A6
          4EE53642A1EC75DCD237ACDF207B1DD6B6178635C05E57E6DFDB20AB2DADC17F
          D6827F7E9411818E71FFF11A40E9E5CE9B97424242A842850AE216D15A16BD41
          28F8A200FD63694C113C275973E4A0D6AD5B53A3264DC8D737A366EFFA06A1D8
          B14BE2B23C8E50FC3AEC179ECC51DA5B288CA06C3625A00DEF912E5D3A16A885
          9858B070FDE0033191390B57AF5EA5D1FFFC23665FAD2D146F8F5B82CE22A303
          9DF01EBEBEBE949B854A854A1599507D40D9F890391BD778FC5F0DF892D6AF5B
          E7F1168AFC7C0B80A06DD2ACA92684023EE28D1B37D2F6EDDBE9D4C91374E5F2
          15517AD81FF10DCAD7D97B4531A7C265021744FAF4E9844C942B5F9EAA56AB46
          D9736477DAB370CE8E1D3D4A23FEFA9B962F5B66D542811BE4279F7F4655AB56
          75FA5C9F387192D6AC5A455B5899C1F2833814E37976F61C2BC18510B81837FC
          E1B9F3E4A680C040AA54A99298B1E33A698FE11913C74FA0E9D3A6592614060B
          4593A64DA9559B36AACDD38E00311E20CC5BB66EA193BC16972F5EA2C74F1E8B
          DB026BE00A7DA0C83C2866B84DE0E7CF91233BE5E38B43F90AE5A972E5CAE222
          D10AF7EEDD152BD2987F475BB45028C039C59C4046F7ECDD9BEAD5AFA799DB06
          84621DCBEC89E3C63109DF6DD54281CB292C29458B1553F59C779E50BC0DBC4B
          F8F370B1A72178AD1ADF8E1A356A44FE01FE166F80B6C25308C5DB5048153EF0
          2FD6AE5387EAD6AB4B050A1674AA80D509C57F01F33A14ED46BEA5C14779FAF4
          6959075728374B508226B11F73E5CACD84A22A55FFA0260505053965FC9E4028
          30AF070F1CA0258B97D0EA952BE53C2A19305ABA1E156B53AAD4A9A878F11242
          DECA942B2BEE5647E1C98402E33E7EEC186D62E2BC66D56A3A79F22445F07AC7
          37B3175C8948039146803AE45CCD9A35A942C54A42A8132488EFF803AC402DA1
          C0FE54AC67554242A83B2B6C10512DA0130A07106316E6DF27F4F1A12A5543A8
          53E7CEE2037594117A2AA150C6ADDC5893254F4E356AD4104183180B6731619D
          50BC89D0FBA1B46DDB569A3F6F9E98DF9F3F7BFEC659D07A6FFCDF54FF9A7C12
          25A492A54A52DBB6EDA864E95256059E35B89B5040D8EDDFB78F264F9C48DBB7
          6D974C23646878BB216D52119B98137C240095097CDDFAF545B13BE26EF25442
          017706FCEFF3E7CEA5AD5BB6D06304A51BC93F77ED7500320FB11465CA961577
          02F63D622E5C09B584427967EC17C8CEBAF5EA519F0FFB51962C595C3E77EF25
          A170A47681971DB9A94ADE39D2D62A56AA4C3D7AF6A0C27E7E76BF03600FA170
          68DC766C3425EF1B991F75EAD6A5761DDA534166F0CED8B4F6100AAD6B5618C7
          50B89250C0C5318F89C4CA152BC47F8CD44F25B6C556BC1D1B630E6A8536947A
          84988513939F9F3FB56BDF81AAD7A84EF1E2DB3F0FEE261408B8840087CF1EF1
          124ABD0867CCB1F1BCAA39278A6510DF83CC1028B4860D1B8AB522819D019B9E
          482840DE962C5A4C8B162DA213C78E09B950B3D78DE7DED6BDFEF6EF2DFC70B1
          9220BB2869B2A472EEEB356840F5791D9225731DA9B0875028E347AC0F2CC988
          EF6ADAAC99A426BB12EF1DA1302E26A3EA05637EE3F546309BADC033C3F9E0A5
          4E9B960F5E136AD5B60DE5CA697F4C851A42F176009D5D637760DC5070882769
          C21BB64BB76E942183E39B560DA150C66FCFBA3B022D82322F9CBF20373528D6
          F3E7CE89350C0A444D36C12B43FADC2BA3343A7C627E86148DF38A29B08494E9
          38660481B9674040E0EB8B162D46ED3B769054307BE7C29D8402F12853264FA2
          593366465B260C05A86C9963296A850FCEA2C172A9CCAD72B694D4516FC33C7B
          A93C6F780E944482043E12B705618C382E7B2C839E462890F6B9186462E14259
          7FCC67021501D94A96C3DB7B5D5903325A0F590765BF1BF6BAADEB20E48EE70E
          6B58B050216AD4B831D56F505FE25D5C017B090580F900F09EBDFAF4A6CA55AA
          386C41B484F78A5078196D14B5781D9D4F4451AFB15922627C97710D55D494E7
          5A1A86A26090CFDCB547776ADEBC8544C5DB033584C2585879A10A14A99B6A45
          21639151900773A0443A2B04C3D2B8F16FC8FBCE9B2F1FF5EED3876AD5AE25E9
          A68E400DA1F0322843ADDD229186F5466D86561251DDD8A98402421EB538E631
          A1B8CBC216CAC7D69B32F6E24B43B1226420C14C0BF7140E31F6A48F4F02FE59
          D17B0A5FFBE24538AFE153312FA32850586898282EE37D6069FE8D952A22B7BB
          74EB2A51F1F1E2ABF731BB8B50A010CF4C2612D3A64C11F216D70AA952621CF0
          2BE63565AA5432CF986F1F5684710CC1B14A805F38CF315C554F9FF13C3F7E22
          11FBF87EB852E21AC6688B15327A9E23A842A54AF4D1C79F506050A05D71059E
          442820E3962E59228AF3E2850B324E5BCE92E27A459C0314BC5288105653AC09
          94A7909238DE627D46C558C838ACC393A7D16B8074D4C78F1FF1BE7B1D23EF6D
          211752B88C9F8F14D376EDDB8995D61545B11C211400CE31CE7C45DE2F5DBA76
          A56225D46554A8C17B4328946A6EB978B32BBE22358F5408050EEAE3478FC5D4
          8934BCE786CA82C6A94996808D8D4D1652ADAADCD64B94286197A2B39550E0BD
          20C032F39891D2099FAADA9BBA72C38479318CC78D4D0B2182CDA1A4C5591B37
          BE1FCF2E5AAC28F5FDF04349A9750436110A7E27CC378448DEFCF92875AAD431
          E3D1024220795A503BA052E52A54AE5C39A7551645A5B94913263099982791EE
          B658E78CD31095545F1447CA9E3DBB28DD1C3973C9D900E14D9532A5DC72F1E3
          222222F936FE40EA2C5CBC7851B2194E9D38296BF09889E2CBF0173124D3DAF3
          31277876A9D2A5641F041729A27AFFBB8350A060D5B1A3C7E9A7214368E3860D
          D184C00A99C00744202D323158A9142C5C98DF25AFA4E9A56272810A9E982F9C
          2354CF844C4191B11B376FD0954B9765AE5110EB292B3604784331C2B2E16D81
          1C637EF15CD4C369D1BA15D5AB5F5F759541059E4228A0F0E6CE99C3446E2A9D
          3B7B5614B53572655C2305F2014A36559AD4BC0EB9E562933D470ECA94399358
          4E93254D26158065CC3CC79073288075EDDA35BA70E13C9D397D46484CE8FDFB
          422A15D79235B9A7584444EFF0FAC332D798E728BE1D24DA121C251452829FF7
          0DE4332E3ED04B195D944AFADE100A0C042CAC63A74E54AF610331E3AB7EA0C1
          4211F932829EF12142B1973D86223610AE8AB0B40425ED0BB795E62D5B529FBE
          7DEC3AF0B6100AE5868488EFDA75EB88390B153C5FAB1D39C61D151D07024B03
          2A2DEEDFBB4F82FFF01E5E86FC788B3FC2404A703B405E718B56AD44D1DB0B5B
          2D14785F58087AF6E94D818181CA70B481614BA33E43CA94B89D26774AFC08AA
          84CE9D3B9766CF9A456759D8D96A9255CCBCA8178268F4F24C700283832843C6
          8CB216D887F89813781106610B533F2A3EA2D21D82E2766CDF2195088D2D7596
          106E5040356BD7A6F61D3A485C8D1AB8835080B42D58B05048DCF9F3E72929CF
          93B9712AEE45C89BB2E5CB538D9A35282F130954BEC43CE3EF4D09519C5528CF
          E7CF9FD153588378AE515E1C63DDCBE70D590D6146311B6F3F5F796EEAD4A9C5
          C5D68A09050A8ED90B4F2014988FCD1B37D2C4891369D78E9DD124CD064B8D52
          D61C96D0C08000A9E059D8AFB0B81DD032007F6F6E1D009C93A74F9F09D1C37E
          BF77F71E1D397498366FDE24951E9F31B1F0B66211542EAD7817FCBE385F1EDB
          B66F4FD5AA5773AAA5D25142A18C17640AD58EDBB46D4BADDBB6717AED24E0BD
          2114F0E323DAF69BEFBE6365D6D22993838D72F2C4093A7CF8306DD9BC85F6B0
          82857257D2F4CC0D097F0FA60B13D3C0C183C4C7AED60D632BA1C0B8F1F33B74
          E92C4137099CC08E71C84FF32D15697318F7CE1D3B44F8598B287FC99B09665E
          A4B6C1E4ADB65889316C25143057E2163CECB75F6308C5BB0CEC9B4D1B36D2C8
          117FB3A2396655A80112BFC36B0641032221D52C9948040606C92DCD5EC0F507
          E1BA6FEF5E2116C87CC03E5014BCA9FD2F267E04EB22D5314D1A6ADBAE1D356B
          D6947C336552E5A3D69A501CE2BD3E8CE5CC7E1E2BE6D2925283D08455A266AD
          5A52F2BB68D1A20E6537E1A67CEAE4293A79F2041D3A785014DBCD1B37C40267
          1C2F83B30ED2D2A06143EAD8B993DC8A1D81BB0905F6CFF163C7E9EF3FFFA40D
          EBD7CBBC5A7337606FE07DA08C904D0785145C2498028382C42AE408402A30FF
          FBF7EFA75D3B774A71359C47101353EFA4FC9D728984B5AA0A5FEAFA7EF4A15D
          32DFEC7B398150C87B1A2E7D45585EA23E45B9F2E5EC76C99BC37B4328944DF6
          E5C081926DE06CECDEB387664F9F2193F5D85044C85293166C446C2A1CFC3AF5
          EAA92EDB6A2BA1C0B8713B6AD3BE9D081A470F95317050609D99C29B19857DB0
          992D1DF8287101785186F4E9A923139CCE5DBBDAFD6C5B09056E1728FAF3FD90
          1FA994836E164F002C62E3C68C910C03EC216B244EE91A0A8B187CE91FB09203
          A14B99D279BD66F00C582916CC9BC7BF6E970658E8AD622A8D52717BC0848FAF
          414555904B080E5B5D1F5A130AB83B962D5D46DF0EFE866EB122F7B120B061C5
          81F502F9FDBDFBF593673B6D9E79DE0EB3425BBB662DEDD8B62DA6AC34E64DE9
          7D50B65C39FAF0E38F44813A0A77138AEBD7AFD38CA9D368C6F4E95252DB9A25
          373AE0324AFACC9428595262162A56AE64B7CBC71C1E3D7C441B366C902AAD7B
          58EEA3BCBDB5D83CE57287F60C8D9940C30A80DF3B03CE221400F62FE60B5942
          DD7AF6A0E0E060A7A692BE778462C0575F892FCBD9C06646FDF8197CF830610F
          C21E5814F698589826114BD1BD674FD5875035A168D756D297523B60023537EE
          23870ED13FFC2EAB57AEB2DAE257496F83E9EFEBC183ECCE93574B28BEFBF107
          695EF42E038190E3C78EA509E3C78B2BC7EA5C23388F3F69D3A6A30F6AD7E2F5
          6F2024D6D9B70E006B7AF9D2259A3573262BF9E5D27CCCDBFBFFA4DA387E0340
          35CDD469D34855C1464D9B48D12B4F2514B0BA40A9FE39FC77D94F30059B1257
          8A25A84C9932D137BC0AE59D5E6409F20E4A033D5916CC9F2FA5D56185C33984
          E5A95B8FEE5231338113CA9DBB9B502C5AB0907E1F3E5C9AAC0196DC041207C0
          7300170F5235915981757755E75310E233674ED39C59B32558146B602DF05B21
          F748D3FCECF3CFE54C3A43593B8B50282E1AE826CC23484FF3962D2406CC59D0
          09850A20527BE3A68D34FC975FE9F8B113ACE8CCDFD6A59702FF5AC8AF300DFE
          E65B2A5A5CDD84A92514AD9950347001A1007098E7CE994B13789320FA5D0944
          32376EDCAC514CA5FF575F4AEAAC3D9D42631BA1C09CA257047A2B1C64E20AF3
          29D6DC925B0D3722546945819DBA7C5BCB5F20BFCBDF13818448A95CB86081EC
          4B32F8BCA534FBCB08C9444109FA3265CAF22DB204E5CC9553BAB1C242E7A92E
          8F8B172F4911AB9933668845C094C056C812F677CB56AD68C0C0AF1C8A11B206
          085CB85B972D592A6994C8C869DFA9833CDB598594DC492810F83B6EF41829D4
          A6A4875A02644A265F5FD9EB20A890795A00AE5F048CCE63F987406973645301
          142AC652BF7E7D5EAF8E0ED723029C69A150AA6802085CEDD2B50B356FD1C269
          E5DC7542A11288CA1EF1E75F6222BD7FFF9E591780287B98C03267A1213FFF24
          666835F02442015CBB7A8D264E98202975B83D9BDBD4D129882F44B9A3E42B7A
          3DD8537827B6110ACCEFD09F86D0CA152B63823D2D9155580CD001B121DFD420
          E4B366CDA2D9BBA2453A22F217CE5F40376FDE90B58172458615BAF006051791
          52BFF6BA03B42614FBF71F9060CCD5AB56C99935B55F8D3B5176ECDC99FA7DF4
          A126738DEC83A58B9750A2C489A80A8F0F4175CE82BB0805F6EE8471E369F2A4
          49E262220BEE63259D1DE99820CD1D3A751292AA257089821B129639B4468755
          C452C02E80189B4E70FB76E922593B8EC09984C2F83D616D431C458F5EBDA83C
          CB6947DF13D009854AE03908201AFDCFBF12AC86CD6529030151C730FDE330AA
          499FF3149787316082FDEE9B6F25E52A5122D39B5A1100486B6BDBBE1DD56621
          60CF4D2E36118A674F9FD19AD5AB69E48811120866C927AC449543A834E6DB1A
          A2FD9DE9C7B715470E1F16858F3300055CD8DF9F2A57A94C152A5694E6718E40
          6B4281F2DA13C78FA72D9B378B90359505A314024307506492212E440BE0B970
          C928A991CE843B0805D2622F5FBE4C437EF8515C09E6021EE56B0D1621FC7BAD
          DAB5A5B64FE1C27EE26AD312CA7E1C3562A4904E107E6F0BD94E7045BEE0B96D
          D0B0017DF2D967942D7B76876AE4A825144A3690A5B457656E71762B8754A17E
          1F7E28E9B68ED6F2D109854AE01D50FEF8A71F87D08AE5CBC504666E1160A643
          B01C16AB656B75A64A4FB3500010BCDF0E1A446778FC4A212D53F3A3340E6BD6
          AC99A4CEA2B1915AC4264271EEEC39519EEBD6AE115FAD39BFB062AE44FBE212
          C58B53A7AE5D2448CF1D7D4EE06E415AF1A18387A4F328FCFB69D3A5E53DEEB8
          1B406B42810C96F17C634620A435428160D70E9D3A4A0C85A7F4D6B117EE2014
          2824052B1C6285904104F9696E1E15D76AFE8205A447128230B56E0C66FC2E8B
          172E12AB0AF6A652F7C814944B15D2A591E58432068EB8A9D4100AC802A54687
          2D45D2B0DF3365C94C4D9B36A3A6CD9B51D6AC8E758ED609851D80D96BD0C081
          3477F61C79A639810EF3290A0B21DB01A5B8D3AB6879EB89160ADC4A7FE3B5D8
          BD7BB73CD7541095728386DF1C04077508A068D42236110A44F57FFFCDB774F1
          E20599534B0401020026DF3E7DFB518D0F6ABABC319125A0DEC4FDD050B14039
          F33DB42614DBB66E93F8A06D5BB79A25148ACB036710710C5F0CE8EF70355877
          C31D840281BDC37EFA99366DDA20172EC48698039E0B79D6B95B576AD1B28504
          1FBB1388A180AB6FEC983192E9678EF8C734E68A175FDC5403BF1944BE19ED2F
          246513A1C0DE64B9813D9932650AA9FA8952E620FE96489852C42B67AE5CE2FA
          A85DA7B64396309D50D801540FFCAA7F7F094EB385502038A7351F4435A6604F
          2414081283D90F2D85A1C8CD095E100A1453427D7BDC2CD2D9D19026B6100A14
          909A36751A8DFC7B043D781066B6D88C62F9499E3CB9A462227510D551DF4768
          4D28F6EED92B31146BD7AC314B2800E54687BA13707954A9569512FAB8AE2F82
          ABA135A1C0FCEDDCBE9D067EF9159D3A75D2908D643E4E288E771C0A080A9400
          58CCB92760E78E9DF4CBB09FE9E8E123721E2D296BE889A0A060FA9E65136A65
          D85B97C2164201571208052CE2E52B94A7F41932D0F2A54BA5389DB5AC2FEC03
          C857B82B5145B36CB9B276CF8F4E28EC0094D8C02FBFA4593367494EBA354281
          5A1420141954B0544F7479A092DFDF7FFE2537396C6C738402070DE409698CF0
          37EB84C23C50E703016A28F78CB534A7CC94823E702DE02651A16205BBBB4C7A
          3AB4261428BD3C65D224E99982B8274BA9884AB5DC2056101DF9A250BA6C394A
          CC02DB1D6E2747A135A180CC58387F3EFDF5C79F5283C25CAC9022D772E4C84E
          CD5BB692A67BE95458775D095829B04FA64E9A2C15852D559B7CF2F4A994BDEF
          CA4ABA1E5FAEEC95CDB6100A2518149642C49A848484D098D1A325A0174ADE52
          A136A55920F6352EA5A8748CEACBF640271476003D0FBE193C98162E5848492D
          C450C0DC049F6BF79E3DA486BA9A32B99E68A140A544F43A387CF09059760EA6
          8C12AF92CED8B831B5E5F7B2A70B5F6C2114B367CEA47F468E926A89722B3371
          F8626A3C44BD9616E9FD99CCDA1397F2AE406B42111A1A26D94B5807F434B176
          A39334479F04942F5F7EB9D5A1E4BD7F80BFD32A236A05AD09C5E9D3A7253D17
          1D45619933675AC75E87E2C44DFBEB4183C9CF83E6166714D53407F37BE13260
          A944FBF3F070293458AD7A75C9F64006943D504328407010DFD3B57B3791D7BF
          FDF2ABC40825B0D29B06DF0F329085E53662DFA04FD2D8D1E84C271476BC0F36
          14166AFDFAF5166F27F01162437DF6C517E20354538CC6130905C68BD891CB97
          2E4B896F93E9B20642812649C86F86108230528BD84028B097FEF86D388D1A39
          D262133625C02A73E62C1210E86AC2EC6E684D28501C0C37E71FBEF98EEEB2F0
          B6A53098D2E1126EA7E02245A9B05F2129858DDCFE2C59B3BAA44F82B3A135A1
          D8B87E038DFCFB6F09C654CA6CBF0D6335018B2B32E492ABAC32EC6AA0EFCB8F
          3FFC2841F911067781A9730BE2896EBB2836876C0F5815ED815A42D189C90B5C
          A2C836993A759A04C02276056F68A9DE84625DCECFEFDBAB772FAA1C12A23A36
          4A27142AF1E8F1639A3B7B364D9F325518B7B4C6B590368ACE8EDFF3E643CD7F
          35F03497077CC7F0F5FFFEEBAF14CAB78BC46684AEC274838283C5DD017F7FE2
          24EA85AB1A428132C43F0EFD898A3BD03BC41D40EF80614387D294C993651F99
          AB1488438E7FC34D07B9ED453CC49FEC2AB8A397C7CE9D3B69C8F73FD0F1E3C7
          C41264CB8D5809BE838C0209C99D27370504044A31BB1CD9B34B2F13DC60131B
          9AB279CA2D5B81D6840285C310D48DA07673AD0B14C508933B1A0CA28D82A7B9
          F6D0D80D8DFB306FC8F83357D156892783BB66E0A041E2F6B0076A09055CEC1F
          7DF289FC196E99D93366D20C9E7BCC3B8A317A7B9996A54A675CEC6528FACEDD
          BAF025AD8CAA6C269D50A8042ABC41096CDBB25526C55AEA50CEDCB9E8C72143
          A4C0931A789A85023D26E0EBDFB07E9D3CD3DC21973E0E4C3E2A55AE4CFD3EFA
          481AD1C48DA73ED54BB585E2871FA8749977C74281793A72F8082BCDBF68E58A
          15310DE74C01871442A47B8F1E922A8AC0CCF719EE201470394D9F3A552A37A2
          C818E6DB1641AAE4F30310D668098F188C24499390AF6F2679B77CF9F38B1286
          1B1015431505E4EEB453AD09C5DFBCD787B32C8F34D43F3005286000E9D008E8
          2ECFB77A4F23627847A44CFF3BEA1F897D52BAC39A02E60E4A1E7A09D6457B60
          0FA1F8F0E38F657FE1EFD1F86EE4C891D28F0795602D1134850425E29FD3AC79
          332924A6269E4227142A801B258A3BA1080E0E60020B15D394663EC54B9690BA
          EE7EFEFEAA9EE549160AD44618FBEF18163C53A5C88E5234C5145EF10646EC48
          D3664DE9EBC183291D52BDEC909B6ADA97E766A1DDA97317F163E37649F66D35
          D578F51AAE086F6902E4EB9B417E6F2B5E30E9820B09240D9D0D95D6E026BF96
          0F1F48C4C0AF074A5D8FF71DEE2014107070650E1DF29334404BA432D0522116
          911191D14AD12B5AB823EA3E0D9F4928E454A95253BAF4E9C4259233674EA92C
          8ABDE3AE804E2D0905E4C69FBFFF41A3598E2B5D544D01D6389CDF26ACCC7AF6
          EA25F56CDC4DBCDE06D6FA3A1350B460983D7BB6EC4D73D6452858C82F5C063A
          F36520A51DCD1B1D2114002E789B366D920ACF07F6EDA78489CC9365FC3D5C79
          207DE8F181A693EDDBB71782610B74426123EEDDBB2F37C93933678A95021362
          A9990D942A0447E326D1A591D5560FF414428167AF58B642C80484BCA5CAA062
          02E60F6E6A60B69F7FF185DDC2D2564221A994295350C10205294DDA34D18442
          23205604FBB14E9DBA54E383EAFC7BDB2D314F9908CD67728A6E8B274E9C909F
          63EAE049D53BFE150567BE1CF895B890DE77B88350005893C993268B0B0AA662
          1F831BCA1ED165EC0E89EE92F94ABAB3C2279D9149044A6867CF915DE26290FD
          9529932F65CE9259D35A0B5A120A54C71C356204CD9C3E43FE6C2E9B090A0952
          AE57DF3ED4A76F5F9B1599D680921EFAE310A949618950608E3156F420415610
          AC556AE128A10010CF879F318D3F972E5F8A7967B3BD827031E475877B150ABF
          7295107EAEF518C0F78E50E056DCBA6D1B7B1E65125808A40A6DDCB05102B78E
          1D39CA02FEB5C5FC63BC276ECE98A48F3EF958CC776ABBE2A92114F9F2E56312
          D5911A366944499338A7D80EDEFFD6AD5B1248850E93E7CE9EB5987A0440B943
          F1FBF9FB496050BDFAF6F90C015B0905A074D1B3738BD90D0815ACCB279F7E4A
          DDF936154F856B07AE9AC91327493CCE1516E6E63A19466714F850505020F5FD
          F0432A5DA68CA6637407DC45280028BE2993A6D0EC5933A56D35D6C591EA8CE6
          F6A5B26711B487BE0F050B15945A0B850A17968B48CA1429296932D716CED28A
          50609C58CF7FFFF997962E5E2C63B774A3C77C7F31608064C779327EF9799890
          2428DF386664A372F1ACC61701B83CEC89F37206A10020536111452C4B745131
          0BDD8C11A06928F18F56F1BD99DCD9524BE33D231449E9AB8103A96D8776F63C
          EA3F1373F3E64DDAB3670F6DD9B4898E1C3A2CE9A24ABAA4A51AE9CAED047D2C
          BEFA7A2065CC9881D4DAFDD55A28DA76E8400D1B35141FAD238092C4B331EEED
          5BB6D0611E37E641C9BFB7F6BD204E103AD8D4F6E632036A0885E2F77317A1F8
          EC8BCFF946D597E2A9503C6161A12C8C46D12243D7CE38F0A99B1823F661B2E4
          C9A942850A920A8600D4F71DEE2414D843274E9C94780AF49A080B0D15F3BCB3
          CCEE8A6C50AC17422A787C500410B050DCD973E494E66A65CB9713D788AB5C22
          5A110A8C13D575916DB07EED3AF93B53EBA9CC09AC38A844DAA69DE372DC95F8
          8775D2A8BF47C8E5CB5C906984C18A8918BA0E7CE9AB50A9A2EABDE42C4201C0
          9D3761EC38DABA75AB58D121AF2D753486FC81D51B6B0F772B028F2DE1BD2114
          58B8F87CF0AB57AF4E254B9762F5ED259604359040CA172FE9E9B3A7F4E8E123
          BAC782FEC2850B723B470D7AB05073A63AE3F7C564152A54486EE98D9A34B6EB
          86630BA150160651C4C54B94A0C0C04029BD1AF53A4AF5B8B111D0A4EAC1C307
          D2FCEBC2F9F3D2E9502960656D0C8A7044231CDCD86BD5AE25F3652FD4100A77
          4121141F7FFA49B48542C5781171FDFB6FC36909DFD850C6D75C901E9E814E8B
          35F886032B94BDB9ECEF12DC4928A29FFF5A2A392E5EB850BA0AE31C40EE582B
          8BEEC8784188710601943247FA69BEFCF9C83F2040D2A19DD106FB6D68452830
          36345E9B307EBC04B30326D7D310DC0A7986344BF496F064C03586DA25B76FDD
          8AD14DA6C68E3D03CB04CE6FB51AD555EF2167120AB8F5D6AD5D2B957991A568
          CE326AFCFED0DC88A7E8DCA5B31419B3E4867A6F08C56B432D731CC6241830BE
          46E523115088603998839E327B83C0524C9E78A63566A9306CDC6870F03A77EE
          2C8D57EC81AD8402E3C6FB612321900C4AFC75943A42F1CAD0CA169B0DAC3552
          CADE7ADB2C40F10E9833F8829B346D226347853847F0BE130AD43BF865E83051
          98CF78EE2C118AB42C60D1BA19993CB9F368DF59546BB89B5028C01E5CC1E70F
          BD56CE9E3B4BF7EEDC31F4688867D6C4ED28140B86C45D44BD92A0CD8A152B51
          A52A55282838485AD63B0B5A110A5CF6D0A119CFDAB96387CC9B3942817FC398
          71A61A346AE4F4F97526903A0A198DBA3C58334B840269F488ED43D75477120A
          003D3EA64F9B2E45F52EF3BA27B292D11419F98AD7F0A5B85B6125AD12126276
          0CEF0DA150E0A8D93BA62AA1E1E728A62C5B3AB74927485E9C2252EBBF1B55AE
          5C299AD8D8015B0985278C1B51C168E75BB152251104B84D392A6CDF7B42C16B
          8AF4E3E5CB964B897673730D618ED2E5F5EBD797D8A05C0E34667A57E0298402
          C01AEFDFB75FDE03A982882B7AC942134AD2B845B42D170E5B115D15354A029C
          0198A5B364CB4AB56BD76125DB90B264C9E29467694928E0EA98386182CC2160
          8E50603E711B46EC19D2E03D1973E7CC11197DF1E245DE8BAF4C8E4921147055
          A25162EDBA75DC4E2800041D23EB066EBD4843EC9BA560FBE82ABE7129A46A08
          7DC86B933F7F7E933FFFBD23144A2F787B612C18D41C5A25921B51BC287D5AB5
          5A55873A30AA2514EE18B7B2D12030CA307BEDCC240AF527D404279AC3FB4E28
          A4A8D5CF4C28962E13AB90450B45DA7454B75E5DC9E4C9A35B2862A005A10070
          B6519BE2FCF9F3125BB463DB763A7BE6B4E4F4E3C28075F7325A3F675A2E30C6
          0883A5D4976FEE385F6D58A9172854D0E19FAD25A1D8B86E3D4D9C38512C1480
          250B8542283CDD423167F66CA945812A94562D14458A50FBF61DA8569D5A1E41
          28802D9B364B96CAE64D9BE4CFD6DCF990534A8FA6B6EDDA53D66CFF6D75FEDE
          110AAD11639EE4F72C58A89004AE2038123D3C1C815A42A135A480150B1A1FDE
          DCC57833205F398405BA23AD6F8DA13628138237EA1D0ACABC7FEF3E0DFFED37
          B921588BA14893262DD5A859434CA6288BFBBEC3D30885319091838264E7CF9D
          A30B17CED3A58B97E4EF4010C35F844B6AA8E212B174EB530B8CF5B9C1FD8534
          E5761DDAD99582680CCD6328C68D97C68280C5188AF4E9E9D3CF3EA526CD3C3B
          8662EA94A9F4CFC89174EBE64DAB3114C50C3114D5DD1C43618CE7CF9ED3A245
          8B58CF8C128B05420E2DC5CA617DF01CA4B077EBD9836AD7A9F39F24009D50D8
          09A5EE39DE0F711BF06DA31956C3C68DE4CF8EC2130985924D1169B831215830
          3838989A356F2E15EDD4A6C65A82AD8442313B4BBC87B271352216E1867E047D
          FBF515EB8C1A42111A1A2A3D3C162D5828C1BFE6F6F54B4351ABF2862C0F5405
          7DDFE1C984C2F81D61EA461BEBA3C78ED2652616482F47733144FDA33CB3C423
          F13B625D1193E46D0880B3976428315A08BC6ED5AA157560C5E1484C8596591E
          BB76EFA2F1A3C7CA793617431193E5C1F253B23CDAB675E692391DA347FD4323
          468CA027ACE4BDCCAC6B4C9647B97242282A56AEE4D62C8FB78134E9D9B367D1
          DC59B3E9C6F51B22C32D7D9F92065BAC447169AD804BA4F1B87542A1026FC719
          E057087B04DCA03264854A959CD614C8930845D4AB28C91C51DC225803044E55
          E1CDD4A04103CA9B2F1FC54F10DFF107194155612B5E0398804170E8B5E3F124
          B64211167047D4A85953558960D4A1804F79DEEC39B2D696EA50E090638FF5E9
          D7EF9D2A2F6E2FDE0542A10016247C401E6EDEB841674E9F96426517CE9D17CB
          05AACC42C82A2EC928A380697B622F220D963834224307E396AD5BD9D4CCCC14
          B4AC438186605088CB962C91BFB354080AEFF02ED4A1805E42B3334B7528D03C
          2CAEA10F8FD4A1285142F5735C4928F07DD8AF7FFDFE87B83EB0572DE958C5CD
          8DF3883A432003C681E23AA1B001C6B525E4860E16CD9381942E0422962C5552
          0AD2D87BB04DC1530805C60D8129961856DCF9F2E595C5478F8EC2FEFE0E6773
          98839AD2DBE86C0AE183F5887E696DE646215919D2A71753B49AF5C17BCF9B3B
          97664C9B4EA74E9EB4582913403A2EAAC056AB5E4D9BC1B911EF12A1781B2886
          75F7DE3D7A101A2629D8B76FDFA14B172F884919BE76C462806428F527A4B810
          F68D8AB825CC0FC86C95902AF479FFFE54A06041BBAC1E5A56CA8435E79F1123
          A5481E60CE5F8F77C2185148A94FBFBE4E95A9CE44F8F3701AFAD34F3476F468
          9B2A65221E048ABE801D2E4B57120A007B09F11423478CA05D3B76924F421F8B
          FB29CA900D898AAFD8136822963A557485E6F78E50E045C10AF1307BD5AFF2A2
          72781128C4938B5B22DAE8A667E581A0A19C7C43C02494285922A6DCB5A4AE3A
          49E9DB4C285071CF206010AD8BDB8BB937903931981B15256D6959B071507B1E
          24020161080ECCCBBF879B239B8B8884025B0905847330939BA1BF0C93F77A57
          0092867C70087444BE5BECE5C1871431395F0DFA5ADC4BEF3BDE6542610A683C
          76E5F265F95CBF7E5D4CCB376E5CE7BFBF2EFE77F4B9F036C8185B89010829AC
          14ED3A7490F2FEA9EC28B9AF25A1405D9F3F7EFF9D95E2BF22832CF6F260609F
          F7ECDD4BE48CBB5DBDA670FDEA75FAEDD75F8420617F5AEBE581ACBF2E5DBB52
          EA34EAD7C9D58442DE33FC85EC03F4A9821B4471239BD20F8A9E538A2AF6E8DD
          5B2CB4C99225953D8534EB89E3DF7142A10C128C168182F80A79A0AD4FF57AF3
          B79236891A14FCC102A660C59A354B16B144040605CAADD859EE0D5350538702
          73026124ADD4F9F726FB5978458F4B6A4EF0468042C326B4149B10F13282F2E6
          CFC707A10B8554AB264A4DAB6C0BB5DD46BF1FF223952A554A93777306B0AF0F
          1D3C2426D3552B5752021EA3B942604AB7510858144B73247BE85DC0FB46288C
          817385EA9B3033EFDFB74F2AF09EBF7041E26850FB26CA604EB6A60CA07871E6
          4BF29E4750B03D85AFB424149049D26DF4D75F636AF59882D26D143143E8368A
          6AA19ED86D74EFEE3D522913F2C9DCFE0420677176FB7FF9A5C41C7879AB2747
          5A100A0084177B0156535CD420772D3511C3FEC13A06F245AE279302AC19F6F7
          EA55AB69C2D8B1521DF59D25143860181CE21850954C2114363FD6E847C20489
          1AFB891327A1D44C245231ABC44225F4492893801AFBAE56ACB696DE8655224D
          DAB4929654B850214A962285FCDD7F8667A82B819B0D84196EC5F7EFDDB3D8CA
          1651C0D9B26793465FA85AA765DB6CD5EDCB7FFC412A0ABE4B40853DF4039836
          75AAAC83B95B0E2C6ED88F356B7D205D554168DF67BCCF844201D614CAE1E183
          8774E6EC596983BD75F36629EFAFC429598252761F2E479069141B520BADDB97
          4F9F3A8D65F9300A0B0B331B9CAAC49AA0CB286244507BC5928C720750886ECE
          EC39AC78A749A348733D31942076C4760D1C3448B2FFEC8156840296EEDD7BF6
          48B0E9CE9D3B24B0D85AAB73EC213C1315A171D94106C886F51B680CEBAE779A
          50800962607DFAF6A3E6AD5A185928D4138AE8031D5726D35969906A612BA1C0
          B8E17E69DCA489281CA41846BD8A34313E2F69AFFDE245389D38769CFEFCF34F
          3AC037244B51BD0A490B0A0AA6DEFDFA483D7AAD101B0805881F5247478D8CDE
          DB71CDEC6DA5E00F944707BEB5B56ED3DADDAFEE52C40642F1C6385E454930E7
          EEDDBB680DDFEEF6B02056FAE258022E07B84CF4FF72809C7FB559565A138A75
          6BD6F29AFE45C78F9FE067BF3049A0957835585A1B366AC48AF86BA764CD3913
          77EFDCA1213F0E61D9BC5CE6D05C60AD12BC88A0755891106F670FB42214002A
          1E6F60723B92D7E9C891A3D271D75A696E8C33A36F46EADCB52B356CD8880E1D
          3AC8BAEB5FDAB573E7BB4B28946EA303BF1E446DDA7B76BA912D50DB6DB46D87
          F672006DB1223C79FC84468F1E2DA55711996EA9C436CCED10546DF8A6D0A57B
          77A796FEB584D840280094C045C742AC83B95C7645C862FD9BB5682129755A5A
          8BB4466C23140A10E8B66EDD7A9A3C7182B8C3948C07738A01673F45CA14D274
          0A8A5EEDD9D49A509C3C7182264E9828C5DC1E3C08337B59C3FA832C55AC5891
          BEFEE61BE9C4EA296E0FBCDB91C38769D0C0AFC5CA6BC9FD08D9893A0D95AB54
          91188AC27E85ED7AA6968402804C9DC4EB3463FA74D917B854E2FC9953E17836
          B29C509ABB45CB9614276E1C5A307F016DDEB8F1DD27145F0E1C48ED58B9BEEB
          50DB6D1485A540286C2DA875826F0928CA82E65450D6E60EACD2F40B259FD1FD
          AF65AB96562BAA3903B18550ECD8BE43BA306EDDB245625BE29B3131CAA1E57F
          473E3BD24771109D5191D413115B0905803A166B56AF912250470E1D92D6F5E6
          F63EAC1870BF3668D890DAB66F2FE590D5406B4211161A46F3E7CF17027DE3FA
          7591D7A6A0C835049DB6E4E721E8142DDE3D01F7EEDD6365395F14EEA58B172D
          66A18014A1E372C7CE9D4536A74D67DF18B42614007A7CFC3B7214CD9B3D9B5E
          5AE9B00DC09A8DF52C50A81005F8FB8B5B7DFBB66D66B3D7DE194281D43A5414
          7CD7A19A50B46B2BB5EF53DB18ED0D53152C14A379935EBF76CD6CE9D8987459
          5E077472FDF8B34FA940FE02760517A9416C211477EEDC9556D9483F7B101666
          B6939FE2AFC4FAA2425DCF3E7DC8D7571B6B91D688CD84024081AC1FBEFD8E16
          2E581073EECDF54D8002A95E33BA136D90CAD6F65A130AD4B3D9B66D2B0DFCF2
          2B71F198231400E4130AC505B3A2814B47EDD85C85BDBB77D3AFBFFC42070F1C
          94F933178C89F30A4211101840DF7DFF03152D5ECCAEAED3803B0805804BCEB8
          316398186C97BD662D9605BA1AEF8626918833C13E36B7777542A1315C4D2800
          E4C543A0CC9A31831E3D7E6C966DE339B81D67CE944982331118982A752A978E
          3FB6100AB4CA5EB36A157DF7EDB712658D436B4910E0560A9F2C1AF4848484B8
          354F1F421F421342CC5C40A97D7312BB090500993779D22411CC4A35D8B7A110
          8A2A5543A843C74E2C948BAA7A86D68402403F94A13F0E89B6C8F15EB6A464F1
          5C5826BAF5E821CF4E93368D56D36F1208629FC9B212FD3B900561296645C9A0
          83BB63F0B7DF50A6CCF6759D06DC452870B657AF5C25157DCF9D3D6BD1920D18
          176EB3D6585227141A432DA140E3A8062A090580822628D0729C0538EA6D983B
          E062A58888905E129F0FE82F019AAE8CBE8E2D840238CDB7B5E1BFFEC66BB149
          0EB1B979C5FA4308A3F472858A15C4948A8C267700CAECE0C18374F2C44971B3
          A1B576BA74E99C12C4EC6E4201E50AC18D606777046543E68D1F3B4E0885D227
          C212A1A85ABD9AC451A01E8B1AB8835040112F5DBC44AAC49E387E5CDEDF5250
          38D6DECFDF9F3A77E92241E7EE6A12883D89BD3889E70BFB1E6B648E44A31610
          3AD2422E63BE9A346BEA5060A9BB080570FDDA75D91FF3E7CE957A2AB69C07E3
          8ED5E6A0130A8DA1858502B873FB36B3EE99E2FE40353F6C18731B01CA0C07A3
          66ED5AD4AE7D7BF2E783EE2AC4264201218136E6707B5813B24AE95B7C4D8B56
          AD64AF6776E0F6632F4E9F3A45FF8C1C45DBB76F170254A25449AA56AD9A3441
          42209A2382DF9D8402952EC78E1E43274F9E90F92D53B6ACE6A402EB8BB99DC2
          84023E7BC0D47C4A0C0593CB3A75EB485076E1C2EA6A51B8835060FF9E3D7396
          860E19422B962FB769AF63ECF5EA37906AB8F9F2E7D36C1D8C71EAE429C950C1
          7E042CDDC0A5D60FAF4DDDBA75A513312C8A8E287777120AACC1B9B3E7E88FE1
          C369D5AA555227C59AF5C116E88442636865A1C0FC9E39755AAC14A2BC912664
          EEA0180234617AECDEB3979098042E0AD08C4D8402379ACB972ED34F3FFC406B
          56AFB6D8400A7B00AE06DCDEB264C922591FC8D7B737E0CB1E606FCE9D338766
          4D9B4E17F9BD111C8A0A803973E6A242850A33B92841254A96A20C19D2DB371F
          6E2214107268D6866A8E172E5C902AB898DFCA2121944CC36262788F1FBFFB5E
          EA9328D93DE6641EC81B02A55BB56DABBA0CBE3B080580AA8CC8329B36658A14
          F402CCED77EC05BC274ADB23B011C5A13265CEA4C532C4E0CAE52B346EEC585A
          B26891C8624BA9F68A624F9132A5588D40821C7507BA935000D883A893825450
          748B552A833AD2334927141A432B4201403941A82072196D9931C7A604B8521D
          0D6B52B15265EAD1BB27952953C625E38F4D84020049983B67AED4C03F7EFCB8
          8CD952AA96B2F63973E5A6162D5BF02DB52E65CD96D5E5EF79EBC64D5AB06081
          100AC4E04090E13D9592F7899324A542850B89A0080C0E12E5E3EBEBAB2AD6C3
          1D84223232820E1E3C447FFEFE076DDBB245CE049E59A46811AA5DB71E55AC58
          415C20AE0656FB0CDF8687FCF823ADE61B21E6CDDCDE477C054A6EF7FDF0436A
          C1A4426D055577110AE0E891A3349A89DBD2C58B652F5BCB1C437D04144D6ADA
          BC3935E6F7C8A6C15E07D083049D38E7CC9E2DEE271F2BD62A582630960F6AD5
          A24E5D3B4B0D1F47E16E4221E3E23D80333F66F49898BD626F9029A0130A8DA1
          95CB43013A23C2D43B73FAF4E816B528BB6AE2EBB071F1413642FDFAF5253830
          5DDA74F6374E3183D84628809B2CB090420AE181753557814F81D2AC0E0ABB61
          E3C6D2F534478E1C926AE86CE059F0A7A25B24D2E6CE9C39F39F202DA55E8652
          5A396BB66C54BD664D31C9E75361F67507A13877EE2C4D9A3889562C5D46B76F
          DF965BA852B53173962CE2CEA95DA7B674564CE6C21A2078F6EC99B3682E2B30
          28334B41BACF9E3EA38C997C69D037DF50BDFAF5543FCB9D840298CD8AFACFDF
          7F972C33732DCD15604F613D60A968D2A409EFF746D2E7C35529EC884FB974F1
          921089454CA043434363AA0D5B7A479C47ECFB4F3EFB8CEA35A84771BC1DAF9F
          E1098402C07E846B1C5542E12AB716406E093AA1D0185A5A28006CC8552B564A
          6F09280BE586660A92F5F1EC99C45074EBD99342AA8638BD9ADDFBDECBC324F8
          846CD9B299C631B1DBB56B97ACADB5C057E97DC0EB912A4D1A2654A5A82E93BC
          B265CB31E1736EF6C7E1C34768C1BC79B469C306D99B4A9AB1C972F0FC4E0A29
          AD5CB932B5E3F358BE7C799B8B13694D2820A417CE5F20BD19A0DC94623CCA58
          B0F752A54C29FD7B50E2BA6AF5EA943D4776A7CE2F80F58655025904E8406BC9
          F5154DEC5F53818205248BA0A41D7BDFDD84020A0A8A7221135494A14F64A537
          92422A20E3D0370217A812254BB282752E81866CDBB97D8758E2B66FDD2AE9DC
          5E56321C947942F3C83AF5EA890E02B977063C855060FE0F1F3A24E712352694
          2C1D7B9EA3130A8DA1B58502404959A4458D1F375E0EB8A53C71A58266D972E5
          E8E34F3E21BF00E70668AAED363AECD75F28D04372D51DC12326486BD6ACA151
          2346D2592676F1E2C663A56939C0116704873B798AE442F28A172F2179EFE8BE
          EAE86D1A2E30D4E4DFB47113EDDFBB5772CB954E84E600E186774ACA24B355AB
          56D4BC554B29F0636BA0A6D68462E5CA95A2C40FED3FC09CEEB59038E3487521
          48BCDFE3F27BE4CC999302789F050404F09EF7936681E8F1E328AE5CB94C1BD6
          6DA0654B97C4D438B04426F1EF50F255AB55A39EBD7BCB7BA985BB0905E6150A
          EAAF3FFE143793D49EB0627150F6BA6416F1B9479653C95225A5BF4D82048E11
          0B1009542845E97354C13CB07F7F8C02B7B47795AED4686F80ECB77E1F7D247B
          237E3CE7584F3C85500098FB8D1B36B27CFA9BF6EDD94B092DB8E42C4127141A
          C31D84024059D99F86FC44BB77ECA4A8D751564BFFA6E19B71976E5DA965EBD6
          942A95F36A53D84A28906609737ACF5EBD58D04737CDB23F5448250CED6CE162
          808043809C330E3194F634A46ACD9E2366D7F809E2DB74BB8F8C88A4C8579194
          82494470D12292A180EA89E9F8D684B541B96E6B3E60AC296E6477EFDD93BA18
          FB98446CDAB891CE9F3D1793566C4D8028C182D56BD490D456B52587B5221420
          C5C78F1DA77FF99CC132E06DA52917DE4BDA6BF31223B3A648D1A2FC2926CA3C
          4D9AD412888739B694B9A02082D70AE411591CD7AE5D9556CF68678F824F18AB
          25F3BF144D7AFC84FC5969F5EEDB972A55A9629785D0DD8442F9D9A875803452
          2870A5B2A2D5F9E377870A85FC2951A2B8ECF55CB9F34870321A3A82CC5A0B86
          C45AA2AD7A68E87D293077E6CC69DAB1753BEDDDB7576A4E5823CECA5A8008E1
          57C40CB56BDF415C7CCE74C57812A10050936832AFD7E44993C5A287F5521BA4
          A9130A8DA1B5CB43015C084B162FA1C913274A0AA38F85D2BF8A5B04B5F6D118
          A66EBD7A4EDBC4B6100A3C0BEF00215EA040014A6D28CFEB48F4B11AE01063B4
          993265A2F2952A4A80AAB37A0EA0EB246A11CC9F372FDAE40A65077FAC85E935
          2E2C83FD022292366D3ACACF84AB60E142A20832FAFA0AF99192CE5EDE86EF8B
          8EA487B5E7EA95ABD241110D7ECE9E3E237F07C5AB641B58BBA941C9E3265FA2
          5429EAF7613F2A56ACB8EAAAAA5A118AFBF7EED3B871E368DE9C39520A3A8195
          4648CABB29EE1EBC13F626941A622BF23179CB913387C4B4E0EF105029EFAD9C
          099E9F08140363328078990BE7CFF33C1FA2A3478FD0DDDB77E4F6A71444B296
          4A09325BAB4E2D1A3070A0DD69C39E4028949F8F7780D2048955027D2DC91265
          AF2B713C986BECED82850A51E1C285297BF66C943E63462116F1E346CB4E589F
          B0062825FDF8F16309B2BC78E1229D38768C8E9F3821FD7410E8FACA103B632D
          3D522113787EE6AC5924ABA3798B164E4F33F6344201202B0D7552501411973A
          53FAC9127442A131DC65A1C0CF8432439BE1850B16CAADCD5CDADAFFF3C4BDA8
          7193A6D4B3772FCAEE24BFA1AD160AC05BB9396BDC400863E79991F96FD1BAA5
          A4B539B362245217A7F02D60C17C908A07D28DD496312AC19AF8605E707B853B
          045900891226122B85D22E1DEBFAEA552493869762F27DCAC2E1210BADB0D050
          111400BECE9676DACA0DBE240B89AE5DBB51C5CA15EDBAA9694528D03A7CFAF4
          E912888C4A8010D44AEC842DEF88B12A25A2516C0CEEA5A44993F0CF492444DC
          C727018F1F8D95E2C49C95172C48C39F87D3739E6B28B550268BA87DA1144AB2
          1639AF04FEF9FB07889CABDFB081DD7BCE5308050019376FF61C9A3A750A9FFD
          6B3167DA9675503A5E621EC44A94220525618201733CF6BA4F4C73AB2883CBE4
          8590378CEB09AF014833143588B372DBB6462C1557981284D9B67D3B6AD4B8B1
          104967C3130905F6F3AE9DBBA476CE8E6DDB240B474D30B84E283486BB088582
          A54B9648D6C7A18307E5B9E68416D607FE65A4D4E150B56EDBD6290C5D0DA100
          70B09543A5158450F0DCE4CF5F40F65CB316CD9D4A280098C0E7CC9A45CB58B1
          5EB97C9549857774068E8A8C0945F049501B6EB704D33EDFEC0CB740FC5DA4A1
          C68822C8A124E318B9372C1D5FFC1B8431BE166E80F69D3A508DEA3559C0D857
          49552B42014270FEDC795AB962052D5EB488CEA2BC30CF87DA0AB04ACC8832C7
          32CF905586B9C4AF983D659E8D6FD6CAD86CF1432B3F1B16263440849B314386
          0C76CD31E0498402808500CDC316CC9B2FD563B116F16DD8EB627D30C4314428
          EBC06B8B3510379651C74BF91A838BC29E350014CB04D612B217953041261090
          E90A7822A1006069DBB07E3D8DFC7B049D387E4CE492AD73A8130A8DE12E9787
          02F876674C9D16BD891F3F326BD2525205A36FA6A5A8FF8001E41F18280AC911
          A82514EE80989E198853402756081667130A00C27E36938A55AB56D3A5F31728
          FC45B8553FFBDB78FBF8993A8EC6EB6BAB30C21C60ED21E4FC03FCA5EB65F51A
          D5F9766E3FA9D43A2813E9B0780E48052A802AD1EBB6F8F2D5CEB123F32CCDE1
          D2A4A6101E27C87B60A06341C89E462880FBF7EF0BA1C05A20A601A9B171798D
          E3DAD859D7A67D2EFF7973DE6D5D07212BFC81E2CE95270FD56FD0801A376D62
          7397677BE0A9840240AC09D2ADE13684CEB25556EB844263B8DB4201ECDCB183
          46B250DFBB77AF3CC792F9FAD9B3E79421630626350D44E8D813756E0C9D50BC
          0908DAD54C285003027D57101865EC8EB24778D85273DFD2F7BE32C490A0BA6A
          311608B83523EBC7510B953BEA50C0C5B36DEB369AC5C4EDC0BE7D6271318E67
          7044383B3ACFCAED1B6E15041F22081A194D8E1416023C91500070B5E1DCA390
          D2C1FD07E4CF881F526271DCB1D795EF97EC255E8740BE34A1C856E5902A16B3
          E19C014F261400DAB8E3ACA23B2EE6C71622AE130A8DE16E0B05001F2F2AD9FD
          FDE75F124096D44224B952961BC566B0995164C99100459D50FC1788A33874F8
          106D5ABF81D6F1BC5CBA702126F3C259C1A0B6407171E040FB66CA248A1C01B9
          48DDF37142512D7795DE861F18554AD7AE5ECDFB6EBDA4ED2A45BAB49C5F6320
          9B01A6F5F4E9D251B51A35A85193C614181CECB00510F054420180441C397284
          36AE5F2FE5E8CF9F3D2F8442EBBD0E28EE2C64BDE5CA958BAA55AF4195AB5496
          D4E1C42E261380A7130A60CBE6CD3466F468DAB6656BCC99B1049D50680C4F20
          1400CA2B0FFBF9675AB7668D0433998BBE563A6122C2FF830F3EA06E3DBA933F
          1F387BA1130AF300B9DBBC6933EDDCB1539A5821325E31D32B73654BEC831A28
          4185100424FD5CD252613F3F2A55A6B4D442C01C380BEEEE368AAAB19B376DA2
          3DBBF7D0F163C7E40CC82D99650FE657AD2BC45628B100CA3C637C08F42C50B0
          20952B578EAAD7AC219D379D054F26140A2E5FBE247B1D3D249075862C24EC75
          A59F84331A5519033F09274671E5E1E363A8FA8A6CB632BC0EE5CB5770496133
          737817080502BA972D5D46FF8C1C4917F9A20358B2A0B99550FCFCD350A9E0A8
          100A53CDAB600286296AE0A04132A1EF3A20D4B038CB79915097400ECF5BE38E
          32100AD46180B9B95193264E271438BC08BC1937660CEDD8BE232678E93F2B60
          08EEC3B6461A67EB36ADA5E00E320CEC21031070FD3FFF82D632911121EE8184
          22D2402890B2DABE63479704659A0304083A20A276015C53507A1036D80F38AC
          4A8AE7DB2E115B848C62E2352EA5ED650856841040AE7FD162C5A9E607352508
          534D9F0E5BC776946FA7E8AB81E060511E26845374CA1E138A7C79E9F301FDA9
          7AF5EA4E7D07CC298AF8E0F60521896C00084ECCAFA40C9B9863B53117312E0D
          43AA2280626609132514BF3C485BCD5AB5A85CF9724EF7D3631CE3C68CA5A953
          A2D33581B8260805646BAAD4A9A859F3E6429CF3E4C9E3D4F7B0659E4E9E3C29
          968A5D4CA2D115F9F1A3C7BCD79F45D705218A21D16AD7E18DBD6E4809862CC3
          C50805CB92254B2A45D94A952D23FB0B01D8CE6E33600D77EFDEA1C9132749F1
          35A4F52732412814F7232C269DBB7691D2DF5A120AE0F2E52B529A1BADCEF1FB
          F8F1A365A1A9B740B613F475E93265A877DF3ED2A5580D1C2214C386FE2CCAD5
          160BC5575F7F4D1D3A75D474225D01582830E615CB96DB64A140FB62A42D3A9B
          5000D8C423FEFC4B5218C3C39FCB81B3D81DF0C54B2A59A614F5E8D1437CEAD6
          4AEA9A022C1403BEE82F0AD3D32D1405F876DEB643076ADABC99668402C0FAA3
          C700EAEA1F3B7A4C2A5A1E3E7890AE5DBB26FB02BB052E11B97239205B405C13
          3369C8952737952C594AAC12A86D913A4D1A97F4525008055C6DCB962EB56AA1
          C89B370F7DDAFF0BE9B7E16C8044DCBD73573240F6EEDE45070E1C9062637007
          1A8B3467C45860DC7019A1AE44507030952D5F9E0202FC297D860C4E276D0008
          C58471E38550D862A168DAAC996471694D289439421C112E57A8AEB973DB0E3A
          72F488A4B84B86910AC26C0958031067D4B4F0F7F3A7D24C2460694D9F21BD4B
          64AB2D8085028402DD3E6DB15074EAD2993EFEF453CD090548CD9953A7E8F7E1
          BF8B653992C99E3972A758284028506E405342B168E1425ABD72A521D5270E99
          9A276C2A304A74A243A0CCBB0E6459ACE2311FD8B75F147AB4ABE1CDAFC18CBE
          7CF9420AE954AC5C59EAF9ABED38682B9073BC6AE50ABA79E3A6A1B08F69058F
          7782DF3779CA1462CE02AB475EB83DE39F3665AA54EE441EBF27120AE51067CA
          94992AF1FC43F8381A28672F7073C62D1AAD966FDCB82E8567F0FB9BB76E4A8B
          68EC212806A930882255F826A3C3AE14E9C2FB239F1C96A574E9D2498C046A8B
          E0836EA6B972E5A61C39B2BB7C5E71635ECE647AFFDE3D6FA4FD19E3D5AB2821
          4CD8FFA8C7804039572132F215DF8C2F8AD5020591AE5FBF2EE677FC8A92F561
          6161128311CE720882F4EDB6E322FCA25E4B7125250D5B2C3E7C5E51BB00E99F
          30AB636ED18C0C7D20502C4B6D0AAB1AE076BF61DD7ADAB46913DDBF67BE8D38
          642B6EBE0808AD58A91265CC98D165EF640BE07E42E5D62B57AFC8FC634DB0D7
          B12E901B4A4D0971CF11BDB90E066B44CC1A60AF630DD2A69535803502FB3C53
          E62C9495D7016B903889FA0B913381F1A0870EAAB9E29C9BDA1362E1E25F7D12
          F850D56A55A5A78F3B007DBD71FD06DE531B653DCCF5A3C11949C0FA3A7F8102
          62E9CCAD92A4DA4D28F06DB8ADA2B21CB4959719C58281C05C97853743FAF4F6
          E7667B0A702090971D161A462F235E9AB708F0B8C158515E19374657DD90E1FA
          B8C537E17B2C3CA38B599953F05EB24E28010D069A2B776EBB6E57D1DDFE2ECA
          0DD1D1287B5741D9D2181FE63F2D0B254F79CF1BD76F481F8ECB572ED3ED5BB7
          C59281BC7198895FBC7C2165BAA30C1616A5F111AC0DB8214380A64C998A1575
          4611B079F3E717A5ADE5BC423963FF87F2AD54D6DFC47E93F9E77FC3FEC7ADDE
          95A97B6FE3310B79141EBBC4C44D1419481BFF1D04FE0B3E2B109811AF2263AA
          5A62A728752994794603B71429524AFD02BC3F9A8FC137AFD51E821242775358
          B870DE0053CF16D9CAEF9D86092682439D5D09D211600F5C66F289C264288875
          EBD62D2677A1926EAAB8FF94D2D8805297024A1985C712254E22FB0664227396
          4C94274F5E21769E728E01103FAC1174A05299D3D43C00C88641B65D263BABA7
          3A039873584941B463ACA46FBF2F32A8781CB8B8C01AA4F6226C37A150262B26
          ED872CF76AF054E563EFB8955F4D8D5BF93B35FE7167BC93A5A544E548FC5FB9
          BD3B123465ED599E022DE75F0D94A256C6859760A180A0855FFCA5213512CA02
          1505E1D680B243811A259A5EF9B803B6AEBFBBE65F892F897AC5F31BF52AA680
          18C8C48BF017F42CFC794CFAA997A14813C867422613E2C6312AA8E4AE793696
          31B6CCB3A7ED71054AD12FE5833578F93282F7F933A94A8ADE2940BCB871A482
          26DCB0F151CBC5B0D7DDB906D610635521EB7D8ADEB63CBA13B6141AB4774F39
          442874E8D0A143870E1D3A009D50E8D0A143870E1D3A1C864E2874E8D0A14387
          0E1D0E4327143A74E8D0A143870E87A1130A1D3A74E8D0A14387C3D009850E1D
          3A74E8D0A1C361E88442870E1D3A74E8D0E1307442A143870E1D3A74E870183A
          A1D0A143870E1D3A74380C9D50E8D0A143870E1D3A1C864E2874E8D0A143870E
          1D0E4327143A74E8D0A143870E87A1130A1D1E0269A7E6EE97D0A143870E1D76
          C281F6E55174E7D133BAFF385C5ACF92461D3581F4291253129F78749F9FFF38
          3C82A2A25E6BF2FCF7019843B46B4E9A303E25E74F784424DD7BFC9C5EF11C6A
          DA09EF75F4F37CE2C7A554497C28A90FDABBBF7B6BF8EA555474EBF1F0707A19
          11211D15D10218FB111D12D1BD122D9913274EEC911D1375E8D0F17E00B2E7D9
          B36714CEB228E2658474DA15396BE8D88AAEBA3E3E3ED259D755B2DE6E4211C9
          2F3F7FF7195A73E412C58BE32D4ACAD588E067A20D778B3205A870D6B4B4E2E0
          793A74E90E3D635211278EEB9FFF3E007398D4273E05E5484FC57365A4ABF71F
          D3B283E7E8F1F39794206E5CCDDE038A386E5C6FCA9E360555F5CF4E01D9D2BA
          7B6A6C86D27EFC41D803BA72E50A5DBB7A856EDDBA4561FCE7674F9F52446404
          936C6F69C79C22450A4A9F213D65CB968DB2E7C8412953A61492E1AE36C6103A
          B76EDEA4478F1EC938BC59D024499C8452A7492D82464BA05D7BE8FD507AF0F0
          81FCD9DE3981B044EBF124499248FB6BA5C5BBABE618F386F9BB7BE70E3D67E1
          9D949F9B266D5A218DDE0ECA41CCC94D5E1FFC0AD19C346952F2F5F5953DE34A
          603C782EDABA631CA952A5A2E4C9933B349E972F5F526868289F8B30D9778ECE
          8D39609EF0BEE9D3A757FD0CBCDBFD7BF7E432F0FAB576972A3C07EF9C2E5D3A
          879F095984715CBA78892E5DBA28EB08D914CE7B087B157B2731EF51C89E0C19
          33B02CCA4E59B264A164C993C95971E6981D221463D71FA179BB4F537C560C71
          3520142F235FC9E07B550FA662AC0C67EE38493B4F5F6765F882E2EA84C22660
          0E5324F2A132F93353C58259E9C2ED309ABEED04853D0BA784F1B42314914C28
          E2C58D43F932A6A68625F252A9BCBEEE9E1A9B70830FEBE18387E8E891C374F9
          F2155688F7E9D1C387F4F8E9137AFEEC39DF0C5E8AF0F46242113F7E3C4A9830
          2125499A8492254B4EA9D3A6A11CD9B3537091A2141C1C4C2953A5D4FEFD6FDC
          A07163C6D2B1A347281EDF58E2C4894B993265A27A0DEA53C99225357B0F889D
          8B172ED0CAE52B69E7CE1DD19633DE0F64A3343216825E066B106E5F98D32C59
          B392BF9F3FF9F9F9519264499DFEEE50F67B76EFA605F3E7F3182E52507010D5
          AD5B8FFC02FCE516E808CE9F3F4F13274CA48BFC2B1472F69C39A971E3C6BC67
          825D4A2A76EFD94D53264EA6EBD7AE51C1420529A46A352A55BA94EC5F7B0192
          BD66F56ADAB861A358F1E2C7736C6EDEC66BFC8FF7CBEBA8D7FCBE55A8559B36
          AAE77FFDBA75B472C54ABA7DFB96FC1C5584C4580FDBB86FF1CEF83FAC9695AA
          54A6264D9BDABD675EB12C3F74E810EDDAB993CE9C3E4D776EDF61721E468F1F
          3F8E9645069224D6097E1E2E0CB83C8048A465029C33572E2A52B40805040452
          52279D13070845144DD9728C96EC3BC78A415B42D1B9B23F05E7C840F3F79CA6
          3DE76ED213BE5DEB84C236600E93274A4025F2F852D97C99E9D2DD873477D729
          7AF8EC05F9B88150E44E9F92EA14CDCD043183BBA7C622AE5CBE4C470E1FA6C3
          878FD0A18307E9D8B163A29C4120E278F30D395142B92143A9E100E366101EFE
          829E3E7942CF5898E216012102E51D101848C58A15A7E0A2C1E41F1020560C2D
          10CEB7CF6D5BB6D2378306D1FEBD7BE5D602A44A9D9A3EFAF863EAD2ADABDC58
          B400C4CEA1030769E48811B470C1028AE2FD10F53A8A5EBE7829EE546B00618B
          89BB310876BC3BE6324B96ACA214838B14A162C58BC91C63EE9D0508ECA58B17
          D1D02143E9E8C9131452B112CFDF275429A4B2430A183870E0007DFAD1C77490
          7FC59E499F2103D5AB578FBA76EF46F9F2E777D97A2C5EBC98FA7FF6399D3A7B
          86CA962A4D9DBA74A1868D1A32114E66F7CF04391A37660C4D993C859E3C7A24
          E7027B308A09B733803DF4EAB5D00AEADEAD3BFDFAFB70D5F33FFADF7FE9CFE1
          BFCBBBC24510D7DBB25B12DAD29B750D2C62710D96465C209E3F8B3EE3D66EFB
          51785FFEC00A84F3F6DD0F3FD8B5672E5EBC483BB7EFA0ED5BB7D29E3D7B849C
          C3D58139C6B9862CC28501EF13C9C40224F809CB2258A0E09285F5346BB66C4C
          2602A868B162422CFCFCFDE5BD1C814E2862197442A10E4F9F3EA5D3A74ED3AA
          952B692DDFB62E5DBA2487D2C727DAF20073377E4D993215A54E938692F2EFE3
          F24DEC150B9727AC78EEDFBFC79F507AF4E831FFF99128237C7FB2A4C9E4465B
          AF7E7DBE5D8550868C195D6E6EC5BB4F65E10E057EE3FA75213F10821001CD9A
          37A73E7DFBC88D580BB32F9E09823666F4685ABC7091C461A548958A05616221
          6856E1E5253C02C2EBB5C10505A1293EE4E7E1424E60E22D5EB204B568D58ACA
          9429E334970E04F38A65CB68F8AFBFD161BE2156AD568D7AF5E943152A559439
          7504470E1FA22FBF18C0C4F5B0DC96A1ACD2F0BEEAD0B913B569DB56CCE4AEC0
          F265CB69F0C08174EAD4292ACD73D5AE4307AA5BAFAEB85CEC0594DEE4891369
          C6B4E97216405C93F0CF8BE724D28A3D04E28E5F1B346A44FD3EFA5035715C38
          7F01CD9A3993AEF17978CD736D2DCE096B02F7C8632648CF0D2E053C33798AE4
          B2F620C69680AF07F0B5F51A34A06E3DBAAB7A67EC8733A7CFD0DC397368D992
          25728EE3F07C8208804CE303F71B6411888AB7B797108D870F1F8A6BE7C18387
          2C831EF17A3C61D9F68C22225ECA3929C2E41B7358B152255E27FBF7984E2862
          197442613BE0975CBF769DDCDE0E1F3C288712C20407356FDEBC54B254290A0C
          0AA4ECCCF493254F2E3782B8F0DDF35990DB13CF35CCD68811387FF61CEDE59B
          04CC9310B4100CB825E0065AA37A756AD6A205DF40F3B9743C9B376DA29F7F1A
          2AE6510846DCE8E1678D60658C9B4ADB76EDA86E83FA0E2B455B80F9397AE408
          8DE51BECBC3973E599B5EAD4A12A2155C4772F5F136549387B491C36A417E638
          2C2C94CEF21C1F61057FE2C409169C0F648CF85985FC0A53878E1DE9835AB59C
          F2EE4F9E3CA595CB97D3EFBFFD26A428A46A55EAD9BB3795AF58C10984E2300D
          1CF0A5100A28B768F79917E5E6FDD691C7D0B47933975891562C5F41DF7CFD35
          9DE6BD51BA74696ADBBE3DD5A95B470880BDC03E9F3269124D9B325588749590
          10AAF9C1079431630689DD7186A5420825FF277396CC942F5F3ED53114D7AE5D
          A3CB972F8B85017BD2DB0A994E9830115DBF7983162D5848FBF6EE15029B3B77
          6E6ADDAE2D152A585062A82CA954E55FF09E993267A63C79F2D8FCCE483E3875
          F2244D9F3A8D962E59CC1795FB425060F52CC96B56AE7C79CA5F203F254F968C
          E2F1A50696142FFA7FCC17880548C5C91327C5C5B56FEF3EB1B2E2E95867BC0F
          2E388D9B36919F690F744211CBA0130ADB70F5EA555AB562252D5BBA545C1C61
          A1A1C2FA8398C9E3B6EBEFEF4F39F8369F256B169B6E18B0745CBE7489CE9D3B
          4FBB77EDA22D9B37B3023C4B2F58A12358B346CD9AD4BC654BF2F3F77349F01A
          9E3F73C60CFA75D82F72BB0A0C0AA214295308D1B9C78209E70AA6F52F59A9A4
          D220B6C39850CC99355B82297BB1526EDFA923A5E19BAC1A40E9627C77EEDCA1
          6BBC6EF02BAF5EB9927FFE51F18B83E8D5A95787BA76EB46050A1512D2E7085C
          49280E1F3A4C5F7FF925FFDC2372BB7C4DFFBF8997AF5081BAF7EC49254A9670
          7A3C852B09C594499325E8138415F3942B772EA7BEBBD6406CC8AFC3868955E7
          2113D7A2458BD24FC37EA642850BBBF4B9B76FDD1117D2DC39B3E90ACB92A44C
          968B172F4E55AB57A3E2254A32E9CC2D3112D680B82FACCDE9D36768EBD6ADB4
          73FB76BAC9C4027B2C67AE9C54BF4143EAC0E7304306F532592714B10C3AA1B0
          0E04372D58B08066B1023E7BE68CB82F3267CDCA82B6148554AB2682DD91B887
          0B172E325959210161C758A9DEE55B436A56A2B8BDB5EFD88182838B383D8316
          CA75DCD8B1B470DE3CB148E0C60EBF2902E6B66DDB469758C0C0DC39F8DB6FC4
          97EAEA588AFF108A4489A877DFBE2CC83A394C681E3C7C488B172EA499D3A68B
          091F168CCC7CFB8215A85BF7EEE2A272045A110A9F843EBC0EF1E845F873893D
          48CE7BAE1AEFBFEEBD7A8A85CC99D08250B4E39FD9AB6F1FCAC104FA5D0688EB
          2F3FFF4CCB972E134B1808C5CFBFFE42050A1674D9336109C1591DFECB2F72C1
          819B02CFC33AD5FCA0A6DDEBB47FFF7E719DE067C3728900D1DA75EBD2E75F7C
          4159B36555FDF3744211CBA0130ACB808058306F3ECD9E358B8E1F3B26FB0D4C
          BD7EC386D4AC7933B1263843D93E7AF88815F956F12F6FE35B02B2A6A0F4FAF4
          E9432D5BB7262F6FE7328AA953A6D2782614E7CE9E15A5F7E5C0AFA86EFDFAB4
          71FD06FA77D43FB467CF6E2AECE7476DDAB5A5C64D9A483A9B2B618A50200E01
          8422B5033E5C0548E19D3B7B368F6D14DDBE7D5B6E5F8875F8EEFBEF295B8EEC
          0EC589B89A500C644281D80CC41C60EFC10C7FFDFA7549F78555AC1D93CE868D
          1A499AA4B3A09585028422278FE15D06F61308C58A65CB6308C5D05F8651C142
          855CF64C10E3F163C68AE5EDFA8D1B1268DCBA4D1B3EC3F52463C35EE01C220E
          63F1A245349FE51ECE7DE72E5DA84CB9B276ED659D50C432E884C23C1064B563
          EB361A397214EDDDBD4B6A7640C9B76205DFA84963CA9A553D63B704DC3AD6AF
          5D4B73E6CCA5DBB76E51854A95A8093F276FDE7C4EB55040E80DFD7108938A29
          923E963F7F7EFAE4D34F29A45A55BA70FE027DD57F00AD59BD4A5C3A254A96A4
          4FF9761210E0EFD2B9364728DA77EC4869D2A8737998036E72C359E9EFD9B55B
          9440B1E2C5E9B3CF3FA77215CA3BA4F85D1D4381F538C8EF0E4251BA6C19316B
          C39AB57AE52A09BE43B647CF5EBDA87E83064EDB279AB93CFAF4A65CB9DE0F97
          8731A170B5CB631DAFFF90EF7FA0F3E7CE8985B1769DDA34E0ABAF9C66EDC198
          E08AC5FE2AC5EB6F6FB6874E2862197442611E48051DF5F7085ACB4AFE0E1FB0
          5C79F25083860DA95D87F64E27130A50C3E220DF461F848589AB033119CE04D2
          5AF7EDDB477FFC369C56AC5821351A90FB0EF333FCA5C8571FC6B7AD7973E648
          901782B1104751BB4E1D8AE7C2FDA005A1B873F78EB83DF0F34F1C3F2EC19918
          376EF7204FF642134271E0A0D40BA8C7FBAF4BD72EB47DDB361A3562A4B8A610
          D008D747B71E3DA86429E7D40ED10985ED7007A180C5F4DB4183A5501802B95B
          B66A451F7FFA8953636910708E0857476AA9E8842296412714A6F19495C48C19
          D3E9AFDFFF10C59A20810FD5A859833EFCF8E398EC0BE4BB7BBD63E5C111D53D
          71FC049A3F6F9E288BFC050AC8CD06815C3E091248F4376EBFE3C68CA34D1B37
          48DD01A40CE293CD0E1FAAADD08250C0E2B461ED3AFAFBAFBF68E7CE9D629969
          D4A4110BE3D694398BFDC44D2B4281580F10DACFFA7F21FB137305370E94330A
          11D5A95B57E60C55581D4DF5D50985EDD09A50E0AC4C9A38917EFCEE7B4959C6
          73E0EE68D5A6B5C385D49C0D9D50C432E884C234B66CDE4213C68DA38D1B3688
          922D5AACB8582620545D5DF6D895408AD86056143B77EC903444D41818FCDDB7
          9262A700A57A47FCF5374D183F5E6A0404B380ECD2B52BD5AAED9C344B53D082
          5020FB03E346AA2C52663166F89CA1D8B265CF6EF7CFD59250D4AD578FFA7FF5
          A504E16DDBBA8D46FDFDB7589C90C20C828434D226CD9A391C4FA1130ADBA135
          A140FAF9C40913E8A71F7F946C26C44FA02649F3162D285E7CCF924D3AA18865
          D0098589776102F1D71F7F30A198C002228C12B052406012AA13A65699C2E849
          408CC6DA356B68E8909F98589C90A870DC783B75ED4CA953FD7F5C085844C1AB
          BFFEFC93EEDDBD4BF11224A06EDDBA8A75C655644A0B421115F58A7680500C89
          261450C00D1A3594DB5D16075C585A120A44DCF71F3080D2A44D23B7D335AB56
          09F93B7AF4A8CC59A1C285A84FBF7E54B94A1587AA81EA84C276684D28703E31
          873F7EFFBDD4F3406078EB36ADA97B8F1E52ADD393A0138A58069D50BC091C56
          14B6193A6408CD9F3B4F4CFE79F2E6A58F3EF9586A43BCCB3873E68CB83B962E
          5E2C75359096DAEFE38FA48FC8DBCA07818B63FEFD97366FDE4CF7EEDDA3264D
          9BD0C79F7E2A73E18A2EA99AB93CD6AFA7BFFFFC4B4A14FB070646C750346E24
          D527ED85D684E28BFE5F505A43D60D8AAD8D1F3B8EE76C169D3B774ED297F1FC
          2EDDBA4999717BA1130ADBE18E180A54C6FC063114F7EFCB5981E5EA8B01FDA5
          C2AE27412714B10C3AA17813302122D362FCB871B475CB56094A44D05E1B167E
          B9F3E476CB3B390BC893FF63F8F098C8708C69C0575F9A2CA77CF7EE5D4997FD
          67E448BA72F90A05150992F45594E44E92C4B1BA0DA6A04950E69D3B3463EA34
          9A337BB6DCE8E1EEF9F4F3CFA4A2A0C76779C4108A3A4C28FAC7100AE0DCD973
          52B27CFEDCB952C61D7387F2E2B0A8D95BE1502714B6C31D8462E3C68D62693C
          7DF2A454F50C080AA2F61D3A50B51AD51D22C7CE864E2862197442F126A04827
          F08D6FD1C28592EB0D3FFBE72CC06BD5A9EDD486525A03E6F171A3C74840E24B
          563AB9981C75ECDC5984BA29C052B373C74E1A34F02B3A71EC84F4D4A8C28A72
          E0378329B39D4ACA12B4201448BD1CF6D350DABB772F3D79F4986AD6FA40E247
          1C0D627437A1C05A6D58BF81268E1F4FBB76ECA0A752FE390F938A964C04DAD9
          D57F432714B6C31D84E2C2850B328F4B162D929A245817C82AC451D4A85593D2
          A5756DDD185BA1138A58069D50BC09B83BBE1BFC8DF8D821F48298F9FFFCCB30
          0A0C0E76CBFB3803E868886E9563FFFD9789D22229C4D5A87163EADCAD0BF9F9
          99AF2F81B9809244FF1214BB419BF5AF9950A067497C27077FB99A50C03A317B
          D64C265563A5F153BEBCF9A86D8776E2F270B423A8BB090580A04C58A0605142
          D3B7577C9E8A162B4A3D7AF5A2F215CAABAE23A0130ADBE10E42813E1C08C6FD
          FD975F69D7AE5D727E5052BE40FEFC523B061D43038202286BD66C6E9D1B9D50
          C432E884E24DA03E01DA45E3168B9B5DD972E5E8DBEFBF938A84EF2A904F8E9A
          FFD3A74C15A18E06592864D5B24D2B56DCE6150D02BED6AC5E4363FEF9478219
          F3E4C94B2D5BB7929C77DF4CBE4E7D475384A21F5AA877EDCACAD0FEAEA02053
          D7AE5CA155AB57D3BCD9B3E9D8D16342209AB568CE64A203E5C96B7B332673F0
          044201A06FC9A4091369C1FCF9420651E5B00CEFDFEE3D7B889253032D0805CA
          BD2386C75EB78CA7C01D8402C0F9449C175C7808B2468C10CE11E2BE50A5133D
          5EF02B8AF1A5499356BA863AD27EDE1EE88422964127146F62E7CE1DD4FFD3CF
          A5D4315209ABD7A849FD3EEA279DF7DE5540E07D3B78B0B466863245ED09B871
          2A55AE64F57B513913D1E4E8859132552A6922860055C41F3813C68462EEEC39
          F29E5DBB77A7D66DDBAA2FBD8DCEAE5151D2B30381A8EBD6AC6562B49A2E9E3F
          4F2952A6140B0B5C01889D70466B764F2114C029562CBFFF369CD6AC5923B758
          F8D35BB56D2359009933DB5E6B430B420162DAB54777A7F7F2503AE7BABAFF8C
          0277110A00F308B7C7DC397325360A962AB156C48B272EDA444CC6B367CF21DD
          83D1080F04DAD7D79712336187452341FC044EEF13640C9D50C432E884E2FFC0
          D65FBB760D0BD2C174FCE85139800D1A34904E7BE99CD827414B48F9F01D3BE8
          8FE1BFD1E68D9B4578D7A9578F3AF29872DA606A8652FAF38F3F2498F1FEFD7B
          943C454AEA3FA0BF941FF77662B6874228C68D192B376C084458878AB0704E9C
          24B1F245167E024B4543FFF2888897141A1A26F534706B474B6A9432C78DBD7A
          CD9A52A2DACFBFB045EB8C1A7812A140AD8D756BD74AE3B7AD9BB6501C3E5358
          73A406B76ADDC6E6C2472E21141798504C9E4C33A64D134588D2E725CB94966E
          B25E4AEF7907006B14742388AF5F613FCA5720BF5308A335B8935000C8F4417B
          FB8DEBD6D3A64D9B789E2F0899466C0DC815DC5DA9784E92254F2E56D774E9D3
          49FF145C2C0A162C28172757C587E9842296412714FF474444840852A48CC2F5
          11101048CD5A34A3162D5B4A1F85771168438C0C80A54B96D0D9336729283898
          BE1830802AB0B2835BC116A07605521311570212D1866FBC5DBB76A39C4E6C3B
          6D4C28962C5E2CE71ADD34E1EE88E31D47AA925AE613FFAF598A6EB008424559
          62085614812A5ABC98A4C9C22A81204C67C2930805F098C78E0A9A70735DBD72
          558270CBF2B8D195B472E5CA36A5FDBA9250A06B2FCCF550FC208BF10C960407
          F904BD8A7A45DE5EDEA22C514E1E73E5A83BCB16B89B502840276434933B7AF4
          889C759465BFC1E71FE4ED35930B00530CAB45C68CBE720ED042003558E0D2CD
          9B2FAF04763AB3D68CDD84228215C2840D8759A99FA1F8AC18B420142F5870A0
          F35E8FAA41AC8032D2AC9D2769E7991B3AA15001CC618A443E543A5F26AA5830
          2B5DB9F728D6120ADCC697B35040E740F824519F0191F2104E107EEF22F6EDD9
          43DF7DF32D1D3A74486E2C95AA54A1EF7FF881B2E7C86EF3CFC04D1F375E6489
          E006ECE7E727C192884370168C0905C80FFEAC14E9F132FCBB4518DF44E1F2E0
          F7440A25BE0F9689AA35AA539D3A75A8408182724373263C8D5000E8223B7DFA
          749A3F67AE04A4C2775EB17225EAF7E1477C33CD6F9554B89A5080F0BD3137AF
          5F93837C423AF482404029A2AA6DD366CD6215A150805601870F1E12ABC599D3
          A7E8C6F51BE20A0189C30705EE50BC0FA41DE703170B582910C88946607E7E85
          C5C56BEB85C3121C2014AF68E6F693B4FCC0798D2D1444ED2BFA5370F6F4B470
          EF19DA77FE163D09771EA1C06C6042BC0C9F77AC75835588852261022A9A3B23
          95CA93892EDE79106B0905141084C2B0A143E904130A6478B4680D42D14C4C86
          EF1A505363D18205F4DB2FBFD2952B57C47F8A56E49DBA74910248B6024464DE
          DCB9927209E504DF348233D103C4DE2E846FC3388662F1C245A20870734A9721
          0325E0E7BD8EFE22D3DF1C7330857A88850263BF1F1A4A0F59C02B3E65084958
          28EA35A84F850A15729A39DC13094514CBE3FD070E4813B8DDBB77CB2D351BCF
          676326C7A825628D50BA2E866232CD64A203C586FE29197D7D2921CF914DA4D1
          0A1037E3857DC33F17D6A8CA552AC70A978729C032870B123E2014A74E9EA493
          FCC1AF972F5D92F7C4D78058E07CE34C8340807806040652BDFAF5A5653902B8
          1D81DD8422EA75145D0F7D42771E3E6361E0A549D3A4A8A8D77863CA992E05A5
          48EC43D7421F53E893E7A29C60FA72185ED8A4AF0D3F8F280E6F566F0D36A896
          80DF311E93AF1489130881D871FA062DD8738A1E3D7F19EB08056EB52B59900E
          E11BFCF1E3C7C9CFDF9F6F394DA5A09327158BB115E8968A025DCB972C95FA1A
          B56AD7164557BC4471D5016B07F6EF97EE96E87289D6DF6894F6E9E79FCB1C39
          C3446A4C28E6F1AD1A8A18CAAF66AD5A9422B9AD91E9D18422CA109009450F7F
          F2EEDDBB68EBE62D52463C7BCE9C1294094254AE5C39A7CCB327120A209C09F2
          DAD56BFED7DEB58045596DED55C020A2E58D0405455241D0F068262A79E9F983
          D4047FCDBCA5E728667532D34A4B143D65A6D6A9BC5FF296099AE51D538FD704
          442E0ADE5050505114450512111490B3DF3533FD1C7FE530DF373332B05F1F1E
          1F7D986F66F6F7EDB5DEB5F65AEFE25652900A14E241A6F9DDBFFF9DFA0A5255
          5E046A4A4211FAD34F4C28A003F2BFFDFB73978731ACAAD6753DC505BDC84299
          6BCF564642F1304028A1787BEBE62DAE85C251D8D9B3299474F214A5A6A56989
          B78E90E9BB442092D55B103357151D6E8A09055E76EB4E21DD16912D58A1D9FC
          6E29D2F625EC9034C88C08E7C86446E5FB63114058E068EBD7B2E3F7C811DFEF
          EEFD22EDF733D3D7333570B7AD045BB2B7B5E17B1679268336C6A6505E61F523
          14C0FEFDFB2924385838B793E4EEE121987A20B72E6244B0A561FDCFEB69C1DC
          B92CB38DE82D282888C67FF289883A0C6F1D83C4EFB6ADDB68C1BC7974EEDC39
          7A411089818307D3D0E16F51DD3A75557FD6B28462FDBA9F598D73FCC71FB384
          748D1ACA0BC6EEE6DFA5C4C404BEAF7B8573459486C244CCF0C07C160C56521B
          C5565642A1FD6C7768D5CA55ECC471A60E22D9B55B3756D1ECF1CA2B8F7D9D29
          09053A3DE0E0468E0AA271E21E3B59E0DE2A0B4B20140F03C5DA698248E06817
          FB39E54CB2D81BA7E95AE635CE6A2043E8F6BC1BD78F81D837746CA82848574C
          284A4A4A69D7F10B742825839D3A9C94A9A17F8707BA8FACCD7C3EA58B53D401
          CB705F38396F1707EAD8C2896E0A3291703E932E67DF212B264C558352C091D7
          AA61439E8D1B502BE706947CE526FD1A9342B70BAADF910700B1984F3EFA88CF
          209D9C9CD839605CB48B8AF1D64F0279C260CFF9EE7B5ABA783117526A23D3F7
          B8554F298E1E394A219383E948FC118E627C7D7D29786A08B56CD952F5E77D94
          0EC598B16369842041F5EAA9272C30FA90A6864E039405EB8BE81583D1C68CFD
          806B2CD4A032130A00D2DCA85DC0BC0F100C8D8D865E0FEC4363C78DA3E6CD1F
          2D276F8EB651888ABD2FD6DFD86DA3E68625128AB200813875F224B75647FC7E
          90354CEEE4E5B13C7FEB366D68C8B0B7A87FFFFE8A8E3F54D55084469EA67033
          767998122029C84A747177267F6F57BA967387F6275DA2D4EBB94C28AACAD107
          D750D8DB52C7E68DA873CBC6D5BACB03389B72963E9D3081620E1FE6C2359FCE
          9DE8AB59B38CE234CD058C37867A1E867BC1D1D516CEBF779F3E14346A1479B7
          F5567C5D1C75C069C2D9A07B04C56F53A64EA557FDFD540F0C3387F4369CE3EA
          553F8ACFFF1B47EBD0D218FFD178EE8050A39659D909C503B1B722232368E992
          A55CA48BF476D366AE3CA30684ED51A3CEA55266C561E98402C0712F8A390F1F
          8AA68D1B3650ACB01F28E444617417B14FB0CFDBBCD0C6E0EBAA2214AB0F9EA2
          2D71E7C8C6A68A108AFB25F4722B17EAF9173726147B4E5EA4739939C2785621
          425154C2C73A3E824CBCECEE42E937AB37A1B89271858B32D1CB0F43814DF4E5
          CC99BCA92C252B8534FFC2850B3922BD9C7E89552D8385737863C01BAAAF0D91
          A845E2DA98DA89B36FD49760C8589326EA3238E6201428408B160613F7F7C0FE
          FD1C9DA3F80C334D0CE97A7918959D500070E0FFDAB98B162D58C0240129ED96
          1EEE2CCDFDAA9F1FD57928FA9484A2E2A80A84420F7480602ECC8A65CBE894D8
          8FD0B8407613D9AC3E010154D7C06CA145E95098124C2884B3F5F570A6D7DABA
          51A62014FB4EA553EAB51C3ECEA9328442EA50FC0772B27368DDDA30766A68BB
          C239228C2E665F40CFC01200C33D2D64AA70FEBBC9CADA9AA577A13AD9A1C38B
          EC540DC7FF3DEBE9E917296C4D286B52A0CE01C55B63C78FA357851355037310
          0AE046D60D9A26A22D287FA296A275EB3634796A08F974F2517C4D4B2014008A
          52972F5BCE1D3B2856856A28E63E8C7E673475EBDEFD3F08B324141547552214
          000A66437F5AC3EDBDA8B180A89F9FBF3F05BD3DCAE0EF2409850E9250544F42
          81D6511C77209243348ECD84FE7D1407B6B38001618830F6EDDD47F3E6CC6167
          04A70F2700019B3A759EE5D4A6A128D5110A44B5C5C545EC1850BC45BA1E7610
          8A7704615173EC612E42912F9CFF82F9F3F83D504BD1A871639A259C819FBF9F
          E26B5A0AA100504FB170FE7C9EA68B4E181CF5406765D4E8B7E9F932F5149250
          541C558D500049A79268F6CC99F4DBF6EDDC320FC97DEC73433BA324A1D04112
          8AEA4928F0F8A3BD0A6A99EB42C3F80C111D1EE838183274C813F94C8600B337
          A090B873E74E118D67B1A46ED9C8B3B4F481E16BA223142877B6B27A9A4909D6
          097A0F28828694356632B46AD54AB19090B9084541412185ADF989A5C44F9C3C
          450D1C1AD057B366723D81525812A1C03A43A279F98A15141511C1041A64137A
          2B6F8F7EE7CF51E73B7608423145128A8AA02A120A6429264F0AA6B0D035FC4C
          346FDE828BD3FDFDFD0DBA8E24143A4842513D09851EAB56AE64C77CF1C24576
          C888E2E024200E5599F1FBFE0334E3CB2FB9150CCFA8BD7D2DAA53F759E1E8AD
          04112856D5FE84974263C6C6DA860D0E080BFEAF798B163C7C0AB5144A073299
          8F5014D02FEBD651A8201489898954BF7E7DFA62C6972CF6A414964428007400
          6DDB164E4B162EA2F44BE95428D604226ED0A7F0EFF91AAFBD24141547552414
          381AFDECD3CFE847610731F30635469F054FA25EBD7A19741D4928749084A27A
          130A085B6133613C30DAAA9AB9BAD29B8306D388A0113C64A73222FFCE1DE128
          D7D0DCEFE7F01C0BA7464EF482775B61E0DA530D3B3BED7187CA7E6AB4A25B59
          59B3E21E449350098EAC4440DFBE34252484237E253027A158B67829AD5BB796
          52535359FC684635CA50E871F1226A61D6D0A68D9B78BC3B9E69482F8F1DF721
          FF7D401053E8B12427274B42F15F501509053257C1E2B94357148E4D9B8B406A
          E2A713B996C2104842A1832414D59B5080A16F0F0FA76FBFFE868D6F715111F9
          08C3FA9E88E28CE128CA03080C9C3FDEC390BA8423F171B462D90AEE2787F474
          175F5F7A6BF8302EB8B3D568546BB3E8818C4D6242022D9CBF8015347144F472
          B76EF4C9C409D4B1634745CA99E622147FE4FE415F4D9F4E9B366DE25E7B483F
          C3F8FBBFF69AE26B5A22A1809AE819DDA87374BCA0F606E4AA6FBF7EAC220A31
          B46982209E493ACD8402D927BC776D4928FE1F9E04A1C02043387DD4C0A86DD9
          7E14D022FE8F90A9B4FEE79FA95EBDFAD4AE7D3B269BBEB286421924A1A8DE84
          0240D11E8CDFFAB56B995438346CC8EDA3EFBCF72E0FD13105D22FA6D39E3D7B
          E8E68D2C260488162BAA9180015E3F2C59CA1A11701823843346ED477D233A64
          3DD0B38EB5591B16C6C72B1EEEEE3460E04026300D158C7A3717A1C044C6CFA7
          4EA3DDBB77935D0D3B72F770A7699F7FCE730B94C2120905A01F750E7D0AD453
          A0DE0645AA18AC052732E7BBEF282539993A75EA24094539781284E2D0A14314
          137D58D8A3CEF4928F8F5187A021788A8B8DE3FB0F5B846742DFE5D15A767928
          8324149250602B9C3E9D448BE62FE4A81FC3A650F18CC2A4818306F2463666A6
          020466D3868DF4CBFAF51CF5BFF4D24B346AF4681115F896AB81C1B2F7E2F767
          CF9E4DA1ABD7F03A367070A071E3C7D370E11C4C017408C4C7C5D38C2FA6536C
          5C2CEB18B46BDF9E26874CE18A70256B6D6A42012786563838340C7F737474A4
          EEAFBC4263C4FB787A792ABEAEA5120A00998975624D562E5F4E97D22FD17DE1
          4C9091707472A2E8A8287696EDC57D9584E2F13027A140A0909090C0937F6363
          62C9A753471A347830DB2235E26C659175FD3A0726DBB66E65028EEE1FECC580
          BE815C73640824A1D041120A4928787D84E38C8C88A4B050ADF642417E3ED90A
          27D1B55B57AEA9E8D0A103CB385BA9986E8BD4E5A5F4741E4CB679F3663A9394
          44361A5B6AD1A239BDFBFEFB34E0CD01E5120A7CC6DF0F1CA065C2C8E06F48E4
          223509ED89CE5D4C934901AE0B438AD1E8BB76EE124E358FF52E8205A108080C
          34F8D8E371D2DB109DAA5BB7E293511F071C01A12E00EAA1A7C5FAA2F6C3D3D3
          93AFDFBBCFEBAA06495932A10030D301440BEB8ECC13CECC515CAB9F5689B92D
          A6201490DE1EF3E15872757535DA7779123027A1C0512CF6C80AB1D7AF5CBDCA
          935ABBF6E8CEF336608B1C4420A1265B817D82E069FEDC799C9DC2BEC43126B2
          786DDB191E284842A18324149250E88142BE888307995444471DE20E071856C8
          71A33EC1BF674F56D4547296890AFBE8E8688E06E244C4812C050802DAB4D039
          81624714579607388105C200E01A18538EBA001CCB0C1A3488C98EA9A08F6ED7
          8A75C13035087FBD31F04D1A367C3879787818742D53CEF280918791DCF0EB06
          3A96984805770BB85BC5CFEF559A382998C5CBD49C435B3AA1C0D1C7D1A347F9
          198A8B8DA5BBC2A958EB086191781631CF41CEF2783CCC4928B04F705CB76AC5
          4A8A117603F60305B5E8B47AB96B57EAF57A6F6A23EE97125281392F086A708C
          89E70EFF767BFE7916F5FBDBC8118A48B724143A4842210945596073C5C7C5D1
          964D9B69DFDEBD7459386E3BE1F49A366DCA0617532BBDBCBCB8ADB4B188D4CB
          6B9F449471E9523A259F49A153C2111F3D1ACF0E1923C631C80B2966B431F6EA
          DD5B380E87FFFAD920428302BAE8438738938129A9FF98FE058BD098522E1C8E
          28253985E6CEF99E366FDCC42400240B59957EFDFB1974ADB284E2D7F5BF70FA
          1629F17E03DEA0FAF5EAE97EA79C0B94F99A985D51585840376EDEE434FED994
          149E618116C83BC259624C33142221E6D4B3572FC5ADAE7A583AA10058106DCF
          5E5ABC681117DCE25EE29E189F50ACA635ABB584028E0A35374D9A3465078874
          BE7A9472F131B22C20B8E690CB37770D05028898C3313CEC2E322282B2B2B2C8
          DEDE9E0718B6F17E81DAB66DCB0AB62DC45E843C7EF9E4A294322E5FE149A328
          B08E381821ECC929BA7FEF1ED98B35D44FE505B150B24F24A1D041120A49281E
          060CDE3161D8B76FDF4E519191AC51919D7D8B1D2BCE9CDB825408E38B880B85
          9030CA1A8D2D1F87E0B5C83CC070A33E028A85C78F1DA393C74F082291C56D9D
          B846EB36AD85E10EA4DEBD7B55C87843F9F1B7F0709A3B772E9D399D444E4E8D
          782CF5C71326503337D3477E38AE9937671EFDB06431677220670D55D10FC78F
          E3EF5F519425142027305EED8561F66AED4535ED6A3261287D508E697A8850DC
          2DB8CB861EEB0C47969F97C7C730CFD6A9C3025C83870EE5A30E381EB5284B28
          704F311BC3E884E26802D57A068422C024840240E60DD358D17A9C71F932676D
          F0DC22E21D26084580910805325A2014DEC2F1798B3D5347DC1310E9070A545C
          1F06EC369EA5F62FB66762A7A4E3C850942514987D81A307531765E2282A5690
          8AF06DDBE8707434656464F07105BE7BA3468D7808A057EB36AC1F81BA2FAD2D
          D268899BD81F45C5456C8B727373E842DA054A3C96C8CF18EA27608B50888902
          F48183077171B8524842A183241492503C0AD81ED078403D45F8B670CE0EE4E4
          646B552389D8086B8411439D454D11352072B0B5D55051513167390AC42686E3
          BD27C8051B50713D183D27B18151EF00D5C9BFB46B57614378421012D405ECD9
          BD9B323333B92B0453455FEFD347384FF3E865C0A82D59BC988E27260A2355C0
          934DDFFF600C7578B103595957EC2801EB0AE7B974F112DABA650BFFDBD0B659
          0011A9DE84C119E207C71BD0CE80E342260943D2901EB637029900EEE8481D9C
          0A08052AE2715C03C976B58402D7FB6CC2441E1D5FFB99DAD4273090822707B3
          24BC298029ACCB7F58C6ED82785E41965143F1B7A0200AEC1BA8AA86E2FCF9F3
          4C584028405EB037E0E070CFCADE37A5C0EB71BFF1F7D061C368CAD41093B677
          EB714DECBBD9B366D176610F4028504CFDF5B7FFE4CC8E29817B03E2B773C74E
          DAB57327DF3BAC2BFE1FEB0A526EA3B1A11AB65A5B544BFCE028AB4817D8C00E
          151416D0FD7BF7396B8A75B316FB0D64026DE00306BEC95D1D6A8E0355138AAD
          F1A9556ADAA86F2B67EAA923147B4128AAE0B4518C2FF72943287E01A1C81784
          42634642512C08858D965004546242A1078A102F5E4CE7943FF41F8EC4C7B3EC
          358AFD303E1C8E141B1A3FFA48AF58908AE29262DEBC4F5B3D4D758583736BDE
          823A77EE443E9D3A9387873BB9347161E757516C11D1FCCCAF66D2E5CB97D830
          F4090C6081A9666E6EFC1EE60004A256FFF823AD0B0BA35BB7B2C9DDDD8386BC
          3584468E0CE2347D45F027A1D05597970AA30827A33574BA5F2A6FCBE97E07DB
          12AF43C4ABB1B5156BFC2C39BBB850AB569E4CD49012766BD68C8FAB8C0538DE
          1DE1DBE9DB6FFE49C78E6B331463C67E40DD7B1887504C9AF8291D4D48A0DAB5
          6AF3FD9D044261820C85FE3E44454472A6282A2A8A728583C411DC5F478C1484
          2240909A67145FFB4F42219E136880D888BD51A473647C9355DA541C65E93314
          238246D2F419338CD6F9501E90A1F85A4728F8C84390FAD9DF7CA368DCB712DC
          BC7193D2D252E9C48993141713C3430DAF5EBD4A858234603D607FF476487FB4
          041B055B04F2815547E60936C3C7C787BAF876A1D68244E238576D3BAA2A42F1
          C3BE63B4212685234D1B0B2714259CA128A61E5E4D3962BE722B8F761DBF4029
          57B3394361554508C5BD62EDF87264627A7836A1B4EBB9141A9544B9F9856467
          8674A11E45E2F9D188E7C6DDA91EF5F771A74E2D1B3DE9A5A910E0F052CF9DE3
          F3F92B19193CCD32EB7A1665E764B3A3C191001308F1CCD88A48C1DEBE269FED
          3ED7D0919C9C1CC9B94913AEBD50D23A87AD8A34E5810307A8A8E8BE20B9566C
          C4FEC7CF3CA95E3D0AEF15720D0852AF28E8B3B3AB491EAD3CA86BD76EC27157
          CCA0E3BBC0301F39728452CE24E37F582EDC5030A1C01F41A634361AB2AF65CF
          95EF4D5D5D798DA1B5606CE0280B751AA861B976ED3ABF4F479F8E3CF6596D7D
          06A25F6801645ECDE49435EA63D06184E8DE54C8BB9DC7AD892078B7F36E9373
          63676E05C63D55B37E88DE13F9BA27C49ADD136B63EC67B494B4DCA49453FE38
          FA53BBFE1501F63948186C006A7758B7C1CF9F1A3A9A268BF438E4FE91CB7B27
          2D358DB39590C6475D16821C6424B0E60F1E6809069E251C83E008F0398706E4
          E8E8448D5D9CC9D3D38B5ABAB7349A58966242512258CF8EC4F314792683AC45
          046F65E18402CB705F44CDDE4D1DC84738B75B7985149F768D32B26F33993047
          B18F395024186AAD1A1AF2726940DE4D9EA3CC5CEDD14E7E61113B787301CF0F
          D26DCEF56A7356C8B3B1F1C598CC016C5EA421112140951169454CE87C4AEC07
          444BCF88080FB51218C864684FF7C328BB552BD3F358AA8B120D8D6EF09ACAF4
          3D24B4891F79472A803F17AA72AC18320F68EBCEB89CC1459BC8A8EA8F594116
          70248BE32B87E71A7256D4D14447688A09056A6B6FDFBD47F9F78AABCC71009F
          E3DA5893BDAD35159794D25D4E591BA312B9F2406FC4ED34D6FC0382915750C4
          A9327DB4674ED888C8D2BE868D58779019CB7C8E503C88A227FD544EFD968283
          C50FB207C654B6939090907814F4471B5C5B821FD265F05007A8ABB3308574B7
          1E8A098584848484848484841E92503C1295238D659EEF4995E0BB5697F59690
          9090A8BA908442424242424242423524A190909090909090500D492824242424
          2424245443120A09090909090909D5908442424242424242423524A190909090
          909090500D4928242424242424245443120A09090909090909D5908442424242
          4242424235FE0D9E46A6DF952FC6510000000049454E44AE426082}
        HightQuality = False
        Transparent = False
        TransparentColor = clWhite
      end
      object Memo1: TfrxMemoView
        AllowVectorExport = True
        Left = 156.399996950000000000
        Top = 3.600000380000000000
        Width = 153.600015260000000000
        Height = 38.399998860000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = []
        Frame.Typ = []
        HAlign = haRight
        Memo.UTF8W = (
          'PrecisionCabinets.com'
          '925-634-5552'
          '145 Middlefield Court')
        ParentFont = False
      end
      object Memo2: TfrxMemoView
        AllowVectorExport = True
        Left = 10.600000380000000000
        Top = 60.200003050000000000
        Width = 48.000000000000000000
        Height = 19.199996950000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        AutoWidth = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = [fsBold]
        Frame.Typ = []
        Memo.UTF8W = (
          'Job #:')
        ParentFont = False
      end
      object MemofrxDBStainLabelJobnumPart: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 58.200000000000000000
        Top = 60.200000000000000000
        Width = 249.600000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataSet = frxDBStainLabel
        DataSetName = 'frxDBStainLabel'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBPaintLabel."JobnumPart"]')
        ParentFont = False
      end
      object Memo3: TfrxMemoView
        AllowVectorExport = True
        Left = 10.600000000000000000
        Top = 82.000000000000000000
        Width = 48.000000000000000000
        Height = 19.199996950000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        AutoWidth = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = [fsBold]
        Frame.Typ = []
        Memo.UTF8W = (
          'Client:')
        ParentFont = False
      end
      object Memo4: TfrxMemoView
        AllowVectorExport = True
        Left = 10.600000000000000000
        Top = 104.200000000000000000
        Width = 50.880000000000000000
        Height = 19.199996950000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        AutoWidth = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = [fsBold]
        Frame.Typ = []
        Memo.UTF8W = (
          'Wood:')
        ParentFont = False
      end
      object Memo5: TfrxMemoView
        AllowVectorExport = True
        Left = 10.600000000000000000
        Top = 126.400000000000000000
        Width = 102.720000000000000000
        Height = 19.199996950000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        AutoWidth = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = [fsBold]
        Frame.Typ = []
        Memo.UTF8W = (
          'Cusom Color:')
        ParentFont = False
      end
      object Memo6: TfrxMemoView
        AllowVectorExport = True
        Left = 10.600000000000000000
        Top = 148.600000000000000000
        Width = 87.360000000000000000
        Height = 19.199996950000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        AutoWidth = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = [fsBold]
        Frame.Typ = []
        Memo.UTF8W = (
          'Base Color:')
        ParentFont = False
      end
      object Memo9: TfrxMemoView
        AllowVectorExport = True
        Left = 10.600000000000000000
        Top = 193.800000000000000000
        Width = 42.240000000000000000
        Height = 19.199996950000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        AutoWidth = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = [fsBold]
        Frame.Typ = []
        Memo.UTF8W = (
          'Date:')
        ParentFont = False
      end
      object MemofrxDBStainLabelClient: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 60.800000000000000000
        Top = 104.200000000000000000
        Width = 249.600000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataSet = frxDBStainLabel
        DataSetName = 'frxDBStainLabel'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBPaintLabel."Wood"]')
        ParentFont = False
      end
      object MemofrxDBStainLabelClient1: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 57.200000000000000000
        Top = 82.000000000000000000
        Width = 249.600000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataSet = frxDBStainLabel
        DataSetName = 'frxDBStainLabel'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBPaintLabel."Client"]')
        ParentFont = False
      end
      object MemofrxDBStainLabelCustomColor: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 112.800000000000000000
        Top = 126.400000000000000000
        Width = 201.600000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataSet = frxDBStainLabel
        DataSetName = 'frxDBStainLabel'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBPaintLabel."CustomColor"]')
        ParentFont = False
      end
      object MemofrxDBStainLabelFinish: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 97.600000000000000000
        Top = 148.600000000000000000
        Width = 211.200000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataSet = frxDBStainLabel
        DataSetName = 'frxDBStainLabel'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBPaintLabel."BaseColor"]')
        ParentFont = False
      end
      object MemofrxDBStainLabelDoorStyle: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 91.600000000000000000
        Top = 170.800000000000000000
        Width = 220.800000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        DataSet = frxDBStainLabel
        DataSetName = 'frxDBStainLabel'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[frxDBPaintLabel."DoorStyle"]')
        ParentFont = False
      end
      object Memo10: TfrxMemoView
        AllowVectorExport = True
        Left = 10.600000000000000000
        Top = 170.800000000000000000
        Width = 81.600000000000000000
        Height = 19.199996950000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        AutoWidth = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = [fsBold]
        Frame.Typ = []
        Memo.UTF8W = (
          'Door Style:')
        ParentFont = False
      end
      object Memo11: TfrxMemoView
        AllowVectorExport = True
        Left = 9.000000380000000000
        Top = 248.600000000000000000
        Width = 307.199998090000000000
        Height = 86.400012210000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -8
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          
            'Sample paint colors can be affected by age, light, heat, and min' +
            'or variations during the application process. These factors may ' +
            'cause noticeable color differences between sample doors and your' +
            ' finished cabinets. Although the finished product will be very c' +
            'lose to your selection, no guarantee can be made of a precise ma' +
            'tch. Visible cracking at wood joints is normal and to be expecte' +
            'd as different wooden components naturally expand and contract. ' +
            'Although this happens with both paint and stain finishes, it is ' +
            'much more noticeable on painted components.')
        ParentFont = False
      end
      object Memo12: TfrxMemoView
        AllowVectorExport = True
        Left = -2.000000000000000000
        Top = 347.600000000000000000
        Width = 332.160000000000000000
        Height = 19.199996950000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        AutoWidth = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = [fsBold]
        Frame.Typ = []
        Memo.UTF8W = (
          'Please sign below for custom finish approval.')
        ParentFont = False
      end
      object Memo13: TfrxMemoView
        AllowVectorExport = True
        Top = 384.600000000000000000
        Width = 44.160000000000000000
        Height = 19.199996950000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        AutoWidth = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          'Print:')
        ParentFont = False
      end
      object Memo14: TfrxMemoView
        AllowVectorExport = True
        Top = 422.400000000000000000
        Width = 44.160000000000000000
        Height = 19.199996950000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        AutoWidth = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          'Sign:')
        ParentFont = False
      end
      object Line1: TfrxLineView
        AllowVectorExport = True
        Left = 2.000000000000000000
        Top = 402.799987790000000000
        Width = 297.600006100000000000
        Color = clBlack
        Frame.Typ = [ftTop]
      end
      object Line2: TfrxLineView
        AllowVectorExport = True
        Top = 441.600000000000000000
        Width = 297.600006100000000000
        Color = clBlack
        Frame.Typ = [ftTop]
      end
      object MemoDate: TfrxMemoView
        IndexTag = 1
        AllowVectorExport = True
        Left = 52.600000000000000000
        Top = 193.800000000000000000
        Width = 76.800000000000000000
        Height = 19.200000000000000000
        ContentScaleOptions.Constraints.MaxIterationValue = 0
        ContentScaleOptions.Constraints.MinIterationValue = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'HelveticaNeue LT 53 Ex'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[Date]')
        ParentFont = False
      end
    end
  end
end
