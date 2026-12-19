object frmContractorAlias: TfrmContractorAlias
  Left = 2104
  Top = 53
  Caption = 'Contractor Alias'
  ClientHeight = 784
  ClientWidth = 1069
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
    Width = 1069
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar2: TToolBar
      Left = 1
      Top = 1
      Width = 392
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmJobLeads.imgLstButtonGlyphs
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAlias
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAlias
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAlias
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'btnExpandAll'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAlias
      end
      object ToolButton2: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 3
        Style = tbsSeparator
      end
    end
  end
  object grdAlias: TcxGrid
    Left = 0
    Top = 41
    Width = 1069
    Height = 743
    Align = alClient
    TabOrder = 0
    RootLevelOptions.DetailTabsPosition = dtpTop
    object tvPCTPermit: TcxGridDBTableView
      OnDblClick = tvPCTPermitDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvAliasEditing
      DataController.DataSource = dsPCTandPermits
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'PermitContractor'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvPCTPermitPCTContractor
        end
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvPCTPermitPermitContractor
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvPCTPermitPCTContractor
        end
        item
          Format = ',0'
          Kind = skCount
          Column = tvPCTPermitPermitContractor
        end>
      DataController.Summary.SummaryGroups = <>
      DateTimeHandling.IgnoreTimeForFiltering = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsSelection.MultiSelect = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmJobLeads.styOddRow
      OnCustomDrawColumnHeader = tvAliasCustomDrawColumnHeader
      object tvPCTPermitID: TcxGridDBColumn
        Caption = 'Contractor ID'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 49
      end
      object tvPCTPermitPCTContractor: TcxGridDBColumn
        Caption = 'PCT Contractor'
        DataBinding.FieldName = 'PCTContractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupIndex = 0
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 278
      end
      object tvPCTPermitPCTLicenseNumber: TcxGridDBColumn
        Caption = 'PCT License#'
        DataBinding.FieldName = 'PCTLicenseNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 83
      end
      object tvPCTPermitPermitContractor: TcxGridDBColumn
        Caption = 'Permit Contractor'
        DataBinding.FieldName = 'PermitContractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 251
      end
      object tvPCTPermitAliasCount: TcxGridDBColumn
        Caption = '# of Aliases'
        DataBinding.FieldName = 'AliasCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPCTPermitPermitCount: TcxGridDBColumn
        Caption = '# of Permits'
        DataBinding.FieldName = 'PermitCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Width = 75
      end
      object tvPCTPermitLinkedToPCTCount: TcxGridDBColumn
        Caption = '# of PCT Links'
        DataBinding.FieldName = 'LinkedToPCTCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
      end
      object tvPCTPermitContractorLinkedMethod: TcxGridDBColumn
        Caption = 'Contractor Linked Method'
        DataBinding.FieldName = 'ContractorLinkedMethod'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPCTPermitContractorLinkedBy: TcxGridDBColumn
        Caption = 'Linked By'
        DataBinding.FieldName = 'ContractorLinkedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPCTPermitContractorLinkedDate: TcxGridDBColumn
        Caption = 'Linked Date'
        DataBinding.FieldName = 'ContractorLinkedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
    end
    object lvPCTPermit: TcxGridLevel
      Caption = 'PCT and Permit'
      GridView = tvPCTPermit
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 80
    Top = 352
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 224
    Top = 160
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdAlias
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Permit Contractor Alias')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45558.541584201390000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryPCTandPermits: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9' V.ID'#13#10#9',V.PCTContractor'#13#10#9',V.PCTLicenseNumber'#13#10#9',V.Per' +
      'mitContractor'#13#10#9',(SELECT COUNT(*) FROM JobLeads.dbo.vPermitPCTCo' +
      'ntractor WHERE PCTContractor = V.PCTContractor) AS AliasCount'#13#10#9 +
      ',(SELECT COUNT(*) FROM JobLeads.dbo.Permits WHERE ContractorName' +
      ' = V.PermitContractor) AS PermitCount '#13#10#9',(SELECT COUNT(*) AS Li' +
      'nkedToPCTContractors FROM JobLeads.dbo.vPermitPCTContractor WHER' +
      'E PermitContractor = V.PermitContractor) AS LinkedToPCTCount'#13#10#9',' +
      'FL.ContractorLinkedMethod'#13#10#9',FL.ContractorLinkedBy'#13#10#9',FL.Contrac' +
      'torLinkedDate'#13#10'FROM JobLeads.dbo.vPermitPCTContractor V'#13#10'LEFT OU' +
      'TER JOIN ('#13#10#9'SELECT ID'#13#10#9#9',ContractorLinkedBy'#13#10#9#9',ContractorLink' +
      'edDate'#13#10#9#9',ContractorLinkedMethod'#13#10#9#9',ContractorName'#13#10#9'FROM Perm' +
      'its AS LF1'#13#10#9'WHERE ('#13#10#9#9#9'ID = ('#13#10#9#9#9#9'SELECT MIN(ID) AS MaxID'#13#10#9#9 +
      #9#9'FROM Permits AS LF2'#13#10#9#9#9#9'WHERE (LF2.ContractorName = LF1.Contr' +
      'actorName)'#13#10#9#9#9#9#9'AND (LF2.ContractorLinkedDate IS NOT NULL)'#13#10#9#9#9 +
      #9'GROUP BY ContractorName'#13#10#9#9#9#9')'#13#10#9#9#9')'#13#10#9') AS FL ON FL.Contractor' +
      'Name = V.PermitContractor'
    Parameters = <>
    Left = 208
    Top = 280
  end
  object dsPCTandPermits: TDataSource
    DataSet = qryPCTandPermits
    Left = 264
    Top = 280
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdAlias
    PopupMenus = <>
    Left = 296
    Top = 400
  end
end
