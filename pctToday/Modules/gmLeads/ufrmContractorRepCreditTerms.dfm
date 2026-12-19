object frmContractorRepCreditTerms: TfrmContractorRepCreditTerms
  Left = 0
  Top = 0
  Caption = 'Contractor Reps & Credit Terms'
  ClientHeight = 220
  ClientWidth = 343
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
    Width = 343
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 561
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 219
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmLeads.imgLstNavButtons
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
        GridLink = grd
      end
      object btnResetFrid: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'btnResetFrid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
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
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton3: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
    end
  end
  object pnlDetails: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 343
    Height = 179
    Align = alClient
    Buttons = []
    Caption = 'Name'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 561
    ExplicitHeight = 175
    object grd: TcxGrid
      Left = 1
      Top = 24
      Width = 335
      Height = 148
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 553
      ExplicitHeight = 144
      object tv: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsContractorPL
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnGrouping = False
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnMoving = False
        OptionsCustomize.ColumnSorting = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmLeads.styOddRowColor
        object tvContractorID: TcxGridDBColumn
          DataBinding.FieldName = 'ContractorID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvName: TcxGridDBColumn
          Caption = 'Contractor'
          DataBinding.FieldName = 'Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvProductLine: TcxGridDBColumn
          Caption = 'Product Line'
          DataBinding.FieldName = 'ProductLine'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvProductLineStylesGetContentStyle
          Width = 100
        end
        object tvSalesRep: TcxGridDBColumn
          Caption = 'Sales Rep'
          DataBinding.FieldName = 'SalesRep'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvNotes: TcxGridDBColumn
          DataBinding.FieldName = 'Notes'
          Visible = False
          Width = 200
        end
        object tvBillingTerms: TcxGridDBColumn
          Caption = 'Credit Terms'
          DataBinding.FieldName = 'BillingTerms'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
      end
      object lv: TcxGridLevel
        GridView = tv
      end
    end
  end
  object qryContractorPL: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @TABLE TABLE (ProductLine VARCHAR(20), SortOrder INT)'#13#10#13 +
      #10'INSERT INTO @TABLE VALUES ('#39'Cabinets'#39', 1)'#13#10'INSERT INTO @TABLE V' +
      'ALUES ('#39'Appliance'#39', 2)'#13#10'INSERT INTO @TABLE VALUES ('#39'Solid Surfac' +
      'e'#39', 3)'#13#10'INSERT INTO @TABLE VALUES ('#39'Flooring'#39', 4)'#13#10'INSERT INTO @' +
      'TABLE VALUES ('#39'Design Service'#39', 5)'#13#10'INSERT INTO @TABLE VALUES ('#39 +
      'Window Covering'#39', 6)'#13#10#13#10'SELECT'#13#10#9'T.ProductLine'#13#10#9',CPL.Contractor' +
      'ID'#13#10#9',CPL.SalesRep'#13#10#9',CPL.Notes'#13#10#9',CPL.BillingTerms'#13#10#9',C.Name'#13#10'F' +
      'ROM @TABLE T'#13#10#9'LEFT OUTER JOIN ContractorProductLine CPL ON CPL.' +
      'ProductLine = T.ProductLine AND CPL.ContractorID = :ContractorID' +
      #13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = CPL.ContractorID'#13#10'ORDE' +
      'R BY T.SortOrder'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 8449
      end>
    Left = 56
    Top = 136
  end
  object dsContractorPL: TDataSource
    DataSet = qryContractorPL
    Left = 112
    Top = 152
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 56
    Top = 88
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Contractor Sales Rep & Credit Terms')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44320.620533854170000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object srProductLines: TcxStyleRepository
    Left = 167
    Top = 120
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
    object styFloor: TcxStyle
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
  end
end
