object frmLostJobs: TfrmLostJobs
  Left = 1341
  Top = 107
  Caption = 'Lost Jobs To'
  ClientHeight = 800
  ClientWidth = 1620
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object pnlCompetitorInfo: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 1620
    Height = 65
    Align = alTop
    Buttons = []
    Caption = 'Competitor Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label1: TLabel
      Left = 32
      Top = 30
      Width = 75
      Height = 13
      Caption = 'Company Name'
    end
    object edtCompanyName: TcxDBTextEdit
      Left = 115
      Top = 27
      DataBinding.DataField = 'CompanyName'
      DataBinding.DataSource = dsCompetitor
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 206
    end
  end
  object pnlLostJobs: TJvCaptionPanel
    Left = 0
    Top = 65
    Width = 1620
    Height = 735
    Align = alClient
    Buttons = []
    Caption = 'Lost Jobs Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object grdLostJobs: TcxGrid
      Left = 1
      Top = 24
      Width = 1612
      Height = 704
      Align = alClient
      TabOrder = 0
      LookAndFeel.NativeStyle = False
      object tvLostJobs: TcxGridDBTableView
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
        OnEditing = tvLostJobsEditing
        DataController.DataSource = dsLostJobs
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvLostJobsJobNum
          end
          item
            Format = '$,0;-$0'
            Kind = skSum
            Position = spFooter
            Column = tvLostJobsBidAmount
          end
          item
            Format = '$,0;-$0'
            Kind = skAverage
            Position = spFooter
            Column = tvLostJobsBidPerLF
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvLostJobsLFbid
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvLostJobsJobNum
          end
          item
            Format = '$,0;-$,0'
            Kind = skSum
            Column = tvLostJobsBidAmount
          end
          item
            Format = '$,0;-$,0'
            Kind = skAverage
            Column = tvLostJobsBidPerLF
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvLostJobsLFbid
          end>
        DataController.Summary.SummaryGroups = <>
        DataController.Summary.OnAfterSummary = tvLostJobsDataControllerSummaryAfterSummary
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmCompetitors.styOddRow
        OnCustomDrawColumnHeader = tvLostJobsCustomDrawColumnHeader
        object tvLostJobsProductLine: TcxGridDBColumn
          Caption = 'Product Line'
          DataBinding.FieldName = 'ProductLine'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvLostJobsProductLineStylesGetContentStyle
          Width = 95
        end
        object tvLostJobsCompetitorID: TcxGridDBColumn
          Caption = 'Competitor ID'
          DataBinding.FieldName = 'CompetitorID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvLostJobsJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvLostJobsJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 52
        end
        object tvLostJobsPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 43
        end
        object tvLostJobsContractorID: TcxGridDBColumn
          Caption = 'Contr. ID'
          DataBinding.FieldName = 'ContractorID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 49
        end
        object tvLostJobsContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 175
        end
        object tvLostJobsJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvLostJobsJob_Location: TcxGridDBColumn
          Caption = 'Job Location'
          DataBinding.FieldName = 'Job_Location'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvLostJobsSales_Initial: TcxGridDBColumn
          Caption = 'Cab. Sales Rep'
          DataBinding.FieldName = 'Sales_Initial'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 58
        end
        object tvLostJobsBidType: TcxGridDBColumn
          Caption = 'Bid Type'
          DataBinding.FieldName = 'BidType'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvLostJobsBidDate: TcxGridDBColumn
          Caption = 'Bid Date'
          DataBinding.FieldName = 'BidDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 79
        end
        object tvLostJobsBidAmount: TcxGridDBColumn
          Caption = 'Bid Amount'
          DataBinding.FieldName = 'BidAmount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 104
        end
        object tvLostJobsLFbid: TcxGridDBColumn
          Caption = 'Cab. LF Bid'
          DataBinding.FieldName = 'LFbid'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvLostJobsBidPerLF: TcxGridDBColumn
          Caption = 'Cab. Bid Price / LF'
          DataBinding.FieldName = 'BidPerLF'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvLostJobsLostBidDate: TcxGridDBColumn
          Caption = 'Lost Bid Date'
          DataBinding.FieldName = 'LostBidDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvLostJobsLostBidReason: TcxGridDBColumn
          Caption = 'Lost Bid Reason'
          DataBinding.FieldName = 'LostBidReason'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvLostJobsLostBidDetail: TcxGridDBColumn
          Caption = 'Lost Bid Detail'
          DataBinding.FieldName = 'LostBidDetail'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvLostJobsLostComments: TcxGridDBColumn
          Caption = 'Lost Comments'
          DataBinding.FieldName = 'LostComments'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
      end
      object lvLostJobs: TcxGridLevel
        GridView = tvLostJobs
      end
    end
  end
  object qryLostJobs: TADODataSet
    Connection = dmCompetitors.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @COMPETITORID INT = :CompetitorID'#13#10'SELECT '#13#10#9' JD.ID'#13#10#9',J' +
      'D.ID AS JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.ContractorID'#13#10#9',C.Na' +
      'me AS Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.Sales_I' +
      'nitial AS SalesRep'#13#10#9',CTL.BidType'#13#10#9',CTL.bidsubmitted AS BidDate' +
      #13#10#9',CTL.BidAmount'#13#10#9',CTL.BidAmount AS CabBidAmount'#13#10#9',CTL.LFbid'#13 +
      #10#9',COALESCE (CTL.bidamount / NULLIF (CTL.LFbid, 0), 0) AS BidPer' +
      'LF'#13#10#9',CTL.bidresultdate AS LostBidDate'#13#10#9',CTL.bidresult AS LostB' +
      'idReason'#13#10#9',BCD.Detail AS LostBidDetail'#13#10#9',CTL.awardreason AS Lo' +
      'stComments'#13#10#9',CTL.CompetitorID'#13#10#9','#39'1 - Cabinets'#39' AS ProductLine'#13 +
      #10'FROM dbo.PCJobData AS JD '#13#10#9'INNER JOIN dbo.customteamlog AS CTL' +
      ' ON CTL.jobnum = JD.ID'#13#10#9'LEFT OUTER JOIN dbo.Contractor AS C ON ' +
      'C.ID = JD.ContractorID'#13#10#9'LEFT OUTER JOIN dbo.BidCloseDetail AS B' +
      'CD ON BCD.ID = CTL.Close_Detail_ID'#13#10'WHERE CTL.CompetitorID = @CO' +
      'MPETITORID'#13#10#9' '#13#10'UNION ALL'#13#10'SELECT AJ.App_Job_ID AS ID'#13#10#9',AJ.JobI' +
      'D'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.ContractorID'#13#10#9',C.Name AS Contra' +
      'ctor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',AJ.SalesRep'#13#10#9',CTL.Bid' +
      'Type'#13#10#9',AJ.BidSent_Date AS BidDate'#13#10#9',AJ.BidSent_Amount AS BidAm' +
      'ount'#13#10#9',CTL.bidamount AS CabBidAmount'#13#10#9',CTL.LFbid'#13#10#9',COALESCE (' +
      'CTL.bidamount / NULLIF (CTL.LFbid, 0), 0) AS BidPerLF'#13#10#9',AJ.Lost' +
      'Bid_Date AS LostBidDate'#13#10#9',AJ.LostBid_Reason  AS LostBidReason'#13#10 +
      #9',BCD.Detail AS LostBidDetail'#13#10#9',AJ.LostBid_Comments AS LostComm' +
      'ents'#13#10#9',CTL.CompetitorID'#13#10#9','#39'2 - Appliance'#39' AS ProductLine'#13#10'FROM' +
      ' dbo.Appliance_Jobs AS AJ'#13#10#9'INNER JOIN PCJobData JD ON JD.ID = A' +
      'J.JobID'#13#10#9'INNER JOIN dbo.customteamlog AS CTL ON CTL.jobnum = JD' +
      '.ID'#13#10#9'LEFT OUTER JOIN dbo.Contractor AS C ON C.ID = JD.Contracto' +
      'rID'#13#10#9'LEFT OUTER JOIN dbo.BidCloseDetail AS BCD ON BCD.ID = AJ.C' +
      'losedBidDetailID'#13#10'WHERE AJ.CompetitorID = @COMPETITORID'#13#10#9' '#13#10'UNI' +
      'ON ALL'#13#10'SELECT CJ.ID AS ID'#13#10#9',CJ.JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10 +
      #9',JD.ContractorID'#13#10#9',C.Name AS Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.J' +
      'ob_Location'#13#10#9',CJ.SalesRep'#13#10#9',CTL.BidType'#13#10#9',CJ.BidSent_Date AS ' +
      'BidDate'#13#10#9',CJ.BidSent_Amount AS BidAmount'#13#10#9',CTL.bidamount AS Ca' +
      'bBidAmount'#13#10#9',CTL.LFbid'#13#10#9',COALESCE (CTL.bidamount / NULLIF (CTL' +
      '.LFbid, 0), 0) AS BidPerLF'#13#10#9',CJ.LostBid_Date AS LostBidDate'#13#10#9',' +
      'CJ.LostBid_Reason  AS LostBidReason'#13#10#9',BCD.Detail AS LostBidDeta' +
      'il'#13#10#9',CJ.LostBid_Comments AS LostComments'#13#10#9',CTL.CompetitorID'#13#10#9 +
      ','#39'3 - Solid Surface'#39' AS ProductLine'#13#10'FROM dbo.CounterTop_Jobs AS' +
      ' CJ'#13#10#9'INNER JOIN PCJobData JD ON JD.ID = CJ.JobID'#13#10#9'INNER JOIN d' +
      'bo.customteamlog AS CTL ON CTL.jobnum = JD.ID'#13#10#9'LEFT OUTER JOIN ' +
      'dbo.Contractor AS C ON C.ID = JD.ContractorID'#13#10#9'LEFT OUTER JOIN ' +
      'dbo.BidCloseDetail AS BCD ON BCD.ID = CJ.ClosedBidDetailID'#13#10'WHER' +
      'E CJ.CompetitorID = @COMPETITORID'#13#10#9' '#13#10'UNION ALL'#13#10'SELECT FJ.ID A' +
      'S ID'#13#10#9',FJ.JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.ContractorID'#13#10#9',C' +
      '.Name AS Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',FJ.Sale' +
      'sRep'#13#10#9',CTL.BidType'#13#10#9',FJ.BidSent_Date AS BidDate'#13#10#9',FJ.BidSent_' +
      'Amount AS BidAmount'#13#10#9',CTL.bidamount AS CabBidAmount'#13#10#9',CTL.LFbi' +
      'd'#13#10#9',COALESCE (CTL.bidamount / NULLIF (CTL.LFbid, 0), 0) AS BidP' +
      'erLF'#13#10#9',FJ.LostBid_Date AS LostBidDate'#13#10#9',FJ.LostBid_Reason  AS ' +
      'LostBidReason'#13#10#9',BCD.Detail AS LostBidDetail'#13#10#9',FJ.LostBid_Comme' +
      'nts AS LostComments'#13#10#9',CTL.CompetitorID'#13#10#9','#39'4 - Flooring'#39' AS Pro' +
      'ductLine'#13#10'FROM dbo.Floor_Jobs AS FJ'#13#10#9'INNER JOIN PCJobData JD ON' +
      ' JD.ID = FJ.JobID'#13#10#9'INNER JOIN dbo.customteamlog AS CTL ON CTL.j' +
      'obnum = JD.ID'#13#10#9'LEFT OUTER JOIN dbo.Contractor AS C ON C.ID = JD' +
      '.ContractorID'#13#10#9'LEFT OUTER JOIN dbo.BidCloseDetail AS BCD ON BCD' +
      '.ID = FJ.ClosedBidDetailID'#13#10'WHERE FJ.CompetitorID = @COMPETITORI' +
      'D'#13#10#9' '#13#10'UNION ALL'#13#10'SELECT DJ.ID AS ID'#13#10#9',DJ.JobID'#13#10#9',JD.JobNum'#13#10#9 +
      ',JD.Part'#13#10#9',JD.ContractorID'#13#10#9',C.Name AS Contractor'#13#10#9',JD.Job_Na' +
      'me'#13#10#9',JD.Job_Location'#13#10#9',DJ.SalesRep'#13#10#9',CTL.BidType'#13#10#9',DJ.BidSen' +
      't_Date AS BidDate'#13#10#9',DJ.BidSent_Amount AS BidAmount'#13#10#9',CTL.bidam' +
      'ount AS CabBidAmount'#13#10#9',CTL.LFbid'#13#10#9',COALESCE (CTL.bidamount / N' +
      'ULLIF (CTL.LFbid, 0), 0) AS BidPerLF'#13#10#9',DJ.LostBid_Date AS LostB' +
      'idDate'#13#10#9',DJ.LostBid_Reason  AS LostBidReason'#13#10#9',BCD.Detail AS L' +
      'ostBidDetail'#13#10#9',DJ.LostBid_Comments AS LostComments'#13#10#9',CTL.Compe' +
      'titorID'#13#10#9','#39'5 - Design Service'#39' AS ProductLine'#13#10'FROM dbo.Design_' +
      'Jobs AS DJ'#13#10#9'INNER JOIN PCJobData JD ON JD.ID = DJ.JobID'#13#10#9'INNER' +
      ' JOIN dbo.customteamlog AS CTL ON CTL.jobnum = JD.ID'#13#10#9'LEFT OUTE' +
      'R JOIN dbo.Contractor AS C ON C.ID = JD.ContractorID'#13#10#9'LEFT OUTE' +
      'R JOIN dbo.BidCloseDetail AS BCD ON BCD.ID = DJ.ClosedBidDetailI' +
      'D'#13#10'WHERE DJ.CompetitorID = @COMPETITORID'#13#10#9' '#13#10'UNION ALL'#13#10'SELECT ' +
      'WJ.ID AS ID'#13#10#9',WJ.JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Contractor' +
      'ID'#13#10#9',C.Name AS Contractor'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',' +
      'WJ.SalesRep'#13#10#9',CTL.BidType'#13#10#9',WJ.BidSent_Date AS BidDate'#13#10#9',WJ.B' +
      'idSent_Amount AS BidAmount'#13#10#9',CTL.bidamount AS CabBidAmount'#13#10#9',C' +
      'TL.LFbid'#13#10#9',COALESCE (CTL.bidamount / NULLIF (CTL.LFbid, 0), 0) ' +
      'AS BidPerLF'#13#10#9',WJ.LostBid_Date AS LostBidDate'#13#10#9',WJ.LostBid_Reas' +
      'on  AS LostBidReason'#13#10#9',BCD.Detail AS LostBidDetail'#13#10#9',WJ.LostBi' +
      'd_Comments AS LostComments'#13#10#9',CTL.CompetitorID'#13#10#9','#39'6 - Window Co' +
      'vering'#39' AS ProductLine'#13#10'FROM dbo.Window_Jobs AS WJ'#13#10#9'INNER JOIN ' +
      'PCJobData JD ON JD.ID = WJ.JobID'#13#10#9'INNER JOIN dbo.customteamlog ' +
      'AS CTL ON CTL.jobnum = JD.ID'#13#10#9'LEFT OUTER JOIN dbo.Contractor AS' +
      ' C ON C.ID = JD.ContractorID'#13#10#9'LEFT OUTER JOIN dbo.BidCloseDetai' +
      'l AS BCD ON BCD.ID = WJ.ClosedBidDetailID'#13#10'WHERE WJ.CompetitorID' +
      ' = @COMPETITORID'#13#10#9' '
    Parameters = <
      item
        Name = 'CompetitorID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 6
      end>
    Left = 168
    Top = 176
  end
  object dsLostJobs: TDataSource
    DataSet = qryLostJobs
    Left = 168
    Top = 224
  end
  object qryCompetitor: TADODataSet
    Connection = dmCompetitors.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT *'#13#10'FROM Competitors.dbo.Competitors'#13#10'WHERE ID = :Competit' +
      'orID'
    Parameters = <
      item
        Name = 'CompetitorID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 6
      end>
    Left = 304
    Top = 176
  end
  object dsCompetitor: TDataSource
    DataSet = qryCompetitor
    Left = 304
    Top = 224
  end
end
