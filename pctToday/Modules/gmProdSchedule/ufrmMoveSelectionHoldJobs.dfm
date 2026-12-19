object frmMoveSelectionHoldJobs: TfrmMoveSelectionHoldJobs
  Left = 0
  Top = 0
  Caption = 'Move Selection Hold Jobs'
  ClientHeight = 828
  ClientWidth = 1246
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object grdMoveDates: TcxGrid
    Left = 0
    Top = 0
    Width = 1246
    Height = 828
    Align = alClient
    TabOrder = 0
    RootLevelOptions.DetailTabsPosition = dtpTop
    object btvMoveDates: TcxGridDBBandedTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = btvMoveDatesEditing
      DataController.DataSource = dsMoveDates
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = btvMoveDatesJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = btvMoveDatesJobNum
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProdSchedule.styOddRow
      OnCustomDrawColumnHeader = btvMoveDatesCustomDrawColumnHeader
      Bands = <
        item
          Width = 741
        end
        item
          Caption = 'Current'
          Width = 231
        end
        item
          Caption = 'New'
          Width = 235
        end>
      object btvMoveDatesID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvMoveDatesJobNum: TcxGridDBBandedColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvMoveDatesPart: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 58
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvMoveDatesJobName: TcxGridDBBandedColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 176
        Position.BandIndex = 0
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object btvMoveDatesContractor: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Contractor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 159
        Position.BandIndex = 0
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object btvMoveDatespd_POApproval: TcxGridDBBandedColumn
        Caption = 'PO Posted Complete'
        DataBinding.FieldName = 'pd_POApproval'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 91
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvMoveDatesProjectName: TcxGridDBBandedColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 129
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object btvMoveDatesSelectionHoldWeeks: TcxGridDBBandedColumn
        Caption = 'Selection Hold Weeks'
        DataBinding.FieldName = 'SelectionHoldWeeks'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 9
        Position.RowIndex = 0
      end
      object btvMoveDatesComments: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Comments'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 225
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object btvMoveDatesMfg_Start: TcxGridDBBandedColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvMoveDatesCommitted_Delivery_Date: TcxGridDBBandedColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvMoveDatesPlanned_Install_Date: TcxGridDBBandedColumn
        Caption = 'Planned Install Date'
        DataBinding.FieldName = 'Planned_Install_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvMoveDatesNewCommittedDeliveryDate: TcxGridDBBandedColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'NewCommittedDeliveryDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvMoveDatesNewMfgStart: TcxGridDBBandedColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'NewMfgStart'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvMoveDatesNewPlannedDAte: TcxGridDBBandedColumn
        Caption = 'Planned Install Date'
        DataBinding.FieldName = 'NewPlannedDAte'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 2
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvMoveDatesIgnoreSelectionHold: TcxGridDBBandedColumn
        Caption = 'Ignore Selection Hold'
        DataBinding.FieldName = 'IgnoreSelectionHold'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'No'
            Value = False
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
    end
    object tvConstructionStatus: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = btvMoveDatesEditing
      DataController.DataSource = dsSiteReady
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvConstructionStatusJobNum
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProdSchedule.styOddRow
      OnCustomDrawColumnHeader = btvMoveDatesCustomDrawColumnHeader
      object tvConstructionStatusID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvConstructionStatusJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvConstructionStatusPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvConstructionStatusJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvConstructionStatusContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvConstructionStatuspd_ConstructionStatus: TcxGridDBColumn
        Caption = 'Construction Status'
        DataBinding.FieldName = 'pd_ConstructionStatus'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvConstructionStatusProjectID: TcxGridDBColumn
        DataBinding.FieldName = 'ProjectID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvConstructionStatusProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvConstructionStatusSite_Ready_Date: TcxGridDBColumn
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'Site_Ready_Date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvConstructionStatusFramingHoldWeeks: TcxGridDBColumn
        Caption = 'Framing Hold Weeks'
        DataBinding.FieldName = 'FramingHoldWeeks'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvConstructionStatusSheetRockHoldWeeks: TcxGridDBColumn
        Caption = 'SheetRock Hold Weeks'
        DataBinding.FieldName = 'SheetRockHoldWeeks'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvConstructionStatusNewSiteReadyDate: TcxGridDBColumn
        Caption = 'New Site Ready Date'
        DataBinding.FieldName = 'NewSiteReadyDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvConstructionStatusComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
    end
    object lvMoveDates: TcxGridLevel
      Caption = 'Selection'
      GridView = btvMoveDates
    end
    object lvConstructionStatus: TcxGridLevel
      Caption = 'Construction'
      GridView = tvConstructionStatus
    end
  end
  object qryMoveDates: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Job_Name'#13#10#9',C.Name AS' +
      ' Contractor'#13#10#9',JD.pd_POApproval'#13#10#9',PP.ProjectName'#13#10#9',PP.Selectio' +
      'nHoldWeeks'#13#10#9',PD.IgnoreSelectionHold'#13#10#9',JD.Mfg_Start'#13#10#9',JD.Commi' +
      'tted_Delivery_Date'#13#10#9',JD.Planned_Install_Date'#13#10#9','#39'SELECTION HOLD' +
      ' - System moved to '#39'+CAST(PP.SelectionHoldWeeks AS VARCHAR(10)) ' +
      '+'#39' weeks out'#39' AS Comments'#13#10#9',DATEADD(ww,PP.SelectionHoldWeeks,GE' +
      'TDATE()) AS NewCommittedDeliveryDate'#13#10#9',(SELECT TOP 1 C.Calendar' +
      'Days'#13#10'   '#9#9'FROM'#13#10#9#9'(SELECT TOP 8 *'#13#10#9#9#9'FROM Calendar C'#13#10#9#9#9'WHERE' +
      ' CalendarDays <= CONVERT(VARCHAR(10),DATEADD(ww,PP.SelectionHold' +
      'Weeks,GETDATE()),120)'#13#10#9#9#9#9'AND WorkorderDays = '#39'Workday'#39#13#10#9#9#9'ORD' +
      'ER BY CalendarDays DESC) C'#13#10#9#9'ORDER BY C.CalendarDays) AS NewMfg' +
      'Start'#13#10#9',CONVERT(VARCHAR(10),(SELECT TOP 1 CalendarDays FROM Cal' +
      'endar WHERE CalendarDays >= DATEADD(dd,1,(DATEADD(ww,PP.Selectio' +
      'nHoldWeeks,GETDATE())))),120) AS NewPlannedDate'#13#10'FROM PCJobData ' +
      'JD'#13#10#9'INNER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'#13#10#9'LEF' +
      'T OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'#13#10#9'LEFT OUTE' +
      'R JOIN Contractor C ON C.ID = JD.ContractorID'#13#10#9'WHERE JD.Shipped' +
      ' IS NULL'#13#10#9#9'AND JD.pd_POApproval IS NULL'#13#10#9#9'AND JD.Committed_Del' +
      'ivery_Date < DATEADD(ww, PP.SelectionHoldWeeks, GETDATE())'#13#10#9#9'AN' +
      'D JD.PART IN ('#39#39')'#13#10#9#9'AND ISNULL(PD.IgnoreSelectionHold,0) <> 1'#13#10 +
      #9#9'AND JD.Sales_Initial = '#39'PD'#39#13#10
    Parameters = <>
    Left = 536
    Top = 192
  end
  object dsMoveDates: TDataSource
    DataSet = qryMoveDates
    Left = 536
    Top = 256
  end
  object qrySiteReady: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Job_Name'#13#10#9',C.Name AS' +
      ' Contractor'#13#10#9',JD.pd_ConstructionStatus'#13#10#9',JD.Site_Ready_Date '#13#10 +
      #9',JD.ProjectID'#13#10#9',PP.ProjectName'#13#10#9',PP.FramingHoldWeeks'#13#10#9',PP.Sh' +
      'eetRockHoldWeeks'#13#10#9',CASE '#13#10#9#9'WHEN JD.pd_ConstructionStatus = '#39'Fr' +
      'aming Hold'#39' THEN DATEADD(ww,PP.FramingHoldWeeks,JD.Site_Ready_Da' +
      'te)'#13#10#9#9'WHEN JD.pd_ConstructionStatus = '#39'Sheetrock Hold'#39' THEN DAT' +
      'EADD(ww,PP.SheetRockHoldWeeks,JD.Site_Ready_Date)'#13#10#9' END AS NewS' +
      'iteReadyDate'#13#10#9',CASE '#13#10#9#9'WHEN JD.pd_ConstructionStatus = '#39'Framin' +
      'g Hold'#39' THEN '#39'System Moved Site Ready out to '#39'+CAST(PP.FramingHo' +
      'ldWeeks AS VARCHAR(10))+'#39' Weeks due to Framing Hold'#39' '#13#10#9#9'WHEN JD' +
      '.pd_ConstructionStatus = '#39'Sheetrock Hold'#39' THEN '#39'System Moved Sit' +
      'e Ready out to '#39'+CAST(PP.SheetRockHoldWeeks AS VARCHAR(10))+'#39' We' +
      'eks due to Sheetrock Hold'#39' '#13#10#9' END AS Comments'#13#10'FROM PCJobData J' +
      'D'#13#10#9'INNER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'#13#10#9'LEFT' +
      ' OUTER JOIN Contractor C ON C.ID = JD.ContractorID'#13#10'WHERE ((pd_C' +
      'onstructionStatus IS NOT NULL) AND (LEN(pd_ConstructionStatus) >' +
      ' 0)) AND JD.Site_Ready_Date IS NOT NULL'
    Parameters = <>
    Left = 720
    Top = 184
  end
  object dsSiteReady: TDataSource
    DataSet = qrySiteReady
    Left = 728
    Top = 248
  end
end
