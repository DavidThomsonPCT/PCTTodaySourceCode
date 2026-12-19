object frmLateChangeJobs: TfrmLateChangeJobs
  Left = 0
  Top = 0
  Caption = 'Late Change Jobs'
  ClientHeight = 374
  ClientWidth = 964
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
    Width = 964
    Height = 333
    Align = alClient
    TabOrder = 0
    ExplicitTop = 144
    ExplicitHeight = 230
    object tv: TcxGridDBTableView
      OnEditing = tvEditing
      DataController.DataSource = dsLateChanges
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
        Width = 50
      end
      object tvContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 110
      end
      object tvProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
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
        Width = 65
      end
      object tvGarageLocation: TcxGridDBColumn
        Caption = 'Garage Loc.'
        DataBinding.FieldName = 'GarageLocation'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvFinalizedStage: TcxGridDBColumn
        Caption = 'Stage'
        DataBinding.FieldName = 'FinalizedStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvLateChangeStatus: TcxGridDBColumn
        Caption = 'Late Change Status'
        DataBinding.FieldName = 'LateChangeStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvLateChangeCategoryID: TcxGridDBColumn
        Caption = 'Late Change Category ID'
        DataBinding.FieldName = 'LateChangeCategoryID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvLateChangeCategory: TcxGridDBColumn
        Caption = 'Late Change Category'
        DataBinding.FieldName = 'LateChangeCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
    end
    object lv: TcxGridLevel
      GridView = tv
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 964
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
  object qryLateChanges: TFDQuery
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
      #9',CASE '
      #9#9'WHEN PD.LateChangeRequestDate IS NOT NULL'
      #9#9#9'AND PD.LateChangeCompleteDate IS NULL'
      #9#9#9'THEN '#39'0 - Changes Needed'#39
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
      #9#9'ELSE '#39'No Stage'#39
      #9#9'END AS FinalizedStage'
      #9',CASE '
      
        #9#9'WHEN PD.LateChangeRequestDate IS NOT NULL AND PD.LateChangeCom' +
        'pleteDate IS NULL THEN '#39'Changes Needed'#39
      #9#9'WHEN PD.LateChangeCompleteDate IS NOT NULL THEN '#39'Complete'#39
      #9#9'ELSE NULL'
      #9#9'END AS LateChangeStatus'
      #9',PD.LateChangeCategoryID'
      #9',LCC.Description AS LateChangeCategory'
      'FROM PCJobData JD'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'INNER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'INNER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      
        #9'LEFT OUTER JOIN ProjectPlans PP ON PP.ProjectID = JD.ProjectID ' +
        'AND PP.ID = PD.PlanID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      
        #9'LEFT OUTER JOIN LateChangeCategories LCC ON LCC.ID = PD.LateCha' +
        'ngeCategoryID'
      'WHERE P.STATUS = '#39'Active'#39
      #9'AND JD.Sales_Initial = '#39'PD'#39
      #9'AND CTL.bidresultdate IS NULL'
      #9'AND CTL.Lost_Sales_Date IS NULL'
      #9'AND PD.LateChangeRequestDate IS NOT NULL'
      #9'AND PD.LateChangeCompleteDate IS NULL')
    Left = 80
    Top = 136
  end
  object dsLateChanges: TDataSource
    DataSet = qryLateChanges
    Left = 112
    Top = 136
  end
end
