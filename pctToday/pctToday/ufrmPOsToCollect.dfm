object frmPOsToCollect: TfrmPOsToCollect
  Left = 0
  Top = 0
  Caption = 'POs To Collect'
  ClientHeight = 620
  ClientWidth = 945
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
    Width = 945
    Height = 579
    Align = alClient
    TabOrder = 0
    ExplicitTop = 136
    ExplicitHeight = 484
    object tv: TcxGridDBTableView
      OnEditing = tvEditing
      DataController.DataSource = dsToCollect
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvJobNum
        end
        item
          Format = ',0.0'
          Kind = skSum
          Position = spFooter
          Column = tvPMTaskHours
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFinalized_Sales_Amount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvJobNum
        end
        item
          Format = ',0.0'
          Kind = skSum
          Column = tvPMTaskHours
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFinalized_Sales_Amount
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
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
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
      object tvContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 120
      end
      object tvOrderProcessingPM: TcxGridDBColumn
        Caption = 'Order Processing PM'
        DataBinding.FieldName = 'OrderProcessingPM'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPMTaskHours: TcxGridDBColumn
        Caption = 'PM Task Hours'
        DataBinding.FieldName = 'PMTaskHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0;(,0.0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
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
      object tvGarageLocation: TcxGridDBColumn
        Caption = 'Garage Loc.'
        DataBinding.FieldName = 'GarageLocation'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Finalized Sales Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvFinalizedStage: TcxGridDBColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'FinalizedStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvSelectionsComplete: TcxGridDBColumn
        Caption = 'Selections Complete'
        DataBinding.FieldName = 'SelectionsComplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPOPostedCOmplete: TcxGridDBColumn
        Caption = 'PO Posted Complete'
        DataBinding.FieldName = 'POPostedCOmplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
    end
    object lv: TcxGridLevel
      GridView = tv
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 945
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitLeft = 7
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
  object qryToCollect: TFDQuery
    Connection = dmSalesDashBoard.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'
      #9'JD.ID As JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',C.Name AS Contractor'
      #9',P.ProjectName'
      #9',JD.Lot_Num'
      #9',PP.[Plan]'
      #9',PD.ArchitecturalLayout'
      #9',PD.GarageLocation'
      #9',JD.Finalized_Sales_Amount'
      #9',CASE '
      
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
      #9'ELSE '#39'No Stage'#39' END AS FinalizedStage'
      #9',JD.pd_pctPM AS OrderProcessingPM'
      #9',PD.SelectionsComplete'
      #9',pd_POApproval AS POPostedCOmplete'
      #9',TASK.PMTaskHours'
      'FROM PCJobData JD'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'INNER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'INNER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      
        #9'LEFT OUTER JOIN ProjectPlans PP ON PP.ProjectID = JD.ProjectID ' +
        'AND PP.ID = PD.PlanID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN'
      
        '    (SELECT CASE WHEN TIM.JobID = 0 THEN TIM.ProjectID ELSE TIM.' +
        'JobID END AS JobID'
      
        #9#9#9',SUM(CASE WHEN TAS.DepartmentID = 1 THEN TIM.TimeOnTask END) ' +
        'AS PMTaskHours'
      
        #9#9#9',SUM(CASE WHEN TAS.DepartmentID = 2 THEN TIM.TimeOnTask END) ' +
        'AS SMTaskHours'
      #9#9#9',SUM(TIM.TimeOnTask) AS TotalTaskHours'
      #9#9' FROM TimeTracking TIM'
      #9#9#9'INNER JOIN TimeTasks TAS ON TAS.ID = TIM.TaskID'
      
        #9#9' GROUP BY CASE WHEN TIM.JobID = 0 THEN TIM.ProjectID ELSE JobI' +
        'D END) TASK ON CASE WHEN TASK.JobID = 0 THEN JD.ProjectID ELSE T' +
        'ASK.JobID END = JD.ID'
      'WHERE ((P.Status = '#39'Active'#39') '
      #9'AND (JD.Sales_Initial = '#39'PD'#39') '
      #9'AND (JD.Approved_Sales IS NOT NULL) '
      #9'AND (CTL.bidresultdate IS NULL) '
      #9'AND (CTL.Lost_Sales_Date IS NULL) OR'
      #9'(JD.Sales_Initial = '#39'PD%'#39') '
      #9'AND (JD.Approved_Sales IS NOT NULL) '
      #9'AND (CTL.bidresultdate IS NULL) '
      #9'AND (CTL.Lost_Sales_Date IS NULL)'
      #9'AND (JD.Shipped >= '#39'1/1/22'#39'))'
      #9'AND PD.SelectionsComplete IS NOT NULL'
      #9'AND pd_POApproval IS NULL')
    Left = 184
    Top = 136
  end
  object dsToCollect: TDataSource
    DataSet = qryToCollect
    Left = 184
    Top = 192
  end
end
