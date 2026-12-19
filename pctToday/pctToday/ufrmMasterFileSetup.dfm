object frmMasterFileSetup: TfrmMasterFileSetup
  Left = 0
  Top = 0
  Caption = 'Master File Setup'
  ClientHeight = 492
  ClientWidth = 1000
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object grd: TcxGrid
    Left = 0
    Top = 41
    Width = 1000
    Height = 451
    Align = alClient
    TabOrder = 0
    ExplicitTop = 120
    ExplicitHeight = 372
    object tv: TcxGridDBTableView
      DataController.DataSource = dsMasterFiles
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'PCOID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvNumberOfUnProcessedJobs
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvNumberOfUnProcessedJobs
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmSalesDashBoard.styOdd
      object tvPCOID: TcxGridDBColumn
        Caption = 'PCO ID'
        DataBinding.FieldName = 'PCOID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvBuilderID: TcxGridDBColumn
        Caption = 'Builder ID'
        DataBinding.FieldName = 'BuilderID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProjectID: TcxGridDBColumn
        Caption = 'Project ID'
        DataBinding.FieldName = 'ProjectID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvBuilder: TcxGridDBColumn
        DataBinding.FieldName = 'Builder'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvProjectName: TcxGridDBColumn
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvPCO: TcxGridDBColumn
        Caption = 'PCO - PCO Description'
        DataBinding.FieldName = 'PCO'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 2
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvNumberOfUnProcessedJobs: TcxGridDBColumn
        Caption = '# of UnProcessed Jobs'
        DataBinding.FieldName = 'NumberOfUnProcessedJobs'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvPCOMasterCabinetFileComments: TcxGridDBColumn
        Caption = 'PCO Master Cabinet File Instructions'
        DataBinding.FieldName = 'PCOMasterCabinetFileComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvMasterCabinetFile: TcxGridDBColumn
        Caption = 'Master Cabinet File'
        DataBinding.FieldName = 'MasterCabinetFile'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 129
      end
      object tvMasterCabinetFileComments: TcxGridDBColumn
        Caption = 'Master Cabinet File Status Instructions'
        DataBinding.FieldName = 'MasterCabinetFileComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 170
      end
      object tvMasterCabinetFileLoggedBy: TcxGridDBColumn
        Caption = 'Master Cabinet File Logged By'
        DataBinding.FieldName = 'MasterCabinetFileLoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvMasterCabinetFileLoggedDate: TcxGridDBColumn
        Caption = 'Master Cabinet File Logged Date'
        DataBinding.FieldName = 'MasterCabinetFileLoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvEditsCount: TcxGridDBColumn
        Caption = '# of Edits'
        DataBinding.FieldName = 'EditsCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPCOCompleteDate: TcxGridDBColumn
        Caption = 'PCO Complete Date'
        DataBinding.FieldName = 'PCOCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object lv: TcxGridLevel
      GridView = tv
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1000
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitLeft = 8
    ExplicitTop = 8
    ExplicitWidth = 938
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 86
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmSalesDashBoard.imgList
      TabOrder = 0
      object btnCollapseAll: TPCTCollapseAll
        Left = 0
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
      end
      object btnExpandAll: TPCTExpandAll
        Left = 39
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
      end
      object ToolButton2: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
    end
  end
  object qryMasterFiles: TFDQuery
    Connection = dmSalesDashBoard.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'
      #9'P.ID AS PCOID'
      #9',PP.BuilderID'#9
      #9',PP.ID AS ProjectID'
      ''
      #9',B.Name AS Builder'
      #9',PP.ProjectName'
      
        #9',FORMAT(P.PCONumber,'#39'00'#39') + '#39' - '#39' + P.Description AS PCO --PCO ' +
        '- PCO Description'
      ''
      #9',PLN.[Plan] AS [Plan]'
      #9',PRO.UnProcessed AS NumberOfUnProcessedJobs'
      
        #9',SH.MasterCabinetFileNotes AS PCOMasterCabinetFileComments --PC' +
        'O Master Cabinet File Instructions'
      
        #9','#39'Ver. '#39'+ISNULL(CAST(SH.MasterCabinetFile AS VARCHAR(10)),'#39#39')+'#39 +
        ' - '#39'+ISNULL(PMF.PCOStatus,'#39#39') AS MasterCabinetFile --Master Cabi' +
        'net File'
      
        #9',PMF.CLNotes AS MasterCabinetFileComments --Master Cabinet File' +
        ' Status Instructions'
      #9',PMF.LoggedBy AS MasterCabinetFileLoggedBy'
      #9',PMF.LoggedDate AS MasterCabinetFileLoggedDate'
      #9',(SELECT COUNT(E.ID) '
      #9'  FROM ChangeLog_OptionsPricingPlanEdits E'
      
        #9#9'INNER JOIN ProjectPlansOptionsPricingProgram D ON D.ID = E.Pla' +
        'nsOptionsPricingID AND D.PlanID = PLN.ID'
      
        #9#9'INNER JOIN ProjectOptionsPricingProgram H ON H.ID = D.OptionsP' +
        'ricingID AND H.ProjectID = P.ProjectID) AS EditsCount'
      #9',P.CompleteDate AS PCOCompleteDate'
      'FROM PCOs P'
      
        #9'INNER JOIN PCOProjectStakeHolders SH ON SH.PCOID = P.ID AND SH.' +
        'ProjectID = P.ProjectID'
      #9'INNER JOIN ProductProjects PP ON PP.ID = P.ProjectID'
      #9'INNER JOIN Contractor B ON B.ID = PP.BuilderID'
      #9'LEFT OUTER JOIN ProjectPlans PLN ON PLN.ProjectID = P.ProjectID'
      
        #9'LEFT OUTER JOIN ProjectPlanOverallStatus OVS ON OVS.PCOID = P.I' +
        'D AND OVS.ProjectID = P.ProjectID AND OVS.PlanID = PLN.ID'
      #9'LEFT OUTER JOIN PCOProjectStatus PS ON PS.ID = OVS.PCOStatusID'
      ''
      #9'LEFT OUTER JOIN ('
      
        #9#9'SELECT P.*, S.Description AS PCOStatus, (SELECT TOP 1 Notes FR' +
        'OM ChangeLog_ProjectPlansContractAddendum WHERE PlansContractAdd' +
        'endumID = P.ID ORDER BY ID DESC) AS CLNotes '
      #9#9'FROM ProjectPlansContractAddendum P '
      
        #9#9#9'LEFT OUTER JOIN PCOProjectStatus S ON S.ID = P.PCOStatusID) P' +
        'CA ON PCA.ContractAddendumID = SH.ContractAddendumID AND PCA.Pro' +
        'jectID = P.ProjectID AND PCA.PlanID = PLN.ID'
      ''
      #9'LEFT OUTER JOIN ('
      
        #9#9'SELECT P.*, S.Description AS PCOStatus, (SELECT TOP 1 Notes FR' +
        'OM ChangeLog_ProjectPlansMasterCabinetFile WHERE PlansMasterCabi' +
        'netFileID = P.ID ORDER BY ID DESC) AS CLNotes '
      #9#9'FROM ProjectPlansMasterCabinetFile P '
      
        #9#9#9'LEFT OUTER JOIN PCOProjectStatus S ON S.ID = P.PCOStatusID) P' +
        'MF ON PMF.MasterCabinetFileID = SH.MasterCabinetFileID AND PMF.P' +
        'rojectID = P.ProjectID AND PMF.PlanID = PLN.ID'
      ''
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT PD.PCOID, PD.PlanID, COUNT(JD.ID) AS Assigned'
      
        #9#9#9',SUM(ISNULL(CASE WHEN JD.Finalized_Sales IS NULL THEN 1 END,0' +
        ')) AS UnProcessed'
      
        #9#9#9',SUM(ISNULL(CASE WHEN JD.Finalized_Sales IS NOT NULL THEN 1 E' +
        'ND,0)) AS Processed'
      #9#9'FROM PCJobData JD'
      #9#9#9'INNER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9#9'WHERE JD.Part IN ('#39#39', '#39'A'#39')'
      
        #9#9'GROUP BY PD.PCOID, PD.PlanID) PRO ON PRO.PCOID = P.ID AND PRO.' +
        'PlanID = PLN.ID'
      'WHERE P.CompleteDate IS NULL'
      #9'AND PCA.CancelledDate IS NULL '
      #9'AND ISNULL(PMF.PCOStatus,'#39#39')  LIKE '#39'%Request%'#39)
    Left = 88
    Top = 128
  end
  object dsMasterFiles: TDataSource
    DataSet = qryMasterFiles
    Left = 120
    Top = 128
  end
end
