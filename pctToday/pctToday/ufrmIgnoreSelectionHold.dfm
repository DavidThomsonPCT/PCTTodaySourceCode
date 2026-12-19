object frmIgnoreSelectionHold: TfrmIgnoreSelectionHold
  Left = 0
  Top = 0
  Caption = 'Ignore Selection Hold'
  ClientHeight = 557
  ClientWidth = 938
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
    Width = 938
    Height = 516
    Align = alClient
    TabOrder = 0
    ExplicitTop = 72
    ExplicitHeight = 485
    object tv: TcxGridDBTableView
      OnEditing = tvEditing
      DataController.DataSource = dsIgnoreHold
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvJobNum
        end>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmSalesDashBoard.styOdd
      OnCustomDrawColumnHeader = tvCustomDrawColumnHeader
      object tvJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 22
      end
      object tvOrderProcessingPM: TcxGridDBColumn
        Caption = 'Order Processing PM'
        DataBinding.FieldName = 'OrderProcessingPM'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvLot_Num: TcxGridDBColumn
        Caption = 'Lot #'
        DataBinding.FieldName = 'Lot_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvArchitecturalLayout: TcxGridDBColumn
        Caption = 'Arc. Layout'
        DataBinding.FieldName = 'ArchitecturalLayout'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvFinal_Field_Measure: TcxGridDBColumn
        Caption = 'Final Field Measure'
        DataBinding.FieldName = 'Final_Field_Measure'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSiteConcernsComplete: TcxGridDBColumn
        Caption = 'Site Concerns Complete'
        DataBinding.FieldName = 'SiteConcernsComplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSelectionsStage: TcxGridDBColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'SelectionsStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 175
      end
    end
    object lv: TcxGridLevel
      GridView = tv
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 938
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitTop = 8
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
  object qryIgnoreHold: TFDQuery
    Connection = dmSalesDashBoard.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT JD.ID AS JobID'
      #9',JD.pd_pctPM AS OrderProcessingPM'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',P.ProjectName'
      #9',JD.Lot_Num'
      #9',PP.[Plan]'
      #9',PD.ArchitecturalLayout'
      #9',JD.Final_Field_Measure'
      
        #9',CASE WHEN JD.Site_Issues_Sent IS NOT NULL THEN JD.Site_Issues_' +
        'Sent ELSE PD.NoSiteIssuesDate END AS SiteConcernsComplete'
      #9',CASE '
      #9#9'WHEN (CASE '
      
        #9#9#9#9'WHEN PD.LateChangeRequestDate IS NOT NULL AND PD.LateChangeC' +
        'ompleteDate IS NULL THEN '#39'Changes Needed'#39
      #9#9#9#9'WHEN PD.LateChangeCompleteDate IS NOT NULL THEN '#39'Complete'#39
      
        #9#9#9' ELSE NULL END) = '#39'Changes Needed'#39' THEN (SELECT Description F' +
        'ROM [dbo].[SelectionsStage] WHERE ID = 1)'
      
        #9#9'WHEN JD.Shipped IS NOT NULL THEN (SELECT Description FROM [dbo' +
        '].[SelectionsStage] WHERE ID = 12)'
      
        #9#9'WHEN JD.Finalized_Sales IS NOT NULL THEN (SELECT Description F' +
        'ROM [dbo].[SelectionsStage] WHERE ID = 11)'
      
        #9#9'WHEN JD.Green_Folder_Completed IS NOT NULL THEN (SELECT Descri' +
        'ption FROM [dbo].[SelectionsStage] WHERE ID = 10)'
      
        #9#9'WHEN JD.Final_Field_Measure IS NOT NULL AND JD.pd_POApproval I' +
        'S NOT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage]' +
        ' WHERE ID = 9)'#9#9#9
      
        #9#9'WHEN JD.pd_POApproval IS NOT NULL THEN (SELECT Description FRO' +
        'M [dbo].[SelectionsStage] WHERE ID = 8)'
      
        #9#9'WHEN JD.pd_CustomerApproval IS NOT NULL THEN (SELECT Descripti' +
        'on FROM [dbo].[SelectionsStage] WHERE ID = 7)'
      
        #9#9'WHEN JD.pd_SelectionsAuth IS NOT NULL THEN (SELECT Description' +
        ' FROM [dbo].[SelectionsStage] WHERE ID = 6)'
      
        #9#9'WHEN JD.pd_ProposalSent IS NOT NULL THEN (SELECT Description F' +
        'ROM [dbo].[SelectionsStage] WHERE ID = 5)'
      
        #9#9'WHEN JD.pd_BuyerNotification IS NOT NULL THEN (SELECT Descript' +
        'ion FROM [dbo].[SelectionsStage] WHERE ID = 4)'
      
        #9#9'WHEN PD.SalesReleaseDate IS NOT NULL THEN (SELECT Description ' +
        'FROM [dbo].[SelectionsStage] WHERE ID = 3)'
      
        #9' ELSE (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID' +
        ' = 2)'
      #9' END AS SelectionsStage'
      'FROM PCJobData JD'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'INNER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9'INNER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      
        #9'LEFT OUTER JOIN ProjectPlans PP ON PP.ProjectID = JD.ProjectID ' +
        'AND PP.ID = PD.PlanID'
      'WHERE ((P.Status = '#39'Active'#39') '
      #9'AND (JD.Sales_Initial = '#39'PD'#39') '
      #9'AND (JD.Approved_Sales IS NOT NULL) '
      #9'AND (CTL.bidresultdate IS NULL) '
      #9'AND (CTL.Lost_Sales_Date IS NULL) OR'
      #9'(JD.Sales_Initial = '#39'PD'#39') '
      #9'AND (JD.Approved_Sales IS NOT NULL) '
      #9'AND (CTL.bidresultdate IS NULL) '
      #9'AND (CTL.Lost_Sales_Date IS NULL) '
      #9'AND (JD.Shipped >= '#39'1/1/14'#39'))'
      #9'AND CASE WHEN PD.IgnoreSelectionHold = 1'
      
        #9#9#9'AND JD.pd_POApproval IS NULL THEN '#39'Ignore Selection Hold'#39' ELS' +
        'E CASE WHEN JD.pd_SelectionHold = '#39'Complete'#39' THEN JD.pd_Selectio' +
        'nHold WHEN JD.Shipped IS NULL'
      #9#9#9#9#9'AND JD.pd_POApproval IS NULL'
      
        #9#9#9#9#9'AND JD.Committed_Delivery_Date < DATEADD(ww, P.SelectionHol' +
        'dWeeks, GETDATE())'
      #9#9#9#9#9'AND JD.PART NOT LIKE '#39'%R%'#39' THEN '#39'Selection Hold'#39' END '
      #9' END = '#39'Ignore Selection Hold'#39
      #9' AND CASE '
      
        #9#9'WHEN PD.LateChangeRequestDate IS NOT NULL AND PD.LateChangeCom' +
        'pleteDate IS NULL THEN '#39'0 - Changes Needed'#39
      #9#9'WHEN JD.Shipped IS NOT NULL THEN '#39'7 - Shipped'#39
      #9#9'WHEN JD.Finalized_Sales IS NOT NULL THEN '#39'6 - Manufacturing'#39
      
        #9#9'WHEN JD.Green_Folder_Completed IS NOT NULL THEN '#39'5 - Green Fol' +
        'der Complete'#39
      
        #9#9'WHEN JD.Final_Field_Measure IS NOT NULL AND JD.pd_POApproval I' +
        'S NOT NULL THEN '#39'4 - Order Processing'#39
      
        #9#9'WHEN JD.Final_Field_Measure IS NULL AND JD.pd_POApproval IS NO' +
        'T NULL THEN '#39'3 - Selections Complete'#39
      
        #9#9'WHEN JD.pd_ConstructionReleaseDate IS NOT NULL THEN '#39'2 - Relea' +
        'sed'#39
      
        #9#9'WHEN JD.pd_ConstructionReleaseDate IS NULL THEN '#39'1 - Unrelease' +
        'd'#39
      #9'ELSE '#39'No Stage'#39' END <> '#39'7 - Shipped'#39
      #9'AND CASE WHEN PD.IgnoreSelectionHold = 1'
      
        #9#9#9'AND JD.pd_POApproval IS NULL THEN '#39'Ignore Selection Hold'#39' ELS' +
        'E CASE WHEN JD.pd_SelectionHold = '#39'Complete'#39' THEN JD.pd_Selectio' +
        'nHold WHEN JD.Shipped IS NULL'
      #9#9#9#9#9'AND JD.pd_POApproval IS NULL'
      
        #9#9#9#9#9'AND JD.Committed_Delivery_Date < DATEADD(ww, P.SelectionHol' +
        'dWeeks, GETDATE())'
      #9#9#9#9#9'AND JD.PART NOT LIKE '#39'%R%'#39' THEN '#39'Selection Hold'#39' END '
      #9' END NOT IN ('#39'Complete'#39','#39#39')')
    Left = 72
    Top = 144
  end
  object dsIgnoreHold: TDataSource
    DataSet = qryIgnoreHold
    Left = 72
    Top = 208
  end
end
