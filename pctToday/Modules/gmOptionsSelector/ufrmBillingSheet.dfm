object frmBillingSheet: TfrmBillingSheet
  Left = 0
  Top = 0
  Caption = 'Billing Sheet'
  ClientHeight = 940
  ClientWidth = 966
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 966
    Height = 41
    Align = alTop
    TabOrder = 0
    DesignSize = (
      966
      41)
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
      Images = dmOptionsSelector.ButtonImageList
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
      object btnPrint: TToolButton
        Left = 94
        Top = 0
        Caption = 'Print'
        ImageIndex = 7
        OnClick = btnPrintClick
      end
    end
    object cxLabel1: TcxLabel
      Left = 844
      Top = 10
      Anchors = [akTop, akRight]
      Caption = 'Job #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 876
    end
    object edtJobNum: TcxDBTextEdit
      Left = 882
      Top = 9
      Anchors = [akTop, akRight]
      DataBinding.DataField = 'JobNumPart'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 75
    end
    object cxLabel25: TcxLabel
      Left = 332
      Top = 1
      Caption = 'Customer Billing Sheet'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -21
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      AnchorX = 446
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 41
    Width = 966
    Height = 188
    Align = alTop
    TabOrder = 1
    object JvCaptionPanel1: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 490
      Height = 186
      Align = alLeft
      AutoDrag = False
      Buttons = []
      Caption = 'Developer Info'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object cxLabel3: TcxLabel
        Left = 33
        Top = 24
        Caption = 'Developer'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 90
      end
      object cxLabel7: TcxLabel
        Left = 60
        Top = 128
        Caption = 'State'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 1
        AnchorX = 90
      end
      object cxLabel8: TcxLabel
        Left = 162
        Top = 127
        Caption = 'Zip'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 183
      end
      object cxLabel9: TcxLabel
        Left = 42
        Top = 154
        Caption = 'Phone #'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 3
        AnchorX = 90
      end
      object cxDBTextEdit1: TcxDBTextEdit
        Left = 96
        Top = 23
        DataBinding.DataField = 'Developer'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 325
      end
      object cxDBTextEdit3: TcxDBTextEdit
        Left = 96
        Top = 49
        DataBinding.DataField = 'ContactStreetAddress1'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 325
      end
      object cxDBTextEdit4: TcxDBTextEdit
        Left = 96
        Top = 75
        DataBinding.DataField = 'ContactStreetAddress2'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Width = 325
      end
      object cxDBTextEdit5: TcxDBTextEdit
        Left = 96
        Top = 101
        DataBinding.DataField = 'ContactCity'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 325
      end
      object cxDBTextEdit6: TcxDBTextEdit
        Left = 96
        Top = 127
        DataBinding.DataField = 'ContactState'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Width = 33
      end
      object cxDBTextEdit7: TcxDBTextEdit
        Left = 189
        Top = 126
        DataBinding.DataField = 'ContactZip'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 84
      end
      object cxDBTextEdit8: TcxDBTextEdit
        Left = 96
        Top = 153
        DataBinding.DataField = 'MainPhone'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 10
        Width = 177
      end
      object cxLabel4: TcxLabel
        Left = 44
        Top = 50
        Caption = 'Address'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 11
        AnchorX = 90
      end
      object cxLabel5: TcxLabel
        Left = 60
        Top = 76
        Caption = 'Suite'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 12
        AnchorX = 90
      end
      object cxLabel6: TcxLabel
        Left = 65
        Top = 102
        Caption = 'City'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 13
        AnchorX = 90
      end
    end
    object JvCaptionPanel2: TJvCaptionPanel
      Left = 491
      Top = 1
      Width = 474
      Height = 186
      Align = alClient
      AutoDrag = False
      Buttons = []
      Caption = 'Project Info'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object cxLabel11: TcxLabel
        Left = 14
        Top = 24
        Caption = 'Project Name'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 90
      end
      object cxDBTextEdit10: TcxDBTextEdit
        Left = 96
        Top = 23
        DataBinding.DataField = 'ProjectName'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 325
      end
      object cxLabel12: TcxLabel
        Left = 44
        Top = 50
        Caption = 'Address'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 90
      end
      object cxDBTextEdit11: TcxDBTextEdit
        Left = 96
        Top = 49
        DataBinding.DataField = 'LotStreetName'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 325
      end
      object cxLabel13: TcxLabel
        Left = 65
        Top = 76
        Caption = 'City'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 4
        AnchorX = 90
      end
      object cxLabel14: TcxLabel
        Left = 60
        Top = 102
        Caption = 'State'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 5
        AnchorX = 90
      end
      object cxDBTextEdit13: TcxDBTextEdit
        Left = 96
        Top = 101
        DataBinding.DataField = 'LotState'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Width = 33
      end
      object cxLabel15: TcxLabel
        Left = 162
        Top = 102
        Caption = 'Zip'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 7
        AnchorX = 183
      end
      object cxDBTextEdit14: TcxDBTextEdit
        Left = 189
        Top = 101
        DataBinding.DataField = 'LotZip'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Width = 84
      end
      object cxDBTextEdit12: TcxDBTextEdit
        Left = 96
        Top = 75
        DataBinding.DataField = 'LotCity'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 325
      end
      object cxLabel16: TcxLabel
        Left = 59
        Top = 154
        Caption = 'Lot #'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 10
        AnchorX = 90
      end
      object cxDBTextEdit16: TcxDBTextEdit
        Left = 96
        Top = 153
        DataBinding.DataField = 'LotNumber'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 11
        Width = 73
      end
      object cxLabel17: TcxLabel
        Left = 245
        Top = 154
        Caption = 'Plan #'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 12
        AnchorX = 282
      end
      object cxDBTextEdit17: TcxDBTextEdit
        Left = 288
        Top = 153
        DataBinding.DataField = 'PlanNumber'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 13
        Width = 73
      end
    end
  end
  object pnlBilling: TJvCaptionPanel
    Left = 0
    Top = 229
    Width = 966
    Height = 56
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Billing Contact'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object cxLabel18: TcxLabel
      Left = 16
      Top = 24
      Caption = 'Billing Contact'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 98
    end
    object cxDBTextEdit18: TcxDBTextEdit
      Left = 104
      Top = 23
      DataBinding.DataField = 'ContactName'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 185
    end
    object cxLabel19: TcxLabel
      Left = 330
      Top = 24
      Caption = 'Phone #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 378
    end
    object cxDBTextEdit19: TcxDBTextEdit
      Left = 384
      Top = 23
      DataBinding.DataField = 'ContactPhone'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 185
    end
    object cxLabel20: TcxLabel
      Left = 608
      Top = 24
      Caption = 'Email'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 641
    end
    object cxDBTextEdit20: TcxDBTextEdit
      Left = 647
      Top = 23
      DataBinding.DataField = 'ContactEmail'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 265
    end
  end
  object pnlNotes: TJvCaptionPanel
    Left = 0
    Top = 713
    Width = 966
    Height = 97
    Align = alBottom
    AutoDrag = False
    Buttons = []
    Caption = 'Notes'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object mNotes: TcxDBMemo
      Left = 1
      Top = 24
      Align = alClient
      DataBinding.DataField = 'Notes'
      DataBinding.DataSource = dsBillingNotes
      TabOrder = 0
      Height = 66
      Width = 958
    end
  end
  object JvCaptionPanel6: TJvCaptionPanel
    Left = 0
    Top = 810
    Width = 966
    Height = 130
    Align = alBottom
    AutoDrag = False
    Buttons = []
    Caption = 'Invoice Process'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    object mInvoiceProcess: TcxDBMemo
      Left = 1
      Top = 24
      Align = alTop
      DataBinding.DataField = 'InvoiceProcess'
      DataBinding.DataSource = dsProcess
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 0
      Height = 129
      Width = 958
    end
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 285
    Width = 966
    Height = 244
    Align = alTop
    TabOrder = 5
    Properties.ActivePage = tsVersion3
    Properties.CustomButtons.Buttons = <>
    ClientRectBottom = 244
    ClientRectRight = 966
    ClientRectTop = 26
    object tsVersion1: TcxTabSheet
      Caption = 'Version 1'
      ImageIndex = 0
      object JvCaptionPanel4: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 966
        Height = 354
        Align = alTop
        AutoDrag = False
        Buttons = []
        Caption = 'Billing'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        object cxLabel22: TcxLabel
          Left = 759
          Top = 22
          Caption = 'Base House $'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 0
          AnchorX = 833
        end
        object edtBaseHouseAmount: TcxDBCurrencyEdit
          Left = 839
          Top = 22
          DataBinding.DataField = 'BaseHouseAmount'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taRightJustify
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          Width = 93
        end
        object cxLabel23: TcxLabel
          Left = 792
          Top = 324
          Caption = 'Total $'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 2
          AnchorX = 833
        end
        object cxLabel24: TcxLabel
          Left = 541
          Top = 300
          Caption = 'Upgrade $'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 3
          Visible = False
          AnchorX = 599
        end
        object cxLabel26: TcxLabel
          Left = 752
          Top = 300
          Caption = 'OCIP Deduct $'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 4
          AnchorX = 833
        end
        object grdSelectedOptions: TcxGrid
          Left = 1
          Top = 47
          Width = 956
          Height = 250
          TabOrder = 6
          object tvSelectedOptions: TcxGridDBTableView
            DataController.DataSource = dsSelectedOptions
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.KeyFieldNames = 'JobID'
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                Column = tvSelectedOptionsOptionCode
              end
              item
                Format = '$,0.00;($,0.00)'
                Kind = skSum
                FieldName = 'CalcPrice'
                Column = tvSelectedOptionsPrice
              end
              item
                Format = ',0'
                Kind = skSum
                Column = tvSelectedOptionsQty
              end>
            OptionsBehavior.CellHints = True
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsView.CellAutoHeight = True
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.HeaderAutoHeight = True
            Styles.ContentOdd = dmOptionsSelector.styOddRow
            Styles.Header = dmOptionsSelector.styBold
            object tvSelectedOptionsJobID: TcxGridDBColumn
              DataBinding.FieldName = 'JobID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvSelectedOptionsProjectOptionsPricingProgramID: TcxGridDBColumn
              Caption = 'Options Pricing ID'
              DataBinding.FieldName = 'ProjectOptionsPricingProgramID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvSelectedOptionsOptionCode: TcxGridDBColumn
              Caption = 'Option Code'
              DataBinding.FieldName = 'OptionCode'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 130
            end
            object tvSelectedOptionsOptionDescription: TcxGridDBColumn
              Caption = 'Option Description'
              DataBinding.FieldName = 'OptionDescription'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 350
            end
            object tvSelectedOptionsChoice1: TcxGridDBColumn
              Caption = 'Choice #1'
              DataBinding.FieldName = 'Choice1'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 145
            end
            object tvSelectedOptionsChoice2: TcxGridDBColumn
              Caption = 'Choice #2'
              DataBinding.FieldName = 'Choice2'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 145
            end
            object tvSelectedOptionsQty: TcxGridDBColumn
              DataBinding.FieldName = 'Qty'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = ',0;(,0)'
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvSelectedOptionsPrice: TcxGridDBColumn
              Caption = 'Price'
              DataBinding.FieldName = 'ExtPrice'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taRightJustify
              Width = 94
            end
            object tvSelectedOptionsOptionSortOrder: TcxGridDBColumn
              DataBinding.FieldName = 'OptionSortOrder'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              Visible = False
              HeaderAlignmentHorz = taCenter
              VisibleForCustomization = False
              Width = 55
            end
            object tvSelectedOptionsCalcPrice: TcxGridDBColumn
              Caption = 'Calc Price'
              DataBinding.FieldName = 'CalcPrice'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taRightJustify
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 70
            end
          end
          object lvSelectedOptions: TcxGridLevel
            GridView = tvSelectedOptions
          end
        end
        object edtUpgradeAmount: TcxDBCurrencyEdit
          Left = 605
          Top = 299
          DataBinding.DataField = 'UpgradeAmount'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taRightJustify
          StyleDisabled.TextColor = clWindowText
          TabOrder = 7
          Visible = False
          Width = 93
        end
        object edtTotalContractAmount: TcxDBCurrencyEdit
          Left = 839
          Top = 323
          DataBinding.DataField = 'TotalContractAmount'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          ParentFont = False
          Properties.Alignment.Horz = taRightJustify
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -12
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = [fsBold]
          Style.IsFontAssigned = True
          StyleDisabled.TextColor = clWindowText
          TabOrder = 8
          Width = 93
        end
        object edtOCIPAmount: TcxDBCurrencyEdit
          Left = 839
          Top = 299
          DataBinding.DataField = 'OCIPAmount'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = '$,0.00;($,0.00)'
          StyleDisabled.TextColor = clWindowText
          TabOrder = 5
          Width = 93
        end
        object cxLabel46: TcxLabel
          Left = 3
          Top = 311
          Caption = 'Terms'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 9
          AnchorX = 39
        end
        object cxDBTextEdit9: TcxDBTextEdit
          Left = 45
          Top = 310
          DataBinding.DataField = 'Terms'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 10
          Width = 106
        end
      end
    end
    object tsVersion2: TcxTabSheet
      Caption = 'Version 2'
      ImageIndex = 1
      object cxLabel10: TcxLabel
        Left = 30
        Top = 15
        Caption = 'Base House $'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 104
      end
      object cxDBCurrencyEdit1: TcxDBCurrencyEdit
        Left = 110
        Top = 14
        DataBinding.DataField = 'BaseHouseAmount'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 93
      end
      object cxLabel21: TcxLabel
        Left = 41
        Top = 44
        Caption = 'Upgrades $'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 104
      end
      object cxDBCurrencyEdit2: TcxDBCurrencyEdit
        Left = 110
        Top = 43
        DataBinding.DataField = 'BuilderCost'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 93
      end
      object cxLabel27: TcxLabel
        Left = 64
        Top = 73
        Caption = 'OCIP $'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 4
        AnchorX = 104
      end
      object cxDBCurrencyEdit3: TcxDBCurrencyEdit
        Left = 110
        Top = 72
        DataBinding.DataField = 'OCIPAmount'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 93
      end
      object cxLabel28: TcxLabel
        Left = 63
        Top = 131
        Caption = 'Total $'
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 6
        AnchorX = 104
      end
      object cxDBCurrencyEdit4: TcxDBCurrencyEdit
        Left = 110
        Top = 130
        DataBinding.DataField = 'BuilderContractAmount'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taRightJustify
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 93
      end
      object cxLabel47: TcxLabel
        Left = 767
        Top = 16
        Caption = 'Terms'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 8
        AnchorX = 803
      end
      object cxDBTextEdit15: TcxDBTextEdit
        Left = 809
        Top = 15
        DataBinding.DataField = 'Terms'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 106
      end
      object cxLabel53: TcxLabel
        Left = 29
        Top = 102
        Caption = 'Adjustment $'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 10
        AnchorX = 104
      end
      object cxDBCurrencyEdit23: TcxDBCurrencyEdit
        Left = 110
        Top = 101
        DataBinding.DataField = 'Adjustment'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        StyleDisabled.TextColor = clWindowText
        TabOrder = 11
        Width = 93
      end
    end
    object tsVersion3: TcxTabSheet
      Caption = 'Version 3'
      ImageIndex = 2
      object cxLabel29: TcxLabel
        Left = 31
        Top = 15
        Caption = 'Base House $'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 105
      end
      object cxDBCurrencyEdit5: TcxDBCurrencyEdit
        Left = 110
        Top = 14
        DataBinding.DataField = 'BaseHouseAmount'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 93
      end
      object cxLabel30: TcxLabel
        Left = 5
        Top = 44
        Caption = 'Structural Options'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 105
      end
      object cxDBCurrencyEdit6: TcxDBCurrencyEdit
        Left = 110
        Top = 43
        DataBinding.DataField = 'StructuralOptionPrice'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 93
      end
      object cxLabel31: TcxLabel
        Left = 65
        Top = 102
        Caption = 'OCIP $'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 4
        AnchorX = 105
      end
      object cxDBCurrencyEdit7: TcxDBCurrencyEdit
        Left = 112
        Top = 101
        DataBinding.DataField = 'OCIPAmount'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 93
      end
      object cxLabel32: TcxLabel
        Left = 64
        Top = 156
        Caption = 'Total $'
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 6
        AnchorX = 105
      end
      object cxDBCurrencyEdit8: TcxDBCurrencyEdit
        Left = 111
        Top = 155
        DataBinding.DataField = 'BuilderContractAmount'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taRightJustify
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 93
      end
      object cxLabel33: TcxLabel
        Left = 42
        Top = 73
        Caption = 'Upgrades $'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 8
        AnchorX = 105
      end
      object cxDBCurrencyEdit9: TcxDBCurrencyEdit
        Left = 111
        Top = 73
        DataBinding.DataField = 'NonStructuralOptionPrice'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 93
      end
      object cxLabel48: TcxLabel
        Left = 767
        Top = 16
        Caption = 'Terms'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 10
        AnchorX = 803
      end
      object cxDBTextEdit21: TcxDBTextEdit
        Left = 809
        Top = 15
        DataBinding.DataField = 'Terms'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 11
        Width = 106
      end
      object cxLabel52: TcxLabel
        Left = 30
        Top = 129
        Caption = 'Adjustment $'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 12
        AnchorX = 105
      end
      object cxDBCurrencyEdit22: TcxDBCurrencyEdit
        Left = 111
        Top = 128
        DataBinding.DataField = 'Adjustment'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        StyleDisabled.TextColor = clWindowText
        TabOrder = 13
        Width = 93
      end
    end
    object tsVersion4: TcxTabSheet
      Caption = 'Version 4'
      ImageIndex = 3
      object cxLabel34: TcxLabel
        Left = 63
        Top = 15
        Caption = 'Total $'
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 104
      end
      object cxDBCurrencyEdit10: TcxDBCurrencyEdit
        Left = 110
        Top = 14
        DataBinding.DataField = 'BuilderContractAmount'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taRightJustify
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 93
      end
      object cxLabel49: TcxLabel
        Left = 767
        Top = 16
        Caption = 'Terms'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 803
      end
      object cxDBTextEdit22: TcxDBTextEdit
        Left = 809
        Top = 15
        DataBinding.DataField = 'Terms'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 106
      end
    end
    object tsVersion5: TcxTabSheet
      Caption = 'Version 5'
      ImageIndex = 4
      object cxLabel35: TcxLabel
        Left = 30
        Top = 15
        Caption = 'Base House $'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 104
      end
      object cxDBCurrencyEdit11: TcxDBCurrencyEdit
        Left = 110
        Top = 14
        DataBinding.DataField = 'BaseHouseAmount'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 93
      end
      object cxLabel36: TcxLabel
        Left = 41
        Top = 44
        Caption = 'Upgrades $'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 104
      end
      object cxDBCurrencyEdit12: TcxDBCurrencyEdit
        Left = 110
        Top = 43
        DataBinding.DataField = 'BuilderCost'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 93
      end
      object cxLabel37: TcxLabel
        Left = 63
        Top = 102
        Caption = 'Total $'
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 4
        AnchorX = 104
      end
      object cxDBCurrencyEdit13: TcxDBCurrencyEdit
        Left = 110
        Top = 101
        DataBinding.DataField = 'BuilderContractAmount'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taRightJustify
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 93
      end
      object cxLabel50: TcxLabel
        Left = 767
        Top = 16
        Caption = 'Terms'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 6
        AnchorX = 803
      end
      object cxDBTextEdit23: TcxDBTextEdit
        Left = 809
        Top = 15
        DataBinding.DataField = 'Terms'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 106
      end
      object cxLabel54: TcxLabel
        Left = 29
        Top = 73
        Caption = 'Adjustment $'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 8
        AnchorX = 104
      end
      object cxDBCurrencyEdit24: TcxDBCurrencyEdit
        Left = 110
        Top = 72
        DataBinding.DataField = 'Adjustment'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 93
      end
    end
    object tsVersion6: TcxTabSheet
      Caption = 'Version 6'
      ImageIndex = 5
      object cxLabel38: TcxLabel
        Left = 3
        Top = 6
        Caption = 'Base House $'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 77
      end
      object cxDBCurrencyEdit14: TcxDBCurrencyEdit
        Left = 83
        Top = 5
        DataBinding.DataField = 'BaseHouseAmount'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 93
      end
      object grdBillingSheets: TcxGrid
        Left = 182
        Top = 6
        Width = 770
        Height = 341
        TabOrder = 2
        object tvBillingSheets: TcxGridDBTableView
          DataController.DataSource = dsBillingSheetDetails
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
            end
            item
              Format = '$,0.00;($,0.00)'
              Kind = skSum
              FieldName = 'CalcPrice'
            end
            item
              Format = ',0'
              Kind = skSum
            end>
          NewItemRow.InfoText = 'Click here to add a new P.O.'
          NewItemRow.Visible = True
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmOptionsSelector.styOddRow
          Styles.Header = dmOptionsSelector.styBold
          object tvBillingSheetsID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvBillingSheetsJobID: TcxGridDBColumn
            DataBinding.FieldName = 'JobID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvBillingSheetsPONumber: TcxGridDBColumn
            Caption = 'P.O. #'
            DataBinding.FieldName = 'PONumber'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 125
          end
          object tvBillingSheetsAmount: TcxGridDBColumn
            DataBinding.FieldName = 'Amount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvBillingSheetsComment: TcxGridDBColumn
            DataBinding.FieldName = 'Comment'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 195
          end
          object tvBillingSheetsInvoiceAmount: TcxGridDBColumn
            Caption = 'Invoice Amount'
            DataBinding.FieldName = 'InvoiceAmount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvBillingSheetsInvoiceDate: TcxGridDBColumn
            Caption = 'Invoice Date'
            DataBinding.FieldName = 'InvoiceDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DateButtons = [btnClear, btnToday]
            Properties.DisplayFormat = 'mm/dd/yy'
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
          object tvBillingSheetsInvoiceNumber: TcxGridDBColumn
            Caption = 'Invoice#'
            DataBinding.FieldName = 'InvoiceNumber'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 125
          end
        end
        object lvBillingSheets: TcxGridLevel
          GridView = tvBillingSheets
        end
      end
      object cxLabel39: TcxLabel
        Left = 19
        Top = 35
        Caption = 'Upgrade $'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 3
        AnchorX = 77
      end
      object cxDBCurrencyEdit15: TcxDBCurrencyEdit
        Left = 83
        Top = 34
        DataBinding.DataField = 'BuilderCost'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 93
      end
      object cxLabel40: TcxLabel
        Left = 37
        Top = 64
        Caption = 'OCIP $'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 5
        AnchorX = 77
      end
      object cxDBCurrencyEdit16: TcxDBCurrencyEdit
        Left = 83
        Top = 63
        DataBinding.DataField = 'OCIPAmount'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Width = 93
      end
      object cxLabel41: TcxLabel
        Left = 35
        Top = 124
        Caption = 'Total $'
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 7
        AnchorX = 76
      end
      object cxDBCurrencyEdit17: TcxDBCurrencyEdit
        Left = 83
        Top = 123
        DataBinding.DataField = 'BuilderContractAmount'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taRightJustify
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Width = 93
      end
      object cxLabel51: TcxLabel
        Left = 6
        Top = 320
        Caption = 'Terms'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 9
        AnchorX = 42
      end
      object cxDBTextEdit24: TcxDBTextEdit
        Left = 48
        Top = 319
        DataBinding.DataField = 'Terms'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 10
        Width = 106
      end
      object cxLabel55: TcxLabel
        Left = 2
        Top = 93
        Caption = 'Adjustment $'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 11
        AnchorX = 77
      end
      object cxDBCurrencyEdit25: TcxDBCurrencyEdit
        Left = 83
        Top = 92
        DataBinding.DataField = 'Adjustment'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        StyleDisabled.TextColor = clWindowText
        TabOrder = 12
        Width = 93
      end
    end
    object tsVersion7: TcxTabSheet
      Caption = 'Version 7'
      ImageIndex = 6
      object cxLabel42: TcxLabel
        Left = 8
        Top = 14
        Caption = 'Base House $'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 82
      end
      object cxDBCurrencyEdit18: TcxDBCurrencyEdit
        Left = 91
        Top = 13
        DataBinding.DataField = 'BaseHouseAmount'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 93
      end
      object cxLabel43: TcxLabel
        Left = 24
        Top = 43
        Caption = 'Upgrade $'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 82
      end
      object cxDBCurrencyEdit19: TcxDBCurrencyEdit
        Left = 91
        Top = 42
        DataBinding.DataField = 'BuilderCost'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 93
      end
      object cxLabel44: TcxLabel
        Left = 42
        Top = 72
        Caption = 'OCIP $'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 4
        AnchorX = 82
      end
      object cxDBCurrencyEdit20: TcxDBCurrencyEdit
        Left = 91
        Top = 71
        DataBinding.DataField = 'OCIPAmount'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 93
      end
      object cxLabel45: TcxLabel
        Left = 41
        Top = 133
        Caption = 'Total $'
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 6
        AnchorX = 82
      end
      object cxDBCurrencyEdit21: TcxDBCurrencyEdit
        Left = 91
        Top = 132
        DataBinding.DataField = 'BuilderContractAmount'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taRightJustify
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -12
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 93
      end
      object cxLabel2: TcxLabel
        Left = 20
        Top = 188
        Caption = 'Terms'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 8
        AnchorX = 56
      end
      object cxDBTextEdit2: TcxDBTextEdit
        Left = 62
        Top = 187
        DataBinding.DataField = 'Terms'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 106
      end
      object grdOptions: TcxGrid
        Left = 208
        Top = 4
        Width = 737
        Height = 211
        TabOrder = 10
        object tvOptions: TcxGridDBTableView
          OnEditing = tvOptionsEditing
          DataController.DataSource = dsSelectedOptions
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'JobID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvOptionsOptionCode
            end
            item
              Format = '$,0.00;($,0.00)'
              Kind = skSum
              Column = tvOptionsExtPrice
            end>
          OptionsBehavior.CellHints = True
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmOptionsSelector.styOddRow
          object tvOptionsJobID: TcxGridDBColumn
            DataBinding.FieldName = 'JobID'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvOptionsProjectOptionsPricingProgramID: TcxGridDBColumn
            DataBinding.FieldName = 'ProjectOptionsPricingProgramID'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvOptionsOptionCode: TcxGridDBColumn
            Caption = 'Option Code'
            DataBinding.FieldName = 'OptionCode'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 155
          end
          object tvOptionsOptionDescription: TcxGridDBColumn
            Caption = 'Description'
            DataBinding.FieldName = 'OptionDescription'
            PropertiesClassName = 'TcxTextEditProperties'
            HeaderAlignmentHorz = taCenter
            Width = 460
          end
          object tvOptionsExtPrice: TcxGridDBColumn
            Caption = 'Builder Price'
            DataBinding.FieldName = 'ExtPrice'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
        end
        object lvOptions: TcxGridLevel
          GridView = tvOptions
        end
      end
      object cxLabel56: TcxLabel
        Left = 7
        Top = 101
        Caption = 'Adjustment $'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 11
        AnchorX = 82
      end
      object cxDBCurrencyEdit26: TcxDBCurrencyEdit
        Left = 91
        Top = 100
        DataBinding.DataField = 'Adjustment'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        StyleDisabled.TextColor = clWindowText
        TabOrder = 12
        Width = 93
      end
    end
  end
  object JvCaptionPanel7: TJvCaptionPanel
    Left = 0
    Top = 529
    Width = 966
    Height = 184
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'PO & Invoices'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 6
    object cxGrid1: TcxGrid
      Left = 1
      Top = 24
      Width = 958
      Height = 153
      Align = alClient
      TabOrder = 0
      object cxGridDBTableView1: TcxGridDBTableView
        DataController.DataSource = dsBillingSheetDetails
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
          end
          item
            Format = '$,0.00;($,0.00)'
            Kind = skSum
            FieldName = 'CalcPrice'
          end
          item
            Format = ',0'
            Kind = skSum
          end>
        NewItemRow.InfoText = 'Click here to add a new P.O.'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmOptionsSelector.styOddRow
        Styles.Header = dmOptionsSelector.styBold
        object cxGridDBColumn1: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object cxGridDBColumn2: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object cxGridDBColumn3: TcxGridDBColumn
          Caption = 'P.O. #'
          DataBinding.FieldName = 'PONumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 168
        end
        object cxGridDBColumn4: TcxGridDBColumn
          DataBinding.FieldName = 'Amount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object cxGridDBColumn5: TcxGridDBColumn
          DataBinding.FieldName = 'Comment'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 634
        end
        object cxGridDBColumn6: TcxGridDBColumn
          Caption = 'Invoice Amount'
          DataBinding.FieldName = 'InvoiceAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 149
        end
        object cxGridDBColumn7: TcxGridDBColumn
          Caption = 'Invoice Date'
          DataBinding.FieldName = 'InvoiceDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 121
        end
        object cxGridDBColumn8: TcxGridDBColumn
          Caption = 'Invoice#'
          DataBinding.FieldName = 'InvoiceNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 149
        end
      end
      object cxGridLevel1: TcxGridLevel
        GridView = cxGridDBTableView1
      end
    end
  end
  object alDB: TActionList
    Images = dmOptionsSelector.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 392
    Top = 72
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
  object qryJobInfo: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID '
      'DECLARE @VERSIONID INT = :VersionID'
      'SELECT '
      #9'JD.JobNum'
      
        ' '#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10)' +
        ') ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumP' +
        'art'
      #9',C.Name As Developer'
      ' '#9',C.Phone AS MainPhone'
      #9',ISNULL(LC.Name,'#39' No Billing Contact'#39') AS ContactName'
      
        #9',ISNULL(LC.Street_Number,'#39#39')+'#39' '#39'+ISNULL(LC.Street_Name,'#39#39') AS C' +
        'ontactStreetAddress1'
      #9',LC.Address2 AS ContactStreetAddress2'
      #9',LC.City AS ContactCity'
      #9',LC.State AS ContactState'
      #9',LC.Zip AS ContactZip'
      #9',LC.Phone AS ContactPhone'
      #9',LC.Email AS ContactEmail'
      #9',JD.ProjectID'
      #9',PP.BuilderID '
      #9',PP.ProjectName '
      
        #9',ISNULL(CTL.Street_Num,'#39#39')+'#39' '#39'+ISNULL(CTL.Street_Name,'#39#39') AS Lo' +
        'tStreetName'
      #9',JD.Job_Location AS LotCity'
      #9',CTL.State AS LotState'
      #9',CTL.Zip AS LotZip'
      #9',JD.Lot_Num AS LotNumber'
      #9',PD.PlanID'
      #9',PL.[Plan] AS PlanNumber'
      
        #9',(SELECT TOP 1 BT.Description FROM mpcs.dbo.Changelog_BillingTe' +
        'rms CL INNER JOIN mpcs.dbo.BillingTerms BT ON BT.ID = CL.Billing' +
        'TermsID WHERE CL.ContractorID = 339 ORDER BY CL.ID DESC) AS Term' +
        's'
      #9',TUA.BaseHouseAmount'
      #9',TUA.OCIPAmount'
      #9',TUA.Adjustment'
      #9',TUA.ContractAmount'
      #9',TUA.UpgradeAmount'
      #9',TUA.BuilderCost'
      #9',TUA.BuilderContractAmount'
      #9',(SELECT SUM(LO.BuilderPrice) AS StructuralOptionPrice'
      #9'  FROM CompanyOptions.dbo.LotOptions LO'
      
        #9#9'INNER JOIN CompanyOptions.dbo.ProjectOptions PO ON PO.ID = LO.' +
        'ProjectOptionsID'
      
        #9#9'INNER JOIN CompanyOptions.dbo.BuilderOptions BO ON BO.ID = PO.' +
        'BuilderOptionsID'
      #9#9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.OptionID'
      
        #9#9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.ID' +
        ' = O.CategoriesID'
      
        #9#9'INNER JOIN CompanyOptions.dbo.OptionMainCategories MC ON MC.ID' +
        ' = AC.MainCategoryID'
      
        #9#9'INNER JOIN CompanyOptions.dbo.LotSelectionVersions LSV ON LSV.' +
        'JobID = LO.JobID AND LSV.ID = LO.VersionID AND LSV.FinalVersionD' +
        'ate IS NOT NULL'
      #9'  WHERE LO.JobID = JD.ID '
      #9#9'AND LO.VersionID = @VERSIONID'
      #9#9'AND LO.PlanID = PD.PlanID '
      
        #9#9'AND LO.ProjectOptionsPricingProgramID = SH.OptionsPricingID'#9#9' ' +
        '  '
      
        #9#9'AND MC.Description LIKE '#39'%Structural Option%'#39') AS StructuralOp' +
        'tionPrice'
      
        #9',(SELECT SUM(ISNULL(Qty,1) * LO.BuilderPrice) AS NonStructuralO' +
        'ptionPrice'
      #9'  FROM CompanyOptions.dbo.LotOptions LO'
      
        #9#9'INNER JOIN CompanyOptions.dbo.ProjectOptions PO ON PO.ID = LO.' +
        'ProjectOptionsID'
      
        #9#9'INNER JOIN CompanyOptions.dbo.BuilderOptions BO ON BO.ID = PO.' +
        'BuilderOptionsID'
      #9#9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.OptionID'
      
        #9#9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.ID' +
        ' = O.CategoriesID'
      
        #9#9'INNER JOIN CompanyOptions.dbo.OptionMainCategories MC ON MC.ID' +
        ' = AC.MainCategoryID'
      
        #9#9'INNER JOIN CompanyOptions.dbo.LotSelectionVersions LSV ON LSV.' +
        'JobID = LO.JobID AND LSV.ID = LO.VersionID AND LSV.FinalVersionD' +
        'ate IS NOT NULL'
      #9'  WHERE LO.JobID = JD.ID '
      #9#9'AND LO.PlanID = PD.PlanID '
      #9#9'AND LO.ProjectOptionsPricingProgramID = SH.OptionsPricingID'#9'  '
      
        #9#9'AND MC.Description NOT LIKE '#39'%Structural Option%'#39') AS NonStruc' +
        'turalOptionPrice'
      'FROM mpcs.dbo.PCJobData JD '
      #9'INNER JOIN mpcs.dbo.PCProductionData PD ON PD.JobID = JD.ID'
      #9'INNER JOIN mpcs.dbo.ProjectPlans PL ON PL.ID = PD.PlanID'
      #9'INNER JOIN mpcs.dbo.CustomteamLog CTL ON CTL.jobnum = JD.ID'
      #9'INNER JOIN mpcs.dbo.ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'INNER JOIN mpcs.dbo.Contractor C ON C.ID = PP.BuilderID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.Leads_Contacts LC ON LC.ContractorID =' +
        ' C.ID AND LC.BillingContact = 1'
      
        #9'LEFT OUTER JOIN mpcs.dbo.PCOProjectStakeHolders SH ON SH.Projec' +
        'tID = JD.ProjectID AND SH.PCOID = PD.PCOID '
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.vTotals TUA ON TUA.JobID = J' +
        'D.ID AND TUA.VersionID = @VERSIONID'
      'WHERE JD.ID = @JOBID '
      '')
    Left = 312
    Top = 160
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 410666
      end
      item
        Name = 'VERSIONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1484
      end>
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 352
    Top = 160
  end
  object datBillingNotes: TFDQuery
    OnNewRecord = datBillingNotesNewRecord
    Connection = dmOptionsSelector.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM mpcs.dbo.LotBillingSheets'
      'WHERE JobID = :JobID')
    Left = 376
    Top = 744
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 412756
      end>
  end
  object dsBillingNotes: TDataSource
    DataSet = datBillingNotes
    Left = 408
    Top = 744
  end
  object qryProcess: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM mpcs.dbo.LotBillingBuilderProcessNotes '
      'WHERE BuilderID = :BuilderID')
    Left = 544
    Top = 741
    ParamData = <
      item
        Name = 'BUILDERID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 535
      end>
  end
  object dsProcess: TDataSource
    DataSet = qryProcess
    Left = 576
    Top = 741
  end
  object frxBillingSheet1: TfrxReport
    Version = '2024.1.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 45681.360258680600000000
    ReportOptions.LastChange = 45922.396812268500000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 240
    Top = 342
    Datasets = <
      item
        DataSet = frxDBBillingDetails
        DataSetName = 'frxDBBillingDetails'
      end
      item
        DataSet = frxDBBilling
        DataSetName = 'frxDBBilling'
      end
      item
        DataSet = frxDBJobInfo
        DataSetName = 'frxDBJobInfo'
      end
      item
        DataSet = frxDBProcess
        DataSetName = 'frxDBProcess'
      end>
    Variables = <>
    Style = <>
    Watermarks = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 215.900000000000000000
      PaperHeight = 279.400000000000000000
      PaperSize = 1
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Height = 22.677180000000000000
        Top = 432.000000000000000000
        Width = 740.409927000000000000
        DataSet = frxDBBillingDetails
        DataSetName = 'frxDBBillingDetails'
        RowCount = 0
        Stretched = True
        object Line8: TfrxLineView
          AllowVectorExport = True
          Left = 89.952755910000000000
          Height = 22.677174040000000000
          StretchMode = smMaxHeight
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line10: TfrxLineView
          AllowVectorExport = True
          Left = 392.692913385827000000
          Height = 22.677165350000000000
          StretchMode = smMaxHeight
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line11: TfrxLineView
          AllowVectorExport = True
          Left = 503.811023620000000000
          Height = 22.677165350000000000
          StretchMode = smMaxHeight
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line15: TfrxLineView
          AllowVectorExport = True
          Left = 663.685039370000000000
          Height = 22.677165350000000000
          StretchMode = smMaxHeight
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object frxDBBillingDetailsOptionCode: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 4.559060000000000000
          Top = 1.779530000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'OptionCode'
          DataSet = frxDBBillingDetails
          DataSetName = 'frxDBBillingDetails'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBBillingDetails."OptionCode"]')
          ParentFont = False
        end
        object frxDBBillingDetailsOptionDescription: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 92.047310000000000000
          Top = 1.779530000000000000
          Width = 298.582870000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'OptionDescription'
          DataSet = frxDBBillingDetails
          DataSetName = 'frxDBBillingDetails'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBBillingDetails."OptionDescription"]')
        end
        object Line17: TfrxLineView
          AllowVectorExport = True
          Left = 614.929133860000000000
          Height = 22.677165350000000000
          StretchMode = smMaxHeight
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object frxDBBillingDetailsChoice1: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 395.630180000000000000
          Top = 1.779530000000000000
          Width = 105.826791180000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Choice1'
          DataSet = frxDBBillingDetails
          DataSetName = 'frxDBBillingDetails'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBBillingDetails."Choice1"]')
        end
        object Memo33: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 506.457020000000000000
          Top = 1.779530000000000000
          Width = 105.826791180000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBBillingDetails
          DataSetName = 'frxDBBillingDetails'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBBillingDetails."Choice2"]')
        end
        object frxDBBillingDetailsQty: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 616.842920000000000000
          Top = 1.779530000000000000
          Width = 45.354333150000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Qty'
          DataSet = frxDBBillingDetails
          DataSetName = 'frxDBBillingDetails'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBBillingDetails."Qty"]')
          ParentFont = False
        end
        object frxDBBillingDetailsPrice: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 665.197280000000000000
          Top = 1.779520240000000000
          Width = 71.811033390000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBBillingDetails
          DataSetName = 'frxDBBillingDetails'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBBillingDetails."ExtPrice"]')
          ParentFont = False
        end
      end
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 26.456710000000000000
        Top = 19.200000000000000000
        Width = 740.409927000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Width = 740.409448820000000000
          Height = 26.456709770000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop]
          Fill.BackColor = clActiveBorder
          HAlign = haCenter
          Memo.UTF8W = (
            'Customer Billing Sheet')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 602.945280350000000000
          Top = 3.779529340000000000
          Width = 49.133860210000000000
          Height = 18.897649770000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Job #')
          ParentFont = False
        end
        object frxDBJobInfoJobNum: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 652.638220000000000000
          Top = 3.779529220000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'JobNum'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."JobNum"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 272.126160000000000000
        Top = 614.400000000000000000
        Width = 740.409927000000000000
        object Shape1: TfrxShapeView
          AllowVectorExport = True
          Top = -1.322820000000000000
          Width = 737.008343100000000000
          Height = 90.708714040000000000
          Frame.Typ = []
        end
        object Shape2: TfrxShapeView
          AllowVectorExport = True
          Top = 95.047310000000000000
          Width = 737.008343100000000000
          Height = 109.606364040000000000
          Frame.Typ = []
        end
        object frxDBProcessInvoiceProcess: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 2.779530330000000000
          Top = 114.724487600000000000
          Width = 725.669760000000000000
          Height = 86.929190000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'InvoiceProcess'
          DataSet = frxDBProcess
          DataSetName = 'frxDBProcess'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBProcess."InvoiceProcess"]')
        end
        object frxDBBillingNotes: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 2.779530330000000000
          Top = 18.677177600000000000
          Width = 725.669760000000000000
          Height = 68.031540000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Notes'
          DataSet = frxDBBilling
          DataSetName = 'frxDBBilling'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBBilling."Notes"]')
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 2.559060000000000000
          Top = -0.000000000000000028
          Width = 49.133893590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Notes')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 2.645669290000000000
          Top = 96.047310000000000000
          Width = 117.165433590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Invoice Process')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338589670000000000
          Top = 245.669478790000000000
          Width = 94.488253590000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Processed By')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 498.897960000000000000
          Top = 245.669450000000000000
          Width = 94.488253590000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Revision Date')
          ParentFont = False
        end
        object Line2: TfrxLineView
          AllowVectorExport = True
          Left = 105.826838160000000000
          Top = 260.787548770000000000
          Width = 306.141944890000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line3: TfrxLineView
          AllowVectorExport = True
          Left = 593.386202480000000000
          Top = 260.787548770000000000
          Width = 117.165466310000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Height = 234.330865790000000000
        Top = 67.200000000000000000
        Width = 740.409927000000000000
        object frxDBJobInfoDeveloper: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 3.779535290000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Developer'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."Developer"]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 3.779534450000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Developer:')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 28.236245390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Address:')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 52.692955390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Suite:')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 77.149665390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'City:')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 101.826845390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'State:')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 127.283555390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Phone:')
          ParentFont = False
        end
        object frxDBJobInfoContactStreetAddress1: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 28.236246230000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactStreetAddress1'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactStreetAddress1"]')
          ParentFont = False
        end
        object frxDBJobInfoContactStreetAddress2: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 52.913425390000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactStreetAddress2'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactStreetAddress2"]')
          ParentFont = False
        end
        object frxDBJobInfoContactCity: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 77.370135390000000000
          Width = 136.063080000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactCity'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactCity"]')
          ParentFont = False
        end
        object frxDBJobInfoContactState: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 102.047315390000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactState'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactState"]')
          ParentFont = False
        end
        object frxDBJobInfoContactZip: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 157.401670000000000000
          Top = 102.047315390000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactZip'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactZip"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 127.165430000000000000
          Top = 102.047315390000000000
          Width = 26.456713590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Zip:')
          ParentFont = False
        end
        object frxDBJobInfoContactPhone: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 127.504025390000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."MainPhone"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 374.173470000000000000
          Top = 3.779535390000000000
          Width = 83.149663590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Project Name:')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 389.291590000000000000
          Top = 28.236246330000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Address:')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 411.968770000000000000
          Top = 54.472486330000000000
          Width = 45.354363590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'City:')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 411.968770000000000000
          Top = 79.149666330000000000
          Width = 45.354363590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'State:')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 502.677490000000000000
          Top = 79.370135390000000000
          Width = 26.456713590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Zip:')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 411.968770000000000000
          Top = 127.370078740157000000
          Width = 45.354363590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Lot #:')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 559.370440000000000000
          Top = 127.370078740157000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Plan #:')
          ParentFont = False
        end
        object frxDBJobInfoProjectName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 3.779535390000000000
          Width = 264.566977950000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ProjectName'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ProjectName"]')
          ParentFont = False
        end
        object frxDBJobInfoLotStreetName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 28.236245390000000000
          Width = 264.566977950000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotStreetName'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotStreetName"]')
          ParentFont = False
        end
        object frxDBJobInfoLotCity: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 53.913425390000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotCity'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotCity"]')
          ParentFont = False
        end
        object frxDBJobInfoLotState: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 79.370135390000000000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotState'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotState"]')
          ParentFont = False
        end
        object frxDBJobInfoLotZip: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 532.913730000000000000
          Top = 79.370135390000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotZip'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotZip"]')
          ParentFont = False
        end
        object frxDBJobInfoLotNumber: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 127.370078740157000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotNumber'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotNumber"]')
          ParentFont = False
        end
        object frxDBJobInfoPlanNumber: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 634.961040000000000000
          Top = 127.370078740157000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'PlanNumber'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."PlanNumber"]')
          ParentFont = False
        end
        object Line1: TfrxLineView
          AllowVectorExport = True
          Left = 364.937233830000000000
          Top = 0.000008689999999999
          Height = 151.181190490000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338590000000000000
          Top = 158.740265390000000000
          Width = 90.708723590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Billing Contact:')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338590000000000000
          Top = 203.874155390000000000
          Width = 90.708723590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Email Address:')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 34.015770000000000000
          Top = 181.417445390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Phone #:')
          ParentFont = False
        end
        object frxDBJobInfoContactName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 105.826840000000000000
          Top = 158.740265390000000000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactName'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactName"]')
          ParentFont = False
        end
        object frxDBJobInfoContactPhone1: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 105.826840000000000000
          Top = 181.417445390000000000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactPhone'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactPhone"]')
          ParentFont = False
        end
        object frxDBJobInfoContactEmail: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 105.826840000000000000
          Top = 204.094625390000000000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactEmail'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactEmail"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 517.795610000000000000
          Top = 158.740265390000000000
          Width = 45.354363590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Terms')
          ParentFont = False
        end
        object frxDBJobInfoTerms: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 570.709030000000000000
          Top = 158.740265390000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Terms'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."Terms"]')
          ParentFont = False
        end
        object Line20: TfrxLineView
          AllowVectorExport = True
          Top = 151.181198040000000000
          Width = 740.409448818898000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        Fill.BackColor = cl3DLight
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Height = 45.354360000000000000
        Top = 364.800000000000000000
        Width = 740.409927000000000000
        object Memo38: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 663.685039370000000000
          Top = 3.000000000000000000
          Width = 71.811023620000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."BaseHouseAmount"]')
          ParentFont = False
        end
        object Line4: TfrxLineView
          AllowVectorExport = True
          Left = 89.826840000000000000
          Top = 23.055118110000000000
          Height = 22.677165350000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line6: TfrxLineView
          AllowVectorExport = True
          Left = 392.748300000000000000
          Top = 22.897680520000000000
          Height = 22.677174040000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line7: TfrxLineView
          AllowVectorExport = True
          Left = 503.661417320000000000
          Top = 22.897680520000000000
          Height = 22.677165350000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 665.520100000000000000
          Top = 24.779530000000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Price ')
          ParentFont = False
        end
        object Line14: TfrxLineView
          AllowVectorExport = True
          Left = 663.685039370000000000
          Top = 1.055118110000000000
          Height = 45.354345350000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 4.559060000000000000
          Top = 24.779530000000000000
          Width = 83.149663590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Option Code')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 92.047310000000000000
          Top = 24.779530000000000000
          Width = 294.803343590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Description')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 395.409710000000000000
          Top = 24.779530000000000000
          Width = 105.826843590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Choice #1')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 506.575140000000000000
          Top = 24.779530000000000000
          Width = 105.826771650000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Choice #2')
          ParentFont = False
        end
        object Line16: TfrxLineView
          AllowVectorExport = True
          Left = 615.063390000000000000
          Top = 23.055118110000000000
          Height = 22.677165350000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 617.842920000000000000
          Top = 24.779530000000000000
          Width = 45.354363590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Qty')
          ParentFont = False
        end
        object Line12: TfrxLineView
          AllowVectorExport = True
          Top = 22.897641910000000000
          Width = 740.787909120000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 566.929500000000000000
          Top = 3.000000000000000000
          Width = 94.488253590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Base House')
          ParentFont = False
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        Fill.BackColor = cl3DLight
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Height = 71.811075290000000000
        Top = 480.000000000000000000
        Width = 740.409927000000000000
        object Shape3: TfrxShapeView
          AllowVectorExport = True
          Left = 663.685039370000000000
          Top = 0.000011249999999990
          Width = 76.724409450000000000
          Height = 71.811064040000000000
          Frame.Typ = []
        end
        object frxDBJobInfoTotalContractAmount: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 665.197280000000000000
          Top = 51.133898250000000000
          Width = 71.811023620000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."BuilderContractAmount"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 621.181510000000000000
          Top = 51.133898250000000000
          Width = 37.795303590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total')
          ParentFont = False
        end
        object frxDBJobInfoOCIP: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 665.197280000000000000
          Top = 26.456718250000000000
          Width = 71.811023620000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."OCIPAmount"]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 623.622450000000000000
          Top = 26.456718250000000000
          Width = 37.795303590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'OCIP')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 665.197280000000000000
          Top = 3.779538250000000000
          Width = 71.811023620000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."BuilderCost"]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 566.929500000000000000
          Top = 3.779538250000000000
          Width = 94.488253590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Upgrade Total')
          ParentFont = False
        end
        object Line18: TfrxLineView
          AllowVectorExport = True
          Left = 663.685039370079000000
          Top = 24.677196310000000000
          Width = 76.724409450000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line19: TfrxLineView
          AllowVectorExport = True
          Left = 663.685039370079000000
          Top = 49.133890000000000000
          Width = 76.724409450000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
      end
    end
  end
  object frxDBBillingDetails: TfrxDBDataset
    UserName = 'frxDBBillingDetails'
    CloseDataSource = False
    DataSource = dsSelectedOptions
    BCDToCurrency = False
    DataSetOptions = []
    Left = 208
    Top = 430
    FieldDefs = <
      item
        FieldName = 'JobID'
        FieldAlias = 'JobID'
      end
      item
        FieldName = 'ProjectOptionsPricingProgramID'
        FieldAlias = 'ProjectOptionsPricingProgramID'
      end
      item
        FieldName = 'OptionCode'
        FieldAlias = 'OptionCode'
      end
      item
        FieldName = 'OptionDescription'
        FieldAlias = 'OptionDescription'
      end
      item
        FieldName = 'Choice1'
        FieldAlias = 'Choice1'
      end
      item
        FieldName = 'Choice2'
        FieldAlias = 'Choice2'
      end
      item
        FieldName = 'Qty'
        FieldAlias = 'Qty'
      end
      item
        FieldName = 'Price'
        FieldAlias = 'Price'
      end
      item
        FieldName = 'CalcPrice'
        FieldAlias = 'CalcPrice'
      end
      item
        FieldName = 'ExtPrice'
        FieldAlias = 'ExtPrice'
      end
      item
        FieldName = 'OptionSortOrder'
        FieldAlias = 'OptionSortOrder'
      end>
  end
  object frxDBBilling: TfrxDBDataset
    UserName = 'frxDBBilling'
    CloseDataSource = False
    DataSource = dsBillingNotes
    BCDToCurrency = False
    DataSetOptions = []
    Left = 240
    Top = 430
    FieldDefs = <
      item
        FieldName = 'JobID'
        FieldAlias = 'JobID'
      end
      item
        FieldName = 'Notes'
        FieldAlias = 'Notes'
        FieldType = fftString
        Size = 1000
      end
      item
        FieldName = 'ProcessedBy'
        FieldAlias = 'ProcessedBy'
        FieldType = fftString
        Size = 50
      end
      item
        FieldName = 'ProcessedDate'
        FieldAlias = 'ProcessedDate'
      end>
  end
  object frxDBJobInfo: TfrxDBDataset
    UserName = 'frxDBJobInfo'
    CloseDataSource = False
    DataSource = dsJobInfo
    BCDToCurrency = False
    DataSetOptions = []
    Left = 272
    Top = 430
    FieldDefs = <
      item
        FieldName = 'JobNum'
        FieldAlias = 'JobNum'
      end
      item
        FieldName = 'JobNumPart'
        FieldAlias = 'JobNumPart'
        FieldType = fftString
        Size = 21
      end
      item
        FieldName = 'Developer'
        FieldAlias = 'Developer'
        FieldType = fftString
        Size = 50
      end
      item
        FieldName = 'MainPhone'
        FieldAlias = 'MainPhone'
        FieldType = fftString
        Size = 30
      end
      item
        FieldName = 'ContactName'
        FieldAlias = 'ContactName'
        FieldType = fftString
        Size = 101
      end
      item
        FieldName = 'ContactStreetAddress1'
        FieldAlias = 'ContactStreetAddress1'
        FieldType = fftString
        Size = 101
      end
      item
        FieldName = 'ContactStreetAddress2'
        FieldAlias = 'ContactStreetAddress2'
        FieldType = fftString
        Size = 50
      end
      item
        FieldName = 'ContactCity'
        FieldAlias = 'ContactCity'
        FieldType = fftString
        Size = 50
      end
      item
        FieldName = 'ContactState'
        FieldAlias = 'ContactState'
        FieldType = fftString
        Size = 50
      end
      item
        FieldName = 'ContactZip'
        FieldAlias = 'ContactZip'
        FieldType = fftString
        Size = 50
      end
      item
        FieldName = 'ContactPhone'
        FieldAlias = 'ContactPhone'
        FieldType = fftString
        Size = 25
      end
      item
        FieldName = 'ContactEmail'
        FieldAlias = 'ContactEmail'
        FieldType = fftString
        Size = 150
      end
      item
        FieldName = 'ProjectID'
        FieldAlias = 'ProjectID'
      end
      item
        FieldName = 'BuilderID'
        FieldAlias = 'BuilderID'
      end
      item
        FieldName = 'ProjectName'
        FieldAlias = 'ProjectName'
        FieldType = fftString
        Size = 150
      end
      item
        FieldName = 'LotStreetName'
        FieldAlias = 'LotStreetName'
        FieldType = fftString
        Size = 131
      end
      item
        FieldName = 'LotCity'
        FieldAlias = 'LotCity'
        FieldType = fftString
        Size = 125
      end
      item
        FieldName = 'LotState'
        FieldAlias = 'LotState'
        FieldType = fftString
        Size = 50
      end
      item
        FieldName = 'LotZip'
        FieldAlias = 'LotZip'
        FieldType = fftString
        Size = 50
      end
      item
        FieldName = 'LotNumber'
        FieldAlias = 'LotNumber'
        FieldType = fftString
        Size = 50
      end
      item
        FieldName = 'PlanID'
        FieldAlias = 'PlanID'
      end
      item
        FieldName = 'PlanNumber'
        FieldAlias = 'PlanNumber'
        FieldType = fftString
        Size = 150
      end
      item
        FieldName = 'Terms'
        FieldAlias = 'Terms'
        FieldType = fftString
        Size = 150
      end
      item
        FieldName = 'BaseHouseAmount'
        FieldAlias = 'BaseHouseAmount'
      end
      item
        FieldName = 'OCIPAmount'
        FieldAlias = 'OCIPAmount'
      end
      item
        FieldName = 'Adjustment'
        FieldAlias = 'Adjustment'
      end
      item
        FieldName = 'ContractAmount'
        FieldAlias = 'ContractAmount'
      end
      item
        FieldName = 'UpgradeAmount'
        FieldAlias = 'UpgradeAmount'
      end
      item
        FieldName = 'BuilderCost'
        FieldAlias = 'BuilderCost'
      end
      item
        FieldName = 'BuilderContractAmount'
        FieldAlias = 'BuilderContractAmount'
      end
      item
        FieldName = 'StructuralOptionPrice'
        FieldAlias = 'StructuralOptionPrice'
      end
      item
        FieldName = 'NonStructuralOptionPrice'
        FieldAlias = 'NonStructuralOptionPrice'
      end>
  end
  object frxDBProcess: TfrxDBDataset
    UserName = 'frxDBProcess'
    CloseDataSource = False
    DataSource = dsProcess
    BCDToCurrency = False
    DataSetOptions = []
    Left = 304
    Top = 430
    FieldDefs = <
      item
        FieldName = 'BuilderID'
      end
      item
        FieldName = 'InvoiceProcess'
        FieldType = fftString
      end
      item
        FieldName = 'BillingSheetVersion'
      end>
  end
  object qrySelectedOptions: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @VERSIONID INT = :VersionID'
      ''
      'SELECT LO.JobID'
      #9',LO.ProjectOptionsPricingProgramID'
      #9',PO.OptionCode'
      #9',PO.Description AS OptionDescription'
      #9',CASE '
      
        #9#9'WHEN FC1.ID IS NOT NULL THEN WT.Description + '#39' - '#39'+ CF.Descri' +
        'ption '
      
        #9#9'WHEN HC1.ID IS NOT NULL THEN HS.Description+'#39' '#39'+ISNULL(A.Descr' +
        'iption,'#39#39')+'#39' - '#39'+HZ.Description+'#39' - '#39'+HCT.Description'
      #9#9'ELSE NULL'
      #9#9'END AS Choice1'
      #9',CASE '
      #9#9'WHEN FC2.ID IS NOT NULL THEN DS.Description '
      #9#9'WHEN HC2.ID IS NOT NULL THEN HF.Description'
      #9#9'ELSE NULL'
      #9#9'END AS Choice2'
      #9',LO.Qty'
      #9',FORMAT(CASE '
      #9#9'WHEN LO.BuilderPrice IS NOT NULL THEN LO.BuilderPrice'
      #9#9'WHEN ISNUMERIC(PP.Price) = 1 THEN PP.Price'
      #9' END,'#39'$#,###,###'#39') AS Price'
      #9',CASE '
      #9#9'WHEN LO.BuilderPrice IS NOT NULL THEN LO.BuilderPrice'
      #9#9'WHEN ISNUMERIC(PP.Price) = 1 THEN CAST(PP.Price AS MONEY)'
      #9' END AS CalcPrice'
      '  '#9',(CASE WHEN LO.BuilderPrice IS NOT NULL THEN LO.BuilderPrice'
      
        #9#9'WHEN ISNUMERIC(PP.Price) = 1 THEN CAST(PP.Price AS MONEY) END)' +
        '  * (CASE WHEN ISNULL(LO.Qty,0) = 0 THEN 1 ELSE LO.Qty END) AS E' +
        'xtPrice'
      #9',PO.SortOrder AS OptionSortOrder'
      'FROM mpcs.dbo.PCProductionData PD '
      
        #9'INNER JOIN (SELECT ID, ProjectID FROM mpcs.dbo.PCJobData) JD ON' +
        ' JD.ID = PD.JobID'
      
        #9'INNER JOIN mpcs.dbo.PCOProjectStakeHolders PSH ON PSH.ProjectID' +
        ' = JD.ProjectID AND PSH.PCOID = PD.PCOID'
      
        #9'INNER JOIN CompanyOptions.dbo.LotOptions LO ON LO.JobID = PD.Jo' +
        'bID '
      #9#9'AND LO.VersionID = @VERSIONID '
      #9#9'AND LO.PlanID = PD.PlanID '
      #9#9'AND LO.ProjectOptionsPricingProgramID = PSH.OptionsPricingID'
      
        #9'INNER JOIN CompanyOptions.dbo.ProjectOptions PO ON PO.ProjectID' +
        ' = JD.ProjectID AND PO.ID = LO.ProjectOptionsID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.OptionsProjectPricing PP ON ' +
        'PP.ProjectID = PO.ProjectID AND PP.ProjectOptionsID = PO.ID AND ' +
        'PP.ProjectOptionsPricingProgramID = LO.ProjectOptionsPricingProg' +
        'ramID AND PP.PlanID = LO.PlanID'
      ''
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.LotFinishChoices1 FC1 ON FC1' +
        '.JobID = LO.JobID AND FC1.ProjectOptionsID = PO.ID AND FC1.Versi' +
        'onID = LO.VersionID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.LotFinishChoices2 FC2 ON FC2' +
        '.JobID = LO.JobID AND FC2.ProjectOptionsID = PO.ID AND FC2.Versi' +
        'onID = LO.VersionID'
      ''
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceFinishes CF ON CF.ID = FC1.Finis' +
        'hID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceWoodTypes WT ON WT.ID = FC1.Wood' +
        'TypeID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceDoorStyles DS ON DS.ID = FC2.Doo' +
        'rStyleID'
      ''
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.LotHardwareChoices1 HC1 ON H' +
        'C1.JobID = LO.JobID AND HC1.ProjectOptionsID = PO.ID AND HC1.Ver' +
        'sionID = LO.VersionID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.LotHardwareChoices2 HC2 ON H' +
        'C2.JobID = LO.JobID AND HC2.ProjectOptionsID = PO.ID AND HC2.Ver' +
        'sionID = LO.VersionID'
      ''
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareStyles HS ON HS.ID = HC1' +
        '.StyleID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareSizes HZ ON HZ.ID = HC1.' +
        'SizeID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareCenters HCT ON HCT.ID = ' +
        'HC1.CenterID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareFinishes HF ON HF.ID = H' +
        'C2.FinishID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareApplications A ON A.ID =' +
        ' HS.HardwareApplicationID '
      
        #9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareFinishesGroup G ON G.ID ' +
        '= HF.GroupID'
      'WHERE PD.JobID = @JOBID '
      #9'AND CASE '
      #9#9'WHEN LO.BuilderPrice IS NOT NULL THEN LO.BuilderPrice'
      #9#9'WHEN ISNUMERIC(PP.Price) = 1 THEN CAST(PP.Price AS MONEY)'
      #9' END  <> 0'
      'ORDER BY PO.ProjectOptionSortOrder'
      '')
    Left = 576
    Top = 438
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 412756
      end
      item
        Name = 'VERSIONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 411
      end>
  end
  object dsSelectedOptions: TDataSource
    DataSet = qrySelectedOptions
    Left = 576
    Top = 470
  end
  object frxDBBillingSheet: TfrxDBDataset
    UserName = 'frxDBBillingSheet'
    CloseDataSource = False
    DataSet = datBillingSheetDetails
    BCDToCurrency = False
    DataSetOptions = []
    Left = 345
    Top = 430
    FieldDefs = <
      item
        FieldName = 'ID'
        FieldAlias = 'ID'
      end
      item
        FieldName = 'JobID'
        FieldAlias = 'JobID'
      end
      item
        FieldName = 'PONumber'
        FieldAlias = 'PONumber'
        FieldType = fftString
        Size = 50
      end
      item
        FieldName = 'Amount'
        FieldAlias = 'Amount'
      end
      item
        FieldName = 'Comment'
        FieldAlias = 'Comment'
        FieldType = fftString
        Size = 500
      end
      item
        FieldName = 'InvoiceDate'
        FieldAlias = 'InvoiceDate'
      end
      item
        FieldName = 'InvoiceNumber'
        FieldAlias = 'InvoiceNumber'
        FieldType = fftString
        Size = 50
      end
      item
        FieldName = 'InvoiceAmount'
        FieldAlias = 'InvoiceAmount'
      end
      item
        FieldName = 'sAmount'
        FieldAlias = 'sAmount'
        FieldType = fftString
        Size = 20
      end>
  end
  object frxBillingSheet2: TfrxReport
    Version = '2024.1.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 45681.360258680600000000
    ReportOptions.LastChange = 45922.398030509300000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 337
    Top = 342
    Datasets = <
      item
        DataSet = frxDBBillingDetails
        DataSetName = 'frxDBBillingDetails'
      end
      item
        DataSet = frxDBBilling
        DataSetName = 'frxDBBilling'
      end
      item
        DataSet = frxDBJobInfo
        DataSetName = 'frxDBJobInfo'
      end
      item
        DataSet = frxDBProcess
        DataSetName = 'frxDBProcess'
      end>
    Variables = <>
    Style = <>
    Watermarks = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 215.900000000000000000
      PaperHeight = 279.400000000000000000
      PaperSize = 1
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Height = 128.806370000000000000
        Top = 364.800000000000000000
        Width = 740.409927000000000000
        DataSet = frxDBJobInfo
        DataSetName = 'frxDBJobInfo'
        RowCount = 0
        Stretched = True
        object Memo38: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 119.432719370000000000
          Top = 7.559060000000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."BaseHouseAmount"]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 22.677180000000000000
          Top = 7.559060000000000000
          Width = 94.488253590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Base House')
          ParentFont = False
        end
        object frxDBJobInfoTotalContractAmount: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 119.432719370000000000
          Top = 103.170130000000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."BuilderContractAmount"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 79.370130000000000000
          Top = 103.170130000000000000
          Width = 37.795303590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total')
          ParentFont = False
        end
        object frxDBJobInfoOCIP: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 119.432719370000000000
          Top = 53.692950000000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."OCIPAmount"]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 79.370130000000000000
          Top = 53.692950000000000000
          Width = 37.795303590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'OCIP')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 119.432719370000000000
          Top = 31.015770000000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."BuilderCost"]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 22.677180000000000000
          Top = 31.015770000000000000
          Width = 94.488253590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Upgrade Total')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 118.862589370000000000
          Top = 76.800000000000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."Adjustment"]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 50.000000000000000000
          Top = 76.800000000000000000
          Width = 66.595303590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Adjustment')
          ParentFont = False
        end
      end
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 26.456710000000000000
        Top = 19.200000000000000000
        Width = 740.409927000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Width = 740.409448820000000000
          Height = 26.456709770000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop]
          Fill.BackColor = clActiveBorder
          HAlign = haCenter
          Memo.UTF8W = (
            'Customer Billing Sheet')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 602.945280350000000000
          Top = 3.779529340000000000
          Width = 49.133860210000000000
          Height = 18.897649770000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Job #')
          ParentFont = False
        end
        object frxDBJobInfoJobNum: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 652.638220000000000000
          Top = 3.779529220000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'JobNum'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."JobNum"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 272.126160000000000000
        Top = 556.800000000000000000
        Width = 740.409927000000000000
        object Shape1: TfrxShapeView
          AllowVectorExport = True
          Top = -1.322820000000000000
          Width = 737.008343100000000000
          Height = 90.708714040000000000
          Frame.Typ = []
        end
        object Shape2: TfrxShapeView
          AllowVectorExport = True
          Top = 95.047310000000000000
          Width = 737.008343100000000000
          Height = 109.606364040000000000
          Frame.Typ = []
        end
        object frxDBProcessInvoiceProcess: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 2.779530330000000000
          Top = 114.724487600000000000
          Width = 725.669760000000000000
          Height = 86.929190000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'InvoiceProcess'
          DataSet = frxDBProcess
          DataSetName = 'frxDBProcess'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBProcess."InvoiceProcess"]')
        end
        object frxDBBillingNotes: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 2.779530330000000000
          Top = 18.677177600000000000
          Width = 725.669760000000000000
          Height = 68.031540000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Notes'
          DataSet = frxDBBilling
          DataSetName = 'frxDBBilling'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBBilling."Notes"]')
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 2.559060000000000000
          Top = -0.000000000000000028
          Width = 49.133893590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Notes')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 2.645669290000000000
          Top = 96.047310000000000000
          Width = 117.165433590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Invoice Process')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338589670000000000
          Top = 245.669478790000000000
          Width = 94.488253590000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Processed By')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 498.897960000000000000
          Top = 245.669450000000000000
          Width = 94.488253590000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Revision Date')
          ParentFont = False
        end
        object Line2: TfrxLineView
          AllowVectorExport = True
          Left = 105.826838160000000000
          Top = 260.787548770000000000
          Width = 306.141944890000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line3: TfrxLineView
          AllowVectorExport = True
          Left = 593.386202480000000000
          Top = 260.787548770000000000
          Width = 117.165466310000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Height = 234.330865790000000000
        Top = 67.200000000000000000
        Width = 740.409927000000000000
        object frxDBJobInfoDeveloper: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 3.779535290000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Developer'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."Developer"]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 3.779534450000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Developer:')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 28.236245390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Address:')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 52.692955390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Suite:')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 77.149665390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'City:')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 101.826845390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'State:')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 127.283555390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Phone:')
          ParentFont = False
        end
        object frxDBJobInfoContactStreetAddress1: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 28.236246230000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactStreetAddress1'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactStreetAddress1"]')
          ParentFont = False
        end
        object frxDBJobInfoContactStreetAddress2: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 52.913425390000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactStreetAddress2'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactStreetAddress2"]')
          ParentFont = False
        end
        object frxDBJobInfoContactCity: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 77.370135390000000000
          Width = 136.063080000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactCity'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactCity"]')
          ParentFont = False
        end
        object frxDBJobInfoContactState: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 102.047315390000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactState'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactState"]')
          ParentFont = False
        end
        object frxDBJobInfoContactZip: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 157.401670000000000000
          Top = 102.047315390000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactZip'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactZip"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 127.165430000000000000
          Top = 102.047315390000000000
          Width = 26.456713590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Zip:')
          ParentFont = False
        end
        object frxDBJobInfoContactPhone: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 127.504025390000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."MainPhone"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 374.173470000000000000
          Top = 3.779535390000000000
          Width = 83.149663590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Project Name:')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 389.291590000000000000
          Top = 28.236246330000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Address:')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 411.968770000000000000
          Top = 54.472486330000000000
          Width = 45.354363590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'City:')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 411.968770000000000000
          Top = 79.149666330000000000
          Width = 45.354363590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'State:')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 502.677490000000000000
          Top = 79.370135390000000000
          Width = 26.456713590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Zip:')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 411.968770000000000000
          Top = 127.370078740157000000
          Width = 45.354363590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Lot #:')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 559.370440000000000000
          Top = 127.370078740157000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Plan #:')
          ParentFont = False
        end
        object frxDBJobInfoProjectName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 3.779535390000000000
          Width = 264.566977950000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ProjectName'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ProjectName"]')
          ParentFont = False
        end
        object frxDBJobInfoLotStreetName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 28.236245390000000000
          Width = 264.566977950000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotStreetName'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotStreetName"]')
          ParentFont = False
        end
        object frxDBJobInfoLotCity: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 53.913425390000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotCity'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotCity"]')
          ParentFont = False
        end
        object frxDBJobInfoLotState: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 79.370135390000000000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotState'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotState"]')
          ParentFont = False
        end
        object frxDBJobInfoLotZip: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 532.913730000000000000
          Top = 79.370135390000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotZip'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotZip"]')
          ParentFont = False
        end
        object frxDBJobInfoLotNumber: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 127.370078740157000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotNumber'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotNumber"]')
          ParentFont = False
        end
        object frxDBJobInfoPlanNumber: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 634.961040000000000000
          Top = 127.370078740157000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'PlanNumber'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."PlanNumber"]')
          ParentFont = False
        end
        object Line1: TfrxLineView
          AllowVectorExport = True
          Left = 364.937233830000000000
          Top = 0.000008689999999999
          Height = 151.181190490000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338590000000000000
          Top = 158.740265390000000000
          Width = 90.708723590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Billing Contact:')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338590000000000000
          Top = 203.874155390000000000
          Width = 90.708723590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Email Address:')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 34.015770000000000000
          Top = 181.417445390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Phone #:')
          ParentFont = False
        end
        object frxDBJobInfoContactName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 105.826840000000000000
          Top = 158.740265390000000000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactName'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactName"]')
          ParentFont = False
        end
        object frxDBJobInfoContactPhone1: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 105.826840000000000000
          Top = 181.417445390000000000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactPhone'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactPhone"]')
          ParentFont = False
        end
        object frxDBJobInfoContactEmail: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 105.826840000000000000
          Top = 204.094625390000000000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactEmail'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactEmail"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 517.795610000000000000
          Top = 158.740265390000000000
          Width = 45.354363590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Terms')
          ParentFont = False
        end
        object frxDBJobInfoTerms: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 570.709030000000000000
          Top = 158.740265390000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Terms'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."Terms"]')
          ParentFont = False
        end
        object Line20: TfrxLineView
          AllowVectorExport = True
          Top = 151.181198040000000000
          Width = 740.409448818898000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
      end
    end
  end
  object frxBillingSheet3: TfrxReport
    Version = '2024.1.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 45681.360258680600000000
    ReportOptions.LastChange = 45922.429848425900000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 434
    Top = 342
    Datasets = <
      item
        DataSet = frxDBBillingDetails
        DataSetName = 'frxDBBillingDetails'
      end
      item
        DataSet = frxDBBilling
        DataSetName = 'frxDBBilling'
      end
      item
        DataSet = frxDBJobInfo
        DataSetName = 'frxDBJobInfo'
      end
      item
        DataSet = frxDBProcess
        DataSetName = 'frxDBProcess'
      end
      item
        DataSet = frxDBBillingSheet
        DataSetName = 'frxDBBillingSheet'
      end>
    Variables = <>
    Style = <>
    Watermarks = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 215.900000000000000000
      PaperHeight = 279.400000000000000000
      PaperSize = 1
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object Footer1: TfrxFooter
        FillType = ftBrush
        Fill.BackColor = cl3DLight
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Height = 71.811075290000000000
        Top = 650.079160000000000000
        Width = 740.409927000000000000
        object Shape3: TfrxShapeView
          AllowVectorExport = True
          Left = 449.811023620000000000
          Top = 0.000011249999999963
          Width = 103.181119450000000000
          Height = 71.811064040000000000
          Frame.Typ = []
        end
        object Memo43: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 452.457020000000000000
          Top = 51.133898250000000000
          Width = 98.267716540000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."BuilderContractAmount"]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          AllowVectorExport = True
          Left = 411.527830000000000000
          Top = 51.133898250000000000
          Width = 37.795303590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 452.457020000000000000
          Top = 26.456718250000000000
          Width = 98.267716535433100000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."OCIPAmount"]')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Left = 411.527830000000000000
          Top = 26.456718250000000000
          Width = 37.795303590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'OCIP')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 452.457020000000000000
          Top = 3.779538250000000000
          Width = 98.267716540000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."BuilderCost"]')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          AllowVectorExport = True
          Left = 354.834880000000000000
          Top = 3.779538250000000000
          Width = 94.488253590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Upgrade Total')
          ParentFont = False
        end
        object Line18: TfrxLineView
          AllowVectorExport = True
          Left = 449.811023620000000000
          Top = 24.677196310000000000
          Width = 103.181102360000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line19: TfrxLineView
          AllowVectorExport = True
          Left = 449.811023620000000000
          Top = 49.133890000000000000
          Width = 103.181102360000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Height = 155.263080000000000000
        Top = 362.834880000000000000
        Width = 740.409927000000000000
        DataSet = frxDBJobInfo
        DataSetName = 'frxDBJobInfo'
        RowCount = 0
        Stretched = True
        object Memo38: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 119.432719370000000000
          Top = 7.559060000000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."BaseHouseAmount"]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 22.677180000000000000
          Top = 7.559060000000000000
          Width = 94.488253590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Base House')
          ParentFont = False
        end
        object frxDBJobInfoTotalContractAmount: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 119.432719370000000000
          Top = 130.170130000000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."BuilderContractAmount"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 79.370130000000000000
          Top = 130.170130000000000000
          Width = 37.795303590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total')
          ParentFont = False
        end
        object frxDBJobInfoOCIP: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 119.432719370000000000
          Top = 80.692950000000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."OCIPAmount"]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 79.370130000000000000
          Top = 80.692950000000000000
          Width = 37.795303590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'OCIP')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 119.432719370000000000
          Top = 58.015770000000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'NonStructuralOptionPrice'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."NonStructuralOptionPrice"]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 22.677180000000000000
          Top = 58.015770000000000000
          Width = 94.488253590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Upgrade Total')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 119.432719370000000000
          Top = 30.236240000000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'StructuralOptionPrice'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."StructuralOptionPrice"]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338590000000000000
          Top = 30.236240000000000000
          Width = 105.826843590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Structural Options')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 118.862589370000000000
          Top = 103.600000000000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."Adjustment"]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          AllowVectorExport = True
          Left = 40.400000000000000000
          Top = 103.600000000000000000
          Width = 76.195303590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Adjustment')
          ParentFont = False
        end
      end
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 26.456710000000000000
        Top = 18.897650000000000000
        Width = 740.409927000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Width = 740.409448820000000000
          Height = 26.456709770000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop]
          Fill.BackColor = clActiveBorder
          HAlign = haCenter
          Memo.UTF8W = (
            'Customer Billing Sheet')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 602.945280350000000000
          Top = 3.779529340000000000
          Width = 49.133860210000000000
          Height = 18.897649770000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Job #')
          ParentFont = False
        end
        object frxDBJobInfoJobNum: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 652.638220000000000000
          Top = 3.779529220000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'JobNum'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."JobNum"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 272.126160000000000000
        Top = 782.362710000000000000
        Width = 740.409927000000000000
        object Shape1: TfrxShapeView
          AllowVectorExport = True
          Top = -1.322820000000000000
          Width = 737.008343100000000000
          Height = 90.708714040000000000
          Frame.Typ = []
        end
        object Shape2: TfrxShapeView
          AllowVectorExport = True
          Top = 95.047310000000000000
          Width = 737.008343100000000000
          Height = 109.606364040000000000
          Frame.Typ = []
        end
        object frxDBProcessInvoiceProcess: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 2.779530330000000000
          Top = 114.724487600000000000
          Width = 725.669760000000000000
          Height = 86.929190000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'InvoiceProcess'
          DataSet = frxDBProcess
          DataSetName = 'frxDBProcess'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBProcess."InvoiceProcess"]')
        end
        object frxDBBillingNotes: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 2.779530330000000000
          Top = 18.677177600000000000
          Width = 725.669760000000000000
          Height = 68.031540000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Notes'
          DataSet = frxDBBilling
          DataSetName = 'frxDBBilling'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBBilling."Notes"]')
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 2.559060000000000000
          Top = -0.000000000000000028
          Width = 49.133893590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Notes')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 2.645669290000000000
          Top = 96.047310000000000000
          Width = 117.165433590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Invoice Process')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338589670000000000
          Top = 245.669478790000000000
          Width = 94.488253590000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Processed By')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 498.897960000000000000
          Top = 245.669450000000000000
          Width = 94.488253590000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Revision Date')
          ParentFont = False
        end
        object Line2: TfrxLineView
          AllowVectorExport = True
          Left = 105.826838160000000000
          Top = 260.787548770000000000
          Width = 306.141944890000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line3: TfrxLineView
          AllowVectorExport = True
          Left = 593.386202480000000000
          Top = 260.787548770000000000
          Width = 117.165466310000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Height = 234.330865790000000000
        Top = 68.031540000000000000
        Width = 740.409927000000000000
        object frxDBJobInfoDeveloper: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 3.779535290000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Developer'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."Developer"]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 3.779534450000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Developer:')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 28.236245390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Address:')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 52.692955390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Suite:')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 77.149665390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'City:')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 101.826845390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'State:')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 127.283555390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Phone:')
          ParentFont = False
        end
        object frxDBJobInfoContactStreetAddress1: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 28.236246230000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactStreetAddress1'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactStreetAddress1"]')
          ParentFont = False
        end
        object frxDBJobInfoContactStreetAddress2: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 52.913425390000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactStreetAddress2'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactStreetAddress2"]')
          ParentFont = False
        end
        object frxDBJobInfoContactCity: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 77.370135390000000000
          Width = 136.063080000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactCity'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactCity"]')
          ParentFont = False
        end
        object frxDBJobInfoContactState: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 102.047315390000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactState'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactState"]')
          ParentFont = False
        end
        object frxDBJobInfoContactZip: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 157.401670000000000000
          Top = 102.047315390000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactZip'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactZip"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 127.165430000000000000
          Top = 102.047315390000000000
          Width = 26.456713590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Zip:')
          ParentFont = False
        end
        object frxDBJobInfoContactPhone: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 127.504025390000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."MainPhone"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 374.173470000000000000
          Top = 3.779535390000000000
          Width = 83.149663590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Project Name:')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 389.291590000000000000
          Top = 28.236246330000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Address:')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 411.968770000000000000
          Top = 54.472486330000000000
          Width = 45.354363590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'City:')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 411.968770000000000000
          Top = 79.149666330000000000
          Width = 45.354363590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'State:')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 502.677490000000000000
          Top = 79.370135390000000000
          Width = 26.456713590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Zip:')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 411.968770000000000000
          Top = 127.370078740157000000
          Width = 45.354363590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Lot #:')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 559.370440000000000000
          Top = 127.370078740157000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Plan #:')
          ParentFont = False
        end
        object frxDBJobInfoProjectName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 3.779535390000000000
          Width = 264.566977950000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ProjectName'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ProjectName"]')
          ParentFont = False
        end
        object frxDBJobInfoLotStreetName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 28.236245390000000000
          Width = 264.566977950000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotStreetName'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotStreetName"]')
          ParentFont = False
        end
        object frxDBJobInfoLotCity: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 53.913425390000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotCity'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotCity"]')
          ParentFont = False
        end
        object frxDBJobInfoLotState: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 79.370135390000000000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotState'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotState"]')
          ParentFont = False
        end
        object frxDBJobInfoLotZip: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 532.913730000000000000
          Top = 79.370135390000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotZip'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotZip"]')
          ParentFont = False
        end
        object frxDBJobInfoLotNumber: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 127.370078740157000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotNumber'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotNumber"]')
          ParentFont = False
        end
        object frxDBJobInfoPlanNumber: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 634.961040000000000000
          Top = 127.370078740157000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'PlanNumber'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."PlanNumber"]')
          ParentFont = False
        end
        object Line1: TfrxLineView
          AllowVectorExport = True
          Left = 364.937233830000000000
          Top = 0.000008689999999999
          Height = 151.181190490000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338590000000000000
          Top = 158.740265390000000000
          Width = 90.708723590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Billing Contact:')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338590000000000000
          Top = 203.874155390000000000
          Width = 90.708723590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Email Address:')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 34.015770000000000000
          Top = 181.417445390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Phone #:')
          ParentFont = False
        end
        object frxDBJobInfoContactName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 105.826840000000000000
          Top = 158.740265390000000000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactName'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactName"]')
          ParentFont = False
        end
        object frxDBJobInfoContactPhone1: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 105.826840000000000000
          Top = 181.417445390000000000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactPhone'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactPhone"]')
          ParentFont = False
        end
        object frxDBJobInfoContactEmail: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 105.826840000000000000
          Top = 204.094625390000000000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactEmail'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactEmail"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 517.795610000000000000
          Top = 158.740265390000000000
          Width = 45.354363590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Terms')
          ParentFont = False
        end
        object frxDBJobInfoTerms: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 570.709030000000000000
          Top = 158.740265390000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Terms'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."Terms"]')
          ParentFont = False
        end
        object Line20: TfrxLineView
          AllowVectorExport = True
          Top = 151.181198040000000000
          Width = 740.409448818898000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        Fill.BackColor = cl3DLight
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Height = 45.354360000000000000
        Top = 540.472790000000000000
        Width = 740.409927000000000000
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 642.181510000000000000
          Top = 24.779530000000000000
          Width = 94.488253590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Invoice #')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 454.369971340000000000
          Top = 24.779530000000000000
          Width = 98.267716540000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Invoice Amount')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 452.457017560000000000
          Top = 2.000000000000000000
          Width = 98.267733620000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."BaseHouseAmount"]')
          ParentFont = False
        end
        object Line4: TfrxLineView
          AllowVectorExport = True
          Left = 112.724490000000000000
          Top = 23.055118110000000000
          Height = 22.677165350000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line6: TfrxLineView
          AllowVectorExport = True
          Left = 191.992270000000000000
          Top = 22.897680520000000000
          Height = 22.677174040000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line7: TfrxLineView
          AllowVectorExport = True
          Left = 638.535567320000000000
          Top = 22.897680520000000000
          Height = 22.677165350000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line14: TfrxLineView
          AllowVectorExport = True
          Left = 449.811023620000000000
          Top = 0.055118110000000000
          Height = 45.354345350000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 2.559060000000000000
          Top = 24.779530000000000000
          Width = 109.606373590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'P.O. #')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 140.944960000000000000
          Top = 24.779530000000000000
          Width = 49.133893590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Amount')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 556.488560000000000000
          Top = 24.779530000000000000
          Width = 79.370133590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Invoice Date')
          ParentFont = False
        end
        object Line12: TfrxLineView
          AllowVectorExport = True
          Top = 22.897641910000000000
          Width = 740.787909120000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 354.834880000000000000
          Top = 2.000000000000000000
          Width = 94.488253590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Base House')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 193.653680000000000000
          Top = 24.779530000000000000
          Width = 253.228513590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Comments')
          ParentFont = False
        end
        object Line16: TfrxLineView
          AllowVectorExport = True
          Left = 552.929133860000000000
          Height = 45.354345350000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
      end
      object MasterData2: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Height = 18.897644040000000000
        Top = 608.504330000000000000
        Width = 740.409927000000000000
        DataSet = frxDBBillingSheet
        DataSetName = 'frxDBBillingSheet'
        RowCount = 0
        Stretched = True
        object Line8: TfrxLineView
          AllowVectorExport = True
          Left = 112.850405910000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line10: TfrxLineView
          AllowVectorExport = True
          Left = 191.992270000000000000
          Height = 18.897637795275600000
          StretchMode = smMaxHeight
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line11: TfrxLineView
          AllowVectorExport = True
          Left = 449.811023620000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line15: TfrxLineView
          AllowVectorExport = True
          Left = 638.685039370000000000
          Height = 18.897637795275600000
          StretchMode = smMaxHeight
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line17: TfrxLineView
          AllowVectorExport = True
          Left = 552.929133860000000000
          Height = 18.897637795275600000
          StretchMode = smMaxHeight
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object frxDBBillingDetailsOptionCode: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = -0.220470000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBBillingDetails
          DataSetName = 'frxDBBillingDetails'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBBillingSheet."PONumber"]')
          ParentFont = False
        end
        object frxDBBillingDetailsOptionDescription: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 193.653680000000000000
          Top = -0.220470000000000000
          Width = 253.228510000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBBillingDetails
          DataSetName = 'frxDBBillingDetails'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBBillingSheet."Comment"]')
        end
        object frxDBBillingDetailsChoice1: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 115.165430000000000000
          Top = -0.220470000000000000
          Width = 71.811008980000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBBillingSheet
          DataSetName = 'frxDBBillingSheet'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBBillingSheet."sAmount"]')
          ParentFont = False
        end
      end
    end
  end
  object frxBillingSheet4: TfrxReport
    Version = '2024.1.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 45681.360258680600000000
    ReportOptions.LastChange = 45922.399241180600000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 532
    Top = 342
    Datasets = <
      item
        DataSet = frxDBBillingDetails
        DataSetName = 'frxDBBillingDetails'
      end
      item
        DataSet = frxDBBilling
        DataSetName = 'frxDBBilling'
      end
      item
        DataSet = frxDBJobInfo
        DataSetName = 'frxDBJobInfo'
      end
      item
        DataSet = frxDBProcess
        DataSetName = 'frxDBProcess'
      end>
    Variables = <>
    Style = <>
    Watermarks = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 215.900000000000000000
      PaperHeight = 279.400000000000000000
      PaperSize = 1
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Height = 49.133890000000000000
        Top = 364.800000000000000000
        Width = 740.409927000000000000
        DataSet = frxDBJobInfo
        DataSetName = 'frxDBJobInfo'
        RowCount = 0
        Stretched = True
        object frxDBJobInfoTotalContractAmount: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 81.637419370000000000
          Top = 7.661410000000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."BuilderContractAmount"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 41.574830000000000000
          Top = 7.661410000000000000
          Width = 37.795303590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total')
          ParentFont = False
        end
      end
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 26.456710000000000000
        Top = 19.200000000000000000
        Width = 740.409927000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Width = 740.409448820000000000
          Height = 26.456709770000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop]
          Fill.BackColor = clActiveBorder
          HAlign = haCenter
          Memo.UTF8W = (
            'Customer Billing Sheet')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 602.945280350000000000
          Top = 3.779529340000000000
          Width = 49.133860210000000000
          Height = 18.897649770000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Job #')
          ParentFont = False
        end
        object frxDBJobInfoJobNum: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 652.638220000000000000
          Top = 3.779529220000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'JobNum'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."JobNum"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 272.126160000000000000
        Top = 480.000000000000000000
        Width = 740.409927000000000000
        object Shape1: TfrxShapeView
          AllowVectorExport = True
          Top = -1.322820000000000000
          Width = 737.008343100000000000
          Height = 90.708714040000000000
          Frame.Typ = []
        end
        object Shape2: TfrxShapeView
          AllowVectorExport = True
          Top = 95.047310000000000000
          Width = 737.008343100000000000
          Height = 109.606364040000000000
          Frame.Typ = []
        end
        object frxDBProcessInvoiceProcess: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 2.779530330000000000
          Top = 114.724487600000000000
          Width = 725.669760000000000000
          Height = 86.929190000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'InvoiceProcess'
          DataSet = frxDBProcess
          DataSetName = 'frxDBProcess'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBProcess."InvoiceProcess"]')
        end
        object frxDBBillingNotes: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 2.779530330000000000
          Top = 18.677177600000000000
          Width = 725.669760000000000000
          Height = 68.031540000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Notes'
          DataSet = frxDBBilling
          DataSetName = 'frxDBBilling'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBBilling."Notes"]')
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 2.559060000000000000
          Top = -0.000000000000000028
          Width = 49.133893590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Notes')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 2.645669290000000000
          Top = 96.047310000000000000
          Width = 117.165433590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Invoice Process')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338589670000000000
          Top = 245.669478790000000000
          Width = 94.488253590000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Processed By')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 498.897960000000000000
          Top = 245.669450000000000000
          Width = 94.488253590000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Revision Date')
          ParentFont = False
        end
        object Line2: TfrxLineView
          AllowVectorExport = True
          Left = 105.826838160000000000
          Top = 260.787548770000000000
          Width = 306.141944890000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line3: TfrxLineView
          AllowVectorExport = True
          Left = 593.386202480000000000
          Top = 260.787548770000000000
          Width = 117.165466310000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Height = 234.330865790000000000
        Top = 67.200000000000000000
        Width = 740.409927000000000000
        object frxDBJobInfoDeveloper: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 3.779535290000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Developer'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."Developer"]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 3.779534450000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Developer:')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 28.236245390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Address:')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 52.692955390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Suite:')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 77.149665390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'City:')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 101.826845390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'State:')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 127.283555390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Phone:')
          ParentFont = False
        end
        object frxDBJobInfoContactStreetAddress1: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 28.236246230000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactStreetAddress1'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactStreetAddress1"]')
          ParentFont = False
        end
        object frxDBJobInfoContactStreetAddress2: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 52.913425390000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactStreetAddress2'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactStreetAddress2"]')
          ParentFont = False
        end
        object frxDBJobInfoContactCity: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 77.370135390000000000
          Width = 136.063080000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactCity'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactCity"]')
          ParentFont = False
        end
        object frxDBJobInfoContactState: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 102.047315390000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactState'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactState"]')
          ParentFont = False
        end
        object frxDBJobInfoContactZip: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 157.401670000000000000
          Top = 102.047315390000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactZip'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactZip"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 127.165430000000000000
          Top = 102.047315390000000000
          Width = 26.456713590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Zip:')
          ParentFont = False
        end
        object frxDBJobInfoContactPhone: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 127.504025390000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."MainPhone"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 374.173470000000000000
          Top = 3.779535390000000000
          Width = 83.149663590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Project Name:')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 389.291590000000000000
          Top = 28.236246330000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Address:')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 411.968770000000000000
          Top = 54.472486330000000000
          Width = 45.354363590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'City:')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 411.968770000000000000
          Top = 79.149666330000000000
          Width = 45.354363590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'State:')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 502.677490000000000000
          Top = 79.370135390000000000
          Width = 26.456713590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Zip:')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 411.968770000000000000
          Top = 127.370078740157000000
          Width = 45.354363590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Lot #:')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 559.370440000000000000
          Top = 127.370078740157000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Plan #:')
          ParentFont = False
        end
        object frxDBJobInfoProjectName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 3.779535390000000000
          Width = 264.566977950000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ProjectName'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ProjectName"]')
          ParentFont = False
        end
        object frxDBJobInfoLotStreetName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 28.236245390000000000
          Width = 264.566977950000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotStreetName'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotStreetName"]')
          ParentFont = False
        end
        object frxDBJobInfoLotCity: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 53.913425390000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotCity'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotCity"]')
          ParentFont = False
        end
        object frxDBJobInfoLotState: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 79.370135390000000000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotState'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotState"]')
          ParentFont = False
        end
        object frxDBJobInfoLotZip: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 532.913730000000000000
          Top = 79.370135390000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotZip'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotZip"]')
          ParentFont = False
        end
        object frxDBJobInfoLotNumber: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 127.370078740157000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotNumber'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotNumber"]')
          ParentFont = False
        end
        object frxDBJobInfoPlanNumber: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 634.961040000000000000
          Top = 127.370078740157000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'PlanNumber'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."PlanNumber"]')
          ParentFont = False
        end
        object Line1: TfrxLineView
          AllowVectorExport = True
          Left = 364.937233830000000000
          Top = 0.000008689999999999
          Height = 151.181190490000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338590000000000000
          Top = 158.740265390000000000
          Width = 90.708723590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Billing Contact:')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338590000000000000
          Top = 203.874155390000000000
          Width = 90.708723590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Email Address:')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 34.015770000000000000
          Top = 181.417445390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Phone #:')
          ParentFont = False
        end
        object frxDBJobInfoContactName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 105.826840000000000000
          Top = 158.740265390000000000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactName'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactName"]')
          ParentFont = False
        end
        object frxDBJobInfoContactPhone1: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 105.826840000000000000
          Top = 181.417445390000000000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactPhone'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactPhone"]')
          ParentFont = False
        end
        object frxDBJobInfoContactEmail: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 105.826840000000000000
          Top = 204.094625390000000000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactEmail'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactEmail"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 517.795610000000000000
          Top = 158.740265390000000000
          Width = 45.354363590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Terms')
          ParentFont = False
        end
        object frxDBJobInfoTerms: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 570.709030000000000000
          Top = 158.740265390000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Terms'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."Terms"]')
          ParentFont = False
        end
        object Line20: TfrxLineView
          AllowVectorExport = True
          Top = 151.181198040000000000
          Width = 740.409448818898000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
      end
    end
  end
  object frxBillingSheet5: TfrxReport
    Version = '2024.1.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 45681.360258680600000000
    ReportOptions.LastChange = 45922.399555821800000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 629
    Top = 342
    Datasets = <
      item
        DataSet = frxDBBillingDetails
        DataSetName = 'frxDBBillingDetails'
      end
      item
        DataSet = frxDBBilling
        DataSetName = 'frxDBBilling'
      end
      item
        DataSet = frxDBJobInfo
        DataSetName = 'frxDBJobInfo'
      end
      item
        DataSet = frxDBProcess
        DataSetName = 'frxDBProcess'
      end>
    Variables = <>
    Style = <>
    Watermarks = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 215.900000000000000000
      PaperHeight = 279.400000000000000000
      PaperSize = 1
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Height = 109.606370000000000000
        Top = 364.800000000000000000
        Width = 740.409927000000000000
        DataSet = frxDBJobInfo
        DataSetName = 'frxDBJobInfo'
        RowCount = 0
        Stretched = True
        object Memo38: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 119.432719370000000000
          Top = 7.559060000000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."BaseHouseAmount"]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 22.677180000000000000
          Top = 7.559060000000000000
          Width = 94.488253590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Base House')
          ParentFont = False
        end
        object frxDBJobInfoTotalContractAmount: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 119.432719370000000000
          Top = 84.492950000000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."BuilderContractAmount"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 79.370130000000000000
          Top = 84.492950000000000000
          Width = 37.795303590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 119.432719370000000000
          Top = 31.015770000000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."BuilderCost"]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 22.677180000000000000
          Top = 31.015770000000000000
          Width = 94.488253590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Upgrade Total')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 118.955539370000000000
          Top = 55.600000000000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."Adjustment"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 22.200000000000000000
          Top = 55.600000000000000000
          Width = 94.488253590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Adjustment')
          ParentFont = False
        end
      end
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 26.456710000000000000
        Top = 19.200000000000000000
        Width = 740.409927000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Width = 740.409448820000000000
          Height = 26.456709770000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop]
          Fill.BackColor = clActiveBorder
          HAlign = haCenter
          Memo.UTF8W = (
            'Customer Billing Sheet')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 602.945280350000000000
          Top = 3.779529340000000000
          Width = 49.133860210000000000
          Height = 18.897649770000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Job #')
          ParentFont = False
        end
        object frxDBJobInfoJobNum: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 652.638220000000000000
          Top = 3.779529220000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'JobNum'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."JobNum"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 272.126160000000000000
        Top = 537.600000000000000000
        Width = 740.409927000000000000
        object Shape1: TfrxShapeView
          AllowVectorExport = True
          Top = -1.322820000000000000
          Width = 737.008343100000000000
          Height = 90.708714040000000000
          Frame.Typ = []
        end
        object Shape2: TfrxShapeView
          AllowVectorExport = True
          Top = 95.047310000000000000
          Width = 737.008343100000000000
          Height = 109.606364040000000000
          Frame.Typ = []
        end
        object frxDBProcessInvoiceProcess: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 2.779530330000000000
          Top = 114.724487600000000000
          Width = 725.669760000000000000
          Height = 86.929190000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'InvoiceProcess'
          DataSet = frxDBProcess
          DataSetName = 'frxDBProcess'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBProcess."InvoiceProcess"]')
        end
        object frxDBBillingNotes: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 2.779530330000000000
          Top = 18.677177600000000000
          Width = 725.669760000000000000
          Height = 68.031540000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Notes'
          DataSet = frxDBBilling
          DataSetName = 'frxDBBilling'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBBilling."Notes"]')
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 2.559060000000000000
          Top = -0.000000000000000028
          Width = 49.133893590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Notes')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 2.645669290000000000
          Top = 96.047310000000000000
          Width = 117.165433590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Invoice Process')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338589670000000000
          Top = 245.669478790000000000
          Width = 94.488253590000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Processed By')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 498.897960000000000000
          Top = 245.669450000000000000
          Width = 94.488253590000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Revision Date')
          ParentFont = False
        end
        object Line2: TfrxLineView
          AllowVectorExport = True
          Left = 105.826838160000000000
          Top = 260.787548770000000000
          Width = 306.141944890000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line3: TfrxLineView
          AllowVectorExport = True
          Left = 593.386202480000000000
          Top = 260.787548770000000000
          Width = 117.165466310000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Height = 234.330865790000000000
        Top = 67.200000000000000000
        Width = 740.409927000000000000
        object frxDBJobInfoDeveloper: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 3.779535290000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Developer'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."Developer"]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 3.779534450000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Developer:')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 28.236245390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Address:')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 52.692955390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Suite:')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 77.149665390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'City:')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 101.826845390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'State:')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 127.283555390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Phone:')
          ParentFont = False
        end
        object frxDBJobInfoContactStreetAddress1: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 28.236246230000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactStreetAddress1'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactStreetAddress1"]')
          ParentFont = False
        end
        object frxDBJobInfoContactStreetAddress2: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 52.913425390000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactStreetAddress2'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactStreetAddress2"]')
          ParentFont = False
        end
        object frxDBJobInfoContactCity: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 77.370135390000000000
          Width = 136.063080000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactCity'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactCity"]')
          ParentFont = False
        end
        object frxDBJobInfoContactState: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 102.047315390000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactState'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactState"]')
          ParentFont = False
        end
        object frxDBJobInfoContactZip: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 157.401670000000000000
          Top = 102.047315390000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactZip'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactZip"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 127.165430000000000000
          Top = 102.047315390000000000
          Width = 26.456713590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Zip:')
          ParentFont = False
        end
        object frxDBJobInfoContactPhone: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 127.504025390000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."MainPhone"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 374.173470000000000000
          Top = 3.779535390000000000
          Width = 83.149663590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Project Name:')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 389.291590000000000000
          Top = 28.236246330000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Address:')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 411.968770000000000000
          Top = 54.472486330000000000
          Width = 45.354363590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'City:')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 411.968770000000000000
          Top = 79.149666330000000000
          Width = 45.354363590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'State:')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 502.677490000000000000
          Top = 79.370135390000000000
          Width = 26.456713590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Zip:')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 411.968770000000000000
          Top = 127.370078740157000000
          Width = 45.354363590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Lot #:')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 559.370440000000000000
          Top = 127.370078740157000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Plan #:')
          ParentFont = False
        end
        object frxDBJobInfoProjectName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 3.779535390000000000
          Width = 264.566977950000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ProjectName'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ProjectName"]')
          ParentFont = False
        end
        object frxDBJobInfoLotStreetName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 28.236245390000000000
          Width = 264.566977950000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotStreetName'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotStreetName"]')
          ParentFont = False
        end
        object frxDBJobInfoLotCity: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 53.913425390000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotCity'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotCity"]')
          ParentFont = False
        end
        object frxDBJobInfoLotState: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 79.370135390000000000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotState'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotState"]')
          ParentFont = False
        end
        object frxDBJobInfoLotZip: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 532.913730000000000000
          Top = 79.370135390000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotZip'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotZip"]')
          ParentFont = False
        end
        object frxDBJobInfoLotNumber: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 127.370078740157000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotNumber'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotNumber"]')
          ParentFont = False
        end
        object frxDBJobInfoPlanNumber: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 634.961040000000000000
          Top = 127.370078740157000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'PlanNumber'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."PlanNumber"]')
          ParentFont = False
        end
        object Line1: TfrxLineView
          AllowVectorExport = True
          Left = 364.937233830000000000
          Top = 0.000008689999999999
          Height = 151.181190490000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338590000000000000
          Top = 158.740265390000000000
          Width = 90.708723590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Billing Contact:')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338590000000000000
          Top = 203.874155390000000000
          Width = 90.708723590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Email Address:')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 34.015770000000000000
          Top = 181.417445390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Phone #:')
          ParentFont = False
        end
        object frxDBJobInfoContactName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 105.826840000000000000
          Top = 158.740265390000000000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactName'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactName"]')
          ParentFont = False
        end
        object frxDBJobInfoContactPhone1: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 105.826840000000000000
          Top = 181.417445390000000000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactPhone'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactPhone"]')
          ParentFont = False
        end
        object frxDBJobInfoContactEmail: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 105.826840000000000000
          Top = 204.094625390000000000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactEmail'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactEmail"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 517.795610000000000000
          Top = 158.740265390000000000
          Width = 45.354363590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Terms')
          ParentFont = False
        end
        object frxDBJobInfoTerms: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 570.709030000000000000
          Top = 158.740265390000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Terms'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."Terms"]')
          ParentFont = False
        end
        object Line20: TfrxLineView
          AllowVectorExport = True
          Top = 151.181198040000000000
          Width = 740.409448818898000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
      end
    end
  end
  object frxBillingSheet6: TfrxReport
    Version = '2024.1.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 45681.360258680600000000
    ReportOptions.LastChange = 45922.400060868100000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 726
    Top = 342
    Datasets = <
      item
        DataSet = frxDBBillingDetails
        DataSetName = 'frxDBBillingDetails'
      end
      item
        DataSet = frxDBBilling
        DataSetName = 'frxDBBilling'
      end
      item
        DataSet = frxDBJobInfo
        DataSetName = 'frxDBJobInfo'
      end
      item
        DataSet = frxDBProcess
        DataSetName = 'frxDBProcess'
      end
      item
        DataSet = frxDBBillingSheet
        DataSetName = 'frxDBBillingSheet'
      end>
    Variables = <>
    Style = <>
    Watermarks = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 215.900000000000000000
      PaperHeight = 279.400000000000000000
      PaperSize = 1
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Height = 22.677174040000000000
        Top = 432.000000000000000000
        Width = 740.409927000000000000
        DataSet = frxDBBillingSheet
        DataSetName = 'frxDBBillingSheet'
        RowCount = 0
        Stretched = True
        object Line8: TfrxLineView
          AllowVectorExport = True
          Left = 93.952755910000000000
          Height = 22.677174040000000000
          StretchMode = smMaxHeight
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line10: TfrxLineView
          AllowVectorExport = True
          Left = 191.992270000000000000
          Height = 22.677165350000000000
          StretchMode = smMaxHeight
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line11: TfrxLineView
          AllowVectorExport = True
          Left = 449.811023620000000000
          Height = 22.677165350000000000
          StretchMode = smMaxHeight
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line15: TfrxLineView
          AllowVectorExport = True
          Left = 638.685039370000000000
          Height = 22.677165350000000000
          StretchMode = smMaxHeight
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object frxDBBillingDetailsOptionCode: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 4.559060000000000000
          Top = 1.779530000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBBillingDetails
          DataSetName = 'frxDBBillingDetails'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBBillingSheet."PONumber"]')
          ParentFont = False
        end
        object frxDBBillingDetailsOptionDescription: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 193.653680000000000000
          Top = 1.779530000000000000
          Width = 253.228510000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBBillingDetails
          DataSetName = 'frxDBBillingDetails'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBBillingSheet."Comment"]')
        end
        object Line17: TfrxLineView
          AllowVectorExport = True
          Left = 552.929133860000000000
          Height = 22.677165350000000000
          StretchMode = smMaxHeight
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object frxDBBillingDetailsChoice1: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 96.267780000000000000
          Top = 1.779530000000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBBillingDetails
          DataSetName = 'frxDBBillingDetails'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBBillingSheet."Amount"]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 452.457020000000000000
          Top = 1.779530000000000000
          Width = 98.267731180000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBBillingDetails
          DataSetName = 'frxDBBillingDetails'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBBillingSheet."InvoiceAmount"]')
          ParentFont = False
        end
        object frxDBBillingDetailsQty: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 556.488560000000000000
          Top = 1.779530000000000000
          Width = 79.370103150000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBBillingDetails
          DataSetName = 'frxDBBillingDetails'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBBillingSheet."InvoiceDate"]')
          ParentFont = False
        end
        object frxDBBillingDetailsPrice: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 641.961040000000000000
          Top = 1.779520240000000000
          Width = 94.488213390000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBBillingDetails
          DataSetName = 'frxDBBillingDetails'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBBillingSheet."InvoiceNumber"]')
          ParentFont = False
        end
      end
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 26.456710000000000000
        Top = 19.200000000000000000
        Width = 740.409927000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Width = 740.409448820000000000
          Height = 26.456709770000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop]
          Fill.BackColor = clActiveBorder
          HAlign = haCenter
          Memo.UTF8W = (
            'Customer Billing Sheet')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 602.945280350000000000
          Top = 3.779529340000000000
          Width = 49.133860210000000000
          Height = 18.897649770000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Job #')
          ParentFont = False
        end
        object frxDBJobInfoJobNum: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 652.638220000000000000
          Top = 3.779529220000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'JobNum'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."JobNum"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 272.126160000000000000
        Top = 643.200000000000000000
        Width = 740.409927000000000000
        object Shape1: TfrxShapeView
          AllowVectorExport = True
          Top = -1.322820000000000000
          Width = 737.008343100000000000
          Height = 90.708714040000000000
          Frame.Typ = []
        end
        object Shape2: TfrxShapeView
          AllowVectorExport = True
          Top = 95.047310000000000000
          Width = 737.008343100000000000
          Height = 109.606364040000000000
          Frame.Typ = []
        end
        object frxDBProcessInvoiceProcess: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 2.779530330000000000
          Top = 114.724487600000000000
          Width = 725.669760000000000000
          Height = 86.929190000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'InvoiceProcess'
          DataSet = frxDBProcess
          DataSetName = 'frxDBProcess'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBProcess."InvoiceProcess"]')
        end
        object frxDBBillingNotes: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 2.779530330000000000
          Top = 18.677177600000000000
          Width = 725.669760000000000000
          Height = 68.031540000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Notes'
          DataSet = frxDBBilling
          DataSetName = 'frxDBBilling'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBBilling."Notes"]')
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 2.559060000000000000
          Top = -0.000000000000000028
          Width = 49.133893590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Notes')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 2.645669290000000000
          Top = 96.047310000000000000
          Width = 117.165433590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Invoice Process')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338589670000000000
          Top = 245.669478790000000000
          Width = 94.488253590000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Processed By')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 498.897960000000000000
          Top = 245.669450000000000000
          Width = 94.488253590000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Revision Date')
          ParentFont = False
        end
        object Line2: TfrxLineView
          AllowVectorExport = True
          Left = 105.826838160000000000
          Top = 260.787548770000000000
          Width = 306.141944890000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line3: TfrxLineView
          AllowVectorExport = True
          Left = 593.386202480000000000
          Top = 260.787548770000000000
          Width = 117.165466310000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Height = 234.330865790000000000
        Top = 67.200000000000000000
        Width = 740.409927000000000000
        object frxDBJobInfoDeveloper: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 3.779535290000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Developer'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."Developer"]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 3.779534450000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Developer:')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 28.236245390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Address:')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 52.692955390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Suite:')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 77.149665390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'City:')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 101.826845390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'State:')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 127.283555390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Phone:')
          ParentFont = False
        end
        object frxDBJobInfoContactStreetAddress1: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 28.236246230000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactStreetAddress1'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactStreetAddress1"]')
          ParentFont = False
        end
        object frxDBJobInfoContactStreetAddress2: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 52.913425390000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactStreetAddress2'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactStreetAddress2"]')
          ParentFont = False
        end
        object frxDBJobInfoContactCity: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 77.370135390000000000
          Width = 136.063080000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactCity'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactCity"]')
          ParentFont = False
        end
        object frxDBJobInfoContactState: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 102.047315390000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactState'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactState"]')
          ParentFont = False
        end
        object frxDBJobInfoContactZip: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 157.401670000000000000
          Top = 102.047315390000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactZip'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactZip"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 127.165430000000000000
          Top = 102.047315390000000000
          Width = 26.456713590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Zip:')
          ParentFont = False
        end
        object frxDBJobInfoContactPhone: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 127.504025390000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."MainPhone"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 374.173470000000000000
          Top = 3.779535390000000000
          Width = 83.149663590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Project Name:')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 389.291590000000000000
          Top = 28.236246330000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Address:')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 411.968770000000000000
          Top = 54.472486330000000000
          Width = 45.354363590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'City:')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 411.968770000000000000
          Top = 79.149666330000000000
          Width = 45.354363590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'State:')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 502.677490000000000000
          Top = 79.370135390000000000
          Width = 26.456713590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Zip:')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 411.968770000000000000
          Top = 127.370078740157000000
          Width = 45.354363590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Lot #:')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 559.370440000000000000
          Top = 127.370078740157000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Plan #:')
          ParentFont = False
        end
        object frxDBJobInfoProjectName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 3.779535390000000000
          Width = 264.566977950000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ProjectName'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ProjectName"]')
          ParentFont = False
        end
        object frxDBJobInfoLotStreetName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 28.236245390000000000
          Width = 264.566977950000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotStreetName'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotStreetName"]')
          ParentFont = False
        end
        object frxDBJobInfoLotCity: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 53.913425390000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotCity'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotCity"]')
          ParentFont = False
        end
        object frxDBJobInfoLotState: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 79.370135390000000000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotState'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotState"]')
          ParentFont = False
        end
        object frxDBJobInfoLotZip: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 532.913730000000000000
          Top = 79.370135390000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotZip'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotZip"]')
          ParentFont = False
        end
        object frxDBJobInfoLotNumber: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 127.370078740157000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotNumber'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotNumber"]')
          ParentFont = False
        end
        object frxDBJobInfoPlanNumber: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 634.961040000000000000
          Top = 127.370078740157000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'PlanNumber'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."PlanNumber"]')
          ParentFont = False
        end
        object Line1: TfrxLineView
          AllowVectorExport = True
          Left = 364.937233830000000000
          Top = 0.000008689999999999
          Height = 151.181190490000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338590000000000000
          Top = 158.740265390000000000
          Width = 90.708723590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Billing Contact:')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338590000000000000
          Top = 203.874155390000000000
          Width = 90.708723590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Email Address:')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 34.015770000000000000
          Top = 181.417445390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Phone #:')
          ParentFont = False
        end
        object frxDBJobInfoContactName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 105.826840000000000000
          Top = 158.740265390000000000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactName'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactName"]')
          ParentFont = False
        end
        object frxDBJobInfoContactPhone1: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 105.826840000000000000
          Top = 181.417445390000000000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactPhone'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactPhone"]')
          ParentFont = False
        end
        object frxDBJobInfoContactEmail: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 105.826840000000000000
          Top = 204.094625390000000000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactEmail'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactEmail"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 517.795610000000000000
          Top = 158.740265390000000000
          Width = 45.354363590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Terms')
          ParentFont = False
        end
        object frxDBJobInfoTerms: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 570.709030000000000000
          Top = 158.740265390000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Terms'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."Terms"]')
          ParentFont = False
        end
        object Line20: TfrxLineView
          AllowVectorExport = True
          Top = 151.181198040000000000
          Width = 740.409448818898000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        Fill.BackColor = cl3DLight
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Height = 45.354360000000000000
        Top = 364.800000000000000000
        Width = 740.409927000000000000
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 642.181510000000000000
          Top = 24.779530000000000000
          Width = 94.488253590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Invoice #')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 454.369971340000000000
          Top = 24.779530000000000000
          Width = 98.267716540000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Invoice Amount')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 452.457017560000000000
          Top = 2.000000000000000000
          Width = 98.267733620000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."BaseHouseAmount"]')
          ParentFont = False
        end
        object Line4: TfrxLineView
          AllowVectorExport = True
          Left = 93.826840000000000000
          Top = 23.055118110000000000
          Height = 22.677165350000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line6: TfrxLineView
          AllowVectorExport = True
          Left = 191.992270000000000000
          Top = 22.897680520000000000
          Height = 22.677174040000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line7: TfrxLineView
          AllowVectorExport = True
          Left = 638.535567320000000000
          Top = 22.897680520000000000
          Height = 22.677165350000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line14: TfrxLineView
          AllowVectorExport = True
          Left = 449.811023620000000000
          Top = 0.055118110000000000
          Height = 45.354345350000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 4.559060000000000000
          Top = 24.779530000000000000
          Width = 86.929193590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'P.O. #')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 140.944960000000000000
          Top = 24.779530000000000000
          Width = 49.133893590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Amount')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 556.488560000000000000
          Top = 24.779530000000000000
          Width = 79.370133590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Invoice Date')
          ParentFont = False
        end
        object Line12: TfrxLineView
          AllowVectorExport = True
          Top = 22.897641910000000000
          Width = 740.787909120000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 354.834880000000000000
          Top = 2.000000000000000000
          Width = 94.488253590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Base House')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 193.653680000000000000
          Top = 24.779530000000000000
          Width = 253.228513590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Comments')
          ParentFont = False
        end
        object Line16: TfrxLineView
          AllowVectorExport = True
          Left = 552.929133860000000000
          Height = 45.354345350000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        Fill.BackColor = cl3DLight
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Height = 100.611075290000000000
        Top = 480.000000000000000000
        Width = 740.409927000000000000
        object Shape3: TfrxShapeView
          AllowVectorExport = True
          Left = 449.811023620000000000
          Top = 0.000011249999999990
          Width = 103.181119450000000000
          Height = 100.611064040000000000
          Frame.Typ = []
        end
        object frxDBJobInfoTotalContractAmount: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 452.457020000000000000
          Top = 75.933898250000000000
          Width = 98.267716540000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."BuilderContractAmount"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 411.527830000000000000
          Top = 75.933898250000000000
          Width = 37.795303590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total')
          ParentFont = False
        end
        object frxDBJobInfoOCIP: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 452.457020000000000000
          Top = 26.456718250000000000
          Width = 98.267716540000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."OCIPAmount"]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 411.527830000000000000
          Top = 26.456718250000000000
          Width = 37.795303590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'OCIP')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 452.457020000000000000
          Top = 3.779538250000000000
          Width = 98.267716540000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."BuilderCost"]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 354.834880000000000000
          Top = 3.779538250000000000
          Width = 94.488253590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Upgrade Total')
          ParentFont = False
        end
        object Line18: TfrxLineView
          AllowVectorExport = True
          Left = 449.811023620000000000
          Top = 24.677196310000000000
          Width = 103.181102360000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line19: TfrxLineView
          AllowVectorExport = True
          Left = 449.811023620000000000
          Top = 49.133890000000000000
          Width = 103.181102360000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line21: TfrxLineView
          AllowVectorExport = True
          Left = 450.200000000000000000
          Top = 71.800000000000000000
          Width = 103.181102360000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Memo40: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 451.729190000000000000
          Top = 51.000000000000000000
          Width = 98.267716540000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."Adjustment"]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 372.400000000000000000
          Top = 51.000000000000000000
          Width = 76.195303590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Adjustment')
          ParentFont = False
        end
      end
    end
  end
  object datBillingSheetDetails: TFDQuery
    OnCalcFields = datBillingSheetDetailsCalcFields
    OnNewRecord = datBillingSheetDetailsNewRecord
    Connection = dmOptionsSelector.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM mpcs.dbo.LotBillingSheetDetails'
      'WHERE JobID = :JobID')
    Left = 704
    Top = 448
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 419403
      end>
    object datBillingSheetDetailsID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datBillingSheetDetailsJobID: TIntegerField
      FieldName = 'JobID'
      Origin = 'JobID'
    end
    object datBillingSheetDetailsPONumber: TStringField
      FieldName = 'PONumber'
      Origin = 'PONumber'
      Size = 50
    end
    object datBillingSheetDetailsAmount: TCurrencyField
      FieldName = 'Amount'
      Origin = 'Amount'
    end
    object datBillingSheetDetailsComment: TStringField
      FieldName = 'Comment'
      Origin = 'Comment'
      Size = 500
    end
    object datBillingSheetDetailsInvoiceDate: TSQLTimeStampField
      FieldName = 'InvoiceDate'
      Origin = 'InvoiceDate'
    end
    object datBillingSheetDetailsInvoiceNumber: TStringField
      FieldName = 'InvoiceNumber'
      Origin = 'InvoiceNumber'
      Size = 50
    end
    object datBillingSheetDetailsInvoiceAmount: TCurrencyField
      FieldName = 'InvoiceAmount'
      Origin = 'InvoiceAmount'
    end
    object datBillingSheetDetailssAmount: TStringField
      FieldKind = fkInternalCalc
      FieldName = 'sAmount'
    end
  end
  object dsBillingSheetDetails: TDataSource
    DataSet = datBillingSheetDetails
    Left = 792
    Top = 448
  end
  object frxBillingSheet7: TfrxReport
    Version = '2024.1.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 45681.360258680600000000
    ReportOptions.LastChange = 45922.400373946800000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 824
    Top = 342
    Datasets = <
      item
        DataSet = frxDBBillingDetails
        DataSetName = 'frxDBBillingDetails'
      end
      item
        DataSet = frxDBBilling
        DataSetName = 'frxDBBilling'
      end
      item
        DataSet = frxDBJobInfo
        DataSetName = 'frxDBJobInfo'
      end
      item
        DataSet = frxDBProcess
        DataSetName = 'frxDBProcess'
      end
      item
        DataSet = frxDBBillingSheet
        DataSetName = 'frxDBBillingSheet'
      end
      item
        DataSet = frxDBSelectedOptions
        DataSetName = 'frxDBSelectedOptions'
      end>
    Variables = <>
    Style = <>
    Watermarks = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 215.900000000000000000
      PaperHeight = 279.400000000000000000
      PaperSize = 1
      LeftMargin = 9.906000000000000000
      RightMargin = 9.906000000000000000
      TopMargin = 9.906000000000000000
      BottomMargin = 9.906000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Height = 18.897644040000000000
        Top = 491.338900000000000000
        Width = 741.120478640000000000
        DataSet = frxDBBillingSheet
        DataSetName = 'frxDBBillingSheet'
        RowCount = 0
        Stretched = True
        object Line8: TfrxLineView
          AllowVectorExport = True
          Left = 112.850405910000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line10: TfrxLineView
          AllowVectorExport = True
          Left = 191.992270000000000000
          Height = 18.897637795275600000
          StretchMode = smMaxHeight
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line11: TfrxLineView
          AllowVectorExport = True
          Left = 449.811023620000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line15: TfrxLineView
          AllowVectorExport = True
          Left = 638.685039370000000000
          Height = 18.897637795275600000
          StretchMode = smMaxHeight
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object frxDBBillingDetailsOptionCode: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = -0.220470000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBBillingDetails
          DataSetName = 'frxDBBillingDetails'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBBillingSheet."PONumber"]')
          ParentFont = False
        end
        object frxDBBillingDetailsOptionDescription: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 193.653680000000000000
          Top = -0.220470000000000000
          Width = 253.228510000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBBillingDetails
          DataSetName = 'frxDBBillingDetails'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBBillingSheet."Comment"]')
        end
        object Line17: TfrxLineView
          AllowVectorExport = True
          Left = 552.929133860000000000
          Height = 18.897637795275600000
          StretchMode = smMaxHeight
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object frxDBBillingDetailsChoice1: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 118.944960000000000000
          Top = -0.220470000000000000
          Width = 71.811008980000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBBillingSheet
          DataSetName = 'frxDBBillingSheet'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBBillingSheet."sAmount"]')
          ParentFont = False
        end
      end
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 26.456710000000000000
        Top = 18.897650000000000000
        Width = 741.120478640000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Width = 740.409448820000000000
          Height = 26.456709770000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop]
          Fill.BackColor = clActiveBorder
          HAlign = haCenter
          Memo.UTF8W = (
            'Customer Billing Sheet')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 602.945280350000000000
          Top = 3.779529340000000000
          Width = 49.133860210000000000
          Height = 18.897649770000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Job #')
          ParentFont = False
        end
        object frxDBJobInfoJobNum: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 652.638220000000000000
          Top = 3.779529220000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'JobNum'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."JobNum"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 136.063080000000000000
        Top = 695.433520000000000000
        Width = 741.120478640000000000
        object Shape1: TfrxShapeView
          AllowVectorExport = True
          Width = 737.008343100000000000
          Height = 90.708714040000000000
          Frame.Typ = []
        end
        object frxDBBillingNotes: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 2.779530330000000000
          Top = 19.999997600000000000
          Width = 359.055118110000000000
          Height = 68.031540000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Notes'
          DataSet = frxDBBilling
          DataSetName = 'frxDBBilling'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBBilling."Notes"]')
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 2.559060000000000000
          Top = 1.322820000000000000
          Width = 49.133893590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Notes')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338589670000000000
          Top = 107.149688790000000000
          Width = 94.488253590000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Processed By')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 498.897960000000000000
          Top = 107.149660000000000000
          Width = 94.488253590000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Revision Date')
          ParentFont = False
        end
        object Line2: TfrxLineView
          AllowVectorExport = True
          Left = 105.826838160000000000
          Top = 122.267758770000000000
          Width = 306.141944890000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line3: TfrxLineView
          AllowVectorExport = True
          Left = 593.386202480000000000
          Top = 122.267758770000000000
          Width = 117.165466310000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Left = 369.393940000000000000
          Top = 1.322820000000000000
          Width = 117.165433590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Invoice Process')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 368.614410000000000000
          Top = 21.220470000000000000
          Width = 359.055118110000000000
          Height = 68.031496062992100000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'InvoiceProcess'
          DataSet = frxDBProcess
          DataSetName = 'frxDBProcess'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBProcess."InvoiceProcess"]')
        end
        object Line21: TfrxLineView
          AllowVectorExport = True
          Left = 365.834869380000000000
          Top = 0.881887660000000000
          Height = 88.818897637795300000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Height = 207.874155790000000000
        Top = 68.031540000000000000
        Width = 741.120478640000000000
        object frxDBJobInfoDeveloper: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 3.779535290000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Developer'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."Developer"]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 3.779534450000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Developer:')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 26.236245390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Address:')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 48.692955390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Suite:')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 71.149665390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'City:')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 93.826845390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'State:')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 12.795299670000000000
          Top = 117.283555390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Phone:')
          ParentFont = False
        end
        object frxDBJobInfoContactStreetAddress1: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 26.236246230000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactStreetAddress1'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactStreetAddress1"]')
          ParentFont = False
        end
        object frxDBJobInfoContactStreetAddress2: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 48.913425390000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactStreetAddress2'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactStreetAddress2"]')
          ParentFont = False
        end
        object frxDBJobInfoContactCity: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 71.370135390000000000
          Width = 136.063080000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactCity'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactCity"]')
          ParentFont = False
        end
        object frxDBJobInfoContactState: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 94.047315390000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactState'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactState"]')
          ParentFont = False
        end
        object frxDBJobInfoContactZip: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 157.401670000000000000
          Top = 94.047315390000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactZip'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactZip"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 127.165430000000000000
          Top = 94.047315390000000000
          Width = 26.456713590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Zip:')
          ParentFont = False
        end
        object frxDBJobInfoContactPhone: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 85.370130000000000000
          Top = 117.504025390000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."MainPhone"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 374.173470000000000000
          Top = 3.779535390000000000
          Width = 83.149663590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Project Name:')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 389.291590000000000000
          Top = 26.236246230000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Address:')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 411.968770000000000000
          Top = 48.913425390000000000
          Width = 45.354363590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'City:')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 411.968770000000000000
          Top = 71.370135390000000000
          Width = 45.354363590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'State:')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 502.677490000000000000
          Top = 71.370135390000000000
          Width = 26.456713590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Zip:')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 411.968770000000000000
          Top = 117.504025390000000000
          Width = 45.354363590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Lot #:')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 559.370440000000000000
          Top = 117.504025390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Plan #:')
          ParentFont = False
        end
        object frxDBJobInfoProjectName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 3.779535390000000000
          Width = 264.566977950000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ProjectName'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ProjectName"]')
          ParentFont = False
        end
        object frxDBJobInfoLotStreetName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 26.236246230000000000
          Width = 264.566977950000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotStreetName'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotStreetName"]')
          ParentFont = False
        end
        object frxDBJobInfoLotCity: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 48.913425390000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotCity'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotCity"]')
          ParentFont = False
        end
        object frxDBJobInfoLotState: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 71.370135390000000000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotState'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotState"]')
          ParentFont = False
        end
        object frxDBJobInfoLotZip: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 532.913730000000000000
          Top = 71.370135390000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotZip'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotZip"]')
          ParentFont = False
        end
        object frxDBJobInfoLotNumber: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 461.102660000000000000
          Top = 117.504025390000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'LotNumber'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."LotNumber"]')
          ParentFont = False
        end
        object frxDBJobInfoPlanNumber: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 634.961040000000000000
          Top = 117.504025390000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'PlanNumber'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."PlanNumber"]')
          ParentFont = False
        end
        object Line1: TfrxLineView
          AllowVectorExport = True
          Left = 364.937233830000000000
          Top = 0.000008689999999999
          Height = 139.842600490000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338590000000000000
          Top = 144.740265390000000000
          Width = 90.708723590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Billing Contact:')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338590000000000000
          Top = 185.874155390000000000
          Width = 90.708723590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Email Address:')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 34.015770000000000000
          Top = 165.417445390000000000
          Width = 68.031543590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Phone #:')
          ParentFont = False
        end
        object frxDBJobInfoContactName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 105.826840000000000000
          Top = 144.740265390000000000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactName'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactName"]')
          ParentFont = False
        end
        object frxDBJobInfoContactPhone1: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 105.826840000000000000
          Top = 165.417445390000000000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactPhone'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactPhone"]')
          ParentFont = False
        end
        object frxDBJobInfoContactEmail: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 105.826840000000000000
          Top = 186.094625390000000000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ContactEmail'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."ContactEmail"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 517.795610000000000000
          Top = 144.740265390000000000
          Width = 45.354363590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Terms')
          ParentFont = False
        end
        object frxDBJobInfoTerms: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 570.709030000000000000
          Top = 144.740265390000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Terms'
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBJobInfo."Terms"]')
          ParentFont = False
        end
        object Line20: TfrxLineView
          AllowVectorExport = True
          Top = 141.181198040000000000
          Width = 740.409448820000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        Fill.BackColor = cl3DLight
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Height = 45.354360000000000000
        Top = 423.307360000000000000
        Width = 741.120478640000000000
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 642.181510000000000000
          Top = 24.779530000000000000
          Width = 94.488253590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Invoice #')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 454.369971340000000000
          Top = 24.779530000000000000
          Width = 98.267716540000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Invoice Amount')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 452.457017560000000000
          Top = 2.000000000000000000
          Width = 98.267733620000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."BaseHouseAmount"]')
          ParentFont = False
        end
        object Line4: TfrxLineView
          AllowVectorExport = True
          Left = 112.724490000000000000
          Top = 23.055118110000000000
          Height = 22.677165350000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line6: TfrxLineView
          AllowVectorExport = True
          Left = 191.992270000000000000
          Top = 22.897680520000000000
          Height = 22.677174040000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line7: TfrxLineView
          AllowVectorExport = True
          Left = 638.535567320000000000
          Top = 22.897680520000000000
          Height = 22.677165350000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Line14: TfrxLineView
          AllowVectorExport = True
          Left = 449.811023620000000000
          Top = 0.055118110000000000
          Height = 45.354345350000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 2.559060000000000000
          Top = 24.779530000000000000
          Width = 109.606373590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'P.O. #')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 140.944960000000000000
          Top = 24.779530000000000000
          Width = 49.133893590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Amount')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 556.488560000000000000
          Top = 24.779530000000000000
          Width = 79.370133590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Invoice Date')
          ParentFont = False
        end
        object Line12: TfrxLineView
          AllowVectorExport = True
          Top = 22.897641910000000000
          Width = 740.787909120000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 354.834880000000000000
          Top = 2.000000000000000000
          Width = 94.488253590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Base House')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 193.653680000000000000
          Top = 24.779530000000000000
          Width = 253.228513590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Comments')
          ParentFont = False
        end
        object Line16: TfrxLineView
          AllowVectorExport = True
          Left = 552.929133860000000000
          Height = 45.354345350000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        Fill.BackColor = cl3DLight
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Height = 100.611075290000000000
        Top = 532.913730000000000000
        Width = 741.120478640000000000
        object Shape3: TfrxShapeView
          AllowVectorExport = True
          Left = 449.811023620000000000
          Top = 0.000011250000000018
          Width = 103.181119450000000000
          Height = 96.000000000000000000
          Frame.Typ = []
        end
        object frxDBJobInfoTotalContractAmount: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 452.457020000000000000
          Top = 74.333898250000000000
          Width = 98.267716540000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."BuilderContractAmount"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 411.527830000000000000
          Top = 74.333898250000000000
          Width = 37.795303590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total')
          ParentFont = False
        end
        object frxDBJobInfoOCIP: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 452.457020000000000000
          Top = 26.456718250000000000
          Width = 98.267716540000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."OCIPAmount"]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 411.527830000000000000
          Top = 26.456718250000000000
          Width = 37.795303590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'OCIP')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 452.457020000000000000
          Top = 3.779538250000000000
          Width = 98.267716540000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."BuilderCost"]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 354.834880000000000000
          Top = 3.779538250000000000
          Width = 94.488253590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Upgrade Total')
          ParentFont = False
        end
        object Line18: TfrxLineView
          AllowVectorExport = True
          Left = 449.811023620000000000
          Top = 24.677196310000000000
          Width = 103.181102360000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line19: TfrxLineView
          AllowVectorExport = True
          Left = 449.811023620000000000
          Top = 49.133890000000000000
          Width = 103.181102360000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Line22: TfrxLineView
          AllowVectorExport = True
          Left = 450.200000000000000000
          Top = 72.200000000000000000
          Width = 103.181102360000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Memo45: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 451.729190000000000000
          Top = 51.000000000000000000
          Width = 98.267716540000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBJobInfo
          DataSetName = 'frxDBJobInfo'
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBJobInfo."Adjustment"]')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Left = 353.200000000000000000
          Top = 51.000000000000000000
          Width = 95.395303590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Adjustment')
          ParentFont = False
        end
      end
      object Header2: TfrxHeader
        FillType = ftBrush
        Fill.BackColor = cl3DLight
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Height = 22.677180000000000000
        Top = 336.378170000000000000
        Width = 741.120478640000000000
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 7.559060000000000000
          Top = 1.779530000000000000
          Width = 132.283553590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Option Code')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 143.622140000000000000
          Top = 1.779530000000000000
          Width = 472.441253590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Description')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 623.622450000000000000
          Top = 1.779530000000000000
          Width = 109.606373590000000000
          Height = 18.897651670000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Builder Price')
          ParentFont = False
        end
      end
      object MasterData2: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 19.118120000000000000
        Top = 381.732530000000000000
        Width = 741.120478640000000000
        DataSet = frxDBSelectedOptions
        DataSetName = 'frxDBSelectedOptions'
        RowCount = 0
        object frxDBSelectedOptionsOptionCode: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 6.559060000000000000
          Width = 132.283550000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'OptionCode'
          DataSet = frxDBSelectedOptions
          DataSetName = 'frxDBSelectedOptions'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBSelectedOptions."OptionCode"]')
          ParentFont = False
        end
        object frxDBSelectedOptionsOptionDescription: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 143.622140000000000000
          Top = 0.220470000000000000
          Width = 472.441250000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'OptionDescription'
          DataSet = frxDBSelectedOptions
          DataSetName = 'frxDBSelectedOptions'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBSelectedOptions."OptionDescription"]')
        end
        object frxDBSelectedOptionsExtPrice: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 623.622450000000000000
          Top = 0.220470000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ExtPrice'
          DataSet = frxDBSelectedOptions
          DataSetName = 'frxDBSelectedOptions'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBSelectedOptions."ExtPrice"]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBSelectedOptions: TfrxDBDataset
    UserName = 'frxDBSelectedOptions'
    CloseDataSource = False
    DataSet = qrySelectedOptions
    BCDToCurrency = False
    DataSetOptions = []
    Left = 376
    Top = 431
    FieldDefs = <
      item
        FieldName = 'JobID'
      end
      item
        FieldName = 'ProjectOptionsPricingProgramID'
      end
      item
        FieldName = 'OptionCode'
        FieldType = fftString
        Size = 50
      end
      item
        FieldName = 'OptionDescription'
        FieldType = fftString
        Size = 500
      end
      item
        FieldName = 'Choice1'
        FieldType = fftString
        Size = 1007
      end
      item
        FieldName = 'Choice2'
        FieldType = fftString
        Size = 250
      end
      item
        FieldName = 'Qty'
      end
      item
        FieldName = 'Price'
        FieldType = fftString
        Size = 4000
      end
      item
        FieldName = 'CalcPrice'
      end
      item
        FieldName = 'ExtPrice'
      end
      item
        FieldName = 'OptionSortOrder'
      end>
  end
  object mPOs: TdxMemData
    Indexes = <>
    SortOptions = []
    OnCalcFields = mPOsCalcFields
    Left = 504
    Top = 159
    object mPOsPONumber: TStringField
      FieldName = 'PONumber'
    end
    object mPOsAmount: TCurrencyField
      FieldName = 'Amount'
    end
    object mPOsComment: TStringField
      FieldName = 'Comment'
    end
    object mPOsInvoiceAmount: TCurrencyField
      FieldName = 'InvoiceAmount'
    end
    object mPOsInvoiceDate: TStringField
      FieldName = 'InvoiceDate'
    end
    object mPOsInvoiceNumber: TStringField
      FieldName = 'InvoiceNumber'
    end
    object mPOssAmount: TStringField
      FieldKind = fkCalculated
      FieldName = 'sAmount'
      Calculated = True
    end
    object mPOsID: TIntegerField
      FieldName = 'ID'
    end
    object mPOsJobID: TIntegerField
      FieldName = 'JobID'
    end
  end
end
