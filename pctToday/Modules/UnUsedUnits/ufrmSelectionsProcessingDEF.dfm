object frmSelectionsProcessingDEF: TfrmSelectionsProcessingDEF
  Left = 0
  Top = 0
  Caption = 'Selections Processing DEF'
  ClientHeight = 774
  ClientWidth = 1790
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1790
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 266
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
      object ToolButton6: TToolButton
        Left = 180
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 188
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSelections
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 227
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSelections
      end
    end
    object btnPrintSelectionsSelected: TButton
      Left = 891
      Top = 9
      Width = 121
      Height = 25
      Caption = 'Print Selections'
      TabOrder = 1
      OnClick = btnPrintSelectionsSelectedClick
    end
    object btnPrintSelectionsMenu: TButton
      Left = 304
      Top = 9
      Width = 145
      Height = 25
      Caption = 'Print Selections Menu'
      TabOrder = 2
      OnClick = btnPrintSelectionsMenuClick
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1790
    Height = 127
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
      Top = 24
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
      Top = 53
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
      Top = 82
      DataBinding.DataField = 'Plan'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 110
    end
    object cxLabel8: TcxLabel
      Left = 580
      Top = 24
      Caption = 'PCO #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 14
      AnchorX = 618
    end
    object cxLabel9: TcxLabel
      Left = 516
      Top = 53
      Caption = 'Selection Received'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 15
      AnchorX = 618
    end
    object cxLabel10: TcxLabel
      Left = 511
      Top = 82
      Caption = 'Selection Complete'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 16
      AnchorX = 618
    end
    object edtSelectionsReceived: TcxDBDateEdit
      Left = 624
      Top = 52
      DataBinding.DataField = 'SelectionsReceived'
      DataBinding.DataSource = dsProductionData
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 17
      Width = 110
    end
    object edtSelectionsComplete: TcxDBDateEdit
      Left = 624
      Top = 81
      DataBinding.DataField = 'SelectionsComplete'
      DataBinding.DataSource = dsProductionData
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 18
      Width = 110
    end
    object edtPCONumber: TcxDBTextEdit
      Left = 624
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
      Left = 758
      Top = 24
      Caption = 'Base Contract Amount'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 20
      AnchorX = 882
    end
    object edtaseHouseAmount: TcxDBCurrencyEdit
      Left = 888
      Top = 23
      DataBinding.DataField = 'BaseHouseAmount'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 21
      Width = 121
    end
    object cxLabel12: TcxLabel
      Left = 757
      Top = 96
      Caption = 'Total Contract Amount'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 22
      AnchorX = 882
    end
    object edtTotalAmount: TcxCurrencyEdit
      Left = 888
      Top = 95
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 23
      Width = 121
    end
    object cxLabel13: TcxLabel
      Left = 1025
      Top = 24
      Caption = 'All Option Selections Complete'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 24
      AnchorX = 1194
    end
    object edtAllSelectionsCompleteDate: TcxDBDateEdit
      Left = 1200
      Top = 23
      DataBinding.DataField = 'AllSelectionsCompleteDate'
      DataBinding.DataSource = dsProductionData
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 25
      OnExit = edtAllSelectionsCompleteDateExit
      Width = 110
    end
    object cxLabel14: TcxLabel
      Left = 1177
      Top = 52
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 26
      AnchorX = 1194
    end
    object edtAllSelectionsCompleteBy: TcxDBTextEdit
      Left = 1200
      Top = 52
      DataBinding.DataField = 'AllSelectionsCompleteBy'
      DataBinding.DataSource = dsProductionData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 27
      Width = 110
    end
    object btnBillingSheet: TButton
      Left = 1352
      Top = 22
      Width = 97
      Height = 25
      Caption = 'Billing Sheet'
      TabOrder = 28
      OnClick = btnBillingSheetClick
    end
    object cxLabel15: TcxLabel
      Left = 786
      Top = 48
      Caption = 'Upgrade Amount'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 29
      AnchorX = 882
    end
    object edtUpgradeAmount: TcxCurrencyEdit
      Left = 888
      Top = 47
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 30
      Width = 121
    end
    object cxLabel16: TcxLabel
      Left = 851
      Top = 72
      Caption = 'OCIP'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 31
      AnchorX = 882
    end
    object edtOCIP: TcxCurrencyEdit
      Left = 888
      Top = 71
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 32
      Width = 121
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 168
    Width = 1790
    Height = 606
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
      Width = 1782
      Height = 575
      Align = alClient
      TabOrder = 0
      object tvSelections: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvSelectionsEditing
        DataController.DataSource = dsSelections
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'RecId'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProdSchedule.styOddRow
        Styles.OnGetContentStyle = tvSelectionsStylesGetContentStyle
        OnCustomDrawColumnHeader = tvSelectionsCustomDrawColumnHeader
        object tvSelectionsRecId: TcxGridDBColumn
          DataBinding.FieldName = 'RecId'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 55
        end
        object tvSelectionsSelected: TcxGridDBColumn
          DataBinding.FieldName = 'Selected'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          OnGetProperties = tvSelectionsSelectedGetProperties
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvSelectionOptionDisabled: TcxGridDBColumn
          Caption = 'Option Disabled'
          DataBinding.FieldName = 'OptionDisabled'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSelectionsContractAddendumID: TcxGridDBColumn
          DataBinding.FieldName = 'ContractAddendumID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSelectionsPackageID: TcxGridDBColumn
          Caption = 'Package ID'
          DataBinding.FieldName = 'PackageID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSelectionsPlanID: TcxGridDBColumn
          DataBinding.FieldName = 'PlanID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSelectionsOptionID: TcxGridDBColumn
          DataBinding.FieldName = 'OptionID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSelectionsOptionCategory: TcxGridDBColumn
          Caption = 'Option Category'
          DataBinding.FieldName = 'SortOptionCategory'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 150
        end
        object tvSelectionsOptionSubCategory: TcxGridDBColumn
          Caption = 'Sub Category'
          DataBinding.FieldName = 'OptionSubCategory'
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
          HeaderAlignmentHorz = taCenter
          Width = 170
        end
        object tvSelectionsOptionDescription: TcxGridDBColumn
          Caption = 'Description'
          DataBinding.FieldName = 'OptionDescription'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 387
        end
        object tvSelectionsPrice: TcxGridDBColumn
          DataBinding.FieldName = 'Price'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          OnGetDisplayText = tvSelectionsPriceGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 115
        end
        object tvSelectionsChoice1: TcxGridDBColumn
          Caption = 'Choice #1'
          DataBinding.FieldName = 'Choice1'
          RepositoryItem = lcbChoice1All
          OnGetPropertiesForEdit = tvSelectionsChoice1GetPropertiesForEdit
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvSelectionsChoice1StylesGetContentStyle
          Width = 175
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
        object tvSelectionsChoice2: TcxGridDBColumn
          Caption = 'Choice #2'
          DataBinding.FieldName = 'Choice2'
          RepositoryItem = lcbChoice2All
          OnGetPropertiesForEdit = tvSelectionsChoice2GetPropertiesForEdit
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvSelectionsChoice2StylesGetContentStyle
          Width = 175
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
        object tvSelectionsChoice2Disabled: TcxGridDBColumn
          Caption = 'Choice2 Disabled'
          DataBinding.FieldName = 'Choice2Disabled'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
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
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvSelectionsQtyStylesGetContentStyle
          Width = 63
        end
        object tvSelectionsComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 520
        end
        object tvSelectionsLocationID: TcxGridDBColumn
          Caption = 'Location'
          DataBinding.FieldName = 'LocationID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsLocations
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvSelectionsLocationIDStylesGetContentStyle
          Width = 99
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
        object tvSelectionsSortOrder: TcxGridDBColumn
          Caption = 'Sort Order'
          DataBinding.FieldName = 'SortOrder'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soAscending
          Width = 55
        end
      end
      object lvSelections: TcxGridLevel
        GridView = tvSelections
      end
    end
  end
  object ActionList1: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = ActionList1Update
    Left = 464
    Top = 8
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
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
      ReportDocument.CreationDate = 45755.368073159720000000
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
      'SELECT '#13#10#9'JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.ContractorID'#13#10#9',C.' +
      'Name AS Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Lot_Num'#13#10#9',JD.ProjectID'#13 +
      #10#9',PP.[Plan]'#13#10#9',PCO.PCONumber'#13#10#9',SH.ContractAddendumID'#13#10#9',PD.Pla' +
      'nID'#13#10#9',B.BaseHouseAmount'#13#10#9',P.OCIP'#13#10#9',BN.BillingSheetVersion'#13#10'FR' +
      'OM PCJobData JD'#13#10#9'INNER JOIN ProductProjects P ON P.ID = JD.Proj' +
      'ectID'#13#10#9'INNER JOIN PCProductionData PD ON PD.JobID = JD.ID'#13#10#9'INN' +
      'ER JOIN ProjectPlans PP ON PP.ID = PD.PlanID'#13#10#9'INNER JOIN PCOs P' +
      'CO ON PCO.ID = PD.PCOID'#13#10#9'INNER JOIN PCOProjectStakeHolders SH O' +
      'N SH.PCOID = PD.PCOID'#13#10#9'INNER JOIN ProjectPlansContractAddendum ' +
      'B ON B.PlanID = PD.PlanID AND B.ContractAddendumID = SH.Contract' +
      'AddendumID'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.Contracto' +
      'rID'#13#10#9'LEFT OUTER JOIN mpcs.dbo.LotBillingBuilderProcessNotes BN ' +
      'ON BN.BuilderID = JD.ContractorID'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 4130350000c
      end>
    Left = 400
    Top = 265
  end
  object datProductionData: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    BeforePost = datProductionDataBeforePost
    CommandText = 
      'SELECT '#13#10#9'JobID'#13#10#9',BuildingNumber'#13#10#9',SelectionsReceived'#13#10#9',Selec' +
      'tionsComplete'#13#10#9',AllSelectionsCompleteDate'#13#10#9',AllSelectionsCompl' +
      'eteBy'#13#10'FROM PCProductionData'#13#10'WHERE JobID = :JobID'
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
    Left = 432
    Top = 265
  end
  object dsProductionData: TDataSource
    DataSet = datProductionData
    Left = 696
    Top = 112
  end
  object mSelections: TdxMemData
    Indexes = <>
    SortOptions = []
    BeforePost = mSelectionsBeforePost
    AfterPost = mSelectionsAfterPost
    Left = 336
    Top = 290
    object mSelectionsContractAddendumID: TIntegerField
      FieldName = 'ContractAddendumID'
    end
    object mSelectionsPlanID: TIntegerField
      FieldName = 'PlanID'
    end
    object mSelectionsOptionID: TIntegerField
      FieldName = 'OptionID'
    end
    object mSelectionsOptionsCategoryID: TIntegerField
      FieldName = 'OptionsCategoryID'
    end
    object mSelectionsOptionCategory: TStringField
      FieldName = 'OptionCategory'
      Size = 250
    end
    object mSelectionsOptionsSubCategoryID: TIntegerField
      FieldName = 'OptionsSubCategoryID'
    end
    object mSelectionsOptionSubCategory: TStringField
      FieldName = 'OptionSubCategory'
      Size = 250
    end
    object mSelectionsOptionDescription: TStringField
      FieldName = 'OptionDescription'
      Size = 500
    end
    object mSelectionsOptionCode: TStringField
      FieldName = 'OptionCode'
      Size = 50
    end
    object mSelectionsChoice1: TStringField
      FieldName = 'Choice1'
      Size = 250
    end
    object mSelectionsHasChoice1: TBooleanField
      FieldName = 'HasChoice1'
    end
    object mSelectionsChoice2: TStringField
      FieldName = 'Choice2'
      Size = 250
    end
    object mSelectionsHasChoice2: TBooleanField
      FieldName = 'HasChoice2'
    end
    object mSelectionsPrice: TStringField
      FieldName = 'Price'
    end
    object mSelectionsJobID: TIntegerField
      FieldName = 'JobID'
    end
    object mSelectionsLocationID: TIntegerField
      FieldName = 'LocationID'
    end
    object mSelectionsQty: TIntegerField
      FieldName = 'Qty'
    end
    object mSelectionsSelected: TBooleanField
      FieldName = 'Selected'
    end
    object mSelectionsHasQty: TBooleanField
      FieldName = 'HasQty'
    end
    object mSelectionsHasLocation: TBooleanField
      FieldName = 'HasLocation'
    end
    object mSelectionsSortOrder: TIntegerField
      FieldName = 'SortOrder'
    end
    object mSelectionsComments: TStringField
      FieldName = 'Comments'
      Size = 500
    end
    object mSelectionsPackageID: TIntegerField
      FieldName = 'PackageID'
    end
    object mSelectionsOptionDisabled: TBooleanField
      FieldName = 'OptionDisabled'
    end
    object mSelectionsChoice2Disabled: TBooleanField
      FieldName = 'Choice2Disabled'
    end
    object mSelectionsSortOptionCategory: TStringField
      FieldName = 'SortOptionCategory'
      Size = 250
    end
  end
  object dsSelections: TDataSource
    DataSet = mSelections
    OnUpdateData = dsSelectionsUpdateData
    Left = 336
    Top = 338
  end
  object qryLoadSelections: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @CONTRACTADDENDUMID INT = :' +
      'ContractAddendumID'#13#10'DECLARE @PLANID INT = :PlanID'#13#10'DECLARE @PROJ' +
      'ECTID INT'#13#10#13#10'SELECT @PROJECTID = ProjectID FROM PCJobData WHERE ' +
      'ID = @JOBID'#13#10#13#10'DECLARE @TABLE TABLE '#13#10#9'(ContractAddendumID INT,'#13 +
      #10#9' PlanID INT,'#13#10#9' OptionID INT,'#13#10#9' OptionsCategoryID INT,'#13#10#9' Opt' +
      'ionCategory VARCHAR(250),'#13#10#9' OptionsSubCategoryID INT,'#13#10#9' Option' +
      'SubCategory VARCHAR(250),'#13#10#9' OptionDescription VARCHAR(500),'#13#10#9' ' +
      'OptionCode VARCHAR(50),'#13#10#9' Choice1 VARCHAR(250),'#13#10#9' HasChoice1 B' +
      'IT,'#13#10#9' Choice2 VARCHAR(250),'#13#10#9' HasChoice2 BIT,'#13#10#9' Choice2Disabl' +
      'ed BIT,'#13#10#9' Price VARCHAR(20),'#13#10#9' JobID INT,'#13#10#9' HasQty BIT,'#13#10#9' Ha' +
      'sLocation BIT,'#13#10' '#9' LocationID INT,'#13#10#9' Qty INT,'#13#10#9' SortOrder INT,' +
      #13#10#9' PackageID INT, '#13#10#9' Selected BIT,'#13#10#9' OptionDisabled BIT,'#13#10#9' S' +
      'electionSort INT,'#13#10#9' Comments VARCHAR(500))'#13#10#13#10'INSERT INTO @TABL' +
      'E '#13#10#9'(ContractAddendumID, PlanID, OptionID, OptionsCategoryID, O' +
      'ptionCategory, OptionsSubCategoryID, OptionSubCategory, OptionDe' +
      'scription, OptionCode, '#13#10#9' Choice1, HasChoice1, Choice2, HasChoi' +
      'ce2, Choice2Disabled, Price, HasQty, HasLocation, SortOrder, Pac' +
      'kageID, Selected, OptionDisabled, SelectionSort)'#13#10'SELECT '#13#10#9' P.C' +
      'ontractAddendumID'#13#10#9',P.PlanID'#13#10#9',P.OptionID'#13#10#9',C.OptionsCategory' +
      'ID'#13#10#9',OC.Description AS OptionCategory'#13#10#9',C.OptionsSubCategoryID' +
      ' AS OptionSubCategoryID'#13#10#9',SC.Description AS OptionSubCategory'#13#10 +
      #9',C.Description AS OptionDescription'#13#10#9',C.OptionCode'#13#10#9',C.Choice' +
      '1'#13#10#9',CASE WHEN (SELECT COUNT(*) FROM OptionsSelections1 WHERE Op' +
      'tionsCabinetsID = P.OptionID) = 0 THEN 0 ELSE 1 END AS HasChoice' +
      '1'#13#10#9',C.Choice2'#13#10#9',CASE WHEN (SELECT COUNT(*) FROM OptionsSelecti' +
      'ons2 WHERE OptionsCabinetsID = P.OptionID) = 0 THEN 0 ELSE 1 END' +
      ' AS HasChoice2'#13#10#9',NULL AS Choice2Disabled'#13#10#9',P.Price'#13#10#9',C.HasQty' +
      #13#10#9',C.HasLocation'#13#10#9',C.SortOrder'#13#10#9',NULL AS PackageID'#13#10#9',NULL AS' +
      ' Selected'#13#10#9',C.Disabled AS [Disabled]'#13#10#9',OC.SelectionSort'#13#10'FROM ' +
      'OptionsCabinetPricing P'#13#10#9'INNER JOIN OptionsCabinets C ON C.Proj' +
      'ectID = P.ProjectID AND P.OptionID = C.ID'#13#10#9'INNER JOIN OptionsCa' +
      'tegories OC ON OC.ID = C.OptionsCategoryID'#13#10#9'LEFT OUTER JOIN Opt' +
      'ionsSubCategories SC ON SC.ID = C.OptionsSubCategoryID'#13#10'WHERE Co' +
      'ntractAddendumID = @CONTRACTADDENDUMID'#13#10#9'AND PlanID = @PLANID'#13#10'U' +
      'NION ALL'#13#10'SELECT '#13#10#9' NULL AS ContractAddendumID'#13#10#9',NULL AS PlanI' +
      'D'#13#10#9',NULL AS OptionID'#13#10#9',PP.OptionsCategoryID'#13#10#9',OC.Description ' +
      'AS OptionsCategory'#13#10#9',NULL AS OptionSubCategoryID'#13#10#9',NULL AS Opt' +
      'ionSubCategory'#13#10#9',PP.Description AS OptionDescription'#13#10#9',NULL AS' +
      ' OptionCode'#13#10#9',NULL AS Choice1'#13#10#9',NULL AS HasChoice1'#13#10#9',NULL AS ' +
      'Choice2'#13#10#9',NULL AS HasChoice2'#13#10#9',NULL AS Choice2Disabled'#13#10#9',NULL' +
      ' AS Price'#13#10#9',NULL AS HasQty'#13#10#9',NULL AS HasLocation'#13#10#9',OC.Selecti' +
      'onSort AS SortOrder'#13#10#9',PP.ID AS PackageID'#13#10#9',PP.Selected'#13#10#9',NULL' +
      ' AS [Disabled]'#13#10#9',OC.SelectionSort'#13#10'FROM ProjectPackages PP'#13#10#9'LE' +
      'FT OUTER JOIN OptionsCategories OC ON OC.ID = PP.OptionsCategory' +
      'ID'#13#10'WHERE ProjectID = @PROJECTID'#13#10#13#10'UPDATE @TABLE '#13#10#9'SET Choice1' +
      ' = L.Choice1'#13#10#9#9',Choice2 = L.Choice2'#13#10#9#9',JobID = L.JobID'#13#10' '#9#9',Lo' +
      'cationID = L.LocationID'#13#10#9#9',Qty = L.Qty'#13#10#9#9',Comments = L.Comment' +
      's'#13#10'FROM @TABLE T'#13#10#9'LEFT OUTER JOIN LotOptions L ON L.ContractAdd' +
      'endumID = T.ContractAddendumID AND L.PlanID = T.PlanID AND T.Opt' +
      'ionID = L.OptionID AND L.JobID = @JOBID'#13#10#13#10'UPDATE @TABLE SET Sel' +
      'ected = CASE WHEN JobID IS NULL THEN 0 ELSE 1 END WHERE PackageI' +
      'D IS NULL'#13#10#13#10'SELECT *, CAST(SelectionSort AS VARCHAR(5))+'#39' - '#39'+O' +
      'ptionCategory AS SortOptionCategory FROM @TABLE'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 412792
      end
      item
        Name = 'ContractAddendumID'
        DataType = ftInteger
        Size = -1
        Value = 19
      end
      item
        Name = 'PlanID'
        DataType = ftInteger
        Size = -1
        Value = 188
      end>
    Left = 112
    Top = 258
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel Old|*.xls|Excel New|*.xlsx'
    Left = 240
    Top = 260
  end
  object qryLocations: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM ProjectLocations'
    Parameters = <>
    Left = 680
    Top = 300
  end
  object dsLocations: TDataSource
    DataSet = qryLocations
    Left = 712
    Top = 300
  end
  object cmdSaveLotOptions: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @CONTRACTADDENDUMID INT = :' +
      'ContractAddendumID'#13#10'DECLARE @PLANID INT = :PlanID'#13#10'DECLARE @SELE' +
      'CTED BIT = :Selected'#13#10'DECLARE @OPTIONID INT = :OptionID'#13#10'DECLARE' +
      ' @LOCATIONID INT = :LocationID'#13#10'DECLARE @CHOICE1 VARCHAR(250) = ' +
      ':Choice1'#13#10'DECLARE @CHOICE2 VARCHAR(250) = :Choice2'#13#10'DECLARE @QTY' +
      ' INT = :Qty'#13#10'DECLARE @COMMENTS VARCHAR(500) = :Comments'#13#10#13#10'IF @S' +
      'ELECTED = 0'#13#10'BEGIN'#13#10#9'DELETE FROM LotOptions WHERE JobID = @JOBID' +
      ' AND OptionID = @OPTIONID'#13#10'END'#13#10'ELSE'#13#10'BEGIN TRY'#13#10#9'INSERT INTO Lo' +
      'tOptions VALUES (@JOBID,@CONTRACTADDENDUMID,@PLANID,@OPTIONID,@L' +
      'OCATIONID,@CHOICE1,@CHOICE2,@QTY,@COMMENTS) '#13#10'END TRY'#13#10'BEGIN CAT' +
      'CH'#13#10#9'UPDATE LotOptions '#13#10#9#9'SET LocationID = @LOCATIONID '#13#10#9#9#9',Ch' +
      'oice1 = @CHOICE1'#13#10#9#9#9',Choice2 = @CHOICE2'#13#10#9#9#9',QTY = @QTY'#13#10#9#9#9',Co' +
      'mments = @COMMENTS'#13#10#9'WHERE JobID = @JOBID AND OptionID = @OPTION' +
      'ID'#13#10'END CATCH'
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
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'PlanID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'Selected'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end
      item
        Name = 'OptionID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'LocationID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'Choice1'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Choice2'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Qty'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'Comments'
        DataType = ftString
        Size = 500
        Value = Null
      end>
    Left = 240
    Top = 340
  end
  object qryChoicesAll1: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT Description'#13#10'FROM OptionsSelections1'#13#10'ORDER BY D' +
      'escription'
    Parameters = <>
    Left = 496
    Top = 396
  end
  object qryChoicesAll2: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT Description'#13#10'FROM OptionsSelections2'#13#10'ORDER BY D' +
      'escription'
    Parameters = <>
    Left = 576
    Top = 396
  end
  object dsChoicesAll1: TDataSource
    DataSet = qryChoicesAll1
    Left = 496
    Top = 452
  end
  object dsChoicesAll2: TDataSource
    DataSet = qryChoicesAll2
    Left = 584
    Top = 452
  end
  object qryChoices1: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT *'#13#10'FROM OptionsSelections1'#13#10'WHERE OptionsCabinetsID = :Op' +
      'tionsCabinetsID'
    Parameters = <
      item
        Name = 'OptionsCabinetsID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 496
    Top = 276
  end
  object qryChoices2: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT *'#13#10'FROM OptionsSelections2'#13#10'WHERE OptionsCabinetsID = :Op' +
      'tionsCabinetsID'
    Parameters = <
      item
        Name = 'OptionsCabinetsID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 568
    Top = 276
  end
  object dsChoices1: TDataSource
    DataSet = qryChoices1
    Left = 496
    Top = 324
  end
  object dsChoices2: TDataSource
    DataSet = qryChoices2
    Left = 568
    Top = 324
  end
  object cxEditRepository1: TcxEditRepository
    Left = 120
    Top = 436
    PixelsPerInch = 96
    object lcbChoice1All: TcxEditRepositoryLookupComboBoxItem
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'Description'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsChoicesAll1
    end
    object lcbChoice1: TcxEditRepositoryLookupComboBoxItem
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'Description'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.RowSelect = False
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsChoices1
    end
    object lcbChoice2All: TcxEditRepositoryLookupComboBoxItem
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'Description'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsChoicesAll2
    end
    object lcbChoice2: TcxEditRepositoryLookupComboBoxItem
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'Description'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsChoices2
      Properties.OnCloseUp = lcbChoice2PropertiesCloseUp
    end
    object chkEnabled: TcxEditRepositoryCheckBoxItem
      Properties.Alignment = taCenter
      Properties.OnChange = chkEnabledPropertiesChange
    end
    object chkDisabled: TcxEditRepositoryCheckBoxItem
      Properties.Alignment = taCenter
      Properties.ReadOnly = True
    end
  end
  object updPackage: TADOCommand
    CommandText = 
      'DECLARE @PACKAGEID INT = :PackageID'#13#10'DECLARE @SELECTED BIT = :Se' +
      'lected'#13#10'UPDATE ProjectPackages SET Selected = @SELECTED'#13#10'WHERE I' +
      'D = @PACKAGEID'
    Connection = dmProdSchedule.dbMPCS
    Parameters = <
      item
        Name = 'PackageID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'Selected'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end>
    Left = 225
    Top = 436
  end
  object qryPackageOptions: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT OptionID'#13#10'FROM ProjectPackageOptions '#13#10'WHERE PackageID = ' +
      ':PackageID'
    Parameters = <
      item
        Name = 'PackageID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 304
    Top = 540
  end
  object qryLoadPackage: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @CONTRACTADDENDUMID INT = :' +
      'ContractAddendumID'#13#10'DECLARE @PLANID INT = :PlanID'#13#10'DECLARE @PACK' +
      'AGEID INT = :PackageID'#13#10#13#10'DECLARE @PROJECTID INT'#13#10#13#10'SELECT @PROJ' +
      'ECTID = ProjectID FROM PCjobData WHERE ID = @JOBID'#13#10#13#10'DECLARE @T' +
      'ABLE TABLE '#13#10#9'(ContractAddendumID INT,'#13#10#9' PlanID INT,'#13#10#9' OptionI' +
      'D INT,'#13#10#9' OptionsCategoryID INT,'#13#10#9' OptionCategory VARCHAR(250),' +
      #13#10#9' OptionsSubCategoryID INT,'#13#10#9' OptionSubCategory VARCHAR(250),' +
      #13#10#9' OptionDescription VARCHAR(500),'#13#10#9' OptionCode VARCHAR(50),'#13#10 +
      #9' Choice1 VARCHAR(250),'#13#10#9' HasChoice1 BIT,'#13#10#9' Choice2 VARCHAR(25' +
      '0),'#13#10#9' HasChoice2 BIT,'#13#10#9' Price VARCHAR(20),'#13#10#9' JobID INT,'#13#10#9' Ha' +
      'sQty BIT,'#13#10#9' HasLocation BIT,'#13#10' '#9' LocationID INT,'#13#10#9' Qty INT,'#13#10#9 +
      ' SortOrder INT,'#13#10#9' PackageID INT, '#13#10#9' Selected BIT,'#13#10#9' Selection' +
      'Sort INT,'#13#10#9' Comments VARCHAR(500))'#13#10#13#10'INSERT INTO @TABLE '#13#10#9'(Co' +
      'ntractAddendumID, PlanID, OptionID, OptionsCategoryID, OptionCat' +
      'egory, OptionsSubCategoryID, OptionSubCategory, OptionDescriptio' +
      'n, OptionCode, '#13#10#9' Choice1, HasChoice1, Choice2, HasChoice2, Pri' +
      'ce, HasQty, HasLocation, SortOrder, PackageID, Selected, Selecti' +
      'onSort)'#13#10'SELECT '#13#10#9' P.ContractAddendumID'#13#10#9',P.PlanID'#13#10#9',P.Option' +
      'ID'#13#10#9',C.OptionsCategoryID'#13#10#9',OC.Description AS OptionCategory'#13#10#9 +
      ',C.OptionsSubCategoryID AS OptionSubCategoryID'#13#10#9',SC.Description' +
      ' AS OptionSubCategory'#13#10#9',C.Description AS OptionDescription'#13#10#9',C' +
      '.OptionCode'#13#10#9',C.Choice1'#13#10#9',CASE WHEN (SELECT COUNT(*) FROM Opti' +
      'onsSelections1 WHERE OptionsCabinetsID = P.OptionID) = 0 THEN 0 ' +
      'ELSE 1 END AS HasChoice1'#13#10#9',C.Choice2'#13#10#9',CASE WHEN (SELECT COUNT' +
      '(*) FROM OptionsSelections2 WHERE OptionsCabinetsID = P.OptionID' +
      ') = 0 THEN 0 ELSE 1 END AS HasChoice2'#13#10#9',P.Price'#13#10#9',C.HasQty'#13#10#9',' +
      'C.HasLocation'#13#10#9',C.SortOrder'#13#10#9',NULL AS PackageID'#13#10#9',NULL AS Sel' +
      'ected'#13#10#9',OC.SelectionSort'#13#10'FROM OptionsCabinetPricing P'#13#10#9'INNER ' +
      'JOIN OptionsCabinets C ON C.ProjectID = P.ProjectID AND P.Option' +
      'ID = C.ID'#13#10#9'INNER JOIN OptionsCategories OC ON OC.ID = C.Options' +
      'CategoryID'#13#10#9'LEFT OUTER JOIN OptionsSubCategories SC ON SC.ID = ' +
      'C.OptionsSubCategoryID'#13#10'WHERE ContractAddendumID = @CONTRACTADDE' +
      'NDUMID'#13#10#9'AND PlanID = @PLANID'#13#10'UNION ALL'#13#10'SELECT '#13#10#9' NULL AS Con' +
      'tractAddendumID'#13#10#9',NULL AS PlanID'#13#10#9',NULL AS OptionID'#13#10#9',PP.Opti' +
      'onsCategoryID'#13#10#9',OC.Description AS OptionsCategory'#13#10#9',NULL AS Op' +
      'tionSubCategoryID'#13#10#9',NULL AS OptionSubCategory'#13#10#9',PP.Description' +
      ' AS OptionDescription'#13#10#9',NULL AS OptionCode'#13#10#9',NULL AS Choice1'#13#10 +
      #9',NULL AS HasChoice1'#13#10#9',NULL AS Choice2'#13#10#9',NULL AS HasChoice2'#13#10#9 +
      ',NULL AS Price'#13#10#9',NULL AS HasQty'#13#10#9',NULL AS HasLocation'#13#10#9',OC.Se' +
      'lectionSort AS SortOrder'#13#10#9',PP.ID AS PackageID'#13#10#9',PP.Selected'#13#10#9 +
      ',OC.SelectionSort'#13#10'FROM ProjectPackages PP'#13#10#9'LEFT OUTER JOIN Opt' +
      'ionsCategories OC ON OC.ID = PP.OptionsCategoryID'#13#10'WHERE Project' +
      'ID = @PROJECTID'#13#10#13#10'UPDATE @TABLE '#13#10#9'SET Choice1 = L.Choice1'#13#10#9#9',' +
      'Choice2 = L.Choice2'#13#10#9#9',JobID = L.JobID'#13#10' '#9#9',LocationID = L.Loca' +
      'tionID'#13#10#9#9',Qty = L.Qty'#13#10#9#9',Comments = L.Comments'#13#10'FROM @TABLE T'#13 +
      #10#9'LEFT OUTER JOIN LotOptions L ON L.ContractAddendumID = T.Contr' +
      'actAddendumID AND L.PlanID = T.PlanID AND T.OptionID = L.OptionI' +
      'D AND L.JobID = @JOBID'#13#10#13#10'UPDATE @TABLE SET Selected = PP.Select' +
      'ed '#13#10'FROM @TABLE T'#13#10#9'INNER JOIN ProjectPackageOptions PPO ON PPO' +
      '.OptionID = T.OptionID'#13#10#9'INNER JOIN ProjectPackages PP ON PP.ID ' +
      '= PPO.PackageID'#13#10'WHERE PPO.PackageID = @PACKAGEID'#13#10#13#10'DECLARE @AD' +
      'JUSTMENT DECIMAL(7,2) = 0'#13#10'SET @ADJUSTMENT = (SELECT Adjustment ' +
      'FROM ProjectPackages WHERE ID = @PACKAGEID AND Selected = 1)'#13#10#13#10 +
      'UPDATE @TABLE SET Price =  CASE WHEN ISNUMERIC(Price) = 1 THEN  ' +
      'CAST(Price AS MONEY) + (CAST(Price AS MONEY) * (ISNULL(@ADJUSTME' +
      'NT,0) / 100)) ELSE NULL END'#13#10#13#10'SELECT *, CAST(SelectionSort AS V' +
      'ARCHAR(5))+'#39' - '#39'+OptionCategory AS SortOptionCategory FROM @TABL' +
      'E'
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ContractAddendumID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'PlanID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'PackageID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 112
    Top = 316
  end
  object updPackageSelected: TADOCommand
    CommandText = 'UPDATE ProjectPackages SET Selected = 1 WHERE ID = :PackageID'
    Connection = dmProdSchedule.dbMPCS
    Parameters = <
      item
        Name = 'PackageID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 336
    Top = 452
  end
  object qryLinked: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    Filtered = True
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @PROJECTID INT = :ProjectID'#13#10'SELECT *'#13#10'FROM OptionsLinke' +
      'd'#13#10'WHERE ProjectID = @PROJECTID'#13#10
    Parameters = <
      item
        Name = 'ProjectID'
        Size = -1
        Value = Null
      end>
    Left = 712
    Top = 384
  end
  object qryIncompatible: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    Filtered = True
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @PROJECTID INT = :ProjectID'#13#10'SELECT *'#13#10'FROM OptionsIncom' +
      'patible'#13#10'WHERE ProjectID = @PROJECTID'
    Parameters = <
      item
        Name = 'ProjectID'
        Size = -1
        Value = Null
      end>
    Left = 712
    Top = 440
  end
  object qryIncompatibleChoice2: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    Filtered = True
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @PROJECTID INT = :ProjectID'#13#10'SELECT *'#13#10'FROM OptionsSelec' +
      'tionsIncompatible'#13#10'WHERE ProjectID = @PROJECTID'
    Parameters = <
      item
        Name = 'ProjectID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 712
    Top = 496
  end
  object mOptionCodes: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 104
    Top = 568
    object mOptionCodesOptionCode: TStringField
      FieldName = 'OptionCode'
    end
    object mOptionCodesSelected: TBooleanField
      FieldName = 'Selected'
    end
    object mOptionCodesChoice1: TStringField
      FieldName = 'Choice1'
    end
  end
end
