object frmClosedAudit: TfrmClosedAudit
  Left = 0
  Top = 0
  Caption = 'Closed Audit'
  ClientHeight = 825
  ClientWidth = 1321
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
    Width = 1321
    Height = 41
    Align = alTop
    TabOrder = 0
    object lblDateRange: TLabel
      Left = 407
      Top = 8
      Width = 104
      Height = 13
      Caption = 'Start Date: 1/1/2007 '
    end
    object tlbrButtons: TToolBar
      Left = 1
      Top = 1
      Width = 383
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
        GridLink = cxGrid1
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = cxGrid1
      end
      object Separator1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'Separator1'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnPrint: TToolButton
        Left = 86
        Top = 0
        Caption = 'btnPrint'
        ImageIndex = 3
      end
      object btnPrintPreview: TToolButton
        Left = 125
        Top = 0
        Caption = 'btnPrintPreview'
        ImageIndex = 4
      end
      object btnPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'btnPageSetup'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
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
        GridLink = cxGrid1
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'btnExpandAll'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = cxGrid1
      end
      object ToolButton1: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 16
        Style = tbsSeparator
        Visible = False
      end
      object btnExportToExcel: TToolButton
        Left = 297
        Top = 0
        Hint = 'Export to excel'
        Caption = 'Export to excel'
        ImageIndex = 16
        ParentShowHint = False
        ShowHint = True
      end
      object btnDateRange: TToolButton
        Left = 336
        Top = 0
        Hint = 'Set Date Range'
        Caption = 'Date Range'
        ImageIndex = 21
        OnClick = btnDateRangeClick
      end
      object ToolButton2: TToolButton
        Left = 375
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 10
        Style = tbsSeparator
      end
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 41
    Width = 1321
    Height = 784
    Align = alClient
    TabOrder = 1
    object cxGrid1DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = cxGrid1DBTableView1Editing
      DataController.DataSource = dsClosed
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = cxGrid1DBTableView1Description
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = cxGrid1DBTableView1Description
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmJobLeads.styOddRow
      object cxGrid1DBTableView1ID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object cxGrid1DBTableView1ContractorID: TcxGridDBColumn
        Caption = 'Contractor ID'
        DataBinding.FieldName = 'ContractorID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object cxGrid1DBTableView1Description: TcxGridDBColumn
        Caption = 'Closed Reason'
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 155
      end
      object cxGrid1DBTableView1ClosedBy: TcxGridDBColumn
        Caption = 'Closed By'
        DataBinding.FieldName = 'ClosedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 71
      end
      object cxGrid1DBTableView1ClosedDate: TcxGridDBColumn
        Caption = 'Closed Date'
        DataBinding.FieldName = 'ClosedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 79
      end
      object cxGrid1DBTableView1PermitContractor: TcxGridDBColumn
        Caption = 'Permit Contractor'
        DataBinding.FieldName = 'PermitContractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 222
      end
      object cxGrid1DBTableView1ProposedWork: TcxGridDBColumn
        Caption = 'Proposed Work'
        DataBinding.FieldName = 'ProposedWork'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 145
      end
      object cxGrid1DBTableView1WorkIncludes: TcxGridDBColumn
        Caption = 'Work Includes'
        DataBinding.FieldName = 'WorkIncludes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 280
      end
      object cxGrid1DBTableView1AccountManagerID: TcxGridDBColumn
        Caption = 'Account Manager ID'
        DataBinding.FieldName = 'AccountManagerID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object cxGrid1DBTableView1PCTContractor: TcxGridDBColumn
        Caption = 'PCT Contractor'
        DataBinding.FieldName = 'PCTContractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 211
      end
      object cxGrid1DBTableView1JobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 53
      end
      object cxGrid1DBTableView1CabinetJobStage: TcxGridDBColumn
        Caption = 'Cab. Job Stage'
        DataBinding.FieldName = 'CabinetJobStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 91
      end
      object cxGrid1DBTableView1Last3YearsFinalized: TcxGridDBColumn
        Caption = '3 Yrs Finalized'
        DataBinding.FieldName = 'Last3YearsFinalized'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 105
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object qryClosed: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'P.ID'#13#10#9',P.ContractorID'#13#10#9',P.ContractorName AS PermitCo' +
      'ntractor'#13#10#9',P.ProposedWork'#13#10#9',P.WorkIncludes'#13#10#9',P.ClosedBy, PA.A' +
      'ccountManagerID'#13#10#9',P.ClosedDate'#13#10#9',C.Name AS PCTContractor'#13#10#9',R.' +
      'Description'#13#10#9',JD.JobNum'#13#10#9',CS.CabinetJobStage'#13#10#9',C.Last_36_Mo_F' +
      'inalized_Sales AS Last3YearsFinalized'#13#10'FROM Permits P'#13#10#9'INNER JO' +
      'IN PermitClosedReason R ON R.PermitClosedReasonID = P.ClosedReas' +
      'onID'#13#10#9'LEFT OUTER JOIN mpcs.dbo.PCJobData JD ON JD.PermitID = P.' +
      'ID'#13#10#9'LEFT OUTER JOIN mpcs.dbo.vCabinetStage CS ON CS.ID = JD.ID'#13 +
      #10#9'LEFT OUTER JOIN mpcs.dbo.Contractor C ON C.ID = P.ContractorID' +
      #13#10#9'LEFT OUTER JOIN PermitAssignedTo PA ON PA.PermitID = P.ID'#13#10'WH' +
      'ERE P.ReportDate BETWEEN :StartDate AND :EndDate'#13#10'ORDER BY P.Clo' +
      'sedDate DESC'
    Parameters = <
      item
        Name = 'StartDate'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = 44562d
      end
      item
        Name = 'EndDate'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = 44926d
      end>
    Left = 312
    Top = 216
  end
  object dsClosed: TDataSource
    DataSet = qryClosed
    Left = 312
    Top = 264
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 896
    Top = 496
  end
end
