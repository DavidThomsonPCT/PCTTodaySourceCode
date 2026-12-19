object frmProductionUnassignedErrors: TfrmProductionUnassignedErrors
  Left = 0
  Top = 0
  Caption = 'Production Unassigned Errors'
  ClientHeight = 679
  ClientWidth = 1831
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1831
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1804
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 336
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmProjectTimeline.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdErrors
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdErrors
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 86
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdErrors
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 125
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdErrors
      end
      object ToolButton2: TToolButton
        Left = 164
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object btnExportToExcel: TToolButton
        Left = 172
        Top = 0
        Hint = 'Export To Excel'
        Caption = 'Excel'
        ImageIndex = 11
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExportToExcelClick
      end
    end
  end
  object grdErrors: TcxGrid
    Left = 0
    Top = 41
    Width = 1831
    Height = 638
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 1804
    object tvErrors: TcxGridDBTableView
      OnDblClick = tvErrorsDblClick
      OnEditing = tvErrorsEditing
      DataController.DataSource = dsErrors
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ErrorID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvErrorsErrorID
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvErrorsErrorID
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProdSchedule.styOddRow
      OnCustomDrawColumnHeader = tvErrorsCustomDrawColumnHeader
      object tvErrorsErrorID: TcxGridDBColumn
        Caption = 'Error #'
        DataBinding.FieldName = 'ErrorID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvErrorsJobID: TcxGridDBColumn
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
      object tvErrorsJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvErrorsPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvErrorsLotNum: TcxGridDBColumn
        Caption = 'Lot #'
        DataBinding.FieldName = 'Lot_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvErrorsWONum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'WONum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvErrorsContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvErrorsProjectName: TcxGridDBColumn
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvErrorsSales_Initial: TcxGridDBColumn
        Caption = 'Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvErrorsDepartment: TcxGridDBColumn
        Caption = 'Main Department'
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvErrorsSubDepartment: TcxGridDBColumn
        Caption = 'Sub Department'
        DataBinding.FieldName = 'SubDepartment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvErrorsErrorComments: TcxGridDBColumn
        Caption = 'Error Comments'
        DataBinding.FieldName = 'ErrorComments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvErrorsActionTaken: TcxGridDBColumn
        Caption = 'Action Taken'
        DataBinding.FieldName = 'ActionTaken'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvErrorsErrorCost: TcxGridDBColumn
        Caption = 'Error Cost'
        DataBinding.FieldName = 'ErrorCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvErrorsMainItem: TcxGridDBColumn
        Caption = 'Main Item'
        DataBinding.FieldName = 'MainItem'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvErrorsMainError: TcxGridDBColumn
        Caption = 'Main Error'
        DataBinding.FieldName = 'MainError'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvErrorsLoginDate: TcxGridDBColumn
        Caption = 'Login Date'
        DataBinding.FieldName = 'LoginDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvErrorsErrorEntryCompleteDate: TcxGridDBColumn
        Caption = 'Error Entry Complete Date'
        DataBinding.FieldName = 'ErrorEntryCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvErrorsDaysLoggedToEntryComplete: TcxGridDBColumn
        Caption = 'Days from Login to Entry Comp.'
        DataBinding.FieldName = 'DaysLoggedToEntryComplete'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
    end
    object lvErrors: TcxGridLevel
      GridView = tvErrors
    end
  end
  object qryErrors: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'CE.ErrorID'#13#10#9',JD.ID AS JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10 +
      #9',CE.Wonum AS WONum'#13#10#9',C.Name AS Contractor'#13#10#9',P.ProjectName'#13#10#9',' +
      'JD.Sales_Initial'#13#10#9',D.Description AS Department'#13#10#9',S.Description' +
      ' AS SubDepartment'#13#10#9',CE.ErrorComments'#13#10#9',CE.ActionTaken'#13#10#9',CE.Er' +
      'rorCost'#13#10#9',CE.MainItem AS MainItemID'#13#10#9',CE.MainError AS MainErro' +
      'rID'#13#10#9',EI.Description AS MainItem'#13#10#9',EM.Description AS MainError' +
      #13#10#9',CE.LoginDate'#13#10#9',CE.ErrorEntryCompleteDate'#13#10#9',DATEDIFF(dd,CE.' +
      'LoginDate,CE.ErrorEntryCompleteDate) AS DaysLoggedToEntryComplet' +
      'e'#13#10#9',JD.Lot_Num'#13#10'FROM CompanyErrors CE'#13#10#9'LEFT OUTER JOIN PCJobDa' +
      'ta JD ON JD.ID = CE.pcJobDataID'#13#10#9'LEFT OUTER JOIN Contractor C O' +
      'N C.ID = JD.ContractorID'#13#10#9'LEFT OUTER JOIN ProductProjects P ON ' +
      'P.ID = JD.ProjectID'#13#10#9'LEFT OUTER JOIN ErrorDepartments D ON D.De' +
      'ptID = CE.MainDept'#13#10#9'LEFT OUTER JOIN ErrorSubDepartments S ON S.' +
      'DeptID = CE.MainDept AND S.SubDeptID = CE.SubDept'#13#10#9'LEFT OUTER J' +
      'OIN dbo.ErrorsMain AS EM ON EM.MainErrorID = CE.MainError'#13#10#9'LEFT' +
      ' OUTER JOIN dbo.ErrorItems AS EI ON EI.ItemID = CE.MainItem'#13#10'WHE' +
      'RE MainDept = 15'#13#10'--'#9'AND SubDept IS NULL'#13#10#9'AND ErrorEntryComplet' +
      'eDate BETWEEN DATEADD(dd,-365,GETDATE()) AND GETDATE()'#13#10
    Parameters = <>
    Left = 504
    Top = 328
  end
  object dsErrors: TDataSource
    DataSet = qryErrors
    Left = 504
    Top = 384
  end
  object SaveDialog1: TSaveDialog
    Left = 216
    Top = 280
  end
end
