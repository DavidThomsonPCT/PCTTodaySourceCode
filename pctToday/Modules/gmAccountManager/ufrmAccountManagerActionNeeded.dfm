object frmAccountManagerActionNeeded: TfrmAccountManagerActionNeeded
  Left = 0
  Top = 0
  Caption = 'Account ManagerAction Needed'
  ClientHeight = 805
  ClientWidth = 943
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
    Width = 943
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 172
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmAccountManager.imgLstNavButtons
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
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
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
      end
      object btnExpandAll: TPCTExpandAll
        Left = 125
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton2: TToolButton
        Left = 164
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 943
    Height = 261
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Possible Duplicate Jobs'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdDups: TcxGrid
      Left = 1
      Top = 24
      Width = 935
      Height = 230
      Align = alClient
      TabOrder = 0
      object tvDups: TcxGridDBTableView
        OnEditing = tvDupsEditing
        DataController.DataSource = dsDups
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'JobID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvDupsJobNum
          end>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmAccountManager.styOddRow
        OnCustomDrawColumnHeader = tvDupsCustomDrawColumnHeader
        object tvDupsJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvDupsJobNum: TcxGridDBColumn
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
        object tvDupsPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvDupsContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvDupsJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvDupsStreetAddress: TcxGridDBColumn
          Caption = 'Street Address'
          DataBinding.FieldName = 'StreetAddress'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvDupsJob_Location: TcxGridDBColumn
          Caption = 'Location'
          DataBinding.FieldName = 'Job_Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvDupsPossibleMatches: TcxGridDBColumn
          Caption = '# of Matches'
          DataBinding.FieldName = 'PossibleMatches'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvDupsAcctManager: TcxGridDBColumn
          Caption = 'Acct Manager'
          DataBinding.FieldName = 'AcctManager'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvDupsCabinetJobStage: TcxGridDBColumn
          Caption = 'Job Stage'
          DataBinding.FieldName = 'CabinetJobStage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
      end
      object lvDups: TcxGridLevel
        GridView = tvDups
      end
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 302
    Width = 943
    Height = 503
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Unclose Permits'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdPermits: TcxGrid
      Left = 1
      Top = 24
      Width = 935
      Height = 472
      Align = alClient
      TabOrder = 0
      object tvPermits: TcxGridDBTableView
        OnEditing = tvDupsEditing
        DataController.DataSource = dsPermits
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvPermitsReportDate
          end>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmAccountManager.styOddRow
        OnCustomDrawColumnHeader = tvDupsCustomDrawColumnHeader
        object tvPermitsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPermitsReportDate: TcxGridDBColumn
          Caption = 'Report Date'
          DataBinding.FieldName = 'ReportDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yyyy'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 92
        end
        object tvPermitsPermitStatus: TcxGridDBColumn
          Caption = 'Permit Status'
          DataBinding.FieldName = 'PermitStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 133
        end
        object tvPermitsWorkValuation: TcxGridDBColumn
          Caption = 'Work Valuation'
          DataBinding.FieldName = 'WorkValuation'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 130
        end
        object tvPermitsStreetAddress: TcxGridDBColumn
          Caption = 'Street Address'
          DataBinding.FieldName = 'StreetAddress'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 172
        end
        object tvPermitsSiteCity: TcxGridDBColumn
          Caption = 'Location'
          DataBinding.FieldName = 'SiteCity'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvPermitsCustomer: TcxGridDBColumn
          Caption = 'Customer / Non-Customer'
          DataBinding.FieldName = 'Customer'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 121
        end
        object tvPermitsUserID: TcxGridDBColumn
          Caption = 'Acct. Manager'
          DataBinding.FieldName = 'UserID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 76
        end
        object tvPermitsRank: TcxGridDBColumn
          DataBinding.FieldName = 'Rank'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
      end
      object lvPermits: TcxGridLevel
        GridView = tvPermits
      end
    end
  end
  object qryDups: TFDQuery
    Connection = dmAccountManager.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'SELECT '
      #9'JD.ID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',C.Name AS Contractor'
      #9',JD.Job_Name'
      #9',ISNULL(CTL.Street_Num,'#39#39') + '#39' '#39'+'
      #9#9'ISNULL(CTL.Street_Name,'#39#39') AS StreetAddress'
      #9',JD.Job_Location'
      #9',AM.UserID AS AcctManager'
      #9',CS.CabinetJobStage'
      #9',((SELECT COUNT(*) '
      #9'  FROM PCJobData JDI'
      #9#9'INNER JOIN customteamlog CTLI ON CTLI.jobnum = JDI.ID'
      #9'  WHERE JDI.Part IN ('#39#39','#39'A'#39') '
      #9#9'AND JDI.ID <> JD.ID'
      #9#9'AND JDI.Sales_Initial NOT IN ('#39'IT'#39','#39'PD'#39','#39'PT'#39') '
      #9#9'AND JDI.Job_Location = JD.Job_Location '
      #9#9'AND CTLI.Street_Num = CTL.Street_Num '
      #9#9'AND LEFT(CTLI.Street_Name,1) = LEFT(CTL.Street_Name,1))'
      #9' - ISNULL((SELECT CASE WHEN COUNT(*) > 1 THEN COUNT(*) - 1 END'
      #9#9'FROM LinkedJobs'
      #9#9'WHERE LinkID IN ('
      #9#9#9#9'SELECT LinkID'
      #9#9#9#9'FROM LinkedJobs'
      #9#9#9#9'WHERE JobID = JD.ID)),0)'
      
        #9#9'- ISNULL((SELECT COUNT(*) FROM mpcs.dbo.NotLinked NL WHERE NL.' +
        'JobID = JD.ID),0) '
      #9#9') AS PossibleMatches '
      'FROM PCJobData JD'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      ' '#9'INNER JOIN vCabinetStage CS ON CS.ID = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      
        #9'LEFT OUTER JOIN AccountManagers AM ON AM.ID = JD.AccountManager' +
        'ID'
      'WHERE '
      #9'JD.Part IN ('#39#39','#39'A'#39') '
      #9'AND JD.Sales_Initial NOT IN ('#39'IT'#39','#39'PD'#39','#39'PT'#39')  '
      
        #9'AND CONVERT(VARCHAR(10),COALESCE(CTL.loggedin, CTL.LeadLoginDat' +
        'e), 120) BETWEEN CONVERT(VARCHAR(10),@STARTDATE, 120) AND CONVER' +
        'T(VARCHAR(10),@ENDDATE, 120)'
      #9'AND ((SELECT COUNT(*) '
      #9'  FROM PCJobData JDI'
      #9#9'INNER JOIN customteamlog CTLI ON CTLI.jobnum = JDI.ID'
      #9'  WHERE JDI.Part IN ('#39#39','#39'A'#39') '
      #9#9'AND JDI.ID <> JD.ID'
      #9#9'AND JDI.Sales_Initial NOT IN ('#39'IT'#39','#39'PD'#39','#39'PT'#39') '
      #9#9'AND JDI.Job_Location = JD.Job_Location '
      #9#9'AND CTLI.Street_Num = CTL.Street_Num '
      #9#9'AND LEFT(CTLI.Street_Name,1) = LEFT(CTL.Street_Name,1))'
      #9' - ISNULL((SELECT CASE WHEN COUNT(*) > 1 THEN COUNT(*) - 1 END'
      #9#9'FROM LinkedJobs'
      #9#9'WHERE LinkID IN ('
      #9#9#9#9'SELECT LinkID'
      #9#9#9#9'FROM LinkedJobs'
      #9#9#9#9'WHERE JobID = JD.ID)),0)'
      
        #9#9'- ISNULL((SELECT COUNT(*) FROM mpcs.dbo.NotLinked NL WHERE NL.' +
        'JobID = JD.ID),0) '
      #9#9') > 0')
    Left = 296
    Top = 113
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsDups: TDataSource
    DataSet = qryDups
    Left = 336
    Top = 113
  end
  object qryPermits: TFDQuery
    Connection = dmAccountManager.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.ReportDate'
      #9',P.PermitStatus'
      #9',P.WorkValuation'
      
        #9',ISNULL(P.SiteStreetNumber,'#39#39') + '#39' '#39'+ ISNULL(P.SiteStreetName,'#39 +
        #39') AS StreetAddress'
      #9',P.SiteCity'
      
        #9',CASE WHEN P.ContractorLinkedDate IS NULL THEN '#39'Non-Customer'#39' E' +
        'LSE '#39'Customer'#39' END AS Customer'
      #9',AM.UserID'
      #9',P.Rank_Test AS [Rank]'
      'FROM JobLeads.dbo.Permits P'
      
        #9'LEFT OUTER JOIN JobLeads.dbo.PermitAssignedTo A ON A.PermitID =' +
        ' P.ID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.AccountManagers AM ON AM.ID = A.Accoun' +
        'tManagerID'
      'WHERE P.ClosedDate IS NULL'
      #9'AND P.Rank_Test IN (1,2)'
      #9'AND A.PermitID IS NOT NULL')
    Left = 264
    Top = 353
  end
  object dsPermits: TDataSource
    DataSet = qryPermits
    Left = 304
    Top = 353
  end
end
