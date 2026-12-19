object frmRawPermitsCSV: TfrmRawPermitsCSV
  Left = 0
  Top = 0
  Caption = 'Permits CSV'
  ClientHeight = 814
  ClientWidth = 1481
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
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1481
    Height = 41
    Align = alTop
    TabOrder = 0
    object tlbrButtons: TToolBar
      Left = 1
      Top = 1
      Width = 304
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'tlbrButtons'
      DrawingStyle = dsGradient
      Images = dmJobLeads.imgLstButtonGlyphs
      TabOrder = 0
      object btnRefresh: TToolButton
        Left = 0
        Top = 0
        Caption = 'btnRefresh'
        ImageIndex = 1
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdCSV
      end
      object Separator1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'Separator1'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'btnPrint'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPrintPreview: TPCTPrintPreview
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
        Caption = 'btnPageSetup'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object Separator2: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'Separator2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'btnCollapseAll'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdCSV
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'btnExpandAll'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdCSV
      end
    end
    object rgReportDate: TRadioGroup
      Left = 305
      Top = 1
      Width = 192
      Height = 39
      Align = alLeft
      Caption = 'Report Start Date'
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        '6 months'
        'All')
      TabOrder = 1
      OnClick = rgReportDateClick
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 41
    Width = 1481
    Height = 773
    Align = alClient
    TabOrder = 1
    object grdCSV: TcxGrid
      Left = 1
      Top = 1
      Width = 1479
      Height = 771
      Align = alClient
      TabOrder = 0
      object tvCSV: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsPermitsCSV
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'WorkIncludes'
            Column = tvCSVWorkIncludes
          end
          item
            Format = '$,0'
            Kind = skSum
            FieldName = 'WorkValuation'
            Column = tvCSVWorkValuation
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'WorkIncludes'
            Column = tvCSVWorkIncludes
          end
          item
            Format = '$,0'
            Kind = skSum
            FieldName = 'WorkValuation'
            Column = tvCSVWorkValuation
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.Footer = True
        OptionsView.GroupSummaryLayout = gslAlignWithColumns
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmJobLeads.styOddRow
        Styles.Header = dmJobLeads.styBold
        object tvCSVOriginalFileName: TcxGridDBColumn
          Caption = 'Original File Name'
          DataBinding.FieldName = 'OriginalFileName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 142
        end
        object tvCSVCounty: TcxGridDBColumn
          DataBinding.FieldName = 'County'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvCSVBuildingDept: TcxGridDBColumn
          DataBinding.FieldName = 'BuildingDept'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 122
        end
        object tvCSVReportDate: TcxGridDBColumn
          Caption = 'Report Date'
          DataBinding.FieldName = 'ReportDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupIndex = 0
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 74
        end
        object tvCSVProposedWork: TcxGridDBColumn
          Caption = 'Proposed Work'
          DataBinding.FieldName = 'ProposedWork'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 171
        end
        object tvCSVWorkIncludes: TcxGridDBColumn
          Caption = 'Work Includes'
          DataBinding.FieldName = 'WorkIncludes'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvCSVWorkValuation: TcxGridDBColumn
          Caption = 'Work Valuation'
          DataBinding.FieldName = 'WorkValuation'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvCSVNewRemodel: TcxGridDBColumn
          Caption = 'New / Remodel'
          DataBinding.FieldName = 'NewRemodel'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvCSVRanking: TcxGridDBColumn
          Caption = 'Permit Ranking'
          DataBinding.FieldName = 'Ranking'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 63
        end
        object tvCSVPermitStatus: TcxGridDBColumn
          Caption = 'Permit Status'
          DataBinding.FieldName = 'PermitStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvCSVDateApplied: TcxGridDBColumn
          Caption = 'Date Applied'
          DataBinding.FieldName = 'DateApplied'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvCSVDatePermitIssued: TcxGridDBColumn
          Caption = 'Date Permit Issued'
          DataBinding.FieldName = 'DatePermitIssued'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvCSVSiteStreetNumber: TcxGridDBColumn
          Caption = 'Site Street#'
          DataBinding.FieldName = 'SiteStreetNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvCSVSiteStreetName: TcxGridDBColumn
          Caption = 'Site Street Name'
          DataBinding.FieldName = 'SiteStreetName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 146
        end
        object tvCSVSiteCity: TcxGridDBColumn
          DataBinding.FieldName = 'SiteCity'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 84
        end
        object tvCSVSiteState: TcxGridDBColumn
          Caption = 'Site State'
          DataBinding.FieldName = 'SiteState'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 46
        end
        object tvCSVSiteZip: TcxGridDBColumn
          DataBinding.FieldName = 'SiteZip'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvCSVOwnerFirstName: TcxGridDBColumn
          Caption = 'Owner First Name'
          DataBinding.FieldName = 'OwnerFirstName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 98
        end
        object tvCSVOwnerLastName: TcxGridDBColumn
          Caption = 'Owner Last Name'
          DataBinding.FieldName = 'OwnerLastName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvCSVOwnerStreetNumber: TcxGridDBColumn
          Caption = 'Owner Street#'
          DataBinding.FieldName = 'OwnerStreetNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvCSVOwnerStreetName: TcxGridDBColumn
          Caption = 'Owner Street Name'
          DataBinding.FieldName = 'OwnerStreetName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 112
        end
        object tvCSVOwnerCity: TcxGridDBColumn
          Caption = 'Owner City'
          DataBinding.FieldName = 'OwnerCity'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 108
        end
        object tvCSVOwnerState: TcxGridDBColumn
          Caption = 'Owner State'
          DataBinding.FieldName = 'OwnerState'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 57
        end
        object tvCSVOwnerZip: TcxGridDBColumn
          Caption = 'Owner Zip'
          DataBinding.FieldName = 'OwnerZip'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 74
        end
        object tvCSVOwnerPhone: TcxGridDBColumn
          Caption = 'Owner Phone'
          DataBinding.FieldName = 'OwnerPhone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 96
        end
        object tvCSVContractorPermitName: TcxGridDBColumn
          Caption = 'Contractor Permit Name'
          DataBinding.FieldName = 'ContractorName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 204
        end
        object tvCSVContractorStreetNumber: TcxGridDBColumn
          Caption = 'Contractor Street#'
          DataBinding.FieldName = 'ContractorStreetNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 83
        end
        object tvCSVContractorStreetName: TcxGridDBColumn
          Caption = 'Contractor Street Name'
          DataBinding.FieldName = 'ContractorStreetName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 135
        end
        object tvCSVContractorCity: TcxGridDBColumn
          Caption = 'Contractor City'
          DataBinding.FieldName = 'ContractorCity'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 106
        end
        object tvCSVContractorState: TcxGridDBColumn
          Caption = 'Contractor State'
          DataBinding.FieldName = 'ContractorState'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvCSVContractorZip: TcxGridDBColumn
          Caption = 'Contractor Zip'
          DataBinding.FieldName = 'ContractorZip'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 76
        end
        object tvCSVContractorPhone: TcxGridDBColumn
          Caption = 'Contractor Phone'
          DataBinding.FieldName = 'ContractorPhone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 99
        end
        object tvCSVLicense: TcxGridDBColumn
          DataBinding.FieldName = 'License'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 88
        end
        object tvCSVClass: TcxGridDBColumn
          DataBinding.FieldName = 'Class'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 92
        end
      end
      object lvCSV: TcxGridLevel
        GridView = tvCSV
      end
    end
  end
  object qryPermitsCSV: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT P.*'#13#10','#9#9'CASE '#13#10#9#9#9'WHEN [NewRemodel] = '#39'New'#39#13#10#9#9#9#9'AND isnu' +
      'll([WorkValuation], (0)) > (2000000)'#13#10#9#9#9#9'THEN '#39'1'#39#13#10#9#9#9'WHEN [New' +
      'Remodel] = '#39'New'#39#13#10#9#9#9#9'AND ('#13#10#9#9#9#9#9'isnull([WorkValuation], (0)) >' +
      '= (1500000)'#13#10#9#9#9#9#9'AND isnull([WorkValuation], (0)) <= (2000000)'#13 +
      #10#9#9#9#9#9')'#13#10#9#9#9#9'THEN '#39'2'#39#13#10#9#9#9'WHEN [NewRemodel] = '#39'New'#39#13#10#9#9#9#9'AND ('#13#10 +
      #9#9#9#9#9'isnull([WorkValuation], (0)) >= (600000)'#13#10#9#9#9#9#9'AND isnull([' +
      'WorkValuation], (0)) <= (1499999)'#13#10#9#9#9#9#9')'#13#10#9#9#9#9'THEN '#39'3'#39#13#10#9#9#9'WHEN' +
      ' [NewRemodel] = '#39'New'#39#13#10#9#9#9#9'AND isnull([WorkValuation], (0)) < (6' +
      '00000)'#13#10#9#9#9#9'THEN '#39'4'#39#13#10#9#9#9'WHEN [NewRemodel] = '#39'Remodel'#39#13#10#9#9#9#9'AND ' +
      'isnull([WorkValuation], (0)) > (1000000)'#13#10#9#9#9#9'THEN '#39'1'#39#13#10#9#9#9'WHEN ' +
      '[NewRemodel] = '#39'Remodel'#39#13#10#9#9#9#9'AND ('#13#10#9#9#9#9#9'isnull([WorkValuation]' +
      ', (0)) >= (600000)'#13#10#9#9#9#9#9'AND isnull([WorkValuation], (0)) <= (10' +
      '00000)'#13#10#9#9#9#9#9')'#13#10#9#9#9#9'THEN '#39'2'#39#13#10#9#9#9'WHEN [NewRemodel] = '#39'Remodel'#39#13#10 +
      #9#9#9#9'AND ('#13#10#9#9#9#9#9'isnull([WorkValuation], (0)) >= (200000)'#13#10#9#9#9#9#9'A' +
      'ND isnull([WorkValuation], (0)) <= (599999)'#13#10#9#9#9#9#9')'#13#10#9#9#9#9'THEN '#39'3' +
      #39#13#10#9#9#9'WHEN [NewRemodel] = '#39'Remodel'#39#13#10#9#9#9#9'AND isnull([WorkValuati' +
      'on], (0)) < (200000)'#13#10#9#9#9#9'THEN '#39'4'#39#13#10#9#9#9'END AS Ranking'#13#10'FROM dbo.' +
      'PermitsCSV AS P'#13#10'WHERE P.ReportDate >= :ReportDate'#13#10'ORDER BY P.R' +
      'eportDate DESC'#13#10
    Parameters = <
      item
        Name = 'ReportDate'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = 43466d
      end>
    Left = 624
    Top = 207
  end
  object dsPermitsCSV: TDataSource
    DataSet = qryPermitsCSV
    Left = 624
    Top = 263
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 440
    Top = 169
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdCSV
      PageNumberFormat = pnfNumeral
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
      ReportDocument.CreationDate = 44627.303856539350000000
      TimeFormat = 0
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryReportDates: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    LockType = ltReadOnly
    CommandText = 
      'SELECT MIN(ReportDate) AS StartReportDate, MAX(ReportDate) AS En' +
      'dReportDate FROM PermitsCSV'
    Parameters = <>
    Left = 216
    Top = 289
  end
end
