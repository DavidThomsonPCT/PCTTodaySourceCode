object frmCloseRatio: TfrmCloseRatio
  Left = 0
  Top = 0
  BorderStyle = bsSingle
  Caption = 'Close Ratio'
  ClientHeight = 400
  ClientWidth = 869
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object grdCloseRation: TcxGrid
    Left = 0
    Top = 33
    Width = 869
    Height = 367
    Align = alClient
    TabOrder = 0
    object tvCloseRatio: TcxGridDBTableView
      OnEditing = tvCloseRatioEditing
      DataController.DataSource = dsCloseRatio
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'Sales_Initial'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCloseRatioTotal
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCloseRatioSold
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCloseRatioLost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCloseRatioNotAwarded
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvCloseRatioNeverbuilt
        end
        item
          Format = ',0%;(,0%)'
          Kind = skAverage
          Column = tvCloseRatioSoldPerc
        end
        item
          Format = ',0%;(,0%)'
          Kind = skAverage
          Column = tvCloseRatioLostPrec
        end
        item
          Format = ',0%;(,0%)'
          Kind = skAverage
          Column = tvCloseRatioNotAwardedPerc
        end
        item
          Format = ',0%;(,0%)'
          Kind = skAverage
          Column = tvCloseRatioNeverBuiltPerc
        end>
      OptionsBehavior.CellHints = True
      OptionsSelection.HideSelection = True
      OptionsSelection.InvertSelect = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      object tvCloseRatioSales_Initial: TcxGridDBColumn
        Caption = 'Sales Int'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvCloseRatioTotal: TcxGridDBColumn
        Caption = 'Total Sold & Closed Bids'
        DataBinding.FieldName = 'Total'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvCloseRatioSold: TcxGridDBColumn
        DataBinding.FieldName = 'Sold'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvCloseRatioSoldPerc: TcxGridDBColumn
        Caption = 'Sold %'
        DataBinding.FieldName = 'SoldPerc'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0%;(,0%)'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCloseRatioLost: TcxGridDBColumn
        DataBinding.FieldName = 'Lost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvCloseRatioLostPrec: TcxGridDBColumn
        Caption = 'Lost %'
        DataBinding.FieldName = 'LostPerc'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0%;(,0%)'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCloseRatioNotAwarded: TcxGridDBColumn
        Caption = 'Contractor Not Awarded'
        DataBinding.FieldName = 'NotAwarded'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvCloseRatioNotAwardedPerc: TcxGridDBColumn
        Caption = 'Contractor Not Awarded'
        DataBinding.FieldName = 'NotAwardedPerc'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0%;(,0%)'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCloseRatioNeverbuilt: TcxGridDBColumn
        Caption = 'Never Built'
        DataBinding.FieldName = 'Neverbuilt'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvCloseRatioNeverBuiltPerc: TcxGridDBColumn
        Caption = 'Never Built %'
        DataBinding.FieldName = 'NeverBuiltPerc'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0%;(,0%)'
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object lvCloseRatio: TcxGridLevel
      GridView = tvCloseRatio
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 869
    Height = 33
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 
      '                                                           Close' +
      ' Ratio YTD mm/dd/yyyy'
    CaptionColor = clWhite
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -19
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    CaptionHeight = 30
    OutlookLook = True
    Resizable = False
    TabOrder = 1
  end
  object qryCloseRatio: TFDQuery
    Connection = dmSalesKPI.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      ''
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @STARTYEAR DATETIME'
      'DECLARE @ENDDATE DATETIME'
      ''
      
        'SET @STARTDATE = CAST(MONTH(@REPORTDATE) AS VARCHAR(2))+'#39'/01/'#39'+C' +
        'AST(YEAR(@REPORTDATE) AS CHAR(4))'
      'SET @ENDDATE = @REPORTDATE'
      'SET @STARTYEAR = '#39'01/01/'#39'+CAST(YEAR(@REPORTDATE) AS CHAR(4))'
      ''
      'SELECT S.Sales_Initial'
      #9'--,SUM(S.Amount) AS Amount'
      
        #9',SUM(CASE WHEN Sales NOT IN ('#39'Lost'#39','#39'Not Awarded'#39','#39'Never Built'#39 +
        ') THEN S.Amount END) AS Total'
      #9',SUM(CASE WHEN Sales = '#39'Sales'#39' THEN S.Amount END) AS Sold'
      
        #9',(CASE WHEN SUM(CASE WHEN Sales NOT IN ('#39'Lost'#39','#39'Not Awarded'#39','#39'N' +
        'ever Built'#39') THEN S.Amount END) = 0 THEN 0 ELSE'
      
        #9#9'SUM(CASE WHEN Sales = '#39'Sales'#39' THEN S.Amount END) / SUM(CASE WH' +
        'EN Sales NOT IN ('#39'Lost'#39','#39'Not Awarded'#39','#39'Never Built'#39') THEN S.Amou' +
        'nt END) END) * 100 AS [SoldPerc]'
      #9',SUM(CASE WHEN Sales = '#39'Lost'#39' THEN S.Amount END) AS Lost'
      ''
      
        #9',(CASE WHEN SUM(CASE WHEN Sales NOT IN ('#39'Lost'#39','#39'Not Awarded'#39','#39'N' +
        'ever Built'#39') THEN S.Amount END) = 0 THEN 0 ELSE'
      
        #9#9'SUM(CASE WHEN Sales = '#39'Lost'#39' THEN S.Amount END) / SUM(CASE WHE' +
        'N Sales NOT IN ('#39'Lost'#39','#39'Not Awarded'#39','#39'Never Built'#39') THEN S.Amoun' +
        't END) END) * 100 AS [LostPerc]'
      ''
      
        #9',SUM(CASE WHEN Sales = '#39'Not Awarded'#39' THEN S.Amount END) AS NotA' +
        'warded'
      ''
      
        #9',(CASE WHEN SUM(CASE WHEN Sales NOT IN ('#39'Lost'#39','#39'Not Awarded'#39','#39'N' +
        'ever Built'#39') THEN S.Amount END) = 0 THEN 0 ELSE'
      
        #9#9'SUM(CASE WHEN Sales = '#39'Not Awarded'#39' THEN S.Amount END) / SUM(C' +
        'ASE WHEN Sales NOT IN ('#39'Lost'#39','#39'Not Awarded'#39','#39'Never Built'#39') THEN ' +
        'S.Amount END) END) * 100 AS [NotAwardedPerc]'
      ''
      
        #9',SUM(CASE WHEN Sales = '#39'Never Built'#39' THEN S.Amount END) AS Neve' +
        'rbuilt'
      ''
      
        #9',(CASE WHEN SUM(CASE WHEN Sales NOT IN ('#39'Lost'#39','#39'Not Awarded'#39','#39'N' +
        'ever Built'#39') THEN S.Amount END) = 0 THEN 0 ELSE'
      
        #9#9'SUM(CASE WHEN Sales = '#39'Never Built'#39' THEN S.Amount END) / SUM(C' +
        'ASE WHEN Sales NOT IN ('#39'Lost'#39','#39'Not Awarded'#39','#39'Never Built'#39') THEN ' +
        'S.Amount END) END) * 100 AS [NeverBuiltPerc]'
      #9
      'FROM '
      #9'(-- Sales'
      #9'SELECT JD.Sales_Initial'
      #9#9',JD.Sales_Amount AS Amount'
      #9#9','#39'Sales'#39' AS Sales'
      #9'FROM PCJobData JD'
      
        #9'WHERE (CONVERT(VARCHAR(10),JD.Approved_Sales,120) >= @STARTYEAR' +
        ')'
      #9#9'AND (CONVERT(VARCHAR(10),JD.Approved_Sales,120) <= @ENDDATE)'
      #9#9'AND (JD.Qualifying_Close_Date IS NULL)'
      '  '
      #9'UNION ALL'
      '  '
      #9'--Lost Sales'
      #9'SELECT JD.Sales_Initial'
      #9#9',- JD.Sales_Amount AS Amount'
      #9#9','#39'Sales'#39' AS Sales'
      #9'FROM PCJobData JD'
      #9#9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'
      
        #9'WHERE (CONVERT(VARCHAR(10),CTL.lost_sales_date,120) >= @STARTYE' +
        'AR)'
      #9#9'AND (CONVERT(VARCHAR(10),CTL.lost_sales_date,120) <= @ENDDATE)'
      #9#9'AND (JD.Qualifying_Close_Date IS NULL)'
      '  '
      #9'UNION ALL'
      '  '
      #9'--Closed Bids'
      #9'SELECT JD.Sales_Initial'
      #9#9',CTL.bidamount AS Amount'
      #9#9','#39'Closed'#39' AS Sales'
      #9'FROM PCJobData JD'
      #9#9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'
      
        #9'WHERE (CONVERT(VARCHAR(10),CTL.bidresultdate,120) >= @STARTYEAR' +
        ')'
      #9#9'AND (CONVERT(VARCHAR(10),CTL.bidresultdate,120) <= @ENDDATE)'
      #9#9'AND (JD.Qualifying_Close_Date IS NULL)'
      ''
      #9'UNION ALL '
      ''
      #9'SELECT JD.Sales_Initial'
      #9#9',SUM(CTL.bidamount) AS BidAmount'
      #9#9','#39'Lost'#39' AS Sales'
      #9'FROM dbo.PCJobData AS JD'
      #9#9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum '
      
        #9#9'LEFT OUTER JOIN dbo.BidCloseDetail AS BCD ON BCD.ID = CTL.Clos' +
        'e_Detail_ID'
      
        #9'WHERE CONVERT(VARCHAR(10),CTL.bidresultdate,120) BETWEEN CONVER' +
        'T(VARCHAR(10),@STARTYEAR,120) AND CONVERT(VARCHAR(10),@ENDDATE,1' +
        '20)'
      #9#9'AND BCD.Reason IN ('#39'lost'#39','#39'never bid'#39')'
      #9'GROUP BY JD.Sales_Initial'
      ''
      #9'UNION ALL '
      ''
      #9'SELECT JD.Sales_Initial'
      #9#9',SUM(CTL.bidamount) AS BidAmount'
      #9#9','#39'Not Awarded'#39' AS Sales'
      #9'FROM dbo.PCJobData AS JD'
      #9#9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum '
      
        #9#9'LEFT OUTER JOIN dbo.BidCloseDetail AS BCD ON BCD.ID = CTL.Clos' +
        'e_Detail_ID'
      
        #9'WHERE CONVERT(VARCHAR(10),CTL.bidresultdate,120) BETWEEN CONVER' +
        'T(VARCHAR(10),@STARTYEAR,120) AND CONVERT(VARCHAR(10),@ENDDATE,1' +
        '20)'
      #9#9'AND BCD.Reason IN ('#39'contractor not awarded'#39')'
      #9'GROUP BY JD.Sales_Initial'
      ''
      #9'UNION ALL '
      ''
      #9'SELECT JD.Sales_Initial'
      #9#9',SUM(CTL.bidamount) AS BidAmount'
      #9#9','#39'Never Built'#39' AS Sales'
      #9'FROM dbo.PCJobData AS JD'
      #9#9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum '
      
        #9#9'LEFT OUTER JOIN dbo.BidCloseDetail AS BCD ON BCD.ID = CTL.Clos' +
        'e_Detail_ID'
      
        #9'WHERE CONVERT(VARCHAR(10),CTL.bidresultdate,120) BETWEEN CONVER' +
        'T(VARCHAR(10),@STARTYEAR,120) AND CONVERT(VARCHAR(10),@ENDDATE,1' +
        '20)'
      #9#9'AND BCD.Reason IN ('#39'never built'#39')'
      #9'GROUP BY JD.Sales_Initial'
      '    ) S'
      'WHERE S.Sales_Initial IN '
      #9'(SELECT SalesRep '
      #9' FROM SalesReps '
      #9' WHERE Active = 1 '
      #9#9'AND IsSalesPerson = 1 '
      #9#9'AND LastJob > 0)'
      'GROUP BY S.Sales_Initial'
      'ORDER BY S.Sales_Initial'
      '')
    Left = 272
    Top = 184
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsCloseRatio: TDataSource
    DataSet = qryCloseRatio
    Left = 312
    Top = 184
  end
end
