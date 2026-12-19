object frmOperationDEF: TfrmOperationDEF
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Operations'
  ClientHeight = 855
  ClientWidth = 433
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
  object pnlStage5: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 433
    Height = 240
    Align = alTop
    Buttons = []
    Caption = 'Stage 5 - Material Ordered'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    DesignSize = (
      427
      234)
    object Label12: TLabel
      Left = 180
      Top = 26
      Width = 73
      Height = 13
      Caption = 'In House Labor'
    end
    object Label13: TLabel
      Left = 291
      Top = 26
      Width = 12
      Height = 13
      Caption = 'By'
    end
    object Label104: TLabel
      Left = 24
      Top = 188
      Width = 129
      Height = 13
      Hint = 'OrderComplete_Date'
      Alignment = taRightJustify
      Anchors = [akLeft, akBottom]
      Caption = 'Material Ordered Complete'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label1: TLabel
      Left = 291
      Top = 188
      Width = 12
      Height = 13
      Hint = 'OrderComplete_By'
      Alignment = taRightJustify
      Anchors = [akLeft, akBottom]
      Caption = 'By'
    end
    object grdSummary: TcxGrid
      Left = 13
      Top = 50
      Width = 397
      Height = 112
      TabOrder = 1
      TabStop = False
      object btvSummary: TcxGridDBBandedTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = btvSummaryEditing
        DataController.DataSource = dsSummary
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'Title'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnMoving = False
        OptionsCustomize.ColumnSorting = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsSelection.InvertSelect = False
        OptionsView.GroupByBox = False
        Styles.ContentOdd = styOdd
        Bands = <
          item
            Width = 145
          end
          item
            Caption = 'Labor'
            Width = 122
          end
          item
            Caption = 'Material'
            Width = 116
          end>
        object btvSummaryTitle: TcxGridDBBandedColumn
          Caption = 'PO Ordering Process'
          DataBinding.FieldName = 'Title'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 130
          Position.BandIndex = 0
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object btvSummaryJobID: TcxGridDBBandedColumn
          DataBinding.FieldName = 'JobID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
          Position.BandIndex = 0
          Position.ColIndex = 1
          Position.RowIndex = 0
        end
        object btvSummaryProductLineID: TcxGridDBBandedColumn
          DataBinding.FieldName = 'ProductLineID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
          Position.BandIndex = 0
          Position.ColIndex = 2
          Position.RowIndex = 0
        end
        object btvSummaryTotal: TcxGridDBBandedColumn
          DataBinding.FieldName = 'Total'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Position.BandIndex = 0
          Position.ColIndex = 3
          Position.RowIndex = 0
        end
        object btvSummaryLabor: TcxGridDBBandedColumn
          Caption = 'Total'
          DataBinding.FieldName = 'Labor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 55
          Position.BandIndex = 1
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object btvSummaryLaborPercComplete: TcxGridDBBandedColumn
          Caption = '% Comp'
          DataBinding.FieldName = 'LaborPerc'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0%;(,0.0%)'
          HeaderAlignmentHorz = taCenter
          Width = 60
          Position.BandIndex = 1
          Position.ColIndex = 1
          Position.RowIndex = 0
        end
        object btvSummaryMaterial: TcxGridDBBandedColumn
          Caption = 'Qty'
          DataBinding.FieldName = 'Material'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 55
          Position.BandIndex = 2
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object btvSummaryMaterialPercComplete: TcxGridDBBandedColumn
          Caption = '% Comp'
          DataBinding.FieldName = 'MaterialPerc'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0%;(,0.0%)'
          HeaderAlignmentHorz = taCenter
          Width = 60
          Position.BandIndex = 2
          Position.ColIndex = 1
          Position.RowIndex = 0
        end
      end
      object lvSummary: TcxGridLevel
        GridView = btvSummary
      end
    end
    object btnViewPOs: TButton
      Left = 11
      Top = 21
      Width = 75
      Height = 25
      Caption = 'View PO'#39's'
      TabOrder = 0
      TabStop = False
      OnClick = btnViewPOsClick
    end
    object lbPONotComplete: TcxLabel
      Left = 182
      Top = 165
      Caption = 'All PO Orders not Complete'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clRed
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      TabOrder = 2
    end
    object edtInHouseBy: TcxDBTextEdit
      Left = 309
      Top = 23
      DataBinding.DataField = 'InHouseBy'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 74
    end
    object cxDBCheckBox1: TcxDBCheckBox
      Left = 259
      Top = 25
      DataBinding.DataField = 'InHouseLabor'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
    end
    object edtMargin: TcxDBCurrencyEdit
      Left = 180
      Top = 207
      DataBinding.DataField = 'MarginPOComplete'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.0 %;(,0.0 %)'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 59
    end
    object cxLabel1: TcxLabel
      Left = 30
      Top = 208
      Caption = 'PO Ordered Complete Margin'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 8
      AnchorX = 174
    end
    object cbMOC: TcxCheckBox
      Left = 159
      Top = 182
      Properties.Alignment = taRightJustify
      Style.TransparentBorder = False
      TabOrder = 5
      OnClick = cbMOCClick
    end
    object edtOrderCompleteDate: TcxDBDateEdit
      Tag = 1
      Left = 180
      Top = 182
      Anchors = [akLeft, akBottom]
      DataBinding.DataField = 'OrderComplete_Date'
      DataBinding.DataSource = dsProduct
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnCloseUp = edtOrderCompleteDatePropertiesCloseUp
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      OnExit = edtOrderCompleteDatePropertiesCloseUp
      Width = 95
    end
    object edtOrderCompleteBy: TcxDBTextEdit
      Left = 310
      Top = 182
      Anchors = [akLeft, akBottom]
      DataBinding.DataField = 'OrderComplete_By'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 100
    end
  end
  object pnlStage6: TJvCaptionPanel
    Left = 0
    Top = 281
    Width = 433
    Height = 81
    Align = alTop
    Buttons = []
    Caption = 'Stage 6 - Material Received'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object Label252: TLabel
      Left = 43
      Top = 26
      Width = 131
      Height = 13
      Hint = 'Materials_Scheduled_Date'
      Alignment = taRightJustify
      Caption = 'Schedule Material Received'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 56
      Top = 53
      Width = 118
      Height = 13
      Hint = 'Materials_Received_Date'
      Alignment = taRightJustify
      Caption = 'Actual Material Received'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 291
      Top = 53
      Width = 12
      Height = 13
      Hint = 'Materials_Received_By'
      Alignment = taRightJustify
      Caption = 'By'
    end
    object edtMaterialsScheduledDate: TcxDBDateEdit
      Tag = 1
      Left = 180
      Top = 23
      DataBinding.DataField = 'MaterialReceivedDate'
      DataBinding.DataSource = dsJobSchedule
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
    object edtMaterialsReceivedDate: TcxDBDateEdit
      Tag = 1
      Left = 180
      Top = 50
      DataBinding.DataField = 'Materials_Received_Date'
      DataBinding.DataSource = dsProduct
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnCloseUp = edtMaterialsReceivedDatePropertiesCloseUp
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      OnExit = edtMaterialsReceivedDatePropertiesCloseUp
      Width = 95
    end
    object edtMaterialsReceivedBy: TcxDBTextEdit
      Left = 310
      Top = 50
      DataBinding.DataField = 'Materials_Received_By'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 100
    end
  end
  object pnlStage7: TJvCaptionPanel
    Left = 0
    Top = 362
    Width = 433
    Height = 81
    Align = alTop
    Buttons = []
    Caption = 'Stage 7 - Material Delivered to Job'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object Label259: TLabel
      Left = 52
      Top = 53
      Width = 122
      Height = 13
      Hint = 'DeliveryInstall_Complete'
      Alignment = taRightJustify
      Caption = 'Actual Material Del to Job'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 291
      Top = 53
      Width = 12
      Height = 13
      Hint = 'DeliveryInstall_By'
      Alignment = taRightJustify
      Caption = 'By'
    end
    object Label5: TLabel
      Left = 39
      Top = 26
      Width = 135
      Height = 13
      Hint = 'ProductJobSchedule.MaterialDeliveryDate'
      Alignment = taRightJustify
      Caption = 'Schedule Material Del to Job'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object edtDeliveryInstallComplete: TcxDBDateEdit
      Tag = 1
      Left = 180
      Top = 50
      DataBinding.DataField = 'DeliveryInstall_Complete'
      DataBinding.DataSource = dsProduct
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnChange = edtDeliveryInstallCompletePropertiesChange
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      OnExit = edtDeliveryInstallCompletePropertiesChange
      Width = 95
    end
    object edtDeliveryInstallBy: TcxDBTextEdit
      Left = 310
      Top = 50
      DataBinding.DataField = 'DeliveryInstall_By'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 100
    end
    object edtMaterialDeliveryDate: TcxDBDateEdit
      Tag = 1
      Left = 180
      Top = 23
      DataBinding.DataField = 'MaterialDeliveryDate'
      DataBinding.DataSource = dsJobSchedule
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
  end
  object pnlStage9: TJvCaptionPanel
    Left = 0
    Top = 602
    Width = 433
    Height = 102
    Align = alTop
    Buttons = []
    Caption = 'Stage 9 - Install Complete'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    ExplicitTop = 579
    object Label113: TLabel
      Left = 51
      Top = 30
      Width = 123
      Height = 13
      Hint = 'ProductJobSchedule.InstallCompleteDate'
      Alignment = taRightJustify
      Caption = 'Schedule Install Complete'
    end
    object Label240: TLabel
      Left = 64
      Top = 69
      Width = 110
      Height = 13
      Hint = 'InstallInspected_Complete'
      Alignment = taRightJustify
      Caption = 'Actual Install Complete'
    end
    object Label7: TLabel
      Left = 291
      Top = 69
      Width = 12
      Height = 13
      Hint = 'InstallInspected_By'
      Alignment = taRightJustify
      Caption = 'By'
    end
    object edtInstallCompleteDate: TcxDBDateEdit
      Tag = 1
      Left = 180
      Top = 27
      DataBinding.DataField = 'InstallCompleteDate'
      DataBinding.DataSource = dsJobSchedule
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 95
    end
    object edtInstallInspectedComplete: TcxDBDateEdit
      Tag = 1
      Left = 180
      Top = 66
      DataBinding.DataField = 'InstallInspected_Complete'
      DataBinding.DataSource = dsProduct
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnChange = edtInstallInspectedCompletePropertiesChange
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      OnExit = edtInstallInspectedCompletePropertiesChange
      Width = 95
    end
    object edtInstallInspectedBy: TcxDBTextEdit
      Left = 310
      Top = 66
      DataBinding.DataField = 'InstallInspected_By'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 100
    end
    object lbPONotCompleteIC: TcxLabel
      Left = 180
      Top = 49
      Caption = 'All PO Orders not Complete'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clRed
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      TabOrder = 3
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 433
    Height = 41
    Align = alTop
    TabOrder = 0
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
      Images = ButtonImageList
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
      object btnAdmin: TToolButton
        Left = 94
        Top = 0
        Caption = 'Admin'
        ImageIndex = 2
        Style = tbsCheck
        OnClick = btnAdminClick
      end
    end
    object pnlProductLine: TPanel
      Left = 247
      Top = 1
      Width = 185
      Height = 39
      Align = alRight
      Caption = 'ProductLine'
      Color = clBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 1
      OnDblClick = pnlProductLineDblClick
    end
  end
  object pnlJobReview: TJvCaptionPanel
    Left = 0
    Top = 704
    Width = 433
    Height = 151
    Align = alClient
    Buttons = []
    Caption = 'Stage 10 - Job Review'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 5
    ExplicitTop = 681
    ExplicitHeight = 143
    object Label10: TLabel
      Left = 13
      Top = 25
      Width = 55
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Review'
    end
    object Label11: TLabel
      Left = 247
      Top = 25
      Width = 12
      Height = 13
      Hint = 'InstallInspected_By'
      Alignment = taRightJustify
      Caption = 'By'
    end
    object Label14: TLabel
      Left = 18
      Top = 49
      Width = 50
      Height = 13
      Alignment = taRightJustify
      Caption = 'Comments'
    end
    object edtJobReviewDate: TcxDBDateEdit
      Tag = 1
      Left = 74
      Top = 22
      DataBinding.DataField = 'JobReviewDate'
      DataBinding.DataSource = dsProduct
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnChange = edtJobReviewDatePropertiesChange
      Properties.OnValidate = edtActualInstallStartDatePropertiesValidate
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 95
    end
    object edtJobReviewBy: TcxDBTextEdit
      Left = 265
      Top = 22
      DataBinding.DataField = 'JobReviewBy'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 100
    end
    object mJobReviewComments: TcxDBMemo
      Left = 74
      Top = 49
      DataBinding.DataField = 'JobReviewComments'
      DataBinding.DataSource = dsProduct
      Properties.ScrollBars = ssVertical
      TabOrder = 2
      Height = 80
      Width = 291
    end
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 443
    Width = 433
    Height = 159
    Align = alTop
    TabOrder = 6
    Properties.ActivePage = tsNonAppliances
    Properties.CustomButtons.Buttons = <>
    ClientRectBottom = 159
    ClientRectRight = 433
    ClientRectTop = 24
    object tsNonAppliances: TcxTabSheet
      Caption = 'tsNonAppliances'
      ImageIndex = 0
      ExplicitWidth = 289
      ExplicitHeight = 169
      object pnlStage8: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 433
        Height = 135
        Align = alClient
        Buttons = []
        Caption = 'Stage 8 - Install Start'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        ExplicitLeft = -1
        ExplicitTop = -6
        object Label9: TLabel
          Left = 85
          Top = 107
          Width = 89
          Height = 13
          Alignment = taRightJustify
          Caption = 'Actual Install Start'
        end
        object Label6: TLabel
          Left = 70
          Top = 80
          Width = 102
          Height = 13
          Hint = 'ProductJobSchedule.InstallStartDate'
          Alignment = taRightJustify
          Caption = 'Schedule Install Start'
        end
        object Label8: TLabel
          Left = 292
          Top = 107
          Width = 12
          Height = 13
          Hint = 'InstallInspected_By'
          Alignment = taRightJustify
          Caption = 'By'
        end
        object Label385: TLabel
          Left = 52
          Top = 26
          Width = 122
          Height = 13
          Alignment = taRightJustify
          Caption = 'Scheduled Template Date'
        end
        object Label387: TLabel
          Left = 71
          Top = 53
          Width = 103
          Height = 13
          Alignment = taRightJustify
          Caption = 'Actual Template Date'
        end
        object Label386: TLabel
          Left = 291
          Top = 26
          Width = 12
          Height = 13
          Alignment = taRightJustify
          Caption = 'By'
        end
        object Label388: TLabel
          Left = 291
          Top = 53
          Width = 12
          Height = 13
          Alignment = taRightJustify
          Caption = 'By'
        end
        object edtActualInstallStartDate: TcxDBDateEdit
          Tag = 1
          Left = 180
          Top = 104
          DataBinding.DataField = 'InstallStart_Date'
          DataBinding.DataSource = dsProduct
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.OnChange = edtActualInstallStartDatePropertiesChange
          Properties.OnValidate = edtActualInstallStartDatePropertiesValidate
          StyleDisabled.TextColor = clWindowText
          TabOrder = 4
          OnExit = edtInstallInspectedCompletePropertiesChange
          Width = 95
        end
        object edtInstallStartDate: TcxDBDateEdit
          Tag = 1
          Left = 180
          Top = 77
          DataBinding.DataField = 'InstallStartDate'
          DataBinding.DataSource = dsJobSchedule
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          StyleDisabled.TextColor = clWindowText
          TabOrder = 5
          Width = 95
        end
        object edtInstallStartBy: TcxDBTextEdit
          Left = 310
          Top = 104
          DataBinding.DataField = 'InstallStart_By'
          DataBinding.DataSource = dsProduct
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 6
          Width = 100
        end
        object edtScheduledTemplateDate: TcxDBDateEdit
          Tag = 1
          Left = 180
          Top = 23
          DataBinding.DataField = 'ScheduledTemplateDate'
          DataBinding.DataSource = dsProduct
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.OnChange = edtScheduledTemplateDatePropertiesChange
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          OnExit = edtScheduledTemplateDatePropertiesChange
          Width = 95
        end
        object edtActualTemplateDate: TcxDBDateEdit
          Tag = 1
          Left = 180
          Top = 50
          DataBinding.DataField = 'ActualTemplateDate'
          DataBinding.DataSource = dsProduct
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.OnChange = edtActualTemplateDatePropertiesChange
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          OnExit = edtActualTemplateDatePropertiesChange
          Width = 95
        end
        object edtScheduledTemplateBy: TcxDBTextEdit
          Left = 310
          Top = 23
          DataBinding.DataField = 'ScheduledTemplateBy'
          DataBinding.DataSource = dsProduct
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          Width = 100
        end
        object edtActualTemplateBy: TcxDBTextEdit
          Left = 309
          Top = 50
          DataBinding.DataField = 'ActualTemplateBy'
          DataBinding.DataSource = dsProduct
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 3
          Width = 100
        end
      end
    end
    object tsAppliances: TcxTabSheet
      Caption = 'tsAppliances'
      ImageIndex = 1
      ExplicitWidth = 289
      ExplicitHeight = 169
      object pnlStage8App: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 433
        Height = 135
        Align = alClient
        Buttons = []
        Caption = 'Stage 8 - Install Start'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        ExplicitTop = 8
        ExplicitWidth = 289
        ExplicitHeight = 136
        object Label15: TLabel
          Left = 85
          Top = 107
          Width = 89
          Height = 13
          Alignment = taRightJustify
          Caption = 'Actual Install Start'
        end
        object Label16: TLabel
          Left = 70
          Top = 80
          Width = 102
          Height = 13
          Hint = 'ProductJobSchedule.InstallStartDate'
          Alignment = taRightJustify
          Caption = 'Schedule Install Start'
        end
        object Label17: TLabel
          Left = 292
          Top = 107
          Width = 12
          Height = 13
          Hint = 'InstallInspected_By'
          Alignment = taRightJustify
          Caption = 'By'
        end
        object Label18: TLabel
          Left = 59
          Top = 26
          Width = 115
          Height = 13
          Alignment = taRightJustify
          Caption = 'Scheduled Prewalk Date'
        end
        object Label19: TLabel
          Left = 78
          Top = 53
          Width = 96
          Height = 13
          Alignment = taRightJustify
          Caption = 'Actual Prewalk Date'
        end
        object Label20: TLabel
          Left = 291
          Top = 26
          Width = 12
          Height = 13
          Alignment = taRightJustify
          Caption = 'By'
        end
        object Label21: TLabel
          Left = 291
          Top = 53
          Width = 12
          Height = 13
          Alignment = taRightJustify
          Caption = 'By'
        end
        object edtActualInstallStartDateApp: TcxDBDateEdit
          Tag = 1
          Left = 180
          Top = 104
          DataBinding.DataField = 'InstallStart_Date'
          DataBinding.DataSource = dsProduct
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.OnChange = edtActualInstallStartDateAppPropertiesChange
          Properties.OnValidate = edtActualInstallStartDatePropertiesValidate
          StyleDisabled.TextColor = clWindowText
          TabOrder = 4
          OnExit = edtActualInstallStartDateAppPropertiesChange
          Width = 95
        end
        object edtInstallStartDateApp: TcxDBDateEdit
          Tag = 1
          Left = 180
          Top = 77
          DataBinding.DataField = 'InstallStartDate'
          DataBinding.DataSource = dsJobSchedule
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          StyleDisabled.TextColor = clWindowText
          TabOrder = 5
          Width = 95
        end
        object edtInstallStartByApp: TcxDBTextEdit
          Left = 310
          Top = 104
          DataBinding.DataField = 'InstallStart_By'
          DataBinding.DataSource = dsProduct
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 6
          Width = 100
        end
        object edtScheduledPreWalkDate: TcxDBDateEdit
          Tag = 1
          Left = 180
          Top = 23
          DataBinding.DataField = 'ScheduledPreWalkDate'
          DataBinding.DataSource = dsProduct
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.OnChange = edtScheduledPreWalkDatePropertiesChange
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          OnExit = edtScheduledPreWalkDatePropertiesChange
          Width = 95
        end
        object edtActualPreWalkDate: TcxDBDateEdit
          Tag = 1
          Left = 180
          Top = 50
          DataBinding.DataField = 'ActualPreWalkDate'
          DataBinding.DataSource = dsProduct
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.OnChange = edtActualPreWalkDatePropertiesChange
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          OnExit = edtActualPreWalkDatePropertiesChange
          Width = 95
        end
        object edtScheduledPreWalkBy: TcxDBTextEdit
          Left = 310
          Top = 23
          DataBinding.DataField = 'ScheduledPreWalkBy'
          DataBinding.DataSource = dsProduct
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          Width = 100
        end
        object edtActualPreWalkBy: TcxDBTextEdit
          Left = 309
          Top = 50
          DataBinding.DataField = 'ActualPreWalkBy'
          DataBinding.DataSource = dsProduct
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 3
          Width = 100
        end
      end
    end
  end
  object datCounterTop: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    AfterOpen = datCounterTopAfterOpen
    CommandText = 'SELECT *'#13#10'FROM CounterTop_Jobs'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 104
    Top = 104
  end
  object datTile: TADODataSet
    Connection = dmProductLines.conMPCS
    CommandText = 'SELECT *'#13#10'FROM Tile_Jobs'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 136
    Top = 104
  end
  object datWood: TADODataSet
    Connection = dmProductLines.conMPCS
    CommandText = 'SELECT *'#13#10'FROM Wood_Jobs'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 40
    Top = 136
  end
  object datCarpet: TADODataSet
    Connection = dmProductLines.conMPCS
    CommandText = 'SELECT *'#13#10'FROM Carpet_Jobs'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 72
    Top = 136
  end
  object datWindow: TADODataSet
    Connection = dmProductLines.conMPCS
    CommandText = 'SELECT *'#13#10'FROM Window_Jobs'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 104
    Top = 136
  end
  object dsProduct: TDataSource
    DataSet = datCounterTop
    Left = 80
    Top = 168
  end
  object alDB: TActionList
    Images = ButtonImageList
    OnUpdate = alDBUpdate
    Left = 172
    Top = 3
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
  object srProductLines: TcxStyleRepository
    Left = 203
    Top = 3
    PixelsPerInch = 96
    object styDesignService: TcxStyle
      AssignedValues = [svColor]
      Color = 12106214
    end
    object styCabinets: TcxStyle
      AssignedValues = [svColor]
      Color = clSkyBlue
    end
    object stySolidSurface: TcxStyle
      AssignedValues = [svColor]
      Color = clYellow
    end
    object styTile: TcxStyle
      AssignedValues = [svColor]
      Color = 536920319
    end
    object styWood: TcxStyle
      AssignedValues = [svColor]
      Color = 551207116
    end
    object styCarpet: TcxStyle
      AssignedValues = [svColor]
      Color = 542411668
    end
    object styAppliances: TcxStyle
      AssignedValues = [svColor]
      Color = clMoneyGreen
    end
    object styWindow: TcxStyle
      AssignedValues = [svColor]
      Color = 546815685
    end
    object styFlooring: TcxStyle
      AssignedValues = [svColor]
      Color = 536920319
    end
    object styOdd: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
  end
  object ButtonImageList: TImageList
    Height = 32
    Width = 32
    Left = 236
    Top = 3
    Bitmap = {
      494C010103000C01040020002000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000800000002000000001002000000000000040
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      FF00006B8C00006B9C00006BAD00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      0000007B00000073000000730000007300000073000000730000007300000073
      0000007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00007B7BCE001010AD001010AD005A5AC6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000009494DE009494D600000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000428C000073
      9400009CCE000094CE00006BA500007BBD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00004AD67B0031C65A0031C65A0031C65A0031C65A0031BD5A0031BD5A0029B5
      5200007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008484
      DE000010BD001042EF001039D6000821BD000000AD005A5ACE00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008484DE000008AD000010AD001010A5008C8CD60000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000ADFF000073A50000A5
      DE0000BDEF0000B5EF000073A5000073AD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00006BE78C0039D66B0039CE6B0039CE6B0039CE630039CE630031CE630031C6
      5A00007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000808
      B500184AFF00184AFF001842F7001042EF001039D6000818B5001818B5000000
      0000000000000000000000000000000000000000000000000000000000007B7B
      D6000008B5000839F7000839E7000029C6000010AD000000A5004242B5000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000073AD00009C
      CE0000BDF70000C6F700009CCE000073A500007BB50000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00006BEF940042D6730039D66B0039D66B0039D66B0039D66B0039CE630031C6
      5A00007300000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000009494DE000821
      CE001852FF00184AFF00184AFF00184AFF001842F7001042E7000829BD000000
      AD009494E70000000000000000000000000000000000000000007373D6000008
      B5000842F7000839F7000839EF000839EF000831E7000831D6000010A5004A4A
      B500000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000094CE000084BD00007BB5000073A5000063
      9C0000C6F70000C6F70000C6F700007BAD000073A50000009400000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      000073EF940042DE730039D66B0039D66B0039D66B0039D66B0039CE6B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000003939BD00214A
      F700295AFF002152FF00184AFF00184AFF00184AFF00184AF7001842EF001039
      CE000008AD006B6BD6000000000000000000000000007373D6000008B5001042
      F7001042F7000842F7000839F7000839F7000839EF000831EF000831D6000008
      A5007373CE000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000094D600008CC60000B5EF000073A500006BA50000AD
      E70000CEFF0000CEFF0000D6FF0000A5D6000073A5000073A5000073AD00007B
      BD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      000073EF9C004ADE730039D66B0039D66B0039D66B0039D66B0039D66B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000009494E7000808
      B5002142EF00295AFF002152FF002152FF001852FF001852FF00184AFF00184A
      F7001042D6000010AD005252C600000000006B6BD6000008BD001042FF001042
      F7001042F7001042F7000839F7000839F7000839F7000839EF000831EF000829
      CE0000009C000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000009CDE000084BD0000CEFF0000CEFF00009CD60000BDEF0000CE
      FF0000CEFF0000CEFF0008D6FF0010D6FF00007BAD000073AD000094C6000073
      A500007BBD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00007BEF9C004ADE7B0042D6730042D6730039D66B0039D66B0039D66B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000009494
      DE001021CE002963FF00215AFF002152FF002152FF002152FF002152FF00184A
      FF00184AF7001042DE000810AD002121AD000010BD00184AFF001042FF001042
      FF001042FF001042F7001042F7000839F7000839F7000839F7000839EF000831
      E7000018B5008484CE0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000008CC60000B5E70000CEFF0000CEFF0000CEFF0008CE
      FF0010D6FF0010D6FF0018D6FF0029E7FF0010ADD6000094CE0000A5D600007B
      AD00006BA500006BAD0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      000084F7A50052E77B0042DE730042DE730042D6730042D6730039D66B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000006B6B
      D6001839E7002963FF00295AFF00295AFF00215AFF002152FF002152FF002152
      FF002152FF00184AF7001842E7000821CE00184AFF00184AFF00184AFF001042
      FF001042FF001042FF001042F7001042F7000839F7000839F7000839F7000839
      F7000018BD005A5AC60000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000009CDE00008CBD0000DEFF0008D6FF0010D6FF0018D6
      FF0021D6FF0029DEFF0031DEFF0042E7FF0018BDE70000A5DE0000BDF70000A5
      DE000073AD00006B9C0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00006BEF940052E7840042DE730042DE730042DE730042D6730039D66B0039CE
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000004A4A
      D600315AF700396BFF003163FF00295AFF00295AFF00295AFF00295AFF00295A
      FF002152FF002152FF00184AF700184AF700184AFF00184AFF00184AFF00184A
      FF001042FF001042FF001042FF001042F7001042F7001042F7000839F7000008
      B5004A4AC6000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000008CC60010BDE70021DEFF0029DEFF0029DE
      FF0031DEFF0042E7FF0042DEFF0008ADDE0000ADE70000C6F70010D6FF0052F7
      FF0018A5CE00006BA50000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C00000084
      000000840000008400000084000000840000008400000084000000840000007B
      00004AE77B004ADE7B0042DE730042DE730042DE730042DE730039D66B0039CE
      6300007300000073000000730000007300000073000000730000007300000073
      0000006B0000006B000000000000000000000000000000000000000000007373
      E7000810C6003963F7004273FF003163FF003163FF00295AFF00295AFF00295A
      FF00295AFF00215AFF002152FF002152FF001852FF00184AFF00184AFF00184A
      FF00184AFF001042FF001042FF001042F7001042FF000839EF000000AD008C8C
      DE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000009CE700008CBD0039E7FF0039E7FF0042E7
      FF0052EFFF0031CEEF0000A5DE0000BDF70000CEFF0031DEFF0084FFFF00B5FF
      FF0052BDD600006BA50000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C000094FF
      B5005AE7840042DE73004ADE730042DE730042DE730042DE730042DE730042DE
      730042DE7B0042DE7B0042DE730042DE730042DE730042DE730042D6730039D6
      6B0039CE6B0039CE630039CE630039CE630039CE630031C6630031C6630031C6
      630029B55200006B000000000000000000000000000000000000000000000000
      0000000000001818BD002139DE00427BFF00396BFF003163FF003163FF00295A
      FF00295AFF00295AFF00295AFF002152FF002152FF001852FF00184AFF00184A
      FF00184AFF00184AFF00104AFF00104AFF000831E7001010AD00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000948C0000B5EF0000C6F700000000000000000000000000000000000000
      000000000000000000000000000000000000008CC60029C6E7005AEFFF005AEF
      FF0010B5E70000B5EF0000C6FF0021DEFF006BF7FF00ADFFFF007BE7EF00007B
      B500007BB500007BA50000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C000094FF
      B5007BEF9C005AE7840052E7840052E7840052E7840052E7840052E77B004AE7
      7B0052E77B004AE77B004ADE7B0042DE730042DE730042DE730042DE730042DE
      730042D66B0039D66B0039D66B0039D66B0039D66B0039D66B0039CE6B0031CE
      630029BD5200006B000000000000000000000000000000000000000000000000
      000000000000000000006363D6000808BD00396BF7004273FF00396BFF003163
      FF002963FF00295AFF00295AFF00295AFF00215AFF002152FF002152FF00184A
      FF00184AFF00184AFF00184AFF000829D6002121B50000000000000000000000
      00000000000000000000000000000000000000000000000000000000000000C6
      FF0000ADE70000B5E70000B5E70000A5E70000ADEF0000D6CE00000000000000
      000000000000000000000000000000ADEF00008CBD000094C6004ADEF70000AD
      E70000BDF70008D6FF004AE7FF0094FFFF00A5FFFF0029A5CE00007BBD00008C
      CE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C000094FF
      B5007BF79C0063EF8C005AEF8C005AEF8C005AEF840052E7840052E7840052E7
      840052E7840052E77B004AE77B004ADE7B0042DE7B0042DE730042DE730042DE
      730042DE730042D6730042D6730042D6730039D66B0039D66B0039D66B0031CE
      630029BD52000073000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000001818BD002139DE004A7BFF00396B
      FF003163FF003163FF00295AFF00295AFF00295AFF002152FF002152FF001852
      FF00184AFF00184AFF000829D6002929B5000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000B5EF0000AD
      DE0000ADE70000B5EF0000D6FF0008E7FF0008B5DE000094D60000B5F7000000
      0000000000000094EF0000A5DE000094C600009CD60000ADE70000BDEF0000CE
      FF0031DEFF007BFFFF00B5FFFF005AC6DE00007BB5000094D600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C00009CFF
      B50084F7A50063EF8C0063EF8C0063EF8C005AEF8C005AEF8C005AEF840052E7
      840052E7840052E7840052E77B0052E77B004ADE7B0042DE7B0042DE730042DE
      730042DE730042DE730042D6730039D66B0039D66B0039D66B0039D66B0039CE
      630031BD52000073000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000005252CE001018C6004273
      FF00396BFF003163FF003163FF00295AFF00295AFF00295AFF00215AFF002152
      FF00184AFF001029D6002121B500000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000A5D60008B5
      E70000B5E70000ADDE00009CD60000BDEF0008DEFF0018C6EF00009CCE0000A5
      EF0000ADEF00009CCE000094CE0000ADDE0000B5EF0000C6FF0018D6FF0063EF
      FF00A5FFFF0084EFF7000894C6000084C60000ADF70000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C00009CFF
      B50084F7A5006BEF940063EF8C0063EF8C0063EF8C0063EF8C005AEF8C005AEF
      8C0052E7840052E7840052E7840052E77B0052E77B004ADE7B0042DE730042DE
      730042DE730042DE730042DE730042D6730039D66B0039D66B0039D66B0039CE
      6B0031BD52000073000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000810BD004273
      FF00396BFF003163FF003163FF003163FF00295AFF00295AFF00295AFF002152
      FF00184AF7001039D6000000AD00000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000ADDE0018D6
      FF0008D6FF0010D6FF0000C6F700009CD60000B5EF0008DEFF0010BDE7000094
      CE000094CE0000A5D60000B5E70000C6F70008D6FF004AE7FF0094FFFF00A5FF
      FF0031B5DE00008CCE0000A5E700000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C00009CFF
      B5008CF7A50073F794006BF794006BEF94006BEF940063EF940063EF8C0063EF
      8C005AEF8C005AEF840052E7840052E7840052E77B004AE77B004ADE7B0042DE
      730042DE730042DE730042DE730042D6730042D6730039D66B0039D66B0039CE
      6B0031BD5A000073000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000004242CE003152EF004273
      FF00396BFF00396BFF003163FF003163FF003163FF00295AFF00295AFF00295A
      FF002152FF00184AEF001029BD001818B5000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000B5E70021DE
      FF0039E7FF0063EFFF005AEFFF0021D6FF00009CD60000BDF70000DEFF0000AD
      DE0000ADE70000BDF70000CEFF0031DEFF007BF7FF00B5FFFF0063D6EF000094
      C60000A5E7000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C00009CFF
      B5008CF7AD008CF7A5008CF7A50084F7A50084F7A50084F7A50084F7A50084F7
      A5007BF79C0063EF8C005AEF840052E7840052E7840052E77B004AE77B004ADE
      7B0052E77B005AE784005AE7840052DE7B004ADE7B004ADE7B0042DE730039D6
      6B0031BD5A000073000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000808C6004A7BFF004273
      FF00396BFF00396BFF00396BFF003163FF003163FF003163FF00295AFF00295A
      FF00215AFF001852FF00184AE7000818B5005252CE0000000000000000000000
      000000000000000000000000000000000000000000000000000008B5E70029DE
      FF0029DEFF0042E7FF0042E7FF0052FFFF0021D6FF00009CD60000C6F70000B5
      E70000C6FF0018D6FF0063EFFF00A5FFFF0094FFFF0010ADD600009CDE0000B5
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C0000ADFF
      C6009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFF
      B50094F7AD007BF79C005AEF8C0052E7840052E7840052E784004AE77B0042DE
      7B004AE784007BF79C0084F7A50084EFA5007BEF9C0073EF9C0073EF94006BEF
      94004ADE7B000073000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000005A5ADE00314AE7004A7BFF004273
      FF004273FF003973FF00396BFF00396BFF00396BFF00396BFF003163FF00295A
      FF00295AFF002152FF00184AF7001842DE000008AD009C9CE700000000000000
      000000000000000000000000000000000000000000000000000000B5E70039E7
      FF0029DEFF0018C6EF0000529400000000004AFFFF0010B5E70000BDF70008D6
      FF004AE7FF0094FFFF00ADFFFF0039CEE70000A5CE0000B5EF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C0000008C
      0000008C0000008C0000008C0000008C0000008C0000008C0000008400000084
      00009CFFB5007BF79C0063EF8C005AEF8C0052E7840052E784004ADE7B0042DE
      7300007B0000007B0000007B0000007B0000007B0000007B0000007300000073
      0000007300000073000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000808BD005284FF004A7BFF004273
      FF004273FF004273FF00396BFF00396BFF00294AEF004273FF00396BFF003163
      FF00295AFF00295AFF002152FF00184AF7001031CE000808B500000000000000
      000000000000000000000000000000000000000000000000000000ADE70039E7
      FF0031DEFF0021B5DE0010ADDE000000000042F7FF0031EFFF0031DEFF0084FF
      FF00B5FFFF006BE7F70000A5DE0000B5DE000000FF0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000084
      00009CFFB50084F7A50063EF8C005AEF8C005AEF840052E784004AE77B0042D6
      6B00007B00000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000008C8CE7002139DE005284FF004A7BFF004A7B
      FF004273FF004273FF00396BFF002952F7000808B5000810C6004273FF00396B
      FF00295AFF00295AFF002152FF00184AFF00184AEF000821B5003939C6000000
      000000000000000000000000000000000000000000000000000000B5E70031DE
      FF0039DEFF0021B5DE0029E7FF00000000000000000039FFFF0021CEF70039C6
      EF0029DEFF0000A5DE0000ADEF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000084
      00009CFFB50084F7A50063EF8C0063EF8C005AEF8C0052E784004AE77B0042D6
      6B00007B00000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000002929CE00527BF7005284FF004A7BFF004A7B
      FF004A7BFF004273FF00396BFF000008BD00000000008484E7000810C6004273
      FF003163FF00295AFF002152FF002152FF00184AF7001842DE000008AD008C8C
      DE0000000000000000000000000000000000000000000000000000BDFF0018CE
      FF004AE7FF0029B5DE0039DEFF00000000000000000000F7FF0031EFFF0010AD
      DE0021DEFF0010C6F70000BDF700000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB50084F7A50063EF940063EF8C005AEF8C005AEF840052E77B0042D6
      7300007B00000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000810CE006394FF005284FF00527BFF004A7B
      FF004A7BFF004273FF001029D6007B7BDE0000000000000000008484E7000818
      C6004273FF003163FF00295AFF002152FF00184AFF00184AF7001039CE000808
      B5000000000000000000000000000000000000000000000000000000000000CE
      FF005AEFFF0031BDDE0031BDE70052FFFF00000000000000000031FFFF0029CE
      F70021CEF70021D6FF0000BDF700000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB50084F7A5006BEF940063EF8C0063EF8C005AEF8C004AE77B0042D6
      6B00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000007B7BE700314AE7006394FF005284FF005284FF00527B
      FF004A7BFF00315AF7002929C600000000000000000000000000000000007373
      DE001021CE003973FF002963FF002152FF002152FF00184AFF001842EF000821
      BD003939C60000000000000000000000000000000000000000000000000000E7
      FF0029DEFF004AD6EF0031BDDE0042D6F7005AFFFF000000000039FFFF0039E7
      FF0029C6EF0031E7FF0000BDF700000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB50084F7A5006BF7940063EF8C0063EF8C005AEF8C004AE77B0042D6
      6B00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000002929D6006B94FF006394FF005A8CFF005284FF00527B
      FF004A7BFF000008C60000000000000000000000000000000000000000000000
      00005A5AD6001829D600396BFF00295AFF002152FF00184AFF00184AF7001042
      DE000008B5008C8CDE0000000000000000000000000000000000000000000000
      000000D6FF0063EFFF0039BDDE0039BDDE0042D6F70039D6FF0042DEFF0042E7
      FF0031CEEF0042E7FF0000B5E70000A5FF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB5008CF7A50073F794006BEF940063EF940063EF8C0052E7840042D6
      7300008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000005252DE003952E7007BADFF006394FF005A8CFF005284
      FF002142E7005252DE0000000000000000000000000000000000000000000000
      0000000000003939CE001839DE00316BFF002152FF001852FF00184AFF00184A
      FF001039E7001010B50000000000000000000000000000000000000000000000
      000000D6FF0018D6FF0063E7F70042BDDE0039BDDE0031BDDE0042D6F7004AE7
      FF0042DEFF0042E7FF0000BDFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB5008CF7AD008CF7A5008CF7A50084F7A50084F7A5007BEF9C0052DE
      7B00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000004242D6002129D6005A7BF700739CFF005284
      FF000808C6000000000000000000000000000000000000000000000000000000
      000000000000000000002929C6002142EF002963FF002152FF00184AFF000821
      DE000808BD006B6BDE0000000000000000000000000000000000000000000000
      00000000000000E7FF0042E7FF006BEFFF004ACEE7004ACEEF005AEFFF0052EF
      FF0052EFFF0042DEFF0000C6FF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      0000ADFFC6009CFFB5009CFFB5009CFFB5009CFFB50094FFB50094FFB50094FF
      AD00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000A5A5EF004A4ADE000810CE001821
      D6008484E7000000000000000000000000000000000000000000000000000000
      00000000000000000000000000001818C6001839E7000810CE002121BD008484
      DE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000E7FF004AEFFF007BFFFF006BF7FF0063EFFF005AEF
      FF005AEFFF0029CEF70000CEFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      0000008C0000008C0000008C0000008C0000008C000000840000008400000084
      0000008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000007B7B
      DE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000003131C600ADADE700000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000E7FF0031DEFF0084FFFF0084FFFF0084FF
      FF0063EFFF0000BDEF0000DEFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000D6FF0000BDF70021CEF70018CE
      F70000B5EF0000CEFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000080000000200000000100010000000000000200000000000000000000
      000000000000000000000000FFFFFF00FFFFFFFFFFFFFFFFFFFFFFFF00000000
      FFFFFFFFFFFFFFFFFFFFE1FF00000000FFE007FFF0FFF9FFFFFFC0FF00000000
      FFE007FFE03FF07FFFFF80FF00000000FFE007FFE01FE01FFFFFC07F00000000
      FFE007FFC007C00FFFFE003F00000000FFE007FFC0038007FFFC000F00000000
      FFE007FFC0010007FFF8000700000000FFE007FFE0000003FFFC000300000000
      FFE007FFE0000003FFFC000300000000FFE007FFE0000007FFFE000300000000
      C0000003E000000FFFFE000300000000C0000003F800003FF1FF000300000000
      C0000003FC00007FE03E000F00000000C0000003FF0000FFC018003F00000000
      C0000003FF8001FFC000007F00000000C0000003FFC001FFC00001FF00000000
      C0000003FF8000FFC00007FF00000000C0000003FF80007FC0000FFF00000000
      C0000003FF00003FC1003FFF00000000C0000003FF00003FC1007FFF00000000
      FFE007FFFE00001FC181FFFF00000000FFE007FFFE00800FC181FFFF00000000
      FFE007FFFE00C00FE0C1FFFF00000000FFE007FFFC01E007E041FFFF00000000
      FFE007FFFC03F003F000FFFF00000000FFE007FFFC03F803F001FFFF00000000
      FFE007FFFE07FC03F801FFFF00000000FFE007FFFF07FE0FFC01FFFF00000000
      FFE007FFFFEFFF3FFE01FFFF00000000FFFFFFFFFFFFFFFFFF03FFFF00000000
      FFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000000000000000
      000000000000}
  end
  object qryJobSchedule: TADODataSet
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
    Left = 136
    Top = 136
  end
  object dsJobSchedule: TDataSource
    DataSet = qryJobSchedule
    Left = 112
    Top = 168
  end
  object dsSummary: TDataSource
    DataSet = qrySummary
    Left = 48
    Top = 168
  end
  object cxHintStyleController1: TcxHintStyleController
    HintStyleClassName = 'TcxHintStyle'
    HintStyle.CaptionFont.Charset = DEFAULT_CHARSET
    HintStyle.CaptionFont.Color = clWindowText
    HintStyle.CaptionFont.Height = -11
    HintStyle.CaptionFont.Name = 'Tahoma'
    HintStyle.CaptionFont.Style = []
    HintStyle.Font.Charset = DEFAULT_CHARSET
    HintStyle.Font.Color = clWindowText
    HintStyle.Font.Height = -11
    HintStyle.Font.Name = 'Tahoma'
    HintStyle.Font.Style = []
    Left = 272
    Top = 1
  end
  object datAppliance: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    CommandText = 'SELECT *'#13#10'FROM Appliance_Jobs'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 72
    Top = 104
  end
  object qrySummary: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @PRODUCTLINEID INT = :Produ' +
      'ctLineID'#13#10#13#10'SELECT DISTINCT '#13#10#9#39'PO'#39#39's Issused'#39' AS Title'#13#10#9',PO.Jo' +
      'bID'#13#10#9',PO.ProductLineID'#13#10#9',L.*'#13#10#9',M.*'#13#10'FROM _MTO_PurchaseOrders ' +
      'PO'#13#10#9'LEFT OUTER JOIN '#13#10#9#9'(SELECT JobID'#13#10#9#9#9',ProductLineID'#13#10#9#9#9',S' +
      'UM(CASE WHEN Date_Issued IS NULL THEN 0 ELSE 1 END) AS Labor'#13#10#9#9 +
      #9',100 AS LaborPerc'#13#10#9#9'FROM _MTO_PurchaseOrders'#13#10#9#9'WHERE ISNULL(I' +
      'nstallPO, 0) = 1'#13#10#9#9#9'AND JobID = @JOBID'#13#10#9#9#9'AND ProductLineID = ' +
      '@PRODUCTLINEID'#13#10#9#9'GROUP BY JobID'#13#10#9#9#9',ProductLineID) L ON L.JobI' +
      'D = PO.JobID AND L.ProductLineID = PO.ProductLineID'#13#10#13#10#9'LEFT OUT' +
      'ER JOIN'#13#10#9#9'(SELECT JobID'#13#10#9#9#9',ProductLineID'#13#10#9#9#9',SUM(CASE WHEN D' +
      'ate_Issued IS NULL THEN 0 ELSE 1 END) AS Material'#13#10#9#9#9',100 AS Ma' +
      'terialPerc'#13#10#9#9'FROM _MTO_PurchaseOrders'#13#10#9#9'WHERE ISNULL(InstallPO' +
      ', 0) = 0'#13#10#9#9#9'AND JobID = @JOBID'#13#10#9#9#9'AND ProductLineID = @PRODUCT' +
      'LINEID'#13#10#9#9'GROUP BY JobID'#13#10#9#9#9',ProductLineID) M ON M.JobID = PO.J' +
      'obID AND M.ProductLineID = PO.ProductLineID'#13#10'WHERE PO.JobID = @J' +
      'OBID AND PO.ProductLineID = @PRODUCTLINEID'#13#10'UNION ALL'#13#10'SELECT DI' +
      'STINCT '#13#10#9#39'PO'#39#39's Send to Vendor'#39' AS Title'#13#10#9',PO.JobID'#13#10#9',PO.Prod' +
      'uctLineID'#13#10#9',L.*'#13#10#9',M.*'#13#10'FROM _MTO_PurchaseOrders PO'#13#10#9'LEFT OUTE' +
      'R JOIN '#13#10#9#9'(SELECT JobID'#13#10#9#9#9',ProductLineID'#13#10#9#9#9',SUM(CASE WHEN S' +
      'entToVendorDate IS NULL THEN 0 ELSE 1 END) AS LaborSent'#13#10#9#9#9',(CA' +
      'SE WHEN SUM(CASE WHEN SentToVendorDate IS NULL THEN 0 ELSE 1 END' +
      ') > 0 THEN ('#13#10#9#9#9#9#9#9#9#9'(SUM(CASE WHEN SentToVendorDate IS NULL TH' +
      'EN 0.0 ELSE 1.0 END) / SUM(CASE WHEN Date_Issued IS NULL THEN 0.' +
      '0 ELSE 1.0 END))) ELSE 0.0 END) * 100 AS LaborSentPerc'#13#10#9#9'FROM _' +
      'MTO_PurchaseOrders'#13#10#9#9'WHERE ISNULL(InstallPO, 0) = 1'#13#10#9#9#9'AND Job' +
      'ID = @JOBID'#13#10#9#9#9'AND ProductLineID = @PRODUCTLINEID'#13#10#9#9'GROUP BY J' +
      'obID'#13#10#9#9#9',ProductLineID) L ON L.JobID = PO.JobID AND L.ProductLi' +
      'neID = PO.ProductLineID'#13#10#13#10#9'LEFT OUTER JOIN'#13#10#9#9'(SELECT JobID'#13#10#9#9 +
      #9',ProductLineID'#13#10#9#9#9',SUM(CASE WHEN SentToVendorDate IS NULL THEN' +
      ' 0 ELSE 1 END) AS MaterialSent'#13#10#9#9#9',(CASE WHEN SUM(CASE WHEN Sen' +
      'tToVendorDate IS NULL THEN 0 ELSE 1 END) > 0 THEN ('#13#10#9#9#9#9#9#9#9#9'(SU' +
      'M(CASE WHEN SentToVendorDate IS NULL THEN 0.0 ELSE 1.0 END) / SU' +
      'M(CASE WHEN Date_Issued IS NULL THEN 0.0 ELSE 1.0 END))) ELSE 0.' +
      '0 END) * 100 AS MaterialSentPerc'#13#10#9#9'FROM _MTO_PurchaseOrders'#13#10#9#9 +
      'WHERE ISNULL(InstallPO, 0) = 0'#13#10#9#9#9'AND JobID = @JOBID'#13#10#9#9#9'AND Pr' +
      'oductLineID = @PRODUCTLINEID'#13#10#9#9'GROUP BY JobID'#13#10#9#9#9',ProductLineI' +
      'D) M ON M.JobID = PO.JobID AND M.ProductLineID = PO.ProductLineI' +
      'D'#13#10'WHERE PO.JobID = @JOBID AND PO.ProductLineID = @PRODUCTLINEID' +
      #13#10'UNION ALL'#13#10'SELECT DISTINCT '#13#10#9#39'PO'#39#39's Ack. to Vendor'#39' AS Title'#13 +
      #10#9',PO.JobID'#13#10#9',PO.ProductLineID'#13#10#9',L.*'#13#10#9',M.*'#13#10'FROM _MTO_Purchas' +
      'eOrders PO'#13#10#9'LEFT OUTER JOIN '#13#10#9#9'(SELECT JobID'#13#10#9#9#9',ProductLineI' +
      'D'#13#10#9#9#9',SUM(CASE WHEN AckByVendorDate IS NULL THEN 0 ELSE 1 END) ' +
      'AS LaborAck'#13#10#9#9#9',(CASE WHEN SUM(CASE WHEN AckByVendorDate IS NUL' +
      'L THEN 0 ELSE 1 END) > 0 THEN ('#13#10#9#9#9#9#9#9#9#9'(SUM(CASE WHEN AckByVen' +
      'dorDate IS NULL THEN 0.0 ELSE 1.0 END) / SUM(CASE WHEN Date_Issu' +
      'ed IS NULL THEN 0.0 ELSE 1.0 END))) ELSE 0.0 END) * 100 AS Labor' +
      'AckPerc'#13#10#9#9'FROM _MTO_PurchaseOrders'#13#10#9#9'WHERE ISNULL(InstallPO, 0' +
      ') = 1'#13#10#9#9#9'AND JobID = @JOBID'#13#10#9#9#9'AND ProductLineID = @PRODUCTLIN' +
      'EID'#13#10#9#9'GROUP BY JobID'#13#10#9#9#9',ProductLineID) L ON L.JobID = PO.JobI' +
      'D AND L.ProductLineID = PO.ProductLineID'#13#10#13#10#9'LEFT OUTER JOIN'#13#10#9#9 +
      '(SELECT JobID'#13#10#9#9#9',ProductLineID'#13#10#9#9#9',SUM(CASE WHEN AckByVendorD' +
      'ate IS NULL THEN 0 ELSE 1 END) AS MaterialAck'#13#10#9#9#9',(CASE WHEN SU' +
      'M(CASE WHEN AckByVendorDate IS NULL THEN 0 ELSE 1 END) > 0 THEN ' +
      '('#13#10#9#9#9#9#9#9#9#9'(SUM(CASE WHEN AckByVendorDate IS NULL THEN 0.0 ELSE ' +
      '1.0 END) / SUM(CASE WHEN Date_Issued IS NULL THEN 0.0 ELSE 1.0 E' +
      'ND))) ELSE 0.0 END) * 100 AS MaterialAckPerc'#13#10#9#9'FROM _MTO_Purcha' +
      'seOrders'#13#10#9#9'WHERE ISNULL(InstallPO, 0) = 0'#13#10#9#9#9'AND JobID = @JOBI' +
      'D'#13#10#9#9#9'AND ProductLineID = @PRODUCTLINEID'#13#10#9#9'GROUP BY JobID'#13#10#9#9#9',' +
      'ProductLineID) M ON M.JobID = PO.JobID AND M.ProductLineID = PO.' +
      'ProductLineID'#13#10'WHERE PO.JobID = @JOBID AND PO.ProductLineID = @P' +
      'RODUCTLINEID'#13#10'UNION ALL'#13#10'SELECT DISTINCT '#13#10#9#39'PO'#39#39's Complete'#39' AS ' +
      'Title'#13#10#9',PO.JobID'#13#10#9',PO.ProductLineID'#13#10#9',L.*'#13#10#9',M.*'#13#10'FROM _MTO_P' +
      'urchaseOrders PO'#13#10#9'LEFT OUTER JOIN '#13#10#9#9'(SELECT JobID'#13#10#9#9#9',Produc' +
      'tLineID'#13#10#9#9#9',SUM(CASE WHEN CompleteDate IS NULL THEN 0 ELSE 1 EN' +
      'D) AS LaborComplete'#13#10#9#9#9',(CASE WHEN SUM(CASE WHEN CompleteDate I' +
      'S NULL THEN 0 ELSE 1 END) > 0 THEN ('#13#10#9#9#9#9#9#9#9#9'(SUM(CASE WHEN Com' +
      'pleteDate IS NULL THEN 0.0 ELSE 1.0 END) / SUM(CASE WHEN Date_Is' +
      'sued IS NULL THEN 0.0 ELSE 1.0 END))) ELSE 0.0 END) * 100 AS Lab' +
      'orCompletePerc'#13#10#9#9'FROM _MTO_PurchaseOrders'#13#10#9#9'WHERE ISNULL(Insta' +
      'llPO, 0) = 1'#13#10#9#9#9'AND JobID = @JOBID'#13#10#9#9#9'AND ProductLineID = @PRO' +
      'DUCTLINEID'#13#10#9#9'GROUP BY JobID'#13#10#9#9#9',ProductLineID) L ON L.JobID = ' +
      'PO.JobID AND L.ProductLineID = PO.ProductLineID'#13#10#13#10#9'LEFT OUTER J' +
      'OIN'#13#10#9#9'(SELECT JobID'#13#10#9#9#9',ProductLineID'#13#10#9#9#9',SUM(CASE WHEN Compl' +
      'eteDate IS NULL THEN 0 ELSE 1 END) AS MaterialComplete'#13#10#9#9#9',(CAS' +
      'E WHEN SUM(CASE WHEN CompleteDate IS NULL THEN 0 ELSE 1 END) > 0' +
      ' THEN ('#13#10#9#9#9#9#9#9#9#9'(SUM(CASE WHEN CompleteDate IS NULL THEN 0.0 EL' +
      'SE 1.0 END) / SUM(CASE WHEN Date_Issued IS NULL THEN 0.0 ELSE 1.' +
      '0 END))) ELSE 0.0 END) * 100 AS MaterialCompletePerc'#13#10#9#9'FROM _MT' +
      'O_PurchaseOrders'#13#10#9#9'WHERE ISNULL(InstallPO, 0) = 0'#13#10#9#9#9'AND JobID' +
      ' = @JOBID'#13#10#9#9#9'AND ProductLineID = @PRODUCTLINEID'#13#10#9#9'GROUP BY Job' +
      'ID'#13#10#9#9#9',ProductLineID) M ON M.JobID = PO.JobID AND M.ProductLine' +
      'ID = PO.ProductLineID'#13#10'WHERE PO.JobID = @JOBID AND PO.ProductLin' +
      'eID = @PRODUCTLINEID'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 405035
      end
      item
        Name = 'ProductLineID'
        DataType = ftInteger
        Size = -1
        Value = 3
      end>
    Left = 40
    Top = 105
  end
  object qryPOCompleted: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT JobID'#13#10#9',CASE WHEN COUNT(*) = SUM(CASE WHEN Comp' +
      'leteDate IS NOT NULL THEN 1 END) THEN 1 ELSE 0 END Completed'#13#10'FR' +
      'OM _MTO_PurchaseOrders'#13#10'WHERE JobID = :JobID '#13#10#9'AND ProductLineI' +
      'D = :ProductLineID'#13#10#9'AND CancelledDate IS NULL'#13#10#9'AND ISNULL(Spli' +
      'tReasonID,0) <> 5'#13#10'GROUP BY JobID, ProductLine'#13#10'ORDER BY JobID'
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
    Left = 336
    Top = 131
  end
  object qryCanInstallComplete: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @PRODUCTLINEID INT = :Produ' +
      'ctLineID'#13#10'DECLARE @POCOUNT INT = 0'#13#10'DECLARE @MATCOUNT INT = 0'#13#10'D' +
      'ECLARE @INSCOUNT INT = 0'#13#10#13#10'SELECT @POCOUNT = COUNT(PO_Num)'#13#10'FRO' +
      'M _MTO_PurchaseOrders '#13#10'WHERE JobID = @JOBID '#13#10#9'AND ProductLineI' +
      'D = @PRODUCTLINEID'#13#10#9'AND CancelledDate IS NULL '#13#10#9'AND ISNULL(Spl' +
      'itReasonID,0) <> 5'#13#10#9'AND ISNULL(WOID,0) = 0'#13#10#13#10'SELECT @MATCOUNT ' +
      '= COUNT(PO_Num)'#13#10'FROM _MTO_PurchaseOrders '#13#10'WHERE JobID = @JOBID' +
      ' AND CancelledDate IS NULL '#13#10#9'AND ProductLineID = @PRODUCTLINEID' +
      #13#10#9'AND MaterialDeliveredDate IS NOT NULL '#13#10#9'AND ISNULL(InstallPO' +
      ',0) = 0 '#13#10#9'AND ISNULL(SplitReasonID,0) <> 5'#13#10#9'AND ISNULL(WOID,0)' +
      ' = 0'#13#10#13#10'SELECT @INSCOUNT = COUNT(PO_Num)'#13#10'FROM _MTO_PurchaseOrde' +
      'rs '#13#10'WHERE JobID = @JOBID '#13#10#9'AND ProductLineID = @PRODUCTLINEID'#13 +
      #10#9'AND CancelledDate IS NULL '#13#10#9'AND InstallCompleteDate IS NOT NU' +
      'LL '#13#10#9'AND ISNULL(InstallPO,0) = 1 '#13#10#9'AND ISNULL(SplitReasonID,0)' +
      ' <> 5'#13#10#9'AND ISNULL(WOID,0) = 0'#13#10#13#10'SELECT CASE WHEN @POCOUNT = @M' +
      'ATCOUNT + @INSCOUNT THEN 1 ELSE 0 END AS CanInstallComplete'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ProductLineID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 312
    Top = 213
  end
  object qryGetPOTotal: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT JobID, ProductLineID, SUM(Amount) AS TotalPOAmount '#13#10'FROM' +
      ' _MTO_PurchaseOrders  '#13#10'WHERE CancelledDate IS NULL '#13#10#9#9'AND JobI' +
      'D = :JobID '#13#10#9#9'AND ProductLineID = :ProductLineID'#13#10'GROUP BY JobI' +
      'D, ProductLineID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftInteger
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
    Left = 312
    Top = 365
  end
end
