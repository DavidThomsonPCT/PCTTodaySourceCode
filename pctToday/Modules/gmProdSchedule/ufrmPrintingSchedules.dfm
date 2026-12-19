object frmPrintingSchedules: TfrmPrintingSchedules
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsNone
  Caption = 'Printing Schedules'
  ClientHeight = 498
  ClientWidth = 1045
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
    Width = 1045
    Height = 498
    Align = alClient
    Caption = 'Printing PDF'#39's.... Please Wait.'
    TabOrder = 0
    ExplicitWidth = 1028
  end
  object grdReport: TcxGrid
    Left = 0
    Top = 0
    Width = 1045
    Height = 498
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 1028
    object tvReport: TcxGridDBTableView
      DataController.DataSource = dsSchedules
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvReportJobNum
        end>
      DataController.OnCompare = tvReportDataControllerCompare
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = styOdd
      object tvReportBuilderID: TcxGridDBColumn
        DataBinding.FieldName = 'BuilderID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportBuilder: TcxGridDBColumn
        DataBinding.FieldName = 'Builder'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportJobNum: TcxGridDBColumn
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
      object tvReportProjectID: TcxGridDBColumn
        DataBinding.FieldName = 'ProjectID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvReportRole_JobSuper: TcxGridDBColumn
        Caption = 'Role Job Super ID'
        DataBinding.FieldName = 'Role_JobSuper'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportJobSuper: TcxGridDBColumn
        Caption = 'Job Super'
        DataBinding.FieldName = 'JobSuper'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 75
      end
      object tvReportLot_Num: TcxGridDBColumn
        Caption = 'Lot #'
        DataBinding.FieldName = 'Lot_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 44
      end
      object tvReportRelease: TcxGridDBColumn
        Caption = 'Release'
        DataBinding.FieldName = 'pd_Release'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportBuildSequence: TcxGridDBColumn
        Caption = 'Build Sequence'
        DataBinding.FieldName = 'pd_BuildSequence'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 76
      end
      object tvReportBuildingNumber: TcxGridDBColumn
        Caption = 'Building #'
        DataBinding.FieldName = 'BuildingNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 74
      end
      object tvReportScheduled_For_Measure: TcxGridDBColumn
        Caption = 'Scheduled For Measure'
        DataBinding.FieldName = 'Scheduled_For_Measure'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportFinal_Field_Measure: TcxGridDBColumn
        Caption = 'Final Field Measure'
        DataBinding.FieldName = 'Final_Field_Measure'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 70
      end
      object tvReportCalcSelectionStatus: TcxGridDBColumn
        Caption = 'Selection Status'
        DataBinding.FieldName = 'CalcSelectionStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvReportCalcSelectionStatusStylesGetContentStyle
        Width = 75
      end
      object tvReportSelectionsComplete: TcxGridDBColumn
        Caption = 'Selections Complete'
        DataBinding.FieldName = 'SelectionsComplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportCabinetSiteReady: TcxGridDBColumn
        Caption = 'Cabinet Site Ready'
        DataBinding.FieldName = 'CabinetSiteReady'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportRevisedCabinetSiteReady: TcxGridDBColumn
        Caption = 'Revised Cabinet Site Ready'
        DataBinding.FieldName = 'RevisedCabinetSiteReady'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportDeliveryDate: TcxGridDBColumn
        Caption = 'Delivery Date'
        DataBinding.FieldName = 'DeliveryDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        OnGetDisplayText = tvReportDeliveryDateGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvReportFieldComments: TcxGridDBColumn
        Caption = 'Field Comments'
        DataBinding.FieldName = 'FieldComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 210
      end
      object tvReportDeliveryStage: TcxGridDBColumn
        Caption = 'Delivery Stage'
        DataBinding.FieldName = 'DeliveryStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object lvReport: TcxGridLevel
      GridView = tvReport
    end
  end
  object qryBuilderProjects: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT '#13#10#9'PP.BuilderID'#13#10#9',JD.ProjectID'#13#10#9',B.Name AS Bui' +
      'lder'#13#10#9',PP.ProjectName'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN customtea' +
      'mlog CTL ON CTL.jobnum = JD.ID'#13#10#9'INNER JOIN ProductProjects AS P' +
      'P ON PP.ID = JD.ProjectID'#13#10#9'INNER JOIN Contractor B ON B.ID = PP' +
      '.BuilderID'#13#10#9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = J' +
      'D.ID'#13#10#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_JobS' +
      'uper'#13#10'WHERE ((JD.Sales_Initial LIKE '#39'PD%'#39')'#13#10#9'AND (JD.Approved_Sa' +
      'les IS NOT NULL)'#13#10#9'AND (JD.Shipped IS NULL)'#13#10#9'AND (CTL.bidresult' +
      'date IS NULL)'#13#10#9'AND (CTL.Lost_Sales_Date IS NULL)'#13#10#9'OR (JD.Sales' +
      '_Initial LIKE '#39'PD%'#39')'#13#10#9'AND (JD.Approved_Sales IS NOT NULL)'#13#10#9'AND' +
      ' (JD.Shipped >= '#39'1/1/14'#39')'#13#10#9'AND (CTL.bidresultdate IS NULL)'#13#10#9'AN' +
      'D (CTL.Lost_Sales_Date IS NULL))'#13#10#9'AND (DATEDIFF(dd,JD.Shipped, ' +
      'GETDATE()) < 365 OR JD.Shipped IS NULL)'#13#10#9'AND CASE '#13#10#9#9'WHEN JD.S' +
      'hipped IS NOT NULL THEN '#39'5 - Delivered'#39' '#13#10#9#9'WHEN JD.Final_Field_' +
      'Measure IS NOT NULL THEN '#39'4 - Scheduled for Delviery'#39' '#13#10#9#9'WHEN J' +
      'D.Final_Field_Measure IS NULL AND JD.Committed_Delivery_Date <= ' +
      '(DATEADD(wk,PP.FieldMeasureEndRange, GETDATE())) THEN '#39'3 - Sched' +
      'uled for Measure'#39' '#13#10#9#9'WHEN JD.pd_ConstructionReleaseDate IS NOT ' +
      'NULL THEN '#39'2 - Released'#39' '#13#10#9#9'WHEN JD.pd_ConstructionReleaseDate ' +
      'IS NULL THEN '#39'1 - Unreleased'#39' '#13#10#9'  ELSE '#39'No Stage'#39' '#13#10#9'  END NOT ' +
      'IN ('#39'5 - Delivered'#39', '#39'1 - Unreleased'#39')'#13#10'ORDER BY '#13#10#9'PP.BuilderID' +
      #13#10#9',JD.ProjectID'#13#10#9',B.Name'#13#10#9',PP.ProjectName'
    Parameters = <>
    Left = 96
    Top = 240
  end
  object dsBuilderProjects: TDataSource
    DataSet = qryBuilderProjects
    Left = 96
    Top = 296
  end
  object qrySchedules: TADODataSet
    Active = True
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @PROJECTID INT = :ProjectID'#13#10'SELECT '#13#10#9'PP.BuilderID'#13#10#9',B' +
      '.Name AS Builder'#13#10#9',JD.ProjectID'#13#10#9',PP.ProjectName'#13#10#9',JD.ID'#13#10#9',J' +
      'D.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Role_JobSuper'#13#10#9',LC.Name AS JobSuper'#13#10 +
      #9',JD.Lot_Num'#13#10#9',JD.pd_Release'#13#10#9',JD.pd_BuildSequence'#13#10#9',JD.Sched' +
      'uled_For_Measure'#13#10#9',JD.Final_Field_Measure'#13#10#9',CASE WHEN PD.Ignor' +
      'eSelectionHold = 1 AND JD.pd_POApproval IS NULL THEN '#39'Ignore Sel' +
      'ection Hold'#39' ELSE '#13#10#9#9'CASE '#13#10#9#9#9'WHEN JD.pd_SelectionHold = '#39'Comp' +
      'lete'#39' THEN JD.pd_SelectionHold'#13#10#9#9#9'WHEN JD.Shipped IS NULL AND J' +
      'D.pd_POApproval IS NULL AND JD.Committed_Delivery_Date < DATEADD' +
      '(ww, PP.SelectionHoldWeeks, GETDATE()) AND JD.PART NOT LIKE '#39'%R%' +
      #39' THEN '#39'Selection Hold'#39#13#10#9#9'END END AS CalcSelectionStatus'#13#10#9',JD.' +
      'Site_Ready_Date AS CabinetSiteReady'#13#10#9',NULL AS RevisedCabinetSit' +
      'eReady'#13#10#13#10#9', CASE WHEN '#13#10#9#9'CASE WHEN PD.IgnoreSelectionHold = 1 ' +
      'AND JD.pd_POApproval IS NULL THEN '#39'Ignore Selection Hold'#39' ELSE '#13 +
      #10#9#9'CASE '#13#10#9#9#9'WHEN JD.pd_SelectionHold = '#39'Complete'#39' THEN JD.pd_Se' +
      'lectionHold'#13#10#9#9#9'WHEN JD.Shipped IS NULL AND JD.pd_POApproval IS ' +
      'NULL AND JD.Committed_Delivery_Date < DATEADD(ww, PP.SelectionHo' +
      'ldWeeks, GETDATE()) AND JD.PART NOT LIKE '#39'%R%'#39' THEN '#39'Selection H' +
      'old'#39#13#10#9#9'END END = '#39'Selection Hold'#39' THEN NULL ELSE JD.Committed_D' +
      'elivery_Date END AS DeliveryDate'#13#10#9',JD.pd_Comments AS FieldComme' +
      'nts'#13#10#9',CASE '#13#10#9#9'WHEN JD.Shipped IS NOT NULL THEN '#39'5 - Delivered'#39 +
      ' '#13#10#9#9'WHEN JD.Final_Field_Measure IS NOT NULL THEN '#39'4 - Scheduled' +
      ' for Delviery'#39' '#13#10#9#9'WHEN JD.Final_Field_Measure IS NULL AND JD.Co' +
      'mmitted_Delivery_Date <= (DATEADD(wk,PP.FieldMeasureEndRange, GE' +
      'TDATE())) THEN '#39'3 - Scheduled for Measure'#39' '#13#10#9#9'WHEN JD.pd_Constr' +
      'uctionReleaseDate IS NOT NULL THEN '#39'2 - Released'#39' '#13#10#9#9'WHEN JD.pd' +
      '_ConstructionReleaseDate IS NULL THEN '#39'1 - Unreleased'#39' '#13#10#9'  ELSE' +
      ' '#39'No Stage'#39' '#13#10#9'  END AS DeliveryStage '#13#10#9',PD.BuildingNumber'#13#10#9',P' +
      'D.SelectionsComplete'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN customteaml' +
      'og CTL ON CTL.jobnum = JD.ID'#13#10#9'INNER JOIN ProductProjects AS PP ' +
      'ON PP.ID = JD.ProjectID'#13#10#9'INNER JOIN Contractor B ON B.ID = PP.B' +
      'uilderID'#13#10#9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.' +
      'ID'#13#10#9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_JobSup' +
      'er'#13#10'WHERE JD.ProjectID = @PROJECTID'#13#10#9'AND JD.Part IN ('#39#39','#39'A'#39')'#13#10#9 +
      'AND (((JD.Sales_Initial LIKE '#39'PD%'#39')'#13#10#9'AND (JD.Approved_Sales IS ' +
      'NOT NULL)'#13#10#9'AND (JD.Shipped IS NULL)'#13#10#9'AND (CTL.bidresultdate IS' +
      ' NULL)'#13#10#9'AND (CTL.Lost_Sales_Date IS NULL)'#13#10#9'OR (JD.Sales_Initia' +
      'l LIKE '#39'PD%'#39')'#13#10#9'AND (JD.Approved_Sales IS NOT NULL)'#13#10#9'AND (JD.Sh' +
      'ipped >= '#39'1/1/14'#39')'#13#10#9'AND (CTL.bidresultdate IS NULL)'#13#10#9'AND (CTL.' +
      'Lost_Sales_Date IS NULL))'#13#10#9'AND (DATEDIFF(dd,JD.Shipped, GETDATE' +
      '()) < 365 OR JD.Shipped IS NULL)'#13#10#9'AND CASE '#13#10#9#9'WHEN JD.Shipped ' +
      'IS NOT NULL THEN '#39'5 - Delivered'#39' '#13#10#9#9'WHEN JD.Final_Field_Measure' +
      ' IS NOT NULL THEN '#39'4 - Scheduled for Delviery'#39' '#13#10#9#9'WHEN JD.Final' +
      '_Field_Measure IS NULL AND JD.Committed_Delivery_Date <= (DATEAD' +
      'D(wk,PP.FieldMeasureEndRange, GETDATE())) THEN '#39'3 - Scheduled fo' +
      'r Measure'#39' '#13#10#9#9'WHEN JD.pd_ConstructionReleaseDate IS NOT NULL TH' +
      'EN '#39'2 - Released'#39' '#13#10#9#9'WHEN JD.pd_ConstructionReleaseDate IS NULL' +
      ' THEN '#39'1 - Unreleased'#39' '#13#10#9'  ELSE '#39'No Stage'#39' '#13#10#9'  END NOT IN ('#39'5 ' +
      '- Delivered'#39', '#39'1 - Unreleased'#39'))'#13#10
    Parameters = <
      item
        Name = 'ProjectID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 35
      end>
    Left = 200
    Top = 240
  end
  object dsSchedules: TDataSource
    DataSet = qrySchedules
    Left = 200
    Top = 296
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 64
    Top = 168
    PixelsPerInch = 96
    object styOdd: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 64
    Top = 112
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = grdReport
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
      PrinterPage.PageFooter.RightTitle.Strings = (
        '[Page # of Pages #]')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
end
