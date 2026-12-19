object frmEngineeringErrorAudit: TfrmEngineeringErrorAudit
  Left = 0
  Top = 0
  Caption = 'Engineering Error  Audit'
  ClientHeight = 703
  ClientWidth = 859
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
    Width = 859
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
    Width = 859
    Height = 662
    Align = alClient
    TabOrder = 1
    object tvAudit: TcxGridDBTableView
      DataController.DataSource = dsErrorAudit
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ErrorID'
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
        Width = 237
      end
      object tvAuditJob_Name: TcxGridDBColumn
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 185
      end
      object tvAuditErrorID: TcxGridDBColumn
        Caption = 'Error #'
        DataBinding.FieldName = 'ErrorID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
      end
      object tvAuditSales_Initial: TcxGridDBColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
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
        Width = 80
      end
      object tvAuditAudit: TcxGridDBColumn
        DataBinding.FieldName = 'Audit'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 143
      end
    end
    object lvAudit: TcxGridLevel
      GridView = tvAudit
    end
  end
  object qryErrorAudit: TADODataSet
    Connection = dmSalesEngineering.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      #13#10'SELECT CE.ErrorID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',C.Name AS Contrac' +
      'tor'#13#10#9',JD.Job_Name'#13#10#9',JD.Sales_Initial'#13#10#9',JD.Finalized_Sales'#13#10#9',' +
      #39'Missing Sub Dept'#39' AS Audit'#13#10'FROM CompanyErrors CE'#13#10#9'INNER JOIN ' +
      'PCJobData JD ON JD.ID = CE.pcJobDataID'#13#10#9'LEFT OUTER JOIN Contrac' +
      'tor C ON C.ID = JD.ContractorID'#13#10'WHERE MainDept = 1'#13#10#9'AND ISNULL' +
      '(SubDept,'#39#39') = '#39#39#13#10#9'AND CE.ErrorEntryCompleteDate >= '#39'01/01/2026' +
      #39#13#10#13#10'UNION ALL'#13#10'SELECT CE.ErrorID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',C.N' +
      'ame AS Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Sales_Initial'#13#10#9',JD.Final' +
      'ized_Sales'#13#10#9','#39'Stage 0 - Pending Reassignment'#39' AS Audit'#13#10'FROM Co' +
      'mpanyErrors CE'#13#10#9'INNER JOIN PCJobData JD ON JD.ID = CE.pcJobData' +
      'ID'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'#13#10'WHE' +
      'RE CE.ErrorStage = '#39' 0 - Pending Reassignment'#39#13#10#9'AND CE.ErrorEnt' +
      'ryCompleteDate >= '#39'01/01/2026'#39#13#10
    Parameters = <>
    Left = 256
    Top = 144
  end
  object dsErrorAudit: TDataSource
    DataSet = qryErrorAudit
    Left = 288
    Top = 144
  end
end
