object frmContractorPermits: TfrmContractorPermits
  Left = 0
  Top = 0
  Caption = 'Contractor Permits'
  ClientHeight = 864
  ClientWidth = 1318
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1318
    Height = 41
    Align = alTop
    TabOrder = 0
    object tlbrButtons: TToolBar
      Left = 1
      Top = 1
      Width = 289
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'tlbrButtons'
      DrawingStyle = dsGradient
      Images = dmJobLeads.imgLstButtonGlyphs
      TabOrder = 0
      object PCTRefreshButton1: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'PCTRefreshButton1'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
      end
      object PCTResetGrid2: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid2'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = PCTPrinter
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = PCTPrinter
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = PCTPrinter
      end
      object ToolButton2: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
      end
    end
  end
  object grd: TcxGrid
    Left = 0
    Top = 41
    Width = 1318
    Height = 823
    Align = alClient
    TabOrder = 1
    object tvPermits: TcxGridDBTableView
      OnDblClick = tvPermitsDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvPermitsEditing
      DataController.DataSource = dsPermits
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvPermitsContractorName
        end
        item
          Format = '$,0;-$0'
          Kind = skSum
          Position = spFooter
          Column = tvPermitsWorkValuation
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvPermitsContractorName
        end
        item
          Format = '$,0;-$,0'
          Kind = skSum
          Column = tvPermitsWorkValuation
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmJobLeads.styOddRow
      OnCustomDrawColumnHeader = tvPermitsCustomDrawColumnHeader
      object tvPermitsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 51
      end
      object tvPermitsLoginDate: TcxGridDBColumn
        Caption = 'Login Date'
        DataBinding.FieldName = 'LoginDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPermitsLoginBy: TcxGridDBColumn
        Caption = 'Login By'
        DataBinding.FieldName = 'LoginBy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 134
      end
      object tvPermitsOriginalFileName: TcxGridDBColumn
        Caption = 'Original File Name'
        DataBinding.FieldName = 'OriginalFileName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 162
      end
      object tvPermitsReportDate: TcxGridDBColumn
        Caption = 'Report Date'
        DataBinding.FieldName = 'ReportDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Width = 75
      end
      object tvPermitsContractorName: TcxGridDBColumn
        Caption = 'Contractor Name'
        DataBinding.FieldName = 'ContractorName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 155
      end
      object tvPermitsContractorStreetNumber: TcxGridDBColumn
        Caption = 'Contractor Street #'
        DataBinding.FieldName = 'ContractorStreetNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 76
      end
      object tvPermitsContractorStreetName: TcxGridDBColumn
        Caption = 'Contractor Street Name'
        DataBinding.FieldName = 'ContractorStreetName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 168
      end
      object tvPermitsContractorCity: TcxGridDBColumn
        Caption = 'Contractor City'
        DataBinding.FieldName = 'ContractorCity'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 117
      end
      object tvPermitsContractorState: TcxGridDBColumn
        Caption = 'Contractor State'
        DataBinding.FieldName = 'ContractorState'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 57
      end
      object tvPermitsContractorZip: TcxGridDBColumn
        Caption = 'Contractor Zip'
        DataBinding.FieldName = 'ContractorZip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 73
      end
      object tvPermitsContractorPhone: TcxGridDBColumn
        DataBinding.FieldName = 'ContractorPhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvPermitsCounty: TcxGridDBColumn
        DataBinding.FieldName = 'County'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvPermitsBuildingDept: TcxGridDBColumn
        Caption = 'Building Dept'
        DataBinding.FieldName = 'BuildingDept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvPermitsProposedWork: TcxGridDBColumn
        Caption = 'Proposed Work'
        DataBinding.FieldName = 'ProposedWork'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 194
      end
      object tvPermitsWorkIncludes: TcxGridDBColumn
        Caption = 'Work Includes'
        DataBinding.FieldName = 'WorkIncludes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 179
      end
      object tvPermitsWorkValuation: TcxGridDBColumn
        Caption = 'Work Valuation'
        DataBinding.FieldName = 'WorkValuation'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvPermitsPermitStatus: TcxGridDBColumn
        Caption = 'Permit Status'
        DataBinding.FieldName = 'PermitStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvPermitsDateApplied: TcxGridDBColumn
        Caption = 'Date Applied'
        DataBinding.FieldName = 'DateApplied'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPermitsDatePermitIssued: TcxGridDBColumn
        Caption = 'Date Permit Issued'
        DataBinding.FieldName = 'DatePermitIssued'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPermitsSiteStreetNumber: TcxGridDBColumn
        Caption = 'Site Street #'
        DataBinding.FieldName = 'SiteStreetNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvPermitsSiteStreetName: TcxGridDBColumn
        Caption = 'Site Street Name'
        DataBinding.FieldName = 'SiteStreetName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvPermitsSiteCity: TcxGridDBColumn
        Caption = 'Site City'
        DataBinding.FieldName = 'SiteCity'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvPermitsSiteState: TcxGridDBColumn
        Caption = 'Site State'
        DataBinding.FieldName = 'SiteState'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 46
      end
      object tvPermitsSiteZip: TcxGridDBColumn
        DataBinding.FieldName = 'SiteZip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 77
      end
      object tvPermitsOwnerFirstName: TcxGridDBColumn
        Caption = 'Owner First Name'
        DataBinding.FieldName = 'OwnerFirstName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 129
      end
      object tvPermitsOwnerLastName: TcxGridDBColumn
        Caption = 'Owner Last Name'
        DataBinding.FieldName = 'OwnerLastName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 96
      end
      object tvPermitsOwnerStreetNumber: TcxGridDBColumn
        Caption = 'Owner Street #'
        DataBinding.FieldName = 'OwnerStreetNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvPermitsOwnerStreetName: TcxGridDBColumn
        Caption = 'Owner Street Name'
        DataBinding.FieldName = 'OwnerStreetName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 159
      end
      object tvPermitsOwnerCity: TcxGridDBColumn
        Caption = 'Owner City'
        DataBinding.FieldName = 'OwnerCity'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 118
      end
      object tvPermitsOwnerState: TcxGridDBColumn
        Caption = 'Owner State'
        DataBinding.FieldName = 'OwnerState'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 51
      end
      object tvPermitsOwnerZip: TcxGridDBColumn
        Caption = 'Owner Zip'
        DataBinding.FieldName = 'OwnerZip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvPermitsOwnerPhone: TcxGridDBColumn
        Caption = 'Owner Phone'
        DataBinding.FieldName = 'OwnerPhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvPermitsArchitect: TcxGridDBColumn
        DataBinding.FieldName = 'Architect'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 155
      end
      object tvPermitsArchitectStreetNumber: TcxGridDBColumn
        Caption = 'Architect Street #'
        DataBinding.FieldName = 'ArchitectStreetNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvPermitsArchitectStreetName: TcxGridDBColumn
        Caption = 'Architect Street Name'
        DataBinding.FieldName = 'ArchitectStreetName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 154
      end
      object tvPermitsArchitectCity: TcxGridDBColumn
        Caption = 'Architect City'
        DataBinding.FieldName = 'ArchitectCity'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPermitsArchitectState: TcxGridDBColumn
        Caption = 'Architect State'
        DataBinding.FieldName = 'ArchitectState'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 57
      end
      object tvPermitsArchitectZip: TcxGridDBColumn
        Caption = 'Architect Zip'
        DataBinding.FieldName = 'ArchitectZip'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvPermitsArchitectPhone: TcxGridDBColumn
        Caption = 'Architect Phone'
        DataBinding.FieldName = 'ArchitectPhone'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taRightJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvPermitsComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 134
      end
      object tvPermitsSalesRep: TcxGridDBColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'SalesRep'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPermitsNextFollowupDate: TcxGridDBColumn
        Caption = 'Next Followup Date'
        DataBinding.FieldName = 'NextFollowupDate'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvPermitsClosedDate: TcxGridDBColumn
        Caption = 'Closed Date'
        DataBinding.FieldName = 'ClosedDate'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvPermitsContractorNameOK: TcxGridDBColumn
        Caption = 'Contractor Name OK'
        DataBinding.FieldName = 'ContractorNameOK'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPermitsProject_Coord: TcxGridDBColumn
        Caption = 'Project Coord'
        DataBinding.FieldName = 'Project_Coord'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvPermitsRegion: TcxGridDBColumn
        DataBinding.FieldName = 'Region'
        HeaderAlignmentHorz = taCenter
      end
      object tvPermitsLicense: TcxGridDBColumn
        DataBinding.FieldName = 'License'
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvPermitsClass: TcxGridDBColumn
        DataBinding.FieldName = 'Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvPermitsLastChangeDate: TcxGridDBColumn
        Caption = 'Last Change Date'
        DataBinding.FieldName = 'LastChangeDate'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvPermitsLastChangeBy: TcxGridDBColumn
        Caption = 'Last Change By'
        DataBinding.FieldName = 'LastChangeBy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 92
      end
      object tvPermitsLinkedJobID: TcxGridDBColumn
        Caption = 'Linked Job ID'
        DataBinding.FieldName = 'LinkedJobID'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvPermitsContractorID: TcxGridDBColumn
        Caption = 'Contractor ID'
        DataBinding.FieldName = 'ContractorID'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvPermitsClosedComments: TcxGridDBColumn
        Caption = 'Closed Comments'
        DataBinding.FieldName = 'ClosedComments'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPermitsClosedReasonID: TcxGridDBColumn
        Caption = 'Closed Reason ID'
        DataBinding.FieldName = 'ClosedReasonID'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvPermitsClosedBy: TcxGridDBColumn
        Caption = 'Closed By'
        DataBinding.FieldName = 'ClosedBy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
      object tvPermitsExclude: TcxGridDBColumn
        DataBinding.FieldName = 'Exclude'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 54
      end
      object tvPermitsNewRemodel: TcxGridDBColumn
        Caption = 'New Remodel'
        DataBinding.FieldName = 'NewRemodel'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvPermitsContractorLinkedMethod: TcxGridDBColumn
        Caption = 'Contractor Linked Method'
        DataBinding.FieldName = 'ContractorLinkedMethod'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPermitsContractorLinkedBy: TcxGridDBColumn
        Caption = 'Contractor Linked By'
        DataBinding.FieldName = 'ContractorLinkedBy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 129
      end
      object tvPermitsContractorLinkedDate: TcxGridDBColumn
        Caption = 'Contractor Linked Date'
        DataBinding.FieldName = 'ContractorLinkedDate'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvPermitsRank_Test: TcxGridDBColumn
        Caption = 'Rank'
        DataBinding.FieldName = 'Rank_Test'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
    end
    object lvPermits: TcxGridLevel
      GridView = tvPermits
    end
  end
  object qryPermits: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @CONTRACTORID INT = :ContractorID'#13#10'DECLARE @CONTRACTORNA' +
      'ME VARCHAR(150) = :ContractorName'#13#10#13#10'SET @CONTRACTORID = ISNULL(' +
      '@CONTRACTORID,0)'#13#10#13#10'IF @CONTRACTORID <> 0'#13#10'BEGIN'#13#10#9'SELECT *'#13#10#9'FR' +
      'OM Permits'#13#10#9'WHERE ContractorID = @CONTRACTORID'#13#10'END'#13#10'ELSE'#13#10'BEGI' +
      'N'#13#10#9'SELECT *'#13#10#9'FROM Permits'#13#10#9'WHERE ContractorName = @CONTRACTOR' +
      'NAME'#13#10'END'#13#10
    Parameters = <
      item
        Name = 'ContractorID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ContractorName'
        DataType = ftWideString
        Size = -1
        Value = Null
      end>
    Left = 208
    Top = 200
  end
  object dsPermits: TDataSource
    DataSet = qryPermits
    Left = 208
    Top = 264
  end
  object PCTPrinter: TdxComponentPrinter
    CurrentLink = PCTPrinterLink1
    Version = 0
    Left = 385
    Top = 126
    PixelsPerInch = 96
    object PCTPrinterLink1: TdxGridReportLink
      Component = grd
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Permit Info')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
end
