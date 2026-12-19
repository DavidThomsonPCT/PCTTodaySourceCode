object frmPullUp: TfrmPullUp
  Left = 0
  Top = 0
  Caption = 'Jobs Available to Pull Up'
  ClientHeight = 615
  ClientWidth = 1754
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object grdPullUp: TcxGrid
    Left = 0
    Top = 0
    Width = 1754
    Height = 615
    Align = alClient
    TabOrder = 0
    ExplicitLeft = 40
    ExplicitTop = 32
    ExplicitWidth = 953
    ExplicitHeight = 521
    object tvPullUp: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsPullUp
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvPullUpJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPullUpConfirmed_FSA
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvPullUpConfirmed_LF
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPullUpConfirmed_FSA
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvPullUpConfirmed_LF
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPullUpFinalized_Sales_Amount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvPullUpLF_Size_Final
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = styOdd
      object tvPullUpID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPullUpJobNum: TcxGridDBColumn
        Caption = 'Job#'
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
      object tvPullUpPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvPullUpContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvPullUpSalesInitial: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPullUpJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvPullUpMfg_Start: TcxGridDBColumn
        Caption = 'Mfg Start'
        DataBinding.FieldName = 'Mfg_Start'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPullUppd_DaysStartCommit: TcxGridDBColumn
        Caption = 'Days from Start To Commit'
        DataBinding.FieldName = 'pd_DaysStartCommit'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPullUpSite_Ready_Date: TcxGridDBColumn
        Caption = 'Site Ready Date'
        DataBinding.FieldName = 'Site_Ready_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPullUpDaysBetween_CommitSite: TcxGridDBColumn
        Caption = 'Days From Commit to Site'
        DataBinding.FieldName = 'DaysBetween_CommitSite'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPullUpCommittedDeliveryDateWeek: TcxGridDBColumn
        Caption = 'Committed Delivery Week'
        DataBinding.FieldName = 'CommittedDeliveryDateWeek'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 79
      end
      object tvPullUpCommitted_Delivery_Date: TcxGridDBColumn
        Caption = 'Committed Delivery Day'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPullUpMfg_7_DaysOut: TcxGridDBColumn
        Caption = 'Earliest Available Delivery Date'
        DataBinding.FieldName = 'Mfg_7_DaysOut'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvPullUpMfg_7_DaysOutStylesGetContentStyle
        Width = 68
      end
      object tvPullUpEarlyAvailDayCount: TcxGridDBColumn
        Caption = 'Earliest Available Days Count'
        DataBinding.FieldName = 'EarlyAvailDayCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvPullUpEarlyAvailDayCountStylesGetContentStyle
      end
      object tvPullUpCommitted_Delivery_Qualifier: TcxGridDBColumn
        Caption = 'Delivery Status'
        DataBinding.FieldName = 'Committed_Delivery_Qualifier'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPullUpPreSched_Notes: TcxGridDBColumn
        Caption = 'Delivery Status Notes'
        DataBinding.FieldName = 'PreSched_Notes'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvPullUpReschedule_FSA: TcxGridDBColumn
        Caption = 'Reschedule Amount'
        DataBinding.FieldName = 'Reschedule_FSA'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvPullUpReschedule_LF: TcxGridDBColumn
        Caption = 'Reschedule LF'
        DataBinding.FieldName = 'Reschedule_LF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPullUpConfirmed_FSA: TcxGridDBColumn
        Caption = 'Confirmed Amount'
        DataBinding.FieldName = 'Confirmed_FSA'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvPullUpConfirmed_LF: TcxGridDBColumn
        Caption = 'Confirmed LF'
        DataBinding.FieldName = 'Confirmed_LF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPullUpFinalized_Sales_Amount: TcxGridDBColumn
        Caption = 'Total Amount'
        DataBinding.FieldName = 'Finalized_Sales_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvPullUpLF_Size_Final: TcxGridDBColumn
        Caption = 'Total LF'
        DataBinding.FieldName = 'LF_Size_Final'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPullUpEarliestDelvDate: TcxGridDBColumn
        DataBinding.FieldName = 'EarliestDelvDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 68
      end
    end
    object lvPullUp: TcxGridLevel
      GridView = tvPullUp
    end
  end
  object qryPullUp: TADODataSet
    Connection = dmDeliveryForecast.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      #13#10'SELECT *'#13#10#9',CASE WHEN Mfg_7_DaysOut > Site_Ready_Date THEN Mfg' +
      '_7_DaysOut ELSE Site_Ready_Date END AS EarliestDelvDate'#13#10#9',(SELE' +
      'CT COUNT(*) - 1 '#13#10#9'  FROM vWorkDays '#13#10#9'  WHERE CalendarDays BETW' +
      'EEN '#13#10#9'    CASE WHEN Mfg_7_DaysOut > Site_Ready_Date THEN Mfg_7_' +
      'DaysOut '#13#10#9#9'  ELSE Site_Ready_Date '#13#10#9'  END AND Committed_Delive' +
      'ry_Date) AS EarlyAvailDayCount'#13#10'FROM'#13#10#9'(SELECT '#13#10#9#9'JD.ID'#13#10#9#9',JD.' +
      'JobNum'#13#10#9#9',JD.Part'#13#10#9#9',C.Name AS Contractor'#13#10#9#9',JD.Sales_Initial' +
      #13#10#9#9',JD.Job_Name'#13#10#9#9',JD.Mfg_Start'#13#10#9#9',JD.pd_DaysStartCommit'#13#10#9#9',' +
      'JD.Site_Ready_Date'#13#10#9#9',JD.DaysBetween_CommitSite'#13#10#9#9',FORMAT(DATE' +
      'PART(YEAR,JD.Committed_Delivery_Date),'#39'0000'#39')+'#39' #'#39'+FORMAT(DATEPA' +
      'RT(wk,JD.Committed_Delivery_Date),'#39'00'#39')+'#39' Week ending: '#39'+ '#13#10#9#9#9'C' +
      'ONVERT(VARCHAR(10),DATEADD(wk, 1, DATEADD(DAY, 1-DATEPART(WEEKDA' +
      'Y, JD.Committed_Delivery_Date), DATEDIFF(dd, 0, JD.Committed_Del' +
      'ivery_Date))),101)'#13#10#9#9#9' AS CommittedDeliveryDateWeek'#13#10#9#9',JD.Comm' +
      'itted_Delivery_Date'#13#10#9#9',(SELECT MAX(CalendarDays) AS Expr1'#13#10#9#9#9'F' +
      'ROM ('#13#10#9#9#9#9'SELECT TOP (8) CalendarDays'#13#10#9#9#9#9'FROM dbo.Calendar'#13#10#9 +
      #9#9#9'WHERE (OfficeWorkdays = '#39'WorkDay'#39')'#13#10#9#9#9#9#9'AND (CalendarDays >=' +
      ' JD.Mfg_Start)'#13#10#9#9#9#9') AS C'#13#10#9#9#9') AS Mfg_7_DaysOut'#13#10#9#9',JD.Committ' +
      'ed_Delivery_Qualifier'#13#10#9#9',JD.PreSched_Notes'#13#10#9#9',CASE '#13#10#9#9#9'WHEN J' +
      'D.Committed_Delivery_Qualifier IN ('#13#10#9#9#9#9#9#39'Re-Scheduled'#39#13#10#9#9#9#9#9',' +
      #39'Re-scheduled Confirmed'#39#13#10#9#9#9#9#9')'#13#10#9#9#9#9'THEN JD.Finalized_Sales_Am' +
      'ount'#13#10#9#9#9'END AS Reschedule_FSA'#13#10#9#9',CASE '#13#10#9#9#9'WHEN JD.Committed_D' +
      'elivery_Qualifier IN ('#13#10#9#9#9#9#9#39'Re-Scheduled'#39#13#10#9#9#9#9#9','#39'Re-scheduled' +
      ' Confirmed'#39#13#10#9#9#9#9#9')'#13#10#9#9#9#9'THEN JD.LF_Size_Final'#13#10#9#9#9'END AS Resche' +
      'dule_LF'#13#10#9#9',CASE '#13#10#9#9#9'WHEN JD.Committed_Delivery_Qualifier NOT I' +
      'N ('#13#10#9#9#9#9#9#39'Re-Scheduled'#39#13#10#9#9#9#9#9','#39'Re-scheduled Confirmed'#39#13#10#9#9#9#9#9')' +
      #13#10#9#9#9#9'THEN JD.Finalized_Sales_Amount'#13#10#9#9#9'END AS Confirmed_FSA'#13#10#9 +
      #9',CASE '#13#10#9#9#9'WHEN Committed_Delivery_Qualifier NOT IN ('#13#10#9#9#9#9#9#39'Re' +
      '-Scheduled'#39#13#10#9#9#9#9#9','#39'Re-scheduled Confirmed'#39#13#10#9#9#9#9#9')'#13#10#9#9#9#9'THEN JD' +
      '.LF_Size_Final'#13#10#9#9#9'END AS Confirmed_LF'#13#10#9#9',JD.Finalized_Sales_Am' +
      'ount'#13#10#9#9',JD.LF_Size_Final'#13#10#13#10#9'FROM PCJobData JD'#13#10#9#9'INNER JOIN cu' +
      'stomteamlog CTL ON CTL.jobnum = JD.ID'#13#10#9#9'LEFT OUTER JOIN Contrac' +
      'tor C ON C.ID = JD.ContractorID'#13#10#9#9'LEFT OUTER JOIN dbo.Calendar ' +
      'AS CAL ON JD.Committed_Delivery_Date = CAL.CalendarDays'#13#10#9'WHERE ' +
      'JD.Shipped IS NULL AND NOT(JD.Part LIKE '#39'%CC%'#39')'#13#10#9'AND (CTL.Lost_' +
      'Sales_Date IS NULL)'#13#10#9'AND (CTL.bidresultdate IS NULL)'#13#10#9'AND (CAL' +
      '.WeekDays NOT LIKE '#39'Sunday'#39')'#13#10#9'AND (JD.JobNum NOT LIKE '#39'999'#39')'#13#10#9 +
      'AND (ISNULL(JD.Sales_Initial, '#39#39') NOT LIKE '#39'IT'#39')'#13#10') AS JD'#13#10'WHERE' +
      ' (SELECT COUNT(*) - 1 '#13#10#9'  FROM vWorkDays '#13#10#9'  WHERE CalendarDay' +
      's BETWEEN '#13#10#9'    CASE WHEN Mfg_7_DaysOut > Site_Ready_Date THEN ' +
      'Mfg_7_DaysOut '#13#10#9#9'  ELSE Site_Ready_Date '#13#10#9'  END AND Committed_' +
      'Delivery_Date) > 0'
    Parameters = <>
    Left = 752
    Top = 192
  end
  object dsPullUp: TDataSource
    DataSet = qryPullUp
    Left = 752
    Top = 256
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 320
    Top = 96
    PixelsPerInch = 96
    object styOdd: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object styYellow: TcxStyle
      AssignedValues = [svColor]
      Color = clYellow
    end
  end
end
