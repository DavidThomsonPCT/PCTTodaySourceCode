object frmProductPurchaseOrders: TfrmProductPurchaseOrders
  Left = 0
  Top = 208
  Caption = 'Product Purchase Orders'
  ClientHeight = 774
  ClientWidth = 1811
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1811
    Height = 41
    Align = alTop
    TabOrder = 0
    DesignSize = (
      1811
      41)
    object lbAddPO: TLabel
      Left = 407
      Top = 12
      Width = 77
      Height = 13
      Caption = 'Install Complete'
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 305
      Height = 39
      Align = alLeft
      AutoSize = True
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
      object btnRefreshGrid: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'btnRefreshGrid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPO
      end
      object btnResetFrid: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'btnResetFrid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPO
      end
      object ToolButton2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 94
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPO
      end
      object btnExpandAll: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPO
      end
      object ToolButton4: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 9
        Style = tbsSeparator
      end
    end
    object btnAddPO: TButton
      Left = 326
      Top = 7
      Width = 75
      Height = 25
      Caption = 'Add PO'
      TabOrder = 1
      OnClick = btnAddPOClick
    end
    object btnJobFolderLink: TButton
      Left = 1649
      Top = 9
      Width = 97
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Job Folder Link'
      TabOrder = 2
      OnClick = btnJobFolderLinkClick
    end
    object btnViewWO: TButton
      Left = 550
      Top = 7
      Width = 107
      Height = 25
      Caption = 'View WO'#39's (00)'
      TabOrder = 3
      OnClick = btnViewWOClick
    end
    object btnMiscCharge: TButton
      Left = 824
      Top = 8
      Width = 153
      Height = 25
      Caption = 'View WO Misc. Charge (00)'
      TabOrder = 4
      OnClick = btnMiscChargeClick
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1811
    Height = 106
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
    object Label1: TLabel
      Left = 17
      Top = 24
      Width = 28
      Height = 13
      Caption = 'Job #'
    end
    object Label2: TLabel
      Left = 584
      Top = 24
      Width = 47
      Height = 13
      Caption = 'Job Name'
    end
    object Label5: TLabel
      Left = 146
      Top = 24
      Width = 25
      Height = 13
      Caption = 'Sales'
    end
    object Label3: TLabel
      Left = 931
      Top = 24
      Width = 48
      Height = 13
      Caption = 'Job Stage'
    end
    object Label4: TLabel
      Left = 1250
      Top = 24
      Width = 54
      Height = 13
      Caption = 'Stage Date'
    end
    object Label6: TLabel
      Left = 3
      Top = 78
      Width = 67
      Height = 13
      Caption = 'Finalized Date'
    end
    object Label7: TLabel
      Left = 195
      Top = 78
      Width = 81
      Height = 13
      Caption = 'Finalized Amount'
    end
    object Label8: TLabel
      Left = 497
      Top = 78
      Width = 22
      Height = 13
      Caption = 'SqFt'
    end
    object Label9: TLabel
      Left = 555
      Top = 78
      Width = 67
      Height = 13
      Caption = 'Price per SqFt'
    end
    object Label10: TLabel
      Left = 972
      Top = 79
      Width = 49
      Height = 13
      Caption = 'Total Cost'
    end
    object Label11: TLabel
      Left = 1151
      Top = 78
      Width = 32
      Height = 13
      Caption = 'Margin'
    end
    object Label12: TLabel
      Left = 1182
      Top = 51
      Width = 73
      Height = 13
      Caption = 'In House Labor'
    end
    object Label13: TLabel
      Left = 1327
      Top = 51
      Width = 12
      Height = 13
      Caption = 'By'
    end
    object Label17: TLabel
      Left = 235
      Top = 24
      Width = 52
      Height = 13
      Caption = 'Contractor'
    end
    object Label14: TLabel
      Left = 17
      Top = 51
      Width = 28
      Height = 13
      Caption = 'Plan#'
    end
    object Label15: TLabel
      Left = 243
      Top = 51
      Width = 44
      Height = 13
      Caption = 'Elevation'
    end
    object Label16: TLabel
      Left = 365
      Top = 51
      Width = 33
      Height = 13
      Caption = 'Layout'
    end
    object Label18: TLabel
      Left = 783
      Top = 79
      Width = 46
      Height = 13
      Caption = 'Sales Tax'
    end
    object edtJobNum: TcxDBTextEdit
      Left = 51
      Top = 21
      DataBinding.DataField = 'JobNumPart'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 78
    end
    object edtJobName: TcxDBTextEdit
      Left = 637
      Top = 21
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 233
    end
    object edtSalesInitials: TcxDBTextEdit
      Left = 177
      Top = 21
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 39
    end
    object edtStage: TcxDBTextEdit
      Left = 986
      Top = 21
      DataBinding.DataField = 'Stage'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 175
    end
    object edtFinalizedAmount: TcxDBCurrencyEdit
      Left = 284
      Top = 75
      DataBinding.DataField = 'Finalized_Amount'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;($,0)'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 121
    end
    object edtStageDate: TcxDBDateEdit
      Left = 1310
      Top = 21
      DataBinding.DataField = 'StageDate'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 103
    end
    object edtFinalizedDate: TcxDBDateEdit
      Left = 76
      Top = 75
      DataBinding.DataField = 'Finalized_Date'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 95
    end
    object edtSquareFoot: TcxDBCurrencyEdit
      Left = 423
      Top = 75
      DataBinding.DataField = 'SquareFoot'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taRightJustify
      Properties.DisplayFormat = ',0;(,0)'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 68
    end
    object edtPricePerUOM: TcxDBCurrencyEdit
      Left = 628
      Top = 75
      DataBinding.DataField = 'PricePerUOM'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;($,0)'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 121
    end
    object edtTotalPOAmount: TcxDBCurrencyEdit
      Left = 1027
      Top = 76
      DataBinding.DataField = 'TotalCost'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;($,0)'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 103
    end
    object edtMargin: TcxDBCurrencyEdit
      Left = 1189
      Top = 75
      DataBinding.DataField = 'Margin'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.0 %;(,0.0 %)'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 59
    end
    object edtInHouseBy: TcxDBTextEdit
      Left = 1345
      Top = 48
      DataBinding.DataField = 'InHouseBy'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 66
    end
    object cbInhouseLabor: TcxComboBox
      Left = 1261
      Top = 48
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        ''
        'No'
        'Yes')
      Properties.OnChange = cbInhouseLaborPropertiesChange
      TabOrder = 12
      Text = 'No'
      Width = 53
    end
    object edtContractor: TcxDBTextEdit
      Left = 293
      Top = 21
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 233
    end
    object edtPlan: TcxDBTextEdit
      Left = 51
      Top = 48
      DataBinding.DataField = 'Plan'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 165
    end
    object edtElevation: TcxDBTextEdit
      Left = 293
      Top = 48
      DataBinding.DataField = 'Elevation'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 52
    end
    object edtLayout: TcxDBTextEdit
      Left = 403
      Top = 48
      DataBinding.DataField = 'Layout'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 16
      Width = 123
    end
    object edtSalesTaxAmount: TcxDBCurrencyEdit
      Left = 838
      Top = 76
      DataBinding.DataField = 'SalesTaxAmount'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;($,0)'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 17
      Width = 103
    end
  end
  object pnlPurchaseOrders: TJvCaptionPanel
    Left = 0
    Top = 147
    Width = 1811
    Height = 627
    Align = alClient
    Buttons = []
    Caption = 'Purchase Orders'
    CaptionColor = clGradientActiveCaption
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdPO: TcxGrid
      Left = 1
      Top = 24
      Width = 1803
      Height = 596
      Align = alClient
      TabOrder = 0
      object tvPO: TcxGridDBTableView
        OnCellDblClick = tvPOCellDblClick
        OnEditing = tvPOEditing
        DataController.DataSource = dsProduct
        DataController.KeyFieldNames = 'PO_Num'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvPOPONumMain
          end
          item
            Format = '$,0;$-,0'
            Kind = skSum
            Position = spFooter
            Column = tvPOAmount
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvPOPONumMain
          end
          item
            Format = '$,0;$-,0'
            Kind = skSum
            Column = tvPOAmount
          end>
        OptionsCustomize.ColumnHiding = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.ShowEditButtons = gsebAlways
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProductLines.styOdd
        OnCustomDrawColumnHeader = tvPOCustomDrawColumnHeader
        object tvPOProductID: TcxGridDBColumn
          Caption = 'Product ID'
          DataBinding.FieldName = 'ProductID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOJobNumPart: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNumPart'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPOInstallPO: TcxGridDBColumn
          Caption = 'PO Type'
          DataBinding.FieldName = 'InstallPO'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 56
        end
        object tvPOPONumMain: TcxGridDBColumn
          Caption = 'PO#'
          DataBinding.FieldName = 'PONumMain'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soAscending
          Width = 55
        end
        object tvPOWOID: TcxGridDBColumn
          Caption = 'WO#'
          DataBinding.FieldName = 'WOID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOWOMiscCharge: TcxGridDBColumn
          Caption = 'WO Misc Charge'
          DataBinding.FieldName = 'WOMiscCharge'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOSplitNumber: TcxGridDBColumn
          Caption = 'Part'
          DataBinding.FieldName = 'SplitNumber'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOSplitCount: TcxGridDBColumn
          Caption = 'PO Part'
          DataBinding.FieldName = 'SplitCount'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 2
          SortOrder = soAscending
          Width = 55
        end
        object tvPOPONum: TcxGridDBColumn
          Caption = 'PO ID'
          DataBinding.FieldName = 'PO_Num'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvPODateIssued: TcxGridDBColumn
          Caption = 'PO Issued Date'
          DataBinding.FieldName = 'Date_Issued'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPOIssuedBy: TcxGridDBColumn
          Caption = 'PO Issued By'
          DataBinding.FieldName = 'Issued_By'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPOCompleteDate: TcxGridDBColumn
          Caption = 'Complete Date'
          DataBinding.FieldName = 'CompleteDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPOPOStage: TcxGridDBColumn
          Caption = 'PO Stage'
          DataBinding.FieldName = 'Stage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 151
        end
        object tvPOPOStageDate: TcxGridDBColumn
          Caption = 'Stage Date'
          DataBinding.FieldName = 'StageDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvPOAmount: TcxGridDBColumn
          Caption = 'PO Amount'
          DataBinding.FieldName = 'Amount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPOOrderReference: TcxGridDBColumn
          Caption = 'Vendor Ref. #'
          DataBinding.FieldName = 'OrderReference'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvPOVendor: TcxGridDBColumn
          DataBinding.FieldName = 'Vendor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvPODescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          HeaderAlignmentHorz = taCenter
          Width = 365
        end
        object tvPOMaterialReceivedDate: TcxGridDBColumn
          Caption = 'Material Received Date'
          DataBinding.FieldName = 'MaterialReceivedDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvPOMaterialDeliveredDate: TcxGridDBColumn
          Caption = 'Material Delivered Date'
          DataBinding.FieldName = 'MaterialDeliveredDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvPOInstallCompleteDate: TcxGridDBColumn
          Caption = 'Install Complete Date'
          DataBinding.FieldName = 'InstallCompleteDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvPOCostDate: TcxGridDBColumn
          Caption = 'Accrual Date'
          DataBinding.FieldName = 'CostDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvPOPaidDate: TcxGridDBColumn
          Caption = 'Payment Date'
          DataBinding.FieldName = 'PaidDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvPOCancelledBy: TcxGridDBColumn
          Caption = 'Cancelled By'
          DataBinding.FieldName = 'CancelledBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPOCancelledDate: TcxGridDBColumn
          Caption = 'Cancelled Date'
          DataBinding.FieldName = 'CancelledDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvPOCancelledReason: TcxGridDBColumn
          Caption = 'Cancelled Reason'
          DataBinding.FieldName = 'CancelledReason'
          PropertiesClassName = 'TcxTextEditProperties'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvPOItemCount: TcxGridDBColumn
          Caption = '# of Items'
          DataBinding.FieldName = 'ItemsCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
        end
        object tvPOAssign: TcxGridDBColumn
          Caption = 'Assign PO'
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Buttons = <
            item
              Caption = 'Assign to WO'
              Default = True
              Kind = bkText
            end>
          Properties.ViewStyle = vsButtonsAutoWidth
          Properties.OnButtonClick = tvPOAssignPropertiesButtonClick
          OnGetProperties = tvPOAssignGetProperties
          HeaderAlignmentHorz = taCenter
          Width = 103
        end
      end
      object lvPO: TcxGridLevel
        GridView = tvPO
      end
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 688
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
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
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryTilePOs: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @TABLE TABLE (PONum INT, MaxSplit INT)'#13#10#13#10'INSERT INTO @T' +
      'ABLE'#13#10'SELECT ISNULL(PONumMain, PO_Num), MAX(SplitNumber) FROM _M' +
      'TO_PurchaseOrders WHERE SplitNumber > 1 GROUP BY ISNULL(PONumMai' +
      'n, PO_Num)'#13#10#13#10'SELECT '#13#10#9' AJ.ID AS ProductID'#13#10#9',PO.JobID'#13#10#9',PO.PO' +
      '_Num'#13#10#9',ISNULL(PO.PONumMain,PO.PO_Num) AS PONumMain'#13#10#9',PO.SplitN' +
      'umber'#13#10#9',CASE WHEN T.MaxSplit IS NULL THEN '#39'1 of 1'#39' ELSE  CAST(P' +
      'O.SplitNumber AS VARCHAR(10))+'#39' of '#39'+CAST(T.MaxSplit AS VARCHAR(' +
      '10)) END AS SplitCount'#13#10#9',CONVERT(VARCHAR(8),PO.Date_Issued,1) A' +
      'S Date_Issued'#13#10#9',PO.Issued_By'#13#10#9',CONVERT(VARCHAR(8),PO.CompleteD' +
      'ate,1) AS CompleteDate'#13#10#9',PO.WOID'#13#10#9',PO.Department'#13#10#9',V.CompanyN' +
      'ame AS Vendor'#13#10#9',PO.Description'#13#10#9',PO.JobNum'#13#10#9',PO.Part'#13#10#9',PO.Pr' +
      'oductLine'#13#10#9',PO.Amount'#13#10#9',PO.OrderReference'#13#10#9',CONVERT(VARCHAR(8' +
      '),PO.CostDate,1) AS CostDate'#13#10#9',CONVERT(VARCHAR(8),PO.PaidDate,1' +
      ') AS PaidDate'#13#10#9',CASE WHEN ISNULL(PO.InstallPO,0) = 1 THEN '#39'Labo' +
      'r'#39' ELSE '#39'Material'#39' END AS InstallPO'#13#10#9',CASE WHEN LEN(JD.Part) = ' +
      '0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VAR' +
      'CHAR(10))+'#39'-'#39'+ JD.Part END AS JobNumPart'#13#10#9',JD.Job_Name'#13#10#9',JD.Jo' +
      'b_Location'#13#10#9',JD.Contractor'#13#10#9',JD.Sales_Initial'#13#10#9',PO.CancelledB' +
      'y'#13#10#9',CONVERT(VARCHAR(8),PO.CancelledDate,1) AS CancelledDate'#13#10#9',' +
      'PO.CancelledReason'#13#10#9',(SELECT COUNT(*) FROM _MTO_PurchaseOrders_' +
      'Items POI WHERE POI.PO_Num = PO.PO_NUM) AS ItemsCount'#13#10#9',PO.Oper' +
      'ationsPOStage AS Stage'#13#10#9',CONVERT(VARCHAR(8),PO.OperationsPOStag' +
      'eDate,1) AS StageDate'#13#10#9',AJ.InstallInspected_Complete'#13#10#9',(SELECT' +
      ' CASE WHEN TypeID = 3 THEN '#39'Yes'#39' END FROM ProductWorkOrders WHER' +
      'E ID = PO.WOID) AS WOMiscCharge'#13#10#9',CONVERT(VARCHAR(8),PO.Materia' +
      'lReceivedDate,1) AS MaterialReceivedDate'#13#10#9',CONVERT(VARCHAR(8),P' +
      'O.MaterialDeliveredDate,1) AS MaterialDeliveredDate'#13#10#9',CONVERT(V' +
      'ARCHAR(8),PO.InstallCompleteDate,1) AS InstallCompleteDate'#13#10'FROM' +
      ' _MTO_PurchaseOrders PO'#13#10#9'INNER JOIN ('#13#10#9#9'SELECT ID, JobNum, Par' +
      't, Job_Name, Job_Location, Contractor, Sales_Initial'#13#10#9#9'FROM PCJ' +
      'obData) JD ON JD.ID = PO.JobID'#13#10#9'LEFT OUTER JOIN Tile_Jobs AJ ON' +
      ' AJ.JobID = PO.JobID'#13#10#9'LEFT OUTER JOIN @TABLE T ON T.PONum = ISN' +
      'ULL(PO.PONumMain, PO.PO_Num)'#13#10#9'LEFT OUTER JOIN Vendor V ON V.Ven' +
      'dorID = PO.VendorID'#13#10'WHERE PO.JobID = :JobID '#13#10#9'AND PO.ProductLi' +
      'neID = 5'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 399919
      end>
    Left = 57
    Top = 488
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 472
    Top = 256
  end
  object qryTileJobInfo: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9'JD.ID '#13#10#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNu' +
      'm AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+ JD.Pa' +
      'rt END AS JobNumPart'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.Con' +
      'tractor'#13#10#9',JD.Sales_Initial'#13#10#9',JD.JobFolderLink'#13#10#9',PP.[Plan]'#13#10#9',' +
      'JD.Elevation'#13#10#9',JD.Layout'#13#10#9',P.Finalized_Date'#13#10#9',NULL AS SquareF' +
      'oot'#13#10#9',S.TileStage AS Stage'#13#10#9',S.TileStageDate AS StageDate'#13#10#9',P' +
      '.Finalized_Amount'#13#10#9',P.SalesTaxAmount'#13#10#9',PO.TotalPOAmount'#13#10#9',ISN' +
      'ULL(P.SalesTaxAmount,0) + ISNULL(PO.TotalPOAmount,0) AS TotalCos' +
      't'#13#10#9',NULL AS PricePerUOM'#13#10#9',(CASE WHEN P.Finalized_Amount <> 0 T' +
      'HEN ((ISNULL(P.Finalized_Amount,0) - (ISNULL(PO.TotalPOAmount,0)' +
      ' + ISNULL(P.SalesTaxAmount,0)))) / P.Finalized_Amount ELSE 0 END' +
      ') * 100 AS Margin'#13#10#9',P.InHouseLabor'#13#10#9',P.InHouseBy'#13#10#9',P.InHouseD' +
      'ate'#13#10'FROM  PCJobData JD '#13#10#9'LEFT OUTER JOIN Tile_Jobs P ON P.JobI' +
      'D = JD.ID'#13#10#9'LEFT OUTER JOIN vTileStage S ON S.ID = P.ID'#13#10#9'LEFT O' +
      'UTER JOIN ('#13#10#9#9'SELECT POI.JobID, POI.ProductLineID, SUM(POI.Amou' +
      'nt) AS TotalPOAmount '#13#10#9#9'FROM _MTO_PurchaseOrders POI'#13#10#9#9' LEFT O' +
      'UTER JOIN ProductWorkOrders WO ON WO.ID = POI.WOID'#13#10#9#9'WHERE POI.' +
      'CancelledDate IS NULL AND ISNULL(WO.TypeID,0) <> 3'#13#10#9#9'GROUP BY P' +
      'OI.JobID, POI.ProductLineID) PO ON PO.JobID = JD.ID AND PO.Produ' +
      'ctLineID = 5'#13#10#9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID =' +
      ' JD.ID'#13#10#9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PD.PlanID AN' +
      'D PP.ProjectID = JD.ProjectID'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 640
    Top = 312
  end
  object dsJobInfo: TDataSource
    DataSet = qryTileJobInfo
    Left = 696
    Top = 408
  end
  object qryWoodPOs: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @TABLE TABLE (PONum INT, MaxSplit INT)'#13#10#13#10'INSERT INTO @T' +
      'ABLE'#13#10'SELECT ISNULL(PONumMain, PO_Num), MAX(SplitNumber) FROM _M' +
      'TO_PurchaseOrders WHERE SplitNumber > 1 GROUP BY ISNULL(PONumMai' +
      'n, PO_Num)'#13#10#13#10'SELECT '#13#10#9' AJ.ID AS ProductID'#13#10#9',PO.JobID'#13#10#9',PO.PO' +
      '_Num'#13#10#9',ISNULL(PO.PONumMain,PO.PO_Num) AS PONumMain'#13#10#9',PO.SplitN' +
      'umber'#13#10#9',CASE WHEN T.MaxSplit IS NULL THEN '#39'1 of 1'#39' ELSE  CAST(P' +
      'O.SplitNumber AS VARCHAR(10))+'#39' of '#39'+CAST(T.MaxSplit AS VARCHAR(' +
      '10)) END AS SplitCount'#13#10#9',CONVERT(VARCHAR(8),PO.Date_Issued,1) A' +
      'S Date_Issued'#13#10#9',PO.Issued_By'#13#10#9',CONVERT(VARCHAR(8),PO.CompleteD' +
      'ate,1) AS CompleteDate'#13#10#9',PO.WOID'#13#10#9',PO.Department'#13#10#9',V.CompanyN' +
      'ame AS Vendor'#13#10#9',PO.Description'#13#10#9',PO.JobNum'#13#10#9',PO.Part'#13#10#9',PO.Pr' +
      'oductLine'#13#10#9',PO.Amount'#13#10#9',PO.OrderReference'#13#10#9',CONVERT(VARCHAR(8' +
      '),PO.CostDate,1) AS CostDate'#13#10#9',CONVERT(VARCHAR(8),PO.PaidDate,1' +
      ') AS PaidDate'#13#10#9',CASE WHEN ISNULL(PO.InstallPO,0) = 1 THEN '#39'Labo' +
      'r'#39' ELSE '#39'Material'#39' END AS InstallPO'#13#10#9',CASE WHEN LEN(JD.Part) = ' +
      '0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VAR' +
      'CHAR(10))+'#39'-'#39'+ JD.Part END AS JobNumPart'#13#10#9',JD.Job_Name'#13#10#9',JD.Jo' +
      'b_Location'#13#10#9',JD.Contractor'#13#10#9',JD.Sales_Initial'#13#10#9',PO.CancelledB' +
      'y'#13#10#9',CONVERT(VARCHAR(8),PO.CancelledDate,1) AS CancelledDate'#13#10#9',' +
      'PO.CancelledReason'#13#10#9',(SELECT COUNT(*) FROM _MTO_PurchaseOrders_' +
      'Items POI WHERE POI.PO_Num = PO.PO_NUM) AS ItemsCount'#13#10#9',PO.Oper' +
      'ationsPOStage AS Stage'#13#10#9',CONVERT(VARCHAR(8),PO.OperationsPOStag' +
      'eDate,1) AS StageDate'#13#10#9',AJ.InstallInspected_Complete'#13#10#9',(SELECT' +
      ' CASE WHEN TypeID = 3 THEN '#39'Yes'#39' END FROM ProductWorkOrders WHER' +
      'E ID = PO.WOID) AS WOMiscCharge'#13#10#9',CONVERT(VARCHAR(8),PO.Materia' +
      'lReceivedDate,1) AS MaterialReceivedDate'#13#10#9',CONVERT(VARCHAR(8),P' +
      'O.MaterialDeliveredDate,1) AS MaterialDeliveredDate'#13#10#9',CONVERT(V' +
      'ARCHAR(8),PO.InstallCompleteDate,1) AS InstallCompleteDate'#13#10'FROM' +
      ' _MTO_PurchaseOrders PO'#13#10#9'INNER JOIN ('#13#10#9#9'SELECT ID, JobNum, Par' +
      't, Job_Name, Job_Location, Contractor, Sales_Initial'#13#10#9#9'FROM PCJ' +
      'obData) JD ON JD.ID = PO.JobID'#13#10#9'LEFT OUTER JOIN Wood_Jobs AJ ON' +
      ' AJ.JobID = PO.JobID'#13#10#9'LEFT OUTER JOIN @TABLE T ON T.PONum = ISN' +
      'ULL(PO.PONumMain, PO.PO_Num)'#13#10#9'LEFT OUTER JOIN Vendor V ON V.Ven' +
      'dorID = PO.VendorID'#13#10'WHERE PO.JobID = :JobID '#13#10#9'AND PO.ProductLi' +
      'neID = 6'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 399919
      end>
    Left = 302
    Top = 392
  end
  object qryCarpetPOs: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @TABLE TABLE (PONum INT, MaxSplit INT)'#13#10#13#10'INSERT INTO @T' +
      'ABLE'#13#10'SELECT ISNULL(PONumMain, PO_Num), MAX(SplitNumber) FROM _M' +
      'TO_PurchaseOrders WHERE SplitNumber > 1 GROUP BY ISNULL(PONumMai' +
      'n, PO_Num)'#13#10#13#10'SELECT '#13#10#9' AJ.ID AS ProductID'#13#10#9',PO.JobID'#13#10#9',PO.PO' +
      '_Num'#13#10#9',ISNULL(PO.PONumMain,PO.PO_Num) AS PONumMain'#13#10#9',PO.SplitN' +
      'umber'#13#10#9',CASE WHEN T.MaxSplit IS NULL THEN '#39'1 of 1'#39' ELSE  CAST(P' +
      'O.SplitNumber AS VARCHAR(10))+'#39' of '#39'+CAST(T.MaxSplit AS VARCHAR(' +
      '10)) END AS SplitCount'#13#10#9',CONVERT(VARCHAR(8),PO.Date_Issued,1) A' +
      'S Date_Issued'#13#10#9',PO.Issued_By'#13#10#9',CONVERT(VARCHAR(8),PO.CompleteD' +
      'ate,1) AS CompleteDate'#13#10#9',PO.WOID'#13#10#9',PO.Department'#13#10#9',V.CompanyN' +
      'ame AS Vendor'#13#10#9',PO.Description'#13#10#9',PO.JobNum'#13#10#9',PO.Part'#13#10#9',PO.Pr' +
      'oductLine'#13#10#9',PO.Amount'#13#10#9',PO.OrderReference'#13#10#9',CONVERT(VARCHAR(8' +
      '),PO.CostDate,1) AS CostDate'#13#10#9',CONVERT(VARCHAR(8),PO.PaidDate,1' +
      ') AS PaidDate'#13#10#9',CASE WHEN ISNULL(PO.InstallPO,0) = 1 THEN '#39'Labo' +
      'r'#39' ELSE '#39'Material'#39' END AS InstallPO'#13#10#9',CASE WHEN LEN(JD.Part) = ' +
      '0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VAR' +
      'CHAR(10))+'#39'-'#39'+ JD.Part END AS JobNumPart'#13#10#9',JD.Job_Name'#13#10#9',JD.Jo' +
      'b_Location'#13#10#9',JD.Contractor'#13#10#9',JD.Sales_Initial'#13#10#9',PO.CancelledB' +
      'y'#13#10#9',CONVERT(VARCHAR(8),PO.CancelledDate,1) AS CancelledDate'#13#10#9',' +
      'PO.CancelledReason'#13#10#9',(SELECT COUNT(*) FROM _MTO_PurchaseOrders_' +
      'Items POI WHERE POI.PO_Num = PO.PO_NUM) AS ItemsCount'#13#10#9',PO.Oper' +
      'ationsPOStage AS Stage'#13#10#9',CONVERT(VARCHAR(8),PO.OperationsPOStag' +
      'eDate,1) AS StageDate'#13#10#9',AJ.InstallInspected_Complete'#13#10#9',(SELECT' +
      ' CASE WHEN TypeID = 3 THEN '#39'Yes'#39' END FROM ProductWorkOrders WHER' +
      'E ID = PO.WOID) AS WOMiscCharge'#13#10#9',CONVERT(VARCHAR(8),PO.Materia' +
      'lReceivedDate,1) AS MaterialReceivedDate'#13#10#9',CONVERT(VARCHAR(8),P' +
      'O.MaterialDeliveredDate,1) AS MaterialDeliveredDate'#13#10#9',CONVERT(V' +
      'ARCHAR(8),PO.InstallCompleteDate,1) AS InstallCompleteDate'#13#10'FROM' +
      ' _MTO_PurchaseOrders PO'#13#10#9'INNER JOIN ('#13#10#9#9'SELECT ID, JobNum, Par' +
      't, Job_Name, Job_Location, Contractor, Sales_Initial'#13#10#9#9'FROM PCJ' +
      'obData) JD ON JD.ID = PO.JobID'#13#10#9'LEFT OUTER JOIN Carpet_Jobs AJ ' +
      'ON AJ.JobID = PO.JobID'#13#10#9'LEFT OUTER JOIN @TABLE T ON T.PONum = I' +
      'SNULL(PO.PONumMain, PO.PO_Num)'#13#10#9'LEFT OUTER JOIN Vendor V ON V.V' +
      'endorID = PO.VendorID'#13#10'WHERE PO.JobID = :JobID '#13#10#9'AND PO.Product' +
      'LineID = 7'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 399919
      end>
    Left = 387
    Top = 392
  end
  object qryCounterTopPOs: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @TABLE TABLE (PONum INT, MaxSplit INT)'#13#10#13#10'INSERT INTO @T' +
      'ABLE'#13#10'SELECT ISNULL(PONumMain, PO_Num), MAX(SplitNumber) FROM _M' +
      'TO_PurchaseOrders WHERE SplitNumber > 1 GROUP BY ISNULL(PONumMai' +
      'n, PO_Num)'#13#10#13#10'SELECT '#13#10#9' AJ.ID AS ProductID'#13#10#9',PO.JobID'#13#10#9',PO.PO' +
      '_Num'#13#10#9',ISNULL(PO.PONumMain,PO.PO_Num) AS PONumMain'#13#10#9',PO.SplitN' +
      'umber'#13#10#9',CASE WHEN T.MaxSplit IS NULL THEN '#39'1 of 1'#39' ELSE  CAST(P' +
      'O.SplitNumber AS VARCHAR(10))+'#39' of '#39'+CAST(T.MaxSplit AS VARCHAR(' +
      '10)) END AS SplitCount'#13#10#9',CONVERT(VARCHAR(8),PO.Date_Issued,1) A' +
      'S Date_Issued'#13#10#9',PO.Issued_By'#13#10#9',CONVERT(VARCHAR(8),PO.CompleteD' +
      'ate,1) AS CompleteDate'#13#10#9',PO.WOID'#13#10#9',PO.Department'#13#10#9',V.CompanyN' +
      'ame AS Vendor'#13#10#9',PO.Description'#13#10#9',PO.JobNum'#13#10#9',PO.Part'#13#10#9',PO.Pr' +
      'oductLine'#13#10#9',PO.Amount'#13#10#9',PO.OrderReference'#13#10#9',CONVERT(VARCHAR(8' +
      '),PO.CostDate,1) AS CostDate'#13#10#9',CONVERT(VARCHAR(8),PO.PaidDate,1' +
      ') AS PaidDate'#13#10#9',CASE WHEN ISNULL(PO.InstallPO,0) = 1 THEN '#39'Labo' +
      'r'#39' ELSE '#39'Material'#39' END AS InstallPO'#13#10#9',CASE WHEN LEN(JD.Part) = ' +
      '0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VAR' +
      'CHAR(10))+'#39'-'#39'+ JD.Part END AS JobNumPart'#13#10#9',JD.Job_Name'#13#10#9',JD.Jo' +
      'b_Location'#13#10#9',JD.Contractor'#13#10#9',JD.Sales_Initial'#13#10#9',PO.CancelledB' +
      'y'#13#10#9',CONVERT(VARCHAR(8),PO.CancelledDate,1) AS CancelledDate'#13#10#9',' +
      'PO.CancelledReason'#13#10#9',(SELECT COUNT(*) FROM _MTO_PurchaseOrders_' +
      'Items POI WHERE POI.PO_Num = PO.PO_NUM) AS ItemsCount'#13#10#9',PO.Oper' +
      'ationsPOStage AS Stage'#13#10#9',CONVERT(VARCHAR(8),PO.OperationsPOStag' +
      'eDate,1) AS StageDate'#13#10#9',AJ.InstallInspected_Complete'#13#10#9',(SELECT' +
      ' CASE WHEN TypeID = 3 THEN '#39'Yes'#39' END FROM ProductWorkOrders WHER' +
      'E ID = PO.WOID) AS WOMiscCharge'#13#10#9',CONVERT(VARCHAR(8),PO.Materia' +
      'lReceivedDate,1) AS MaterialReceivedDate'#13#10#9',CONVERT(VARCHAR(8),P' +
      'O.MaterialDeliveredDate,1) AS MaterialDeliveredDate'#13#10#9',CONVERT(V' +
      'ARCHAR(8),PO.InstallCompleteDate,1) AS InstallCompleteDate'#13#10'FROM' +
      ' _MTO_PurchaseOrders PO'#13#10#9'INNER JOIN ('#13#10#9#9'SELECT ID, JobNum, Par' +
      't, Job_Name, Job_Location, Contractor, Sales_Initial'#13#10#9#9'FROM PCJ' +
      'obData) JD ON JD.ID = PO.JobID'#13#10#9'LEFT OUTER JOIN CounterTop_Jobs' +
      ' AJ ON AJ.JobID = PO.JobID'#13#10#9'LEFT OUTER JOIN @TABLE T ON T.PONum' +
      ' = ISNULL(PO.PONumMain, PO.PO_Num)'#13#10#9'LEFT OUTER JOIN Vendor V ON' +
      ' V.VendorID = PO.VendorID'#13#10'WHERE PO.JobID = :JobID '#13#10#9'AND PO.Pro' +
      'ductLineID = 3'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 399919
      end>
    Left = 60
    Top = 424
  end
  object qryAppliancePOs: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @TABLE TABLE (PONum INT, MaxSplit INT)'#13#10#13#10'INSERT INTO @T' +
      'ABLE'#13#10'SELECT ISNULL(PONumMain, PO_Num), MAX(SplitNumber) FROM _M' +
      'TO_PurchaseOrders WHERE SplitNumber > 1 GROUP BY ISNULL(PONumMai' +
      'n, PO_Num)'#13#10#13#10'SELECT '#13#10#9' AJ.ID AS ProductID'#13#10#9',PO.JobID'#13#10#9',PO.PO' +
      '_Num'#13#10#9',ISNULL(PO.PONumMain,PO.PO_Num) AS PONumMain'#13#10#9',PO.SplitN' +
      'umber'#13#10#9',CASE WHEN T.MaxSplit IS NULL THEN '#39'1 of 1'#39' ELSE  CAST(P' +
      'O.SplitNumber AS VARCHAR(10))+'#39' of '#39'+CAST(T.MaxSplit AS VARCHAR(' +
      '10)) END AS SplitCount'#13#10#9',CONVERT(VARCHAR(8),PO.Date_Issued,1) A' +
      'S Date_Issued'#13#10#9',PO.Issued_By'#13#10#9',CONVERT(VARCHAR(8),PO.CompleteD' +
      'ate,1) AS CompleteDate'#13#10#9',PO.WOID'#13#10#9',PO.Department'#13#10#9',V.CompanyN' +
      'ame AS Vendor'#13#10#9',PO.Description'#13#10#9',PO.JobNum'#13#10#9',PO.Part'#13#10#9',PO.Pr' +
      'oductLine'#13#10#9',PO.Amount'#13#10#9',PO.OrderReference'#13#10#9',CONVERT(VARCHAR(8' +
      '),PO.CostDate,1) AS CostDate'#13#10#9',CONVERT(VARCHAR(8),PO.PaidDate,1' +
      ') AS PaidDate'#13#10#9',CASE WHEN ISNULL(PO.InstallPO,0) = 1 THEN '#39'Labo' +
      'r'#39' ELSE '#39'Material'#39' END AS InstallPO'#13#10#9',CASE WHEN LEN(JD.Part) = ' +
      '0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VAR' +
      'CHAR(10))+'#39'-'#39'+ JD.Part END AS JobNumPart'#13#10#9',JD.Job_Name'#13#10#9',JD.Jo' +
      'b_Location'#13#10#9',JD.Contractor'#13#10#9',JD.Sales_Initial'#13#10#9',PO.CancelledB' +
      'y'#13#10#9',CONVERT(VARCHAR(8),PO.CancelledDate,1) AS CancelledDate'#13#10#9',' +
      'PO.CancelledReason'#13#10#9',(SELECT COUNT(*) FROM _MTO_PurchaseOrders_' +
      'Items POI WHERE POI.PO_Num = PO.PO_NUM) AS ItemsCount'#13#10#9',PO.Oper' +
      'ationsPOStage AS Stage'#13#10#9',CONVERT(VARCHAR(8),PO.OperationsPOStag' +
      'eDate,1) AS StageDate'#13#10#9',AJ.InstallInspected_Complete'#13#10#9',(SELECT' +
      ' CASE WHEN TypeID = 3 THEN '#39'Yes'#39' END FROM ProductWorkOrders WHER' +
      'E ID = PO.WOID) AS WOMiscCharge'#13#10#9',CONVERT(VARCHAR(8),PO.Materia' +
      'lReceivedDate,1) AS MaterialReceivedDate'#13#10#9',CONVERT(VARCHAR(8),P' +
      'O.MaterialDeliveredDate,1) AS MaterialDeliveredDate'#13#10#9',CONVERT(V' +
      'ARCHAR(8),PO.InstallCompleteDate,1) AS InstallCompleteDate'#13#10'FROM' +
      ' _MTO_PurchaseOrders PO'#13#10#9'INNER JOIN ('#13#10#9#9'SELECT ID, JobNum, Par' +
      't, Job_Name, Job_Location, Contractor, Sales_Initial'#13#10#9#9'FROM PCJ' +
      'obData) JD ON JD.ID = PO.JobID'#13#10#9'LEFT OUTER JOIN Appliance_Jobs ' +
      'AJ ON AJ.JobID = PO.JobID'#13#10#9'LEFT OUTER JOIN @TABLE T ON T.PONum ' +
      '= ISNULL(PO.PONumMain, PO.PO_Num)'#13#10#9'LEFT OUTER JOIN Vendor V ON ' +
      'V.VendorID = PO.VendorID'#13#10'WHERE PO.JobID = :JobID '#13#10#9'AND PO.Prod' +
      'uctLineID = 2'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 399919
      end>
    Left = 64
    Top = 368
  end
  object qryWindowPOs: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @TABLE TABLE (PONum INT, MaxSplit INT)'#13#10#13#10'INSERT INTO @T' +
      'ABLE'#13#10'SELECT ISNULL(PONumMain, PO_Num), MAX(SplitNumber) FROM _M' +
      'TO_PurchaseOrders WHERE SplitNumber > 1 GROUP BY ISNULL(PONumMai' +
      'n, PO_Num)'#13#10#13#10'SELECT '#13#10#9' AJ.ID AS ProductID'#13#10#9',PO.JobID'#13#10#9',PO.PO' +
      '_Num'#13#10#9',ISNULL(PO.PONumMain,PO.PO_Num) AS PONumMain'#13#10#9',PO.SplitN' +
      'umber'#13#10#9',CASE WHEN T.MaxSplit IS NULL THEN '#39'1 of 1'#39' ELSE  CAST(P' +
      'O.SplitNumber AS VARCHAR(10))+'#39' of '#39'+CAST(T.MaxSplit AS VARCHAR(' +
      '10)) END AS SplitCount'#13#10#9',CONVERT(VARCHAR(8),PO.Date_Issued,1) A' +
      'S Date_Issued'#13#10#9',PO.Issued_By'#13#10#9',CONVERT(VARCHAR(8),PO.CompleteD' +
      'ate,1) AS CompleteDate'#13#10#9',PO.WOID'#13#10#9',PO.Department'#13#10#9',V.CompanyN' +
      'ame AS Vendor'#13#10#9',PO.Description'#13#10#9',PO.JobNum'#13#10#9',PO.Part'#13#10#9',PO.Pr' +
      'oductLine'#13#10#9',PO.Amount'#13#10#9',PO.OrderReference'#13#10#9',CONVERT(VARCHAR(8' +
      '),PO.CostDate,1) AS CostDate'#13#10#9',CONVERT(VARCHAR(8),PO.PaidDate,1' +
      ') AS PaidDate'#13#10#9',CASE WHEN ISNULL(PO.InstallPO,0) = 1 THEN '#39'Labo' +
      'r'#39' ELSE '#39'Material'#39' END AS InstallPO'#13#10#9',CASE WHEN LEN(JD.Part) = ' +
      '0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VAR' +
      'CHAR(10))+'#39'-'#39'+ JD.Part END AS JobNumPart'#13#10#9',JD.Job_Name'#13#10#9',JD.Jo' +
      'b_Location'#13#10#9',JD.Contractor'#13#10#9',JD.Sales_Initial'#13#10#9',PO.CancelledB' +
      'y'#13#10#9',CONVERT(VARCHAR(8),PO.CancelledDate,1) AS CancelledDate'#13#10#9',' +
      'PO.CancelledReason'#13#10#9',(SELECT COUNT(*) FROM _MTO_PurchaseOrders_' +
      'Items POI WHERE POI.PO_Num = PO.PO_NUM) AS ItemsCount'#13#10#9',PO.Oper' +
      'ationsPOStage AS Stage'#13#10#9',CONVERT(VARCHAR(8),PO.OperationsPOStag' +
      'eDate,1) AS StageDate'#13#10#9',AJ.InstallInspected_Complete'#13#10#9',(SELECT' +
      ' CASE WHEN TypeID = 3 THEN '#39'Yes'#39' END FROM ProductWorkOrders WHER' +
      'E ID = PO.WOID) AS WOMiscCharge'#13#10#9',CONVERT(VARCHAR(8),PO.Materia' +
      'lReceivedDate,1) AS MaterialReceivedDate'#13#10#9',CONVERT(VARCHAR(8),P' +
      'O.MaterialDeliveredDate,1) AS MaterialDeliveredDate'#13#10#9',CONVERT(V' +
      'ARCHAR(8),PO.InstallCompleteDate,1) AS InstallCompleteDate'#13#10'FROM' +
      ' _MTO_PurchaseOrders PO'#13#10#9'INNER JOIN ('#13#10#9#9'SELECT ID, JobNum, Par' +
      't, Job_Name, Job_Location, Contractor, Sales_Initial'#13#10#9#9'FROM PCJ' +
      'obData) JD ON JD.ID = PO.JobID'#13#10#9'LEFT OUTER JOIN Window_Jobs AJ ' +
      'ON AJ.JobID = PO.JobID'#13#10#9'LEFT OUTER JOIN @TABLE T ON T.PONum = I' +
      'SNULL(PO.PONumMain, PO.PO_Num)'#13#10#9'LEFT OUTER JOIN Vendor V ON V.V' +
      'endorID = PO.VendorID'#13#10'WHERE PO.JobID = :JobID '#13#10#9'AND PO.Product' +
      'LineID = 8'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 399919
      end>
    Left = 472
    Top = 392
  end
  object dsProduct: TDataSource
    DataSet = qryTilePOs
    Left = 176
    Top = 480
  end
  object qryProductJobExists: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @PRODUCTLINEID INT = :Produ' +
      'ctLineID'#13#10'DECLARE @EXISTS INT = 0'#13#10#13#10'IF @PRODUCTLINEID = 1'#13#10'BEGI' +
      'N'#13#10#9'SET @EXISTS = (SELECT COUNT(ID) FROM PCJobData WHERE ID = @J' +
      'OBID)'#13#10'END'#13#10#13#10'IF @PRODUCTLINEID = 2'#13#10'BEGIN'#13#10#9'SET @EXISTS = (SELE' +
      'CT COUNT(ID) FROM Appliance_Jobs WHERE JobID = @JOBID)'#13#10'END'#13#10#13#10'I' +
      'F @PRODUCTLINEID = 3'#13#10'BEGIN'#13#10#9'SET @EXISTS = (SELECT COUNT(ID) FR' +
      'OM CounterTop_Jobs WHERE JobID = @JOBID)'#13#10'END'#13#10#13#10'IF @PRODUCTLINE' +
      'ID = 4'#13#10'BEGIN'#13#10#9'SET @EXISTS = (SELECT COUNT(ID) FROM Floor_Jobs ' +
      'WHERE JobID = @JOBID)'#13#10'END'#13#10#13#10'IF @PRODUCTLINEID = 5'#13#10'BEGIN'#13#10#9'SET' +
      ' @EXISTS = (SELECT COUNT(ID) FROM Tile_Jobs WHERE JobID = @JOBID' +
      ')'#13#10'END'#13#10#13#10'IF @PRODUCTLINEID = 6'#13#10'BEGIN'#13#10#9'SET @EXISTS = (SELECT C' +
      'OUNT(ID) FROM Wood_Jobs WHERE JobID = @JOBID)'#13#10'END'#13#10#13#10'IF @PRODUC' +
      'TLINEID = 7'#13#10'BEGIN'#13#10#9'SET @EXISTS = (SELECT COUNT(ID) FROM Carpet' +
      '_Jobs WHERE JobID = @JOBID)'#13#10'END'#13#10#13#10'IF @PRODUCTLINEID = 8'#13#10'BEGIN' +
      #13#10#9'SET @EXISTS = (SELECT COUNT(ID) FROM Window_Jobs WHERE JobID ' +
      '= @JOBID)'#13#10'END'#13#10#13#10'IF @PRODUCTLINEID = 9'#13#10'BEGIN'#13#10#9'SET @EXISTS = (' +
      'SELECT COUNT(ID) FROM Design_Jobs WHERE JobID = @JOBID)'#13#10'END'#13#10#13#10 +
      'SELECT @EXISTS AS JobExists'
    Parameters = <
      item
        Name = 'JobID'
        Size = -1
        Value = Null
      end
      item
        Name = 'ProductLineID'
        Size = -1
        Value = Null
      end>
    Left = 152
    Top = 302
  end
  object qryWoodJobInfo: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9'JD.ID '#13#10#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNu' +
      'm AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+ JD.Pa' +
      'rt END AS JobNumPart'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.Con' +
      'tractor'#13#10#9',JD.Sales_Initial'#13#10#9',JD.JobFolderLink'#13#10#9',PP.[Plan]'#13#10#9',' +
      'JD.Elevation'#13#10#9',JD.Layout'#13#10#9',P.Finalized_Date'#13#10#9',NULL AS SquareF' +
      'oot'#13#10#9',S.WoodStage AS Stage'#13#10#9',S.WoodStageDate AS StageDate'#13#10#9',P' +
      '.Finalized_Amount'#13#10#9',P.SalesTaxAmount'#13#10#9',PO.TotalPOAmount'#13#10#9',ISN' +
      'ULL(P.SalesTaxAmount,0) + ISNULL(PO.TotalPOAmount,0) AS TotalCos' +
      't'#13#10#9',NULL AS PricePerUOM'#13#10#9',(CASE WHEN P.Finalized_Amount <> 0 T' +
      'HEN ((ISNULL(P.Finalized_Amount,0) - (ISNULL(PO.TotalPOAmount,0)' +
      ' + ISNULL(P.SalesTaxAmount,0)))) / P.Finalized_Amount ELSE 0 END' +
      ') * 100 AS Margin'#13#10#9',P.InHouseLabor'#13#10#9',P.InHouseBy'#13#10#9',P.InHouseD' +
      'ate'#13#10'FROM  PCJobData JD '#13#10#9'LEFT OUTER JOIN Wood_Jobs P ON P.JobI' +
      'D = JD.ID'#13#10#9'LEFT OUTER JOIN vWoodStage S ON S.ID = P.ID'#13#10#9'LEFT O' +
      'UTER JOIN ('#13#10#9#9'SELECT POI.JobID, POI.ProductLineID, SUM(POI.Amou' +
      'nt) AS TotalPOAmount '#13#10#9#9'FROM _MTO_PurchaseOrders POI'#13#10#9#9' LEFT O' +
      'UTER JOIN ProductWorkOrders WO ON WO.ID = POI.WOID'#13#10#9#9'WHERE POI.' +
      'CancelledDate IS NULL AND ISNULL(WO.TypeID,0) <> 3'#13#10#9#9'GROUP BY P' +
      'OI.JobID, POI.ProductLineID) PO ON PO.JobID = JD.ID AND PO.Produ' +
      'ctLineID = 6'#13#10#9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID =' +
      ' JD.ID'#13#10#9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PD.PlanID AN' +
      'D PP.ProjectID = JD.ProjectID'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 720
    Top = 312
  end
  object qryCarpetJobInfo: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9'JD.ID '#13#10#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNu' +
      'm AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+ JD.Pa' +
      'rt END AS JobNumPart'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.Con' +
      'tractor'#13#10#9',JD.Sales_Initial'#13#10#9',JD.JobFolderLink'#13#10#9',PP.[Plan]'#13#10#9',' +
      'JD.Elevation'#13#10#9',JD.Layout'#13#10#9',P.Finalized_Date'#13#10#9',NULL AS SquareF' +
      'oot'#13#10#9',S.CarpetStage AS Stage'#13#10#9',S.CarpetStageDate AS StageDate'#13 +
      #10#9',P.Finalized_Amount'#13#10#9',P.SalesTaxAmount'#13#10#9',PO.TotalPOAmount'#13#10#9 +
      ',ISNULL(P.SalesTaxAmount,0) + ISNULL(PO.TotalPOAmount,0) AS Tota' +
      'lCost'#13#10#9',NULL AS PricePerUOM'#13#10#9',(CASE WHEN P.Finalized_Amount <>' +
      ' 0 THEN ((ISNULL(P.Finalized_Amount,0) - (ISNULL(PO.TotalPOAmoun' +
      't,0) + ISNULL(P.SalesTaxAmount,0)))) / P.Finalized_Amount ELSE 0' +
      ' END) * 100 AS Margin'#13#10#9',P.InHouseLabor'#13#10#9',P.InHouseBy'#13#10#9',P.InHo' +
      'useDate'#13#10'FROM  PCJobData JD '#13#10#9'LEFT OUTER JOIN Carpet_Jobs P ON ' +
      'P.JobID = JD.ID'#13#10#9'LEFT OUTER JOIN vCarpetStage S ON S.ID = P.ID'#13 +
      #10#9'LEFT OUTER JOIN ('#13#10#9#9'SELECT POI.JobID, POI.ProductLineID, SUM(' +
      'POI.Amount) AS TotalPOAmount '#13#10#9#9'FROM _MTO_PurchaseOrders POI'#13#10#9 +
      #9' LEFT OUTER JOIN ProductWorkOrders WO ON WO.ID = POI.WOID'#13#10#9#9'WH' +
      'ERE POI.CancelledDate IS NULL AND ISNULL(WO.TypeID,0) <> 3'#13#10#9#9'GR' +
      'OUP BY POI.JobID, POI.ProductLineID) PO ON PO.JobID = JD.ID AND ' +
      'PO.ProductLineID = 7'#13#10#9'LEFT OUTER JOIN PCProductionData PD ON PD' +
      '.JobID = JD.ID'#13#10#9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PD.P' +
      'lanID AND PP.ProjectID = JD.ProjectID'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 824
    Top = 312
  end
  object qryApplianceJobInfo: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9'JD.ID '#13#10#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNu' +
      'm AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+ JD.Pa' +
      'rt END AS JobNumPart'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.Con' +
      'tractor'#13#10#9',JD.Sales_Initial'#13#10#9',JD.JobFolderLink'#13#10#9',PP.[Plan]'#13#10#9',' +
      'JD.Elevation'#13#10#9',JD.Layout'#13#10#9',P.Finalized_Date'#13#10#9',NULL AS SquareF' +
      'oot'#13#10#9',S.ApplianceStage AS Stage'#13#10#9',S.ApplianceStageDate AS Stag' +
      'eDate'#13#10#9',P.Finalized_Amount'#13#10#9',P.SalesTaxAmount'#13#10#9',PO.TotalPOAmo' +
      'unt'#13#10#9',ISNULL(P.SalesTaxAmount,0) + ISNULL(PO.TotalPOAmount,0) A' +
      'S TotalCost'#13#10#9',NULL AS PricePerUOM'#13#10#9',(CASE WHEN P.Finalized_Amo' +
      'unt <> 0 THEN ((ISNULL(P.Finalized_Amount,0) - (ISNULL(PO.TotalP' +
      'OAmount,0) + ISNULL(P.SalesTaxAmount,0)))) / P.Finalized_Amount ' +
      'ELSE 0 END) * 100 AS Margin'#13#10#9',P.InHouseLabor'#13#10#9',P.InHouseBy'#13#10#9',' +
      'P.InHouseDate'#13#10'FROM  PCJobData JD '#13#10#9'LEFT OUTER JOIN Appliance_J' +
      'obs P ON P.JobID = JD.ID'#13#10#9'LEFT OUTER JOIN vApplianceStage S ON ' +
      'S.ID = P.ID'#13#10#9'LEFT OUTER JOIN ('#13#10#9#9'SELECT POI.JobID, POI.Product' +
      'LineID, SUM(POI.Amount) AS TotalPOAmount '#13#10#9#9'FROM _MTO_PurchaseO' +
      'rders POI'#13#10#9#9' LEFT OUTER JOIN ProductWorkOrders WO ON WO.ID = PO' +
      'I.WOID'#13#10#9#9'WHERE POI.CancelledDate IS NULL AND ISNULL(WO.TypeID,0' +
      ') <> 3'#13#10#9#9'GROUP BY POI.JobID, POI.ProductLineID) PO ON PO.JobID ' +
      '= JD.ID AND PO.ProductLineID = 2'#13#10#9'LEFT OUTER JOIN PCProductionD' +
      'ata PD ON PD.JobID = JD.ID'#13#10#9'LEFT OUTER JOIN ProjectPlans PP ON ' +
      'PP.ID = PD.PlanID AND PP.ProjectID = JD.ProjectID'#13#10'WHERE JD.ID =' +
      ' :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 416
    Top = 312
  end
  object qryCounterTopJobInfo: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9'JD.ID '#13#10#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNu' +
      'm AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+ JD.Pa' +
      'rt END AS JobNumPart'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.Con' +
      'tractor'#13#10#9',JD.Sales_Initial'#13#10#9',JD.JobFolderLink'#13#10#9',PP.[Plan]'#13#10#9',' +
      'JD.Elevation'#13#10#9',JD.Layout'#13#10#9',P.Finalized_Date'#13#10#9',NULL AS SquareF' +
      'oot'#13#10#9',S.CounterTopStage AS Stage'#13#10#9',S.CounterTopStageDate AS St' +
      'ageDate'#13#10#9',P.Finalized_Amount'#13#10#9',P.SalesTaxAmount'#13#10#9',PO.TotalPOA' +
      'mount'#13#10#9',ISNULL(P.SalesTaxAmount,0) + ISNULL(PO.TotalPOAmount,0)' +
      ' AS TotalCost'#13#10#9',NULL AS PricePerUOM'#13#10#9',(CASE WHEN P.Finalized_A' +
      'mount <> 0 THEN ((ISNULL(P.Finalized_Amount,0) - (ISNULL(PO.Tota' +
      'lPOAmount,0) + ISNULL(P.SalesTaxAmount,0)))) / P.Finalized_Amoun' +
      't ELSE 0 END) * 100 AS Margin'#13#10#9',P.InHouseLabor'#13#10#9',P.InHouseBy'#13#10 +
      #9',P.InHouseDate'#13#10'FROM  PCJobData JD '#13#10#9'LEFT OUTER JOIN CounterTo' +
      'p_Jobs P ON P.JobID = JD.ID'#13#10#9'LEFT OUTER JOIN vCounterTopStage S' +
      ' ON S.ID = P.ID'#13#10#9'LEFT OUTER JOIN ('#13#10#9#9'SELECT POI.JobID, POI.Pro' +
      'ductLineID, SUM(POI.Amount) AS TotalPOAmount '#13#10#9#9'FROM _MTO_Purch' +
      'aseOrders POI'#13#10#9#9' LEFT OUTER JOIN ProductWorkOrders WO ON WO.ID ' +
      '= POI.WOID'#13#10#9#9'WHERE POI.CancelledDate IS NULL AND ISNULL(WO.Type' +
      'ID,0) <> 3'#13#10#9#9'GROUP BY POI.JobID, POI.ProductLineID) PO ON PO.Jo' +
      'bID = JD.ID AND PO.ProductLineID = 3'#13#10#9'LEFT OUTER JOIN PCProduct' +
      'ionData PD ON PD.JobID = JD.ID'#13#10#9'LEFT OUTER JOIN ProjectPlans PP' +
      ' ON PP.ID = PD.PlanID AND PP.ProjectID = JD.ProjectID'#13#10'WHERE JD.' +
      'ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 528
    Top = 312
  end
  object qryWindowJobInfo: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9'JD.ID '#13#10#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNu' +
      'm AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+ JD.Pa' +
      'rt END AS JobNumPart'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.Con' +
      'tractor'#13#10#9',JD.Sales_Initial'#13#10#9',JD.JobFolderLink'#13#10#9',PP.[Plan]'#13#10#9',' +
      'JD.Elevation'#13#10#9',JD.Layout'#13#10#9',P.Finalized_Date'#13#10#9',NULL AS SquareF' +
      'oot'#13#10#9',S.WindowStage AS Stage'#13#10#9',S.WindowStageDate AS StageDate'#13 +
      #10#9',P.Finalized_Amount'#13#10#9',P.SalesTaxAmount'#13#10#9',PO.TotalPOAmount'#13#10#9 +
      ',ISNULL(P.SalesTaxAmount,0) + ISNULL(PO.TotalPOAmount,0) AS Tota' +
      'lCost'#13#10#9',NULL AS PricePerUOM'#13#10#9',(CASE WHEN P.Finalized_Amount <>' +
      ' 0 THEN ((ISNULL(P.Finalized_Amount,0) - (ISNULL(PO.TotalPOAmoun' +
      't,0) + ISNULL(P.SalesTaxAmount,0)))) / P.Finalized_Amount ELSE 0' +
      ' END) * 100 AS Margin'#13#10#9',P.InHouseLabor'#13#10#9',P.InHouseBy'#13#10#9',P.InHo' +
      'useDate'#13#10'FROM  PCJobData JD '#13#10#9'LEFT OUTER JOIN Window_Jobs P ON ' +
      'P.JobID = JD.ID'#13#10#9'LEFT OUTER JOIN vWindowStage S ON S.ID = P.ID'#13 +
      #10#9'LEFT OUTER JOIN ('#13#10#9#9'SELECT POI.JobID, POI.ProductLineID, SUM(' +
      'POI.Amount) AS TotalPOAmount '#13#10#9#9'FROM _MTO_PurchaseOrders POI'#13#10#9 +
      #9' LEFT OUTER JOIN ProductWorkOrders WO ON WO.ID = POI.WOID'#13#10#9#9'WH' +
      'ERE POI.CancelledDate IS NULL AND ISNULL(WO.TypeID,0) <> 3'#13#10#9#9'GR' +
      'OUP BY POI.JobID, POI.ProductLineID) PO ON PO.JobID = JD.ID AND ' +
      'PO.ProductLineID = 8'#13#10#9'LEFT OUTER JOIN PCProductionData PD ON PD' +
      '.JobID = JD.ID'#13#10#9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PD.P' +
      'lanID AND PP.ProjectID = JD.ProjectID'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 920
    Top = 312
  end
  object updInHouse: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @PRODUCTLINEID INT = :Produ' +
      'ctLineID'#13#10'DECLARE @CHECKED BIT = :Checked'#13#10'DECLARE @USERID VARCH' +
      'AR(50) = :UserID'#13#10#13#10'IF @PRODUCTLINEID = 2'#13#10'BEGIN'#13#10#9'UPDATE Applia' +
      'nce_Jobs SET InHouseLabor = @CHECKED, InhouseBy = @USERID, InHou' +
      'seDate = GETDATE() WHERE JobID = @JOBID'#13#10'END'#13#10#13#10'IF @PRODUCTLINEI' +
      'D = 3'#13#10'BEGIN'#13#10#9'UPDATE CounterTop_Jobs SET InHouseLabor = @CHECKE' +
      'D, InhouseBy = @USERID, InHouseDate = GETDATE() WHERE JobID = @J' +
      'OBID'#13#10'END'#13#10#13#10'IF @PRODUCTLINEID = 5'#13#10'BEGIN'#13#10#9'UPDATE Tile_Jobs SET' +
      ' InHouseLabor = @CHECKED, InhouseBy = @USERID, InHouseDate = GET' +
      'DATE() WHERE JobID = @JOBID'#13#10'END'#13#10#13#10'IF @PRODUCTLINEID = 6'#13#10'BEGIN' +
      #13#10#9'UPDATE Wood_Jobs SET InHouseLabor = @CHECKED, InhouseBy = @US' +
      'ERID, InHouseDate = GETDATE() WHERE JobID = @JOBID'#13#10'END'#13#10#13#10'IF @P' +
      'RODUCTLINEID = 7'#13#10'BEGIN'#13#10#9'UPDATE Carpet_Jobs SET InHouseLabor = ' +
      '@CHECKED, InhouseBy = @USERID, InHouseDate = GETDATE() WHERE Job' +
      'ID = @JOBID'#13#10'END'#13#10#13#10'IF @PRODUCTLINEID = 8'#13#10'BEGIN'#13#10#9'UPDATE Window' +
      '_Jobs SET InHouseLabor = @CHECKED, InhouseBy = @USERID, InHouseD' +
      'ate = GETDATE() WHERE JobID = @JOBID'#13#10'END'#13#10#13#10'IF @PRODUCTLINEID =' +
      ' 9'#13#10'BEGIN'#13#10#9'UPDATE Design_Jobs SET InHouseLabor = @CHECKED, Inho' +
      'useBy = @USERID, InHouseDate = GETDATE() WHERE JobID = @JOBID'#13#10'E' +
      'ND'
    Connection = dmProductLines.conMPCS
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
      end
      item
        Name = 'Checked'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 720
    Top = 242
  end
  object qryWOInfo: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'WO.*'#13#10#9',WT.Description AS WOType'#13#10'FROM ProductWorkOrde' +
      'rs WO'#13#10#9'LEFT OUTER JOIN ProductWOType WT ON WT.ID = WO.TypeID'#13#10'W' +
      'HERE WO.ID = :WOID'
    Parameters = <
      item
        Name = 'WOID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 784
    Top = 456
  end
  object dsWOInfo: TDataSource
    DataSet = qryWOInfo
    Left = 784
    Top = 504
  end
  object updPOAssign: TADOCommand
    CommandText = 
      'UPDATE _MTO_PurchaseOrders SET WOID = :WOID '#13#10'WHERE PO_NUM = :PO' +
      'Num'
    Connection = dmProductLines.conMPCS
    Parameters = <
      item
        Name = 'WOID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'PONum'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 424
    Top = 465
  end
  object cxEditRepository1: TcxEditRepository
    Left = 1064
    Top = 320
    PixelsPerInch = 96
    object cxEditRepositoryAssign: TcxEditRepositoryButtonItem
      Properties.Alignment.Horz = taCenter
      Properties.Buttons = <
        item
          Caption = 'Assign PO to WO'
          Default = True
          Kind = bkText
        end>
      Properties.ViewStyle = vsButtonsAutoWidth
      Properties.OnButtonClick = cxEditRepositoryEnabledPropertiesButtonClick
    end
    object cxEditRepositoryUnassign: TcxEditRepositoryButtonItem
      Properties.Alignment.Horz = taCenter
      Properties.Buttons = <
        item
          Caption = 'Unassign PO'
          Default = True
          Kind = bkText
        end>
      Properties.ViewStyle = vsButtonsAutoWidth
      Properties.OnButtonClick = cxEditRepositoryUnassignPropertiesButtonClick
    end
  end
  object updPOUnassign: TADOCommand
    CommandText = 
      'UPDATE _MTO_PurchaseOrders SET WOID = NULL'#13#10'WHERE PO_NUM = :PONu' +
      'm'
    Connection = dmProductLines.conMPCS
    Parameters = <
      item
        Name = 'PONum'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 424
    Top = 521
  end
  object qryIsLatePO: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @PRODUCTLINEID INT = :Produ' +
      'ctLineID'#13#10#13#10#13#10'IF @PRODUCTLINEID = 2'#13#10'BEGIN'#13#10#9'SELECT ID, JobID, O' +
      'rderComplete_Date FROM Appliance_Jobs WHERE JobID = @JOBID'#13#10'END'#13 +
      #10'ELSE'#13#10'IF @PRODUCTLINEID = 3'#13#10'BEGIN'#13#10#9'SELECT ID, JobID, OrderCom' +
      'plete_Date FROM CounterTop_Jobs WHERE JobID = @JOBID '#13#10'END'#13#10'ELSE' +
      #13#10'IF @PRODUCTLINEID = 5'#13#10'BEGIN'#13#10#9'SELECT ID, JobID, OrderComplete' +
      '_Date FROM Tile_Jobs WHERE JobID = @JOBID'#13#10'END'#13#10'ELSE'#13#10'IF @PRODUC' +
      'TLINEID = 6'#13#10'BEGIN'#13#10#9'SELECT ID, JobID, OrderComplete_Date FROM W' +
      'ood_Jobs WHERE JobID = @JOBID'#13#10'END'#13#10'ELSE'#13#10'IF @PRODUCTLINEID = 7'#13 +
      #10'BEGIN'#13#10#9'SELECT ID, JobID, OrderComplete_Date FROM Carpet_Jobs W' +
      'HERE JobID = @JOBID'#13#10'END'#13#10'ELSE'#13#10'IF @PRODUCTLINEID = 8'#13#10'BEGIN'#13#10#9'S' +
      'ELECT ID, JobID, OrderComplete_Date FROM Window_Jobs WHERE JobID' +
      ' = @JOBID'#13#10'END'#13#10'ELSE'#13#10'IF @PRODUCTLINEID = 9'#13#10'BEGIN'#13#10#9'SELECT ID, ' +
      'JobID, OrderComplete_Date FROM Design_Jobs WHERE JobID = @JOBID'#13 +
      #10'END'#13#10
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
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 552
    Top = 451
  end
  object qryMiscChargeCount: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(ID) AS MiscChargeCount'#13#10'FROM ProductWorkOrders '#13#10'WH' +
      'ERE JobID = :JobID AND TypeID = 3'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 296
    Top = 267
  end
  object qryWOCount: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(ID) AS WOCount '#13#10'FROM ProductWorkOrders '#13#10'WHERE Job' +
      'ID = :JobID AND CancelledDate IS NULL'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 264
    Top = 587
  end
  object qryDesignPOs: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @TABLE TABLE (PONum INT, MaxSplit INT)'#13#10#13#10'INSERT INTO @T' +
      'ABLE'#13#10'SELECT ISNULL(PONumMain, PO_Num), MAX(SplitNumber) FROM _M' +
      'TO_PurchaseOrders WHERE SplitNumber > 1 GROUP BY ISNULL(PONumMai' +
      'n, PO_Num)'#13#10#13#10'SELECT '#13#10#9' AJ.ID AS ProductID'#13#10#9',PO.JobID'#13#10#9',PO.PO' +
      '_Num'#13#10#9',ISNULL(PO.PONumMain,PO.PO_Num) AS PONumMain'#13#10#9',PO.SplitN' +
      'umber'#13#10#9',CASE WHEN T.MaxSplit IS NULL THEN '#39'1 of 1'#39' ELSE  CAST(P' +
      'O.SplitNumber AS VARCHAR(10))+'#39' of '#39'+CAST(T.MaxSplit AS VARCHAR(' +
      '10)) END AS SplitCount'#13#10#9',CONVERT(VARCHAR(8),PO.Date_Issued,1) A' +
      'S Date_Issued'#13#10#9',PO.Issued_By'#13#10#9',CONVERT(VARCHAR(8),PO.CompleteD' +
      'ate,1) AS CompleteDate'#13#10#9',PO.WOID'#13#10#9',PO.Department'#13#10#9',V.CompanyN' +
      'ame AS Vendor'#13#10#9',PO.Description'#13#10#9',PO.JobNum'#13#10#9',PO.Part'#13#10#9',PO.Pr' +
      'oductLine'#13#10#9',PO.Amount'#13#10#9',PO.OrderReference'#13#10#9',CONVERT(VARCHAR(8' +
      '),PO.CostDate,1) AS CostDate'#13#10#9',CONVERT(VARCHAR(8),PO.PaidDate,1' +
      ') AS PaidDate'#13#10#9',CASE WHEN ISNULL(PO.InstallPO,0) = 1 THEN '#39'Labo' +
      'r'#39' ELSE '#39'Material'#39' END AS InstallPO'#13#10#9',CASE WHEN LEN(JD.Part) = ' +
      '0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VAR' +
      'CHAR(10))+'#39'-'#39'+ JD.Part END AS JobNumPart'#13#10#9',JD.Job_Name'#13#10#9',JD.Jo' +
      'b_Location'#13#10#9',JD.Contractor'#13#10#9',JD.Sales_Initial'#13#10#9',PO.CancelledB' +
      'y'#13#10#9',CONVERT(VARCHAR(8),PO.CancelledDate,1) AS CancelledDate'#13#10#9',' +
      'PO.CancelledReason'#13#10#9',(SELECT COUNT(*) FROM _MTO_PurchaseOrders_' +
      'Items POI WHERE POI.PO_Num = PO.PO_NUM) AS ItemsCount'#13#10#9',PO.Oper' +
      'ationsPOStage AS Stage'#13#10#9',CONVERT(VARCHAR(8),PO.OperationsPOStag' +
      'eDate,1) AS StageDate'#13#10#9',AJ.InstallInspected_Complete'#13#10#9',(SELECT' +
      ' CASE WHEN TypeID = 3 THEN '#39'Yes'#39' END FROM ProductWorkOrders WHER' +
      'E ID = PO.WOID) AS WOMiscCharge'#13#10#9',CONVERT(VARCHAR(8),PO.Materia' +
      'lReceivedDate,1) AS MaterialReceivedDate'#13#10#9',CONVERT(VARCHAR(8),P' +
      'O.MaterialDeliveredDate,1) AS MaterialDeliveredDate'#13#10#9',CONVERT(V' +
      'ARCHAR(8),PO.InstallCompleteDate,1) AS InstallCompleteDate'#13#10'FROM' +
      ' _MTO_PurchaseOrders PO'#13#10#9'INNER JOIN ('#13#10#9#9'SELECT ID, JobNum, Par' +
      't, Job_Name, Job_Location, Contractor, Sales_Initial'#13#10#9#9'FROM PCJ' +
      'obData) JD ON JD.ID = PO.JobID'#13#10#9'LEFT OUTER JOIN Design_Jobs AJ ' +
      'ON AJ.JobID = PO.JobID'#13#10#9'LEFT OUTER JOIN @TABLE T ON T.PONum = I' +
      'SNULL(PO.PONumMain, PO.PO_Num)'#13#10#9'LEFT OUTER JOIN Vendor V ON V.V' +
      'endorID = PO.VendorID'#13#10'WHERE PO.JobID = :JobID '#13#10#9'AND PO.Product' +
      'LineID = 9'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 399919
      end>
    Left = 560
    Top = 392
  end
  object qryDesignJobInfo: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9'JD.ID '#13#10#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNu' +
      'm AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+ JD.Pa' +
      'rt END AS JobNumPart'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.Con' +
      'tractor'#13#10#9',JD.Sales_Initial'#13#10#9',JD.JobFolderLink'#13#10#9',JD.pd_Plan'#13#10#9 +
      ',JD.Elevation'#13#10#9',JD.Layout'#13#10#9',P.Finalized_Date'#13#10#9',NULL AS Square' +
      'Foot'#13#10#9',S.DesignStage AS Stage'#13#10#9',S.DesignStageDate AS StageDate' +
      #13#10#9',P.Finalized_Amount'#13#10#9',P.SalesTaxAmount'#13#10#9',PO.TotalPOAmount'#13#10 +
      #9',ISNULL(P.SalesTaxAmount,0) + ISNULL(PO.TotalPOAmount,0) AS Tot' +
      'alCost'#13#10#9',NULL AS PricePerUOM'#13#10#9',(CASE WHEN P.Finalized_Amount <' +
      '> 0 THEN ((ISNULL(P.Finalized_Amount,0) - (ISNULL(PO.TotalPOAmou' +
      'nt,0) + ISNULL(P.SalesTaxAmount,0)))) / P.Finalized_Amount ELSE ' +
      '0 END) * 100 AS Margin'#13#10#9',P.InHouseLabor'#13#10#9',P.InHouseBy'#13#10#9',P.InH' +
      'ouseDate'#13#10'FROM  PCJobData JD '#13#10#9'LEFT OUTER JOIN Design_Jobs P ON' +
      ' P.JobID = JD.ID'#13#10#9'LEFT OUTER JOIN vDesignStage S ON S.ID = P.ID' +
      #13#10#9'LEFT OUTER JOIN ('#13#10#9#9'SELECT POI.JobID, POI.ProductLineID, SUM' +
      '(POI.Amount) AS TotalPOAmount '#13#10#9#9'FROM _MTO_PurchaseOrders POI'#13#10 +
      #9#9' LEFT OUTER JOIN ProductWorkOrders WO ON WO.ID = POI.WOID'#13#10#9#9'W' +
      'HERE POI.CancelledDate IS NULL AND ISNULL(WO.TypeID,0) <> 3'#13#10#9#9'G' +
      'ROUP BY POI.JobID, POI.ProductLineID) PO ON PO.JobID = JD.ID AND' +
      ' PO.ProductLineID = 9'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 920
    Top = 368
  end
end
