object frmIgnoreListAdd: TfrmIgnoreListAdd
  Left = 0
  Top = 0
  Caption = 'Add Permit Contractor to Ignore List'
  ClientHeight = 748
  ClientWidth = 671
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
    Width = 671
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 679
    DesignSize = (
      671
      41)
    object tlbrButtons: TToolBar
      Left = 1
      Top = 1
      Width = 297
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'tlbrButtons'
      DrawingStyle = dsGradient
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
        GridLink = grdIgnore
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdIgnore
      end
      object Separator1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'Separator1'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Print Page Setup'
        HelpType = htKeyword
        Caption = 'Print Page Setup'
        ImageIndex = 5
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
        GridLink = grdIgnore
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'btnExpandAll'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdIgnore
      end
      object ToolButton1: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 9
        Style = tbsSeparator
      end
    end
    object btnAdd: TButton
      Left = 401
      Top = 9
      Width = 251
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Add Selected Permit Contractors to Ignore List'
      Enabled = False
      TabOrder = 1
      OnClick = btnAddClick
      ExplicitLeft = 409
    end
  end
  object pnlIgnoreList: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 671
    Height = 707
    Align = alClient
    Buttons = []
    Caption = 'Ignore List'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 675
    ExplicitHeight = 708
    object grdIgnore: TcxGrid
      Left = 1
      Top = 24
      Width = 667
      Height = 677
      Align = alClient
      TabOrder = 0
      object tvIgnore: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        FindPanel.Behavior = fcbFilter
        FindPanel.DisplayMode = fpdmAlways
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvIgnoreEditing
        OnSelectionChanged = tvIgnoreSelectionChanged
        DataController.DataSource = dsIgnoreList
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ContractorName'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvIgnoreContractorName
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvIgnoreContractorName
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsSelection.MultiSelect = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmJobLeads.styOddRow
        OnCustomDrawColumnHeader = tvIgnoreCustomDrawColumnHeader
        object tvIgnoreContractorName: TcxGridDBColumn
          DataBinding.FieldName = 'ContractorName'
          DataBinding.IsNullValueType = True
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 217
        end
        object tvIgnorePermitCount: TcxGridDBColumn
          Caption = '# of Permits'
          DataBinding.FieldName = 'PermitCount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 77
        end
        object tvIgnoreFirstPemitDate: TcxGridDBColumn
          Caption = 'First Pemit Date'
          DataBinding.FieldName = 'FirstPemitDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvIgnoreLatestPermitDate: TcxGridDBColumn
          Caption = 'Latest Permit Date'
          DataBinding.FieldName = 'LatestPermitDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvIgnoreTotalValue: TcxGridDBColumn
          Caption = 'Total Value'
          DataBinding.FieldName = 'TotalValue'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvIgnoreAverageValue: TcxGridDBColumn
          Caption = 'Average Value'
          DataBinding.FieldName = 'AverageValue'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
      end
      object lvIgnore: TcxGridLevel
        GridView = tvIgnore
      end
    end
  end
  object qryIgnoreList: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' P.ContractorName'#13#10#9',COUNT(*) AS PermitCount'#13#10#9',MIN(P.' +
      'ReportDate) AS FirstPemitDate'#13#10#9',MAX(P.ReportDate) AS LatestPerm' +
      'itDate'#13#10#9',SUM(P.WorkValuation) AS TotalValue'#13#10#9',AVG(P.WorkValuat' +
      'ion) AS AverageValue'#13#10'FROM Permits P'#13#10#9'LEFT OUTER JOIN IgnoreLis' +
      't IL ON IL.PermitContractorName = P.ContractorName'#13#10'WHERE P.Cont' +
      'ractorID IS NULL'#13#10#9'AND P.ClosedDate IS NULL'#13#10#9'AND IL.PermitContr' +
      'actorName IS NULL'#13#10'GROUP BY '#13#10#9'P.ContractorName'#13#10'ORDER BY '#13#10#9'P.C' +
      'ontractorName'
    Parameters = <>
    Left = 464
    Top = 264
  end
  object dsIgnoreList: TDataSource
    DataSet = qryIgnoreList
    Left = 464
    Top = 320
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 296
    Top = 169
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdIgnore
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
        'Permit Contractor Ignore List')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45033.532721458330000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cmdInsertIgnoreList: TADOCommand
    CommandText = 
      'DECLARE @NAME VARCHAR(50) = :PermitContractorName'#13#10'DECLARE @USER' +
      ' VARCHAR(50) = :UserID'#13#10'DECLARE @REASON VARCHAR(500) = :Reason'#13#10 +
      #13#10'BEGIN TRY'#13#10#9'INSERT INTO IgnoreList VALUES (@NAME, @USER, GETDA' +
      'TE(), @REASON )'#13#10'END TRY'#13#10'BEGIN CATCH'#13#10#9'-- Nope'#13#10'END CATCH'#13#10
    Connection = dmJobLeads.dbJobLeads
    Parameters = <
      item
        Name = 'PermitContractorName'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Reason'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 224
    Top = 369
  end
end
