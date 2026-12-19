inherited frmMasterCabinetFileEdits: TfrmMasterCabinetFileEdits
  Left = 2104
  Top = 53
  Caption = 'Master Cabinet File Edits'
  ClientHeight = 825
  ClientWidth = 1746
  Menu = MainMenu1
  Position = poOwnerFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 806
    Width = 1746
  end
  object grdEdits: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 1746
    Height = 765
    Align = alClient
    TabOrder = 1
    object tvEdits: TcxGridDBTableView
      OnDblClick = tvEditsDblClick
      OnEditing = tvEditsEditing
      DataController.DataSource = dsEdits
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvEditsBuilder
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvEditsBuilder
        end
        item
          Format = ',0'
          Kind = skSum
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmMasterCabinetFileEdits.styOddRow
      OnCustomDrawColumnHeader = tvEditsCustomDrawColumnHeader
      object tvEditsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvEditsMasterCabinetFileID: TcxGridDBColumn
        Caption = 'Master Cabinet File ID'
        DataBinding.FieldName = 'MasterCabinetFileID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        Width = 55
      end
      object tvEditsStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvEditsBuilder: TcxGridDBColumn
        DataBinding.FieldName = 'Builder'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvEditsProjectName: TcxGridDBColumn
        Caption = 'Project'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvEditsVersion: TcxGridDBColumn
        Caption = 'Maste File Version'
        DataBinding.FieldName = 'Version'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvEditsMasterFileOverallStatus: TcxGridDBColumn
        Caption = 'Master File Overall Status'
        DataBinding.FieldName = 'MasterFileOverallStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvEditsCategory: TcxGridDBColumn
        DataBinding.FieldName = 'Category'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvEditsDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvEditsNumberOfPlanAffected: TcxGridDBColumn
        Caption = '# of Plans Affected'
        DataBinding.FieldName = 'NumberOfPlanAffected'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvEditsNumberOfLotsAffected: TcxGridDBColumn
        Caption = '# of Lots Affected'
        DataBinding.FieldName = 'NumberOfLotsAffected'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvEditsJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvEditsJobNum: TcxGridDBColumn
        Caption = 'Job# Initiated From'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvEditsLayout: TcxGridDBColumn
        Caption = 'Layouts'
        DataBinding.FieldName = 'Layout'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvEditsWalls: TcxGridDBColumn
        DataBinding.FieldName = 'Walls'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvEditsCabinets: TcxGridDBColumn
        DataBinding.FieldName = 'Cabinets'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvEditsDrawingNotes: TcxGridDBColumn
        Caption = 'Drawing Notes'
        DataBinding.FieldName = 'DrawingNotes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvEditsPriority: TcxGridDBColumn
        DataBinding.FieldName = 'Priority'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Styles.OnGetContentStyle = tvEditsPriorityStylesGetContentStyle
        Width = 80
      end
      object tvEditsLoggedBy: TcxGridDBColumn
        Caption = 'Submitted By'
        DataBinding.FieldName = 'LoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvEditsLoggedDate: TcxGridDBColumn
        Caption = 'Submitted Date'
        DataBinding.FieldName = 'LoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SaveTime = False
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 65
      end
      object tvEditsCancelledDate: TcxGridDBColumn
        Caption = 'Cancelled Date'
        DataBinding.FieldName = 'CancelledDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        Properties.SaveTime = False
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvEditsCompletedDate: TcxGridDBColumn
        Caption = 'Completed Date'
        DataBinding.FieldName = 'CompletedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
    end
    object lvEdits: TcxGridLevel
      GridView = tvEdits
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1746
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 211
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmMasterCabinetFileEdits.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdEdits
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdEdits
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
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdEdits
      end
      object btnExpandAll: TPCTExpandAll
        Left = 125
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdEdits
      end
      object ToolButton2: TToolButton
        Left = 164
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object btnExcel: TToolButton
        Left = 172
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 11
        OnClick = btnExcelClick
      end
    end
    object btnJobSearch: TcxButton
      Left = 272
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Job Search'
      TabOrder = 1
      OnClick = btnJobSearchClick
    end
    object btnHowTo: TcxButton
      Left = 1568
      Top = 9
      Width = 75
      Height = 25
      Caption = 'How To'
      TabOrder = 2
      OnClick = btnHowToClick
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 434
    Top = 65532
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 471
    Top = 65532
  end
  inherited tmrCheckUpdate: TTimer
    Left = 398
    Top = 65532
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 507
    Top = 65532
  end
  object dsEdits: TDataSource
    DataSet = qryEdits
    Left = 112
    Top = 352
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 80
    Top = 104
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 544
    Top = 65532
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdEdits
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Perint P F Ls')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45287.601956111110000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 224
    Top = 200
  end
  object qryEdits: TFDQuery
    Connection = dmMasterCabinetFileEdits.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT E.ID'
      #9',E.MasterCabinetFileID'
      #9',E.JobID'
      #9',E.Description'
      #9',CASE '
      
        #9#9'WHEN ISNULL(E.[Standard],0) = 1 AND ISNULL(E.[Reverse],0) = 1 ' +
        'THEN '#39'Standard / Reverse'#39
      #9#9'WHEN ISNULL(E.[Standard],0) = 1 THEN '#39'Standard'#39
      #9#9'WHEN ISNULL(E.[Reverse],0) = 1 THEN '#39'Reverse'#39
      #9'END AS Layout'
      
        #9',CASE WHEN ISNULL(E.Walls,0) = 1 THEN '#39'Yes'#39' ELSE '#39'No'#39' END AS Wa' +
        'lls'
      
        #9',CASE WHEN ISNULL(E.Cabinets,0) = 1 THEN '#39'Yes'#39' ELSE '#39'No'#39' END AS' +
        ' Cabinets'
      
        #9',CASE WHEN ISNULL(E.DrawingNotes,0) = 1 THEN '#39'Yes'#39' ELSE '#39'No'#39' EN' +
        'D AS DrawingNotes'
      #9',E.LoggedBy'
      #9',E.LoggedDate'
      #9',E.CancelledDate'
      #9',E.CompletedDate'
      #9',CASE '
      #9#9'WHEN E.CancelledDate IS NOT NULL THEN '#39'3 Cancelled'#39
      #9#9'WHEN E.CompletedDate IS NOT NULL THEN '#39'2 Complete'#39
      #9#9'ELSE '#39'1 Requested'#39
      #9' END AS Stage'
      #9',E.Priority'
      #9',P.ProjectName'
      #9',C.Name AS Builder'
      #9',MCF.[Version]'
      #9',S.Description AS MasterFileOverallStatus'
      
        #9',(SELECT COUNT(PlanID) FROM MasterCabinetFileEditPlans EP WHERE' +
        ' EP.EditID = E.ID) AS NumberOfPlanAffected'
      #9',(SELECT COUNT(PD.JobID) '
      #9'  FROM MasterCabinetFileEditPlans P'
      #9#9#9'INNER JOIN PCProductionData PD ON PD.PlanID = P.PlanID '
      
        #9#9#9'INNER JOIN PCOProjectStakeHolders SH ON SH.PCOID = PD.PCOID A' +
        'ND SH.MasterCabinetFileID = MCFP.MasterCabinetFileID'
      #9#9'WHERE P.EditID = E.ID) AS NumberOfLotsAffected'
      #9',JD.JobNum'
      #9',CT.Description AS Category'
      'FROM MasterCabinetFileEdits E'
      
        #9'INNER JOIN ProjectMasterCabinetFile MCF ON MCF.ID = E.MasterCab' +
        'inetFileID'
      
        #9'INNER JOIN (SELECT DISTINCT MasterCabinetFileID, ProjectID FROM' +
        ' ProjectPlansMasterCabinetFile) MCFP ON MCFP.MasterCabinetFileID' +
        ' = E.MasterCabinetFileID'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = MCFP.ProjectID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      #9'LEFT OUTER JOIN PCOProjectStatus S ON S.ID = MCF.PCOStatusID'
      
        #9'LEFT OUTER JOIN (SELECT ID,JobNum, Part FROM PCJobData) JD ON J' +
        'D.ID = E.JobID'
      
        ' '#9'LEFT OUTER JOIN MasterCabinetFileEditCategories CT ON CT.ID = ' +
        'E.CategoryID')
    Left = 112
    Top = 296
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdEdits
    PopupMenus = <>
    Left = 584
    Top = 65529
  end
  object MainMenu1: TMainMenu
    Left = 368
    Top = 224
    object Modules1: TMenuItem
      Caption = 'Modules'
      object MasterFileEditCategories1: TMenuItem
        Caption = 'Master File Edit Categories'
        OnClick = MasterFileEditCategories1Click
      end
    end
  end
  object qryGetHowToLink: TFDQuery
    Connection = dmMasterCabinetFileEdits.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvLockWait]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT [Value]'
      'FROM SystemValues'
      'WHERE Name = '#39'MasterCabinetFileEditsHowTo'#39)
    Left = 1528
    Top = 168
  end
end
