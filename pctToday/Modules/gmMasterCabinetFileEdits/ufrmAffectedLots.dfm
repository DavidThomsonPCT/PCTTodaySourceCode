object frmAffectedLots: TfrmAffectedLots
  Left = 2104
  Top = 53
  Caption = 'Affected Lots'
  ClientHeight = 619
  ClientWidth = 590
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
  object grdLots: TcxGrid
    Left = 0
    Top = 41
    Width = 590
    Height = 578
    Align = alClient
    TabOrder = 1
    object tvLots: TcxGridDBTableView
      OnEditing = tvLotsEditing
      DataController.DataSource = dsLots
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvLotsJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvLotsJobNum
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmMasterCabinetFileEdits.styOddRow
      OnCustomDrawColumnHeader = tvLotsCustomDrawColumnHeader
      object tvLotsEditID: TcxGridDBColumn
        DataBinding.FieldName = 'EditID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLotsPlanID: TcxGridDBColumn
        DataBinding.FieldName = 'PlanID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLotsJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLotsJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLotsPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLotsLot_Num: TcxGridDBColumn
        Caption = 'Lot #'
        DataBinding.FieldName = 'Lot_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLotsPlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLotsArchitecturalLayout: TcxGridDBColumn
        Caption = 'Arch. Layout'
        DataBinding.FieldName = 'ArchitecturalLayout'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvLotsPCONumber: TcxGridDBColumn
        Caption = 'PCO #'
        DataBinding.FieldName = 'PCONumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLotsStage: TcxGridDBColumn
        Caption = 'Finalize Priority Stage'
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
    end
    object lvLots: TcxGridLevel
      GridView = tvLots
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 590
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 211
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmMasterCabinetFileEdits.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdLots
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdLots
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 86
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdLots
      end
      object btnExpandAll: TPCTExpandAll
        Left = 125
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdLots
      end
      object ToolButton2: TToolButton
        Left = 164
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object btnExcel: TToolButton
        Left = 172
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 11
        OnClick = btnExcelClick
      end
    end
    object cxLabel1: TcxLabel
      Left = 240
      Top = 11
      Caption = 'Review Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 308
    end
    object edtReviewedDate: TcxDBDateEdit
      Left = 314
      Top = 10
      DataBinding.DataField = 'ReviewedDate'
      DataBinding.DataSource = dsEdit
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yyyy'
      Properties.ShowTime = False
      Properties.OnChange = edtReviewedDatePropertiesChange
      TabOrder = 2
      Width = 121
    end
    object cxLabel2: TcxLabel
      Left = 452
      Top = 11
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 469
    end
    object edtReviewedBy: TcxDBTextEdit
      Left = 475
      Top = 10
      DataBinding.DataField = 'ReviewedBy'
      DataBinding.DataSource = dsEdit
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 74
    end
  end
  object dsLots: TDataSource
    DataSet = qryLots
    Left = 112
    Top = 352
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 80
    Top = 104
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 304
    Top = 324
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdLots
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Perint P F Ls')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45287.601956111110000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 224
    Top = 200
  end
  object qryLots: TFDQuery
    Connection = dmMasterCabinetFileEdits.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'EP.EditID'
      #9',EP.PlanID'
      #9',PD.JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Lot_Num'
      #9',P.[Plan]'
      #9',PCO.PCONumber'
      #9',PD.ArchitecturalLayout'
      #9',CASE'
      #9#9'WHEN JD.Shipped IS NOT NULL THEN '#39'6 - Shipped'#39
      #9#9'WHEN JD.Finalized_Sales IS NOT NULL THEN '#39'5 - Manufacturing'#39
      
        #9#9'WHEN JD.Green_Folder_Completed IS NOT NULL THEN '#39'4 - Green Fol' +
        'der Complete'#39
      
        #9#9'WHEN JD.pd_POApproval IS NOT NULL AND JD.Final_Field_Measure I' +
        'S NOT NULL THEN '#39'3 - Order Processing'#39
      
        #9#9'WHEN JD.pd_ConstructionReleaseDate IS NOT NULL THEN '#39'2 - Relea' +
        'sed'#39
      
        #9#9'WHEN JD.pd_ConstructionReleaseDate IS NULL THEN '#39'1 - Unrelease' +
        'd'#39
      #9'ELSE '#39'No Stage'#39' END AS Stage '
      'FROM MasterCabinetFileEditPlans EP'
      #9'INNER JOIN MasterCabinetFileEdits E ON E.ID = EP.EditID'
      #9'INNER JOIN PCProductionData PD ON PD.PlanID = EP.PlanID'
      #9'INNER JOIN PCJobData JD ON JD.ID = PD.JobID'
      
        #9'INNER JOIN PCOProjectStakeHolders SH ON SH.PCOID = PD.PCOID AND' +
        ' SH.MasterCabinetFileID = E.MasterCabinetFileID'
      #9'INNER JOIN ProjectPlans P ON P.ID = EP.PlanID'
      #9'INNER JOIN PCOs PCO ON PCO.ID = PD.PCOID'
      'WHERE EP.EditID = :EditID'
      #9'AND PD.ArchitecturalLayout LIKE :Layout +'#39'%'#39)
    Left = 112
    Top = 296
    ParamData = <
      item
        Name = 'EDITID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'LAYOUT'
        DataType = ftString
        ParamType = ptInput
        Value = ''
      end>
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdLots
    PopupMenus = <>
    Left = 208
    Top = 321
  end
  object datEdit: TFDQuery
    Connection = dmMasterCabinetFileEdits.conMPCS
    SQL.Strings = (
      'SELECT ID, ReviewedBy, ReviewedDate'
      'FROM MasterCabinetFileEdits'
      'WHERE ID = :ID')
    Left = 328
    Top = 241
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsEdit: TDataSource
    DataSet = datEdit
    Left = 384
    Top = 240
  end
end
