object frmEngineeringJobAudit: TfrmEngineeringJobAudit
  Left = 0
  Top = 0
  Caption = 'Engineering Job Audit'
  ClientHeight = 547
  ClientWidth = 681
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 681
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 172
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmSalesEngineering.imgList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAudit
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAudit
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
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAudit
      end
      object btnExpandAll: TPCTExpandAll
        Left = 125
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdAudit
      end
      object ToolButton2: TToolButton
        Left = 164
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
    end
  end
  object grdAudit: TcxGrid
    Left = 0
    Top = 41
    Width = 681
    Height = 506
    Align = alClient
    TabOrder = 1
    object tvAudit: TcxGridDBTableView
      OnEditing = tvAuditEditing
      DataController.DataSource = dsJobAudit
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvAuditJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvAuditJobNum
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmSalesEngineering.styOddRow
      OnCustomDrawColumnHeader = tvAuditCustomDrawColumnHeader
      object tvAuditJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvAuditJobNum: TcxGridDBColumn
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
      object tvAuditPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvAuditContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvAuditJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvAuditSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvAuditFinalized_Sales: TcxGridDBColumn
        Caption = 'Finalized Sales'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        HeaderAlignmentHorz = taCenter
        Width = 79
      end
      object tvAuditAudit: TcxGridDBColumn
        DataBinding.FieldName = 'Audit'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
    end
    object lvAudit: TcxGridLevel
      GridView = tvAudit
    end
  end
  object qryJobAudit: TADODataSet
    Connection = dmSalesEngineering.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT JD.ID AS JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',C.Name AS Contr' +
      'actor'#13#10#9',JD.Job_Name'#13#10#9',JD.Sales_Initial'#13#10#9',JD.Finalized_Sales'#13#10 +
      #9','#39'Margin'#39' AS Audit'#13#10'FROM PCJobData JD'#13#10#9'LEFT OUTER JOIN Contrac' +
      'tor C ON C.ID = JD.ContractorID'#13#10#9'LEFT OUTER JOIN JobCosting JC ' +
      'ON JC.ExternalID = JD.ID'#13#10'WHERE JD.Finalized_Sales IS NOT NULL'#13#10 +
      #9'AND JD.Finalized_Sales_Amount > 1000'#13#10#9'AND JD.LF_Size_Final > 0' +
      #13#10#9'AND (JD.SplitPart LIKE '#39'%A%'#39' OR JD.SplitPart = '#39#39')'#13#10#9'AND JD.F' +
      'inalized_Sales >= '#39'01/01/2026'#39#13#10#9'AND JC.JobMargin IS NULL'#13#10#13#10'UNI' +
      'ON ALL'#13#10#13#10'SELECT JD.ID AS JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',C.Nam' +
      'e AS Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Sales_Initial'#13#10#9',JD.Finaliz' +
      'ed_Sales'#13#10#9','#39'Missing Error'#39#13#10'FROM PCJobData JD'#13#10#9'LEFT OUTER JOIN' +
      ' CompanyErrors CE ON CE.pcJobDataID = JD.ID'#13#10#9'LEFT OUTER JOIN Co' +
      'ntractor C ON C.ID = JD.ContractorID'#13#10'WHERE JD.Part LIKE '#39'%R%'#39#13#10 +
      #9'AND CE.ErrorID IS NULL'#13#10#9'AND JD.Shipped IS NOT NULL'#13#10#9'AND JD.Fi' +
      'nalized_Sales >= '#39'01/01/2026'#39
    Parameters = <>
    Left = 256
    Top = 144
  end
  object dsJobAudit: TDataSource
    DataSet = qryJobAudit
    Left = 288
    Top = 144
  end
end
