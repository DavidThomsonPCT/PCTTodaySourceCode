object frmSelectionsProcessed: TfrmSelectionsProcessed
  Left = 0
  Top = 0
  Caption = 'View Selections Processing'
  ClientHeight = 774
  ClientWidth = 1824
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  WindowState = wsMaximized
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1824
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 180
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmProdSchedule.imgList
      ParentColor = False
      TabOrder = 0
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 0
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSelections
      end
      object ToolButton4: TToolButton
        Left = 39
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 47
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSelections
      end
      object ToolButton6: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 94
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton2: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnExcel: TToolButton
        Left = 141
        Top = 0
        Caption = 'btnExcel'
        ImageIndex = 34
        OnClick = btnExcelClick
      end
    end
    object btnPrintSelections: TButton
      Left = 1208
      Top = 10
      Width = 125
      Height = 25
      Caption = 'Print Selections'
      TabOrder = 1
      OnClick = btnPrintSelectionsClick
    end
    object btnBillingSheet: TButton
      Left = 1032
      Top = 10
      Width = 125
      Height = 25
      Caption = 'View Billing Sheet'
      TabOrder = 2
      OnClick = btnBillingSheetClick
    end
    object btnPrintPORequest: TButton
      Left = 1384
      Top = 10
      Width = 125
      Height = 25
      Caption = 'Print PO Request'
      TabOrder = 3
      OnClick = btnPrintPORequestClick
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1824
    Height = 128
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Lot Info'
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
      Left = 34
      Top = 24
      Caption = 'Job #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 66
    end
    object cxLabel2: TcxLabel
      Left = 5
      Top = 53
      Caption = 'Contractor'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 66
    end
    object cxLabel3: TcxLabel
      Left = 9
      Top = 82
      Caption = 'Job Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 66
    end
    object edtJobNum: TcxDBTextEdit
      Left = 72
      Top = 23
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 67
    end
    object edtContractor: TcxDBTextEdit
      Left = 72
      Top = 52
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 200
    end
    object edtJobName: TcxDBTextEdit
      Left = 72
      Top = 81
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 200
    end
    object cxLabel4: TcxLabel
      Left = 180
      Top = 24
      Caption = 'Part'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 205
    end
    object edtPart: TcxDBTextEdit
      Left = 211
      Top = 23
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 61
    end
    object cxLabel5: TcxLabel
      Left = 301
      Top = 25
      Caption = 'Building #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 8
      AnchorX = 359
    end
    object edtBuildingNumber: TcxDBTextEdit
      Left = 373
      Top = 23
      DataBinding.DataField = 'BuildingNumber'
      DataBinding.DataSource = dsProductionData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 110
    end
    object cxLabel6: TcxLabel
      Left = 328
      Top = 54
      Caption = 'Lot #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 10
      AnchorX = 359
    end
    object edtLotNum: TcxDBTextEdit
      Left = 373
      Top = 52
      DataBinding.DataField = 'Lot_Num'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 110
    end
    object cxLabel7: TcxLabel
      Left = 332
      Top = 83
      Caption = 'Plan'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 12
      AnchorX = 359
    end
    object edtPlanName: TcxDBTextEdit
      Left = 373
      Top = 81
      DataBinding.DataField = 'Plan'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 110
    end
    object cxLabel8: TcxLabel
      Left = 900
      Top = 24
      Caption = 'PCO #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 14
      AnchorX = 938
    end
    object cxLabel9: TcxLabel
      Left = 836
      Top = 53
      Caption = 'Selection Received'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 15
      AnchorX = 938
    end
    object cxLabel10: TcxLabel
      Left = 831
      Top = 82
      Caption = 'Selection Complete'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 16
      AnchorX = 938
    end
    object edtSelectionsReceived: TcxDBDateEdit
      Left = 944
      Top = 52
      DataBinding.DataField = 'SelectionsReceived'
      DataBinding.DataSource = dsProductionData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 17
      Width = 110
    end
    object edtSelectionsComplete: TcxDBDateEdit
      Left = 944
      Top = 81
      DataBinding.DataField = 'SelectionsComplete'
      DataBinding.DataSource = dsProductionData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 18
      Width = 110
    end
    object edtPCONumber: TcxDBTextEdit
      Left = 944
      Top = 23
      DataBinding.DataField = 'PCONumber'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 19
      Width = 110
    end
    object cxLabel11: TcxLabel
      Left = 1078
      Top = 24
      Caption = 'Base Contract Amount'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 20
      AnchorX = 1202
    end
    object edtBaseHouseAmount: TcxDBCurrencyEdit
      Left = 1208
      Top = 23
      DataBinding.DataField = 'BaseHouseAmount'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0.00;($,0.00)'
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 21
      Width = 121
    end
    object cxLabel12: TcxLabel
      Left = 1077
      Top = 96
      Caption = 'Total Contract Amount'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 22
      AnchorX = 1202
    end
    object cxLabel13: TcxLabel
      Left = 1521
      Top = 24
      Caption = 'All Option Selections Complete'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 23
      AnchorX = 1690
    end
    object AllSelectionsCompleteDate: TcxDBDateEdit
      Left = 1696
      Top = 23
      DataBinding.DataField = 'AllSelectionsCompleteDate'
      DataBinding.DataSource = dsProductionData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 24
      Width = 110
    end
    object cxLabel14: TcxLabel
      Left = 1673
      Top = 52
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 25
      AnchorX = 1690
    end
    object edtAllSelectionsCompleteBy: TcxDBTextEdit
      Left = 1696
      Top = 52
      DataBinding.DataField = 'AllSelectionsCompleteBy'
      DataBinding.DataSource = dsProductionData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 26
      Width = 110
    end
    object cxLabel15: TcxLabel
      Left = 513
      Top = 25
      Caption = 'Address'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 27
      AnchorX = 559
    end
    object edtAddress: TcxDBTextEdit
      Left = 565
      Top = 23
      DataBinding.DataField = 'StreetAddress'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 28
      Width = 235
    end
    object cxLabel16: TcxLabel
      Left = 1106
      Top = 49
      Caption = 'Upgrade Amount'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 29
      AnchorX = 1202
    end
    object lblOCIPAmount: TcxLabel
      Left = 1171
      Top = 71
      Caption = 'OCIP'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 30
      AnchorX = 1202
    end
    object edtUpgradeAmount: TcxDBCurrencyEdit
      Left = 1208
      Top = 47
      DataBinding.DataField = 'BuilderCost'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0.00;($,0.00)'
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 31
      Width = 121
    end
    object edtOCIPAmount: TcxDBCurrencyEdit
      Left = 1208
      Top = 71
      DataBinding.DataField = 'OCIPAmount'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0.00;($,0.00)'
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 32
      Width = 121
    end
    object edtBuilderContractAmount: TcxDBCurrencyEdit
      Left = 1208
      Top = 95
      DataBinding.DataField = 'BuilderContractAmount'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0.00;($,0.00)'
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 33
      Width = 121
    end
    object cxLabel18: TcxLabel
      Left = 1459
      Top = 97
      Caption = 'Verion #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 34
      AnchorX = 1506
    end
    object edtVersionNumber: TcxDBCurrencyEdit
      Left = 1520
      Top = 96
      DataBinding.DataField = 'VersionNumber'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 35
      Width = 49
    end
    object edtFinalVersionDate: TcxDBDateEdit
      Left = 1647
      Top = 96
      DataBinding.DataField = 'FinalVersionDate'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 36
      Width = 110
    end
    object cxLabel19: TcxLabel
      Left = 1586
      Top = 97
      Caption = 'Final date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 37
      AnchorX = 1641
    end
    object cxLabel17: TcxLabel
      Left = 1337
      Top = 49
      Caption = 'Adj. Amount'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 38
      AnchorX = 1409
    end
    object edtAdjustment: TcxDBCurrencyEdit
      Left = 1415
      Top = 47
      DataBinding.DataField = 'Adjustment'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0.00;($,0.00)'
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 39
      Width = 67
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 169
    Width = 1824
    Height = 605
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Selections'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdSelections: TcxGrid
      Left = 1
      Top = 24
      Width = 1816
      Height = 574
      Align = alClient
      TabOrder = 0
      object tvSelections: TcxGridDBTableView
        OnEditing = tvSelectionsEditing
        DataController.DataSource = dsSelections
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'RowID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = '$,0.00;-$,0.00'
            Kind = skSum
            FieldName = 'ExtPrice'
            Column = tvSelectionsPrice
          end
          item
            Format = ',0'
            Kind = skCount
            Column = tvSelectionsOptionCode
          end>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProdSchedule.styOddRow
        OnCustomDrawColumnHeader = tvSelectionsCustomDrawColumnHeader
        object tvSelectionsRowID: TcxGridDBColumn
          DataBinding.FieldName = 'RowID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSelectionsOptionID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSelectionsGeneralSort: TcxGridDBColumn
          Caption = 'General Cate. Sort Order'
          DataBinding.FieldName = 'GeneralSort'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soAscending
          Width = 65
        end
        object tvSelectionsMainSort: TcxGridDBColumn
          Caption = 'Main Cate. Sort Order'
          DataBinding.FieldName = 'MainSort'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 2
          SortOrder = soAscending
          Width = 65
        end
        object tvSelectionsSortedMainCategory: TcxGridDBColumn
          Caption = 'Main Category'
          DataBinding.FieldName = 'SortedMainCategory'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          OnGetDisplayText = tvSelectionsSortedMainCategoryGetDisplayText
          GroupIndex = 1
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvSelectionsVersionNumber: TcxGridDBColumn
          Caption = 'Version #'
          DataBinding.FieldName = 'VersionNumber'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSelectionsSortedGeneralCategory: TcxGridDBColumn
          Caption = 'General Category'
          DataBinding.FieldName = 'SortedGeneralCategory'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          OnGetDisplayText = tvSelectionsSortedGeneralCategoryGetDisplayText
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvSelectionsOptionSubCategory: TcxGridDBColumn
          Caption = 'Sub Category'
          DataBinding.FieldName = 'SubCategory'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvSelectionsOptionCode: TcxGridDBColumn
          Caption = 'Option Code'
          DataBinding.FieldName = 'OptionCode'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 170
        end
        object tvSelectionsOptionDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          Properties.ReadOnly = True
          Width = 343
        end
        object tvSelectionsPrice: TcxGridDBColumn
          DataBinding.FieldName = 'Price'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          OnGetDisplayText = tvSelectionsPriceGetDisplayText
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 115
        end
        object tvSelectionsChoice1: TcxGridDBColumn
          Caption = 'Choice #1'
          DataBinding.FieldName = 'Choice1'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvSelectionsChoice2: TcxGridDBColumn
          Caption = 'Choice #2'
          DataBinding.FieldName = 'Choice2'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvSelectionsJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSelectionsQty: TcxGridDBColumn
          DataBinding.FieldName = 'Qty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvSelectionsQtyStylesGetContentStyle
          Width = 63
        end
        object tvSelectionsSelectionComments: TcxGridDBColumn
          Caption = 'Selection Comments'
          DataBinding.FieldName = 'SelectionComments'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvSelectionsComments: TcxGridDBColumn
          Caption = 'Processing Notes'
          DataBinding.FieldName = 'ProcessingNotes'
          PropertiesClassName = 'TcxMemoProperties'
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 462
        end
        object tvSelectionsHasQty: TcxGridDBColumn
          Caption = 'Has Qty'
          DataBinding.FieldName = 'HasQty'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvSelectionsHasLocation: TcxGridDBColumn
          Caption = 'Has Loc.'
          DataBinding.FieldName = 'HasLocation'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvSelectionsHasChoice1: TcxGridDBColumn
          Caption = 'Has Choice 1'
          DataBinding.FieldName = 'HasChoice1'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 55
        end
        object tvSelectionsHasChoice2: TcxGridDBColumn
          Caption = 'Has Choice 2'
          DataBinding.FieldName = 'HasChoice2'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 55
        end
        object tvSelectionsSortOrder: TcxGridDBColumn
          Caption = 'Options Sort Order'
          DataBinding.FieldName = 'OptionCode'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 55
        end
        object tvSelectionsLocationID: TcxGridDBColumn
          Caption = 'Location'
          DataBinding.FieldName = 'LocationID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsLocations
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvSelectionsSpecSheet: TcxGridDBColumn
          Caption = 'Spec Sheet'
          DataBinding.FieldName = 'SpecSheet'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          HeaderAlignmentHorz = taCenter
          Width = 158
        end
      end
      object lvSelections: TcxGridLevel
        GridView = tvSelections
      end
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 346
    Top = 6
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = Owner
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Selections Schedule Form')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45751.400672210650000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
  object qryJobInfo: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    AfterOpen = qryJobInfoAfterOpen
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'SELECT '#13#10#9'JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.' +
      'Part'#13#10#9',JD.ContractorID'#13#10#9',C.Name AS Contractor'#13#10#9',JD.Job_Name'#13#10 +
      #9',JD.Lot_Num'#13#10#9',JD.ProjectID'#13#10#9',PP.[Plan]'#13#10#9',P.ProjectName'#13#10#9',PC' +
      'O.PCONumber'#13#10#9',SH.OptionsPricingID'#13#10#9',PD.PlanID'#13#10#9',ISNULL(CTL.St' +
      'reet_Num,'#39#39')+'#39' '#39'+ISNULL(CTL.Street_Name,'#39#39') AS Address1'#13#10#9',ISNUL' +
      'L(JD.Job_Location,'#39#39')+'#39' '#39'+ISNULL(CTL.State,'#39#39')+'#39', '#39'+ISNULL(CTL.Z' +
      'ip,'#39#39') AS Address2'#13#10#9',TUA.BuilderCost'#13#10#9',TUA.BaseHouseAmount'#13#10#9',' +
      'TUA.OCIPAmount'#13#10#9',TUA.Adjustment'#13#10#9',TUA.BuilderContractAmount'#13#10#9 +
      ',V.VersionID'#13#10#9',V.VersionNumber'#13#10#9',V.FinalVersionDate'#13#10#9',BN.Bill' +
      'ingSheetVersion'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN ProductProjects ' +
      'P ON P.ID = JD.ProjectID'#13#10#9'INNER JOIN PCProductionData PD ON PD.' +
      'JobID = JD.ID'#13#10#9'INNER JOIN ProjectPlans PP ON PP.ID = PD.PlanID'#13 +
      #10#9'INNER JOIN PCOs PCO ON PCO.ID = PD.PCOID'#13#10#9'INNER JOIN PCOProje' +
      'ctStakeHolders SH ON SH.PCOID = PD.PCOID'#13#10#9'INNER JOIN customteam' +
      'log CTL ON CTL.jobnum = JD.ID'#13#10#9'LEFT OUTER JOIN Contractor C ON ' +
      'C.ID = JD.ContractorID'#13#10#9'LEFT OUTER JOIN '#13#10#9#9'(SELECT DISTINCT LO' +
      '. JobID, LO.VersionID, V.VersionNumber , V.FinalVersionDate'#13#10#9#9'F' +
      'ROM CompanyOptions.dbo.LotOptions LO '#13#10#9#9#9'INNER JOIN CompanyOpti' +
      'ons.dbo.LotSelectionVersions V ON V.ID = LO.VersionID AND V.Fina' +
      'lVersionDate IS NOT NULL'#13#10#9#9#9#9') V ON V.JobID = JD.ID'#13#10#9'LEFT OUTE' +
      'R JOIN mpcs.dbo.LotBillingBuilderProcessNotes BN ON BN.BuilderID' +
      ' = JD.ContractorID'#13#10#9'LEFT OUTER JOIN CompanyOptions.dbo.vTotals ' +
      'TUA ON TUA.JobID = JD.ID AND TUA.VersionID = V.VersionID'#13#10'WHERE ' +
      'JD.ID = @JOBID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 4130350000c
      end>
    Left = 424
    Top = 129
  end
  object qryProductionData: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'JobID'#13#10#9',BuildingNumber'#13#10#9',SelectionsReceived'#13#10#9',Selec' +
      'tionsComplete'#13#10#9',AllSelectionsCompleteDate'#13#10#9',AllSelectionsCompl' +
      'eteBy'#13#10#9',ArchitecturalLayout'#13#10#9',GarageLocation'#13#10'FROM PCProductio' +
      'nData'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 413035
      end>
    Left = 664
    Top = 113
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 456
    Top = 128
  end
  object dsProductionData: TDataSource
    DataSet = qryProductionData
    Left = 696
    Top = 112
  end
  object dsSelections: TDataSource
    DataSet = qrySelections
    Left = 112
    Top = 362
  end
  object qrySelections: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @PLANID INT = :PlanID'#13#10'DECL' +
      'ARE @PROJECTOPTIONSPRICINGPROGRAMID INT = :ProjectOptionsPricing' +
      'ProgramID'#13#10'DECLARE @PROJECTID INT'#13#10'DECLARE @VERSIONID INT'#13#10#13#10'SET' +
      ' @PROJECTID = (SELECT ProjectID FROM mpcs.dbo.PCJobData WHERE ID' +
      ' = @JOBID)'#13#10'SET @VERSIONID = (SELECT ID FROM CompanyOptions.dbo.' +
      'LotSelectionVersions WHERE JobID = @JOBID AND FinalVersionDate I' +
      'S NOT NULL)'#13#10#13#10'SELECT '#13#10#9'MC.ID AS MainCategoryID'#13#10#9',MC.Descripti' +
      'on AS MainCategory'#13#10#9',FORMAT(MC.MainSort,'#39'00'#39') + '#39' - '#39'+MC.Descri' +
      'ption AS SortedMainCategory'#13#10#9',CAST(CASE WHEN LEN(MC.ChoiceType)' +
      ' = 0 THEN 0 ELSE 1 END AS BIT)AS HasChoices'#13#10#9',MC.MainSort'#13#10#9',MC' +
      '.ChoiceType'#13#10#9',L.ID'#13#10#9',ProjectID'#13#10#9',ProjectOptionsID'#13#10#9',GeneralC' +
      'ategoryID'#13#10#9',MainCategoryID'#13#10#9',OptionsSubCategoryID'#13#10#9',SubCatego' +
      'ry'#13#10#9',BuilderSubCategoryID'#13#10#9',CASE WHEN JobID IS NULL THEN '#39'None' +
      #39' ELSE OptionCode END AS OptionCode'#13#10#9',L.Description'#13#10#9',InActive' +
      'Date'#13#10#9',HasQty'#13#10#9',HasLocation'#13#10#9',LocationID'#13#10#9',Location'#13#10#9',WoodT' +
      'ypeID'#13#10#9',WoodFinishID'#13#10#9',WoodFinish'#13#10#9',DoorStyleID'#13#10#9',DoorStyle'#13 +
      #10#13#10#9',StyleID'#13#10#9',SizeID'#13#10#9',CenterID'#13#10#9',StyleSizeCenter'#13#10#9',Hardwar' +
      'eFinishID'#13#10#9',HardwareFinish'#13#10#13#10#9',OptionsSortOrder'#13#10#9',Disabled'#13#10#9 +
      ',LoggedBy'#13#10#9',LoggedDate'#13#10#9',Selected'#13#10#9',JobID'#13#10#9',Qty'#13#10#9',Price'#13#10#9',' +
      'ExtPrice'#13#10#9',ROW_NUMBER() OVER(ORDER BY L.ID) AS RowID'#13#10#9',ISNULL(' +
      'WoodFinish,StyleSizeCenter) AS Choice1'#13#10#9',ISNULL(DoorStyle,Hardw' +
      'areFinish) AS Choice2'#13#10#9',VersionID'#13#10#9',VersionNumber'#13#10#9',Processin' +
      'gNotes'#13#10#9',SpecSheet'#13#10#9',GeneralSort'#13#10#9',GeneralCategory'#13#10#9',FORMAT(' +
      'GeneralSort,'#39'0'#39') + '#39' - '#39'+GeneralCategory AS SortedGeneralCategor' +
      'y'#13#10#9',SelectionComments'#13#10'FROM CompanyOptions.dbo.OptionMainCatego' +
      'ries MC'#13#10#9'INNER JOIN '#13#10#9#9'(SELECT PO.ID'#13#10#9#9#9',PO.ProjectID'#13#10#9#9#9',PO' +
      '.ID AS ProjectOptionsID'#13#10#9#9#9',AC.GeneralCategoryID'#13#10#9#9#9',AC.MainCa' +
      'tegoryID'#13#10#9#9#9',AC.SubCategoryID AS OptionsSubCategoryID'#13#10#9#9#9',SC.D' +
      'escription AS SubCategory'#13#10#9#9#9',PO.BuilderSubCategoryID'#13#10#9#9#9',PO.O' +
      'ptionCode'#13#10#9#9#9',PO.Description'#13#10#9#9#9',PO.ProcessingNotes'#13#10#9#9#9',PO.In' +
      'ActiveDate'#13#10#9#9#9',PO.HasQty'#13#10#9#9#9',PO.HasLocation'#13#10#9#9#9',LO.LocationID' +
      #13#10#9#9#9',L.Description AS Location'#13#10#9#9#9',FC1.WoodTypeID'#13#10#9#9#9',FC1.Fin' +
      'ishID AS WoodFinishID'#13#10#9#9#9',WT.Description + '#39' - '#39'+ CF.Descriptio' +
      'n As WoodFinish'#13#10#9#9#9',FC2.DoorStyleID'#13#10#9#9#9',DS.Description AS Door' +
      'Style'#13#10#13#10#9#9#9',HC1.StyleID'#13#10#9#9#9',HC1.SizeID'#13#10#9#9#9',HC1.CenterID'#13#10#9#9#9',' +
      'HS.Description+'#39' - '#39'+HZ.Description+'#39' - '#39'+HCT.Description AS Sty' +
      'leSizeCenter'#13#10#9#9#9',HC2.FinishID AS HardwareFinishID'#13#10#9#9#9',HF.Descr' +
      'iption AS HardwareFinish'#13#10#13#10#9#9#9',PO.SortOrder AS OptionsSortOrder' +
      #13#10#9#9#9',PO.Disabled'#13#10#9#9#9',PO.LoggedBy'#13#10#9#9#9',PO.LoggedDate'#13#10#9#9#9',CAST(' +
      'CASE WHEN LO.JobID IS NULL THEN 0 ELSE 1 END AS BIT) AS Selected' +
      #13#10#9#9#9',LO.JobID'#13#10#9#9#9',LO.Qty'#13#10#9#9#9',CASE WHEN LO.BuilderPrice <> 0 T' +
      'HEN FORMAT(CASE WHEN ISNULL(LO.Qty,0) = 0 THEN 1 ELSE LO.Qty END' +
      ' * LO.BuilderPrice, '#39'$,###,###'#39') ELSE NULL END AS Price'#13#10#9#9#9',CAS' +
      'E WHEN LO.BuilderPrice <> 0 THEN CASE WHEN ISNULL(LO.Qty,0) = 0 ' +
      'THEN 1 ELSE LO.Qty END * LO.BuilderPrice ELSE NULL END AS ExtPri' +
      'ce'#13#10#9#9#9',LO.VersionID'#13#10#9#9#9',V.VersionNumber'#13#10#9#9#9',PO.SpecSheet'#13#10#9#9#9 +
      ',GC.GeneralSort'#13#10#9#9#9',GC.Description AS GeneralCategory'#13#10#9#9#9',LO.C' +
      'omments AS SelectionComments'#13#10#9#9'FROM CompanyOptions.dbo.LotOptio' +
      'ns LO '#13#10#9#9#9'INNER JOIN CompanyOptions.dbo.ProjectOptions PO ON PO' +
      '.ProjectID = @PROJECTID AND PO.ID = LO.ProjectOptionsID'#9#13#10#9#9#9'INN' +
      'ER JOIN CompanyOptions.dbo.BuilderOptions BO ON BO.ID = PO.Build' +
      'erOptionsID'#13#10#9#9#9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID ' +
      '= BO.OptionID'#13#10#9#9#9'INNER JOIN CompanyOptions.dbo.OptionsAllCatego' +
      'ries AC ON AC.ID = O.CategoriesID'#13#10#9#9#9'INNER JOIN CompanyOptions.' +
      'dbo.OptionGeneralCategories GC ON GC.ID = O.GeneralCategoryID'#13#10#13 +
      #10#9#9#9'LEFT OUTER JOIN CompanyOptions.dbo.OptionsProjectPricing PP ' +
      'ON PP.ProjectID = PO.ProjectID AND PP.ProjectOptionsID = PO.ID A' +
      'ND PP.PlanID = @PLANID AND PP.ProjectOptionsPricingProgramID = @' +
      'PROJECTOPTIONSPRICINGPROGRAMID'#13#10#9#9#9'LEFT OUTER JOIN CompanyOption' +
      's.dbo.OptionSubCategories SC ON SC.ID = AC.SubCategoryID'#13#10#13#10#9#9#9'L' +
      'EFT OUTER JOIN CompanyOptions.dbo.LotFinishChoices1 FC1 ON FC1.J' +
      'obID = LO.JobID AND FC1.ProjectOptionsID = PO.ID AND FC1.Version' +
      'ID = @VERSIONID'#13#10#9#9#9'LEFT OUTER JOIN CompanyOptions.dbo.LotFinish' +
      'Choices2 FC2 ON FC2.JobID = LO.JobID AND FC2.ProjectOptionsID = ' +
      'PO.ID AND FC2.VersionID = @VERSIONID'#13#10#13#10#9#9#9'LEFT OUTER JOIN mpcs.' +
      'dbo.ChoiceFinishes CF ON CF.ID = FC1.FinishID'#13#10#9#9#9'LEFT OUTER JOI' +
      'N mpcs.dbo.ChoiceWoodTypes WT ON WT.ID = FC1.WoodTypeID'#13#10#9#9#9'LEFT' +
      ' OUTER JOIN (SELECT CDS.ID, ISNULL(OP.Terminology,CDS.Descriptio' +
      'n) AS Description FROM mpcs.dbo.ChoiceDoorStyles CDS '#13#10#9#9#9#9#9#9#9#9'L' +
      'EFT OUTER JOIN OptionsPricing OP ON Op.OPID = CDS.OptionsPricing' +
      'ID) DS ON DS.ID = FC2.DoorStyleID'#13#10#13#10#9#9#9'LEFT OUTER JOIN CompanyO' +
      'ptions.dbo.LotHardwareChoices1 HC1 ON HC1.JobID = LO.JobID AND H' +
      'C1.ProjectOptionsID = PO.ID AND HC1.VersionID = @VERSIONID'#13#10#9#9#9'L' +
      'EFT OUTER JOIN CompanyOptions.dbo.LotHardwareChoices2 HC2 ON HC2' +
      '.JobID = LO.JobID AND HC2.ProjectOptionsID = PO.ID AND HC2.Versi' +
      'onID = @VERSIONID'#13#10#13#10#9#9#9'LEFT OUTER JOIN mpcs.dbo.ChoiceHardwareS' +
      'tyles HS ON HS.ID = HC1.StyleID'#13#10#9#9#9'LEFT OUTER JOIN mpcs.dbo.Cho' +
      'iceHardwareSizes HZ ON HZ.ID = HC1.SizeID'#13#10#9#9#9'LEFT OUTER JOIN mp' +
      'cs.dbo.ChoiceHardwareCenters HCT ON HCT.ID = HC1.CenterID'#13#10#9#9#9'LE' +
      'FT OUTER JOIN mpcs.dbo.ChoiceHardwareFinishes HF ON HF.ID = HC2.' +
      'FinishID'#13#10#13#10#9#9#9'LEFT OUTER JOIN CompanyOptions.dbo.OptionLocation' +
      's L ON L.ID = LO.LocationID'#13#10#9#9#9'LEFT OUTER JOIN CompanyOptions.d' +
      'bo.LotSelectionVersions V ON V.ID = LO.VersionID'#13#10#9#9'WHERE LO.Job' +
      'ID = @JOBID AND LO.VersionID = @VERSIONID) L ON L.MainCategoryID' +
      ' = MC.ID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 412825
      end
      item
        Name = 'PlanID'
        DataType = ftInteger
        Size = -1
        Value = 185
      end
      item
        Name = 'ProjectOptionsPricingProgramID'
        DataType = ftInteger
        Size = -1
        Value = 1
      end>
    Left = 112
    Top = 330
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel Old|*.xls|Excel New|*.xlsx'
    Left = 240
    Top = 308
  end
  object qryLocations: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM ProjectLocations'
    Parameters = <>
    Left = 432
    Top = 332
  end
  object dsLocations: TDataSource
    DataSet = qryLocations
    Left = 432
    Top = 364
  end
  object cmdSaveLotOptions: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @CONTRACTADDENDUMID INT = :' +
      'ContractAddendumID'#13#10'DECLARE @PLANID INT = :PlanID'#13#10'DECLARE @SELE' +
      'CTED BIT = :Selected'#13#10'DECLARE @OPTIONID INT = :OptionID'#13#10'DECLARE' +
      ' @LOCATIONID INT = :LocationID'#13#10'DECLARE @CHOICE1 VARCHAR(250) = ' +
      ':Choice1'#13#10'DECLARE @CHOICE2 VARCHAR(250) = :Choice2'#13#10'DECLARE @QTY' +
      ' INT = :Qty'#13#10#13#10'IF @SELECTED = 0'#13#10'BEGIN'#13#10#9'DELETE FROM LotOptions ' +
      'WHERE JobID = @JOBID AND OptionID = @OPTIONID'#13#10'END'#13#10'ELSE'#13#10'BEGIN ' +
      'TRY'#13#10#9'INSERT INTO LotOptions VALUES (@JOBID,@CONTRACTADDENDUMID,' +
      '@PLANID,@OPTIONID,@LOCATIONID,@CHOICE1,@CHOICE2,@QTY) '#13#10'END TRY'#13 +
      #10'BEGIN CATCH'#13#10#9'UPDATE LotOptions '#13#10#9#9'SET LocationID = @LOCATIONI' +
      'D '#13#10#9#9#9',Choice1 = @CHOICE1'#13#10#9#9#9',Choice2 = @CHOICE2'#13#10#9#9#9',QTY = @Q' +
      'TY'#13#10#9'WHERE JobID = @JOBID AND OptionID = @OPTIONID'#13#10'END CATCH'
    Connection = dmProdSchedule.dbMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ContractAddendumID'
        Size = -1
        Value = Null
      end
      item
        Name = 'PlanID'
        Size = -1
        Value = Null
      end
      item
        Name = 'Selected'
        Size = -1
        Value = Null
      end
      item
        Name = 'OptionID'
        Size = -1
        Value = Null
      end
      item
        Name = 'LocationID'
        Size = -1
        Value = Null
      end
      item
        Name = 'Choice1'
        Size = -1
        Value = Null
      end
      item
        Name = 'Choice2'
        Size = -1
        Value = Null
      end
      item
        Name = 'Qty'
        Size = -1
        Value = Null
      end>
    Left = 240
    Top = 364
  end
  object frxDBJobInfo: TfrxDBDataset
    UserName = 'frxDBJobInfo'
    CloseDataSource = False
    DataSource = dsJobInfo
    BCDToCurrency = False
    DataSetOptions = []
    Left = 488
    Top = 128
  end
  object frxDBProductionData: TfrxDBDataset
    UserName = 'frxDBProductionData'
    CloseDataSource = False
    DataSource = dsProductionData
    BCDToCurrency = False
    DataSetOptions = []
    Left = 728
    Top = 112
  end
  object qryShowOCIP: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ISNULL(OCIPRequired,0) AS OCIPRequired'#13#10'FROM mpcs.dbo.Pro' +
      'ductProjects'#13#10'WHERE ID = :ProjectID'
    Parameters = <
      item
        Name = 'ProjectID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 112
    Top = 433
  end
end
