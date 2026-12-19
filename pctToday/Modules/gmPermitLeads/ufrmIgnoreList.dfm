object frmIgnoreList: TfrmIgnoreList
  Left = 0
  Top = 0
  Caption = 'Ignore List'
  ClientHeight = 459
  ClientWidth = 900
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
    Width = 900
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 834
    object tlbrButtons: TToolBar
      Left = 1
      Top = 1
      Width = 336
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
      object btnAdd: TToolButton
        Left = 297
        Top = 0
        Hint = 'Add Permit Contractor to Ignore List'
        Caption = 'Add Permit Contractor to Ignore List'
        ImageIndex = 14
        ParentShowHint = False
        ShowHint = True
        OnClick = btnAddClick
      end
    end
  end
  object pnlIgnoreList: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 900
    Height = 418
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
    ExplicitWidth = 834
    object grdIgnore: TcxGrid
      Left = 1
      Top = 24
      Width = 892
      Height = 387
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 826
      object tvIgnore: TcxGridDBTableView
        PopupMenu = PopupMenu1
        OnDblClick = tvIgnoreDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvIgnoreEditing
        DataController.DataSource = dsIgnoreList
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'PermitContractorName'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvIgnorePermitContactorName
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvIgnorePermitCount
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvIgnorePermitContactorName
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvIgnorePermitCount
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmJobLeads.styOddRow
        OnCustomDrawColumnHeader = tvIgnoreCustomDrawColumnHeader
        object tvIgnorePermitContactorName: TcxGridDBColumn
          Caption = 'Permit Contactor Name'
          DataBinding.FieldName = 'PermitContractorName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 210
        end
        object tvIgnoreReason: TcxGridDBColumn
          DataBinding.FieldName = 'Reason'
          Width = 380
        end
        object tvIgnoreLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvIgnoreLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 92
        end
        object tvIgnorePermitCount: TcxGridDBColumn
          Caption = '# of Permits'
          DataBinding.FieldName = 'PermitCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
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
      'SELECT * '#13#10#9',(SELECT COUNT(*) FROM Permits WHERE ContractorName ' +
      '= PermitContractorName) AS PermitCount'#13#10'FROM IgnoreList'#13#10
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
      ReportDocument.CreationDate = 44650.441019467590000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 184
    Top = 329
    object ViewPermits1: TMenuItem
      Caption = 'View Permits'
      OnClick = ViewPermits1Click
    end
  end
end
