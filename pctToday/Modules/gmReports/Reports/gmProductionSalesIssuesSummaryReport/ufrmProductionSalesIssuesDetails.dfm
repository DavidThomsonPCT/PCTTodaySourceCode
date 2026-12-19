object frmProductionSalesIssuesDetails: TfrmProductionSalesIssuesDetails
  Left = 0
  Top = 0
  Caption = 'Production Sales Issues Details'
  ClientHeight = 744
  ClientWidth = 1816
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 1816
    Height = 87
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object cxLabel1: TcxLabel
      Left = 42
      Top = 24
      Caption = 'Job #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 74
    end
    object edtJobNum: TcxDBTextEdit
      Left = 80
      Top = 23
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsDetails
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 65
    end
    object cxLabel2: TcxLabel
      Left = 13
      Top = 53
      Caption = 'Contractor'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 74
    end
    object edtContractor: TcxDBTextEdit
      Left = 80
      Top = 52
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsDetails
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 250
    end
    object cxLabel3: TcxLabel
      Left = 342
      Top = 24
      Caption = 'Project Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 418
    end
    object edtProjectName: TcxDBTextEdit
      Left = 424
      Top = 23
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsDetails
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 250
    end
    object cxLabel4: TcxLabel
      Left = 361
      Top = 53
      Caption = 'Job Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 418
    end
    object edtJob_Name: TcxDBTextEdit
      Left = 424
      Top = 52
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsDetails
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 250
    end
    object cxLabel5: TcxLabel
      Left = 767
      Top = 24
      Caption = 'Plan'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 8
      AnchorX = 794
    end
    object edtPlan: TcxDBTextEdit
      Left = 800
      Top = 23
      DataBinding.DataField = 'Plan'
      DataBinding.DataSource = dsDetails
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 65
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 87
    Width = 1816
    Height = 657
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Sales Issues'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdIssues: TcxGrid
      Left = 1
      Top = 24
      Width = 1808
      Height = 626
      Align = alClient
      TabOrder = 0
      object tvIssues: TcxGridDBTableView
        OnEditing = tvIssuesEditing
        DataController.DataSource = dsDetails
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
          end>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProductionSalesIssuesSummaryReport.styOddRow
        OnCustomDrawColumnHeader = tvIssuesCustomDrawColumnHeader
        object tvIssuesJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvIssuesJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvIssuesPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvIssuesBuilder: TcxGridDBColumn
          DataBinding.FieldName = 'Builder'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvIssuesProjectID: TcxGridDBColumn
          DataBinding.FieldName = 'ProjectID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvIssuesProjectName: TcxGridDBColumn
          Caption = 'Project Name'
          DataBinding.FieldName = 'ProjectName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvIssuesPlan: TcxGridDBColumn
          DataBinding.FieldName = 'Plan'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvIssuesElevation: TcxGridDBColumn
          DataBinding.FieldName = 'Elevation'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvIssuesArchitecturalLayout: TcxGridDBColumn
          Caption = 'Arch. Layout'
          DataBinding.FieldName = 'ArchitecturalLayout'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvIssuesGarageLocation: TcxGridDBColumn
          Caption = 'Garage Loc.'
          DataBinding.FieldName = 'GarageLocation'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvIssuesBuildingNumber: TcxGridDBColumn
          Caption = 'Building #'
          DataBinding.FieldName = 'BuildingNumber'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvIssuespd_Release: TcxGridDBColumn
          Caption = 'Release'
          DataBinding.FieldName = 'pd_Release'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvIssuespd_BuildSequence: TcxGridDBColumn
          Caption = 'Build Seq.'
          DataBinding.FieldName = 'pd_BuildSequence'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvIssuesID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvIssuesRoomNum: TcxGridDBColumn
          Caption = 'Room #'
          DataBinding.FieldName = 'RoomNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvIssuesRoomName: TcxGridDBColumn
          Caption = 'Room Name'
          DataBinding.FieldName = 'RoomName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvIssuesIssueLoggedInDate: TcxGridDBColumn
          Caption = 'Issue Login Date'
          DataBinding.FieldName = 'IssueLoggedInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvIssuesIssueLoggedInBy: TcxGridDBColumn
          Caption = 'Issue Login By'
          DataBinding.FieldName = 'IssueLoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvIssuespd_pctPM: TcxGridDBColumn
          Caption = 'Order Processing PM'
          DataBinding.FieldName = 'pd_pctPM'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvIssuesSolutionLoggedInDate: TcxGridDBColumn
          Caption = 'Solution Logined Date'
          DataBinding.FieldName = 'SolutionLoggedInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvIssuesSolutionLoggedInBy: TcxGridDBColumn
          DataBinding.FieldName = 'SolutionLoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvIssuesIssueType: TcxGridDBColumn
          Caption = 'Issue Type'
          DataBinding.FieldName = 'IssueType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvIssuesIssueCategory: TcxGridDBColumn
          Caption = 'Issue Category'
          DataBinding.FieldName = 'IssueCategory'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvIssuesDescription: TcxGridDBColumn
          Caption = 'Issue Description'
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
        object tvIssuesSolution: TcxGridDBColumn
          Caption = 'Issue Solution'
          DataBinding.FieldName = 'Solution'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
        object tvIssuesTaskName: TcxGridDBColumn
          Caption = 'Task Where Issue Occurred'
          DataBinding.FieldName = 'TaskName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
      end
      object lvIssues: TcxGridLevel
        GridView = tvIssues
      end
    end
  end
  object qryDetail: TFDQuery
    Connection = dmProductionSalesIssuesSummaryReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBNUM INT = :JobNum'
      'SELECT JD.ID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',C.Name AS Builder'
      #9',JD.ProjectID'
      #9',P.ProjectName'
      #9',PP.[Plan]'
      #9',JD.Elevation'
      #9',PD.ArchitecturalLayout'
      #9',PD.GarageLocation'
      #9',PD.BuildingNumber'
      #9',JD.pd_Release'
      #9',JD.pd_BuildSequence'
      #9',JD.pd_pctPM'
      ''
      #9',SI.ID'
      #9',SI.IssueType'
      #9',SI.IssueCategory'
      #9',SI.Description'
      #9',SI.Solution'
      #9',SI.IssueLoggedInDate'
      #9',SI.IssueLoggedInBy'
      #9',SI.SolutionLoggedInDate'
      #9',SI.SolutionLoggedInBy'
      #9',SI.RoomNum'
      #9',SI.RoomName'
      #9',SI.TaskID'
      #9',T.Name AS TaskName'
      'FROM PCJobData JD '
      #9'INNER JOIN Sales_Issues SI ON CAST(SI.JobID AS INT) = JD.ID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      
        #9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PD.PlanID AND PP.Pro' +
        'jectID = JD.ProjectID'
      #9'LEFT OUTER JOIN DesEngTasks T ON T.TaskID = SI.TaskID'
      'WHERE JD.JobNum = @JOBNUM')
    Left = 408
    Top = 265
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 63018
      end>
  end
  object dsDetails: TDataSource
    DataSet = qryDetail
    Left = 448
    Top = 265
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdIssues
    PopupMenus = <>
    Left = 760
    Top = 359
  end
end
