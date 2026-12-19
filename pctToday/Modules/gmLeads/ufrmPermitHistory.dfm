object frmPermitHistory: TfrmPermitHistory
  Left = 0
  Top = 0
  Caption = 'Permit History'
  ClientHeight = 680
  ClientWidth = 1573
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlPermitHistory: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 1573
    Height = 680
    Align = alClient
    Buttons = []
    Caption = 'Permit History'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clBlack
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    Resizable = False
    TabOrder = 0
    object grdPermitHistory: TcxGrid
      Left = 1
      Top = 26
      Width = 1565
      Height = 647
      Align = alClient
      TabOrder = 0
      LookAndFeel.NativeStyle = False
      object tvPermitHistory: TcxGridDBTableView
        OnDblClick = tvPermitHistoryDblClick
        Navigator.Buttons.CustomButtons = <>
        Navigator.Buttons.First.Visible = True
        Navigator.Buttons.PriorPage.Visible = True
        Navigator.Buttons.Prior.Visible = True
        Navigator.Buttons.Next.Visible = True
        Navigator.Buttons.NextPage.Visible = True
        Navigator.Buttons.Last.Visible = True
        Navigator.Buttons.Insert.Visible = True
        Navigator.Buttons.Append.Visible = False
        Navigator.Buttons.Delete.Visible = True
        Navigator.Buttons.Edit.Visible = True
        Navigator.Buttons.Post.Visible = True
        Navigator.Buttons.Cancel.Visible = True
        Navigator.Buttons.Refresh.Visible = True
        Navigator.Buttons.SaveBookmark.Visible = True
        Navigator.Buttons.GotoBookmark.Visible = True
        Navigator.Buttons.Filter.Visible = True
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvPermitHistoryEditing
        DataController.DataModeController.SmartRefresh = True
        DataController.DataSource = dsPermitHistory
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = '$,0;(-$,0)'
            Kind = skSum
            Column = tvPermitHistoryWorkValuation
          end
          item
            Format = ',0'
            Kind = skCount
            Column = tvPermitHistoryReportDate
          end>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.FooterMultiSummaries = True
        OptionsView.GroupFooterMultiSummaries = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmcontacts.styOddRow
        Styles.Header = dmLeads.styBold
        OnCustomDrawColumnHeader = tvPermitHistoryCustomDrawColumnHeader
        object tvPermitHistoryID: TcxGridDBColumn
          Caption = 'Permit ID'
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryReportDate: TcxGridDBColumn
          Caption = 'Report Date'
          DataBinding.FieldName = 'ReportDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPermitHistoryWorkValuation: TcxGridDBColumn
          Caption = 'Work Valuation'
          DataBinding.FieldName = 'WorkValuation'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 103
        end
        object tvPermitHistoryProposedWork: TcxGridDBColumn
          Caption = 'Proposed Work'
          DataBinding.FieldName = 'ProposedWork'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 143
        end
        object tvPermitHistoryWorkIncludes: TcxGridDBColumn
          Caption = 'Work Includes'
          DataBinding.FieldName = 'WorkIncludes'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvPermitHistoryPermitRanking: TcxGridDBColumn
          Caption = 'Permit Ranking'
          DataBinding.FieldName = 'PermitRanking'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 73
        end
        object tvPermitHistorySiteStreetNumber: TcxGridDBColumn
          Caption = 'Site Street Number'
          DataBinding.FieldName = 'SiteStreetNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 58
        end
        object tvPermitHistorySiteStreetName: TcxGridDBColumn
          Caption = 'Site Street Name'
          DataBinding.FieldName = 'SiteStreetName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvPermitHistorySiteCity: TcxGridDBColumn
          Caption = 'Site City'
          DataBinding.FieldName = 'SiteCity'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvPermitHistorySiteZip: TcxGridDBColumn
          Caption = 'Site Zip'
          DataBinding.FieldName = 'SiteZip'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 91
        end
        object tvPermitHistoryCounty: TcxGridDBColumn
          DataBinding.FieldName = 'County'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryBuildingDept: TcxGridDBColumn
          Caption = 'Building Dept'
          DataBinding.FieldName = 'BuildingDept'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryPermitStatus: TcxGridDBColumn
          Caption = 'Permit Status'
          DataBinding.FieldName = 'PermitStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryDateApplied: TcxGridDBColumn
          Caption = 'Date Applied'
          DataBinding.FieldName = 'DateApplied'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryDatePermitIssued: TcxGridDBColumn
          Caption = 'Date Permit Issued'
          DataBinding.FieldName = 'DatePermitIssued'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistorySiteState: TcxGridDBColumn
          Caption = 'Site State'
          DataBinding.FieldName = 'SiteState'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryOwnerFirstName: TcxGridDBColumn
          Caption = 'Owner First Name'
          DataBinding.FieldName = 'OwnerFirstName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryOwnerLastName: TcxGridDBColumn
          Caption = 'Owner Last Name'
          DataBinding.FieldName = 'OwnerLastName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryOwnerStreetNumber: TcxGridDBColumn
          Caption = 'Owner Street Number'
          DataBinding.FieldName = 'OwnerStreetNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryOwnerStreetName: TcxGridDBColumn
          Caption = 'Owner Street Name'
          DataBinding.FieldName = 'OwnerStreetName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryOwnerCity: TcxGridDBColumn
          Caption = 'Owner City'
          DataBinding.FieldName = 'OwnerCity'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryOwnerState: TcxGridDBColumn
          Caption = 'Owner State'
          DataBinding.FieldName = 'OwnerState'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryOwnerZip: TcxGridDBColumn
          Caption = 'Owner Zip'
          DataBinding.FieldName = 'OwnerZip'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryOwnerPhone: TcxGridDBColumn
          Caption = 'Owner Phone'
          DataBinding.FieldName = 'OwnerPhone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryContractorName: TcxGridDBColumn
          Caption = 'Contractor Name'
          DataBinding.FieldName = 'ContractorName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryContractorStreetNumber: TcxGridDBColumn
          Caption = 'Contractor Street Number'
          DataBinding.FieldName = 'ContractorStreetNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryContractorStreetName: TcxGridDBColumn
          Caption = 'Contractor Street Name'
          DataBinding.FieldName = 'ContractorStreetName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryContractorCity: TcxGridDBColumn
          Caption = 'Contractor City'
          DataBinding.FieldName = 'ContractorCity'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryPossibleJobMatches: TcxGridDBColumn
          Caption = 'Possible Job Matches'
          DataBinding.FieldName = 'PossibleJobMatches'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPermitHistoryLinkedCount: TcxGridDBColumn
          Caption = '# of Jobs Linked'
          DataBinding.FieldName = 'LinkedCount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPermitHistoryContractorState: TcxGridDBColumn
          Caption = 'Contractor State'
          DataBinding.FieldName = 'ContractorState'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryContractorZip: TcxGridDBColumn
          Caption = 'Contractor Zip'
          DataBinding.FieldName = 'ContractorZip'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryContractorPhone: TcxGridDBColumn
          Caption = 'Contractor Phone'
          DataBinding.FieldName = 'ContractorPhone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryArchitect: TcxGridDBColumn
          DataBinding.FieldName = 'Architect'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryArchitectStreetNumber: TcxGridDBColumn
          Caption = 'Architect Street Number'
          DataBinding.FieldName = 'ArchitectStreetNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryArchitectCity: TcxGridDBColumn
          Caption = 'Architect City'
          DataBinding.FieldName = 'ArchitectCity'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryArchitectStreetName: TcxGridDBColumn
          Caption = 'Architect Street Name'
          DataBinding.FieldName = 'ArchitectStreetName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryArchitectState: TcxGridDBColumn
          Caption = 'Architect State'
          DataBinding.FieldName = 'ArchitectState'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryArchitectZip: TcxGridDBColumn
          Caption = 'Architect Zip'
          DataBinding.FieldName = 'ArchitectZip'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryArchitectPhone: TcxGridDBColumn
          Caption = 'Architect Phone'
          DataBinding.FieldName = 'ArchitectPhone'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistorySalesRep: TcxGridDBColumn
          Caption = 'Sales Rep'
          DataBinding.FieldName = 'SalesRep'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryNextFollowupDate: TcxGridDBColumn
          Caption = 'Next Followup Date'
          DataBinding.FieldName = 'NextFollowupDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPermitHistoryLinkedJobID: TcxGridDBColumn
          Caption = 'JobID'
          DataBinding.FieldName = 'LinkedJobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvPermitHistoryJobNumPart: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNumPart'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPermitHistoryClosedDate: TcxGridDBColumn
          Caption = 'Closed Date'
          DataBinding.FieldName = 'ClosedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPermitHistoryClosedReason: TcxGridDBColumn
          Caption = 'Closed Reason'
          DataBinding.FieldName = 'ClosedReason'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 116
        end
        object tvPermitHistoryClosedComments: TcxGridDBColumn
          Caption = 'Closed Comments'
          DataBinding.FieldName = 'ClosedComments'
          PropertiesClassName = 'TcxTextEditProperties'
          Width = 161
        end
        object tvPermitHistoryClosedBy: TcxGridDBColumn
          Caption = 'Closed By'
          DataBinding.FieldName = 'ClosedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 93
        end
        object tvPermitHistoryLastChangeDate: TcxGridDBColumn
          DataBinding.FieldName = 'LastChangeDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPermitHistoryLastChangeBy: TcxGridDBColumn
          DataBinding.FieldName = 'LastChangeBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryLoginDate: TcxGridDBColumn
          Caption = 'Login Date'
          DataBinding.FieldName = 'LoginDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 66
        end
        object tvPermitHistoryLoginBy: TcxGridDBColumn
          Caption = 'Login By'
          DataBinding.FieldName = 'LoginBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPermitHistoryOriginalFileName: TcxGridDBColumn
          Caption = 'Original File Name'
          DataBinding.FieldName = 'OriginalFileName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
      end
      object lvPermitsHistory: TcxGridLevel
        GridView = tvPermitHistory
      end
    end
  end
  object dsPermitHistory: TDataSource
    AutoEdit = False
    DataSet = qryPermitHistory
    Left = 292
    Top = 259
  end
  object qryPermitHistory: TADODataSet
    Connection = dmLeads.ConnPermits
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'P.*'#13#10#9',CASE WHEN LEN(JD.Part) > 0 THEN CAST(JD.JobNum ' +
      'AS VARCHAR(20)) + '#39'-'#39' + CAST(JD.Part AS VARCHAR(10)) ELSE CAST(J' +
      'D.JobNum AS VARCHAR(20)) END AS JobNumPart'#13#10#9',P.Ranking AS Permi' +
      'tRanking'#13#10#9',PCR.Description AS ClosedReason'#13#10#9',(SELECT COUNT(*) ' +
      'FROM mpcs.dbo.PCJobData JD'#13#10#9#9'INNER JOIN mpcs.dbo.customteamlog ' +
      'CTL ON CTL.jobnum = JD.ID'#13#10#9'WHERE JD.Part IN ('#39#39','#39'A'#39') AND JD.Sal' +
      'es_Initial <> '#39'PD'#39' AND'#13#10#9#9'JD.Job_Location = P.SiteCity AND'#13#10#9#9'CT' +
      'L.Street_Num = P.SiteStreetNumber AND '#13#10#9#9'LEFT(CTL.Street_Name,1' +
      ') = LEFT(P.SiteStreetName,1) AND '#13#10#9#9'ISNULL(JD.PermitID,0) <> P.' +
      'ID) '#13#10#9'- (SELECT COUNT(*) FROM mpcs.dbo.NotPossibleMatches WHERE' +
      ' PermitID = P.ID) AS PossibleJobMatches'#13#10#9',(SELECT COUNT(ID) FRO' +
      'M mpcs.dbo.PCJobData WHERE PermitID = P.ID) AS LinkedCount'#13#10'FROM' +
      ' vPermits P'#13#10#9'LEFT OUTER JOIN mpcs.dbo.PCJobData JD ON JD.ID = P' +
      '.LinkedJobID'#13#10#9'LEFT OUTER JOIN PermitClosedReason PCR ON PCR.Per' +
      'mitClosedReasonID = ClosedReasonID'#13#10'WHERE P.ContractorID = :Cont' +
      'ractorID'#13#10#13#10
    Parameters = <
      item
        Name = 'ContractorID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 288
    Top = 208
  end
end
