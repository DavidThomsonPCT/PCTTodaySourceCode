object frmFinalizedDetails: TfrmFinalizedDetails
  Left = 0
  Top = 0
  Caption = 'Finalized Details'
  ClientHeight = 315
  ClientWidth = 616
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlDetails: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 616
    Height = 315
    Align = alClient
    Buttons = []
    Caption = 'Finalized Details'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object grdDetails: TcxGrid
      Left = 1
      Top = 24
      Width = 608
      Height = 284
      Align = alClient
      TabOrder = 0
      object tvDetails: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsDetails
        DataController.KeyFieldNames = 'JobID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvDetailsJobNum
          end
          item
            Format = '$,0.00;($,0.00)'
            Kind = skSum
            Column = tvDetailsFinalizedAmount
          end
          item
            Format = '$,0.00;($,0.00)'
            Kind = skSum
            Column = tvDetailsDepositAmount
          end
          item
            Format = '$,0.00;($,0.00)'
            Kind = skSum
            Column = tvDetailsDesignDepositAmount
          end
          item
            Format = '$,0.00;($,0.00)'
            Kind = skSum
            Column = tvDetailsRemainingBalance
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmAccounting.styOddRow
        object tvDetailsJobID: TcxGridDBColumn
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
        object tvDetailsJobNum: TcxGridDBColumn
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
          Width = 55
        end
        object tvDetailsPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvDetailsProductLine: TcxGridDBColumn
          Caption = 'Product Line'
          DataBinding.FieldName = 'ProductLine'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvDetailsProductLineID: TcxGridDBColumn
          Caption = 'Product Line ID'
          DataBinding.FieldName = 'ProductLineID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvDetailsFinalizedAmount: TcxGridDBColumn
          Caption = 'Finalized Amount'
          DataBinding.FieldName = 'FinalizedAmount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvDetailsDepositAmount: TcxGridDBColumn
          Caption = 'Deposit Amount'
          DataBinding.FieldName = 'DepositAmount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvDetailsDesignDepositAmount: TcxGridDBColumn
          Caption = 'Design Deposit Amount'
          DataBinding.FieldName = 'DesignDepositAmount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvDetailsRemainingBalance: TcxGridDBColumn
          Caption = 'Remaining Balance'
          DataBinding.FieldName = 'RemainingBalance'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
      end
      object lvDetails: TcxGridLevel
        GridView = tvDetails
      end
    end
  end
  object qryDetails: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBNUM INT = :JobNum'#13#10'DECLARE @PART VARCHAR(10) = :Part' +
      #13#10'DECLARE @CC VARCHAR(10)'#13#10#13#10'IF LEN(@PART) = 0'#13#10'BEGIN'#13#10#9'SET @CC ' +
      '= '#39'CC%'#39#13#10'END'#13#10#13#10'BEGIN'#13#10#9'IF ISNUMERIC(SUBSTRING(@PART,1,1)) = 1'#13#10 +
      #9'BEGIN'#13#10#9#9'SET @CC = @PART+'#39'-CC%'#39#13#10#13#10#9#9'SELECT '#13#10#9#9#9'F.JobID'#13#10#9#9#9',J' +
      'D.JobNum'#13#10#9#9#9',JD.Part'#9#9#9#13#10#9#9#9',F.ProductLineID'#13#10#9#9#9',PL.ProductLin' +
      'e'#13#10#9#9#9',(FinalizedAmount) AS FinalizedAmount'#13#10#9#9#9',(DepositAmount)' +
      ' AS DepositAmount'#13#10#9#9#9',(DesignDepositAmount) AS DesignDepositAmo' +
      'unt'#13#10#9#9#9',(FinalizedAmount) - ((DepositAmount)+(DesignDepositAmou' +
      'nt)) AS RemainingBalance'#13#10#9#9'FROM '#13#10#9#9#9'(SELECT '#13#10#9#9#9#9'P.ID AS Prod' +
      'uctID'#13#10#9#9#9#9',P.ID AS JobID'#13#10#9#9#9#9',ISNULL(Finalized_Sales_Amount,0)' +
      ' AS FinalizedAmount'#13#10#9#9#9#9',ISNULL(Deposit_Amount,0) AS DepositAmo' +
      'unt'#13#10#9#9#9#9',ISNULL(Design_Deposit_Amount,0) AS DesignDepositAmount' +
      #13#10#9#9#9#9',1 AS ProductLineID'#13#10#9#9#9'FROM PCJobData P'#13#10#9#9#9'WHERE JobNum ' +
      '= @JOBNUM AND (Part = @PART OR Part LIKE @CC)'#13#10#9#9#9'UNION ALL'#13#10#9#9#9 +
      'SELECT'#13#10#9#9#9#9'P.ID AS ProductID'#13#10#9#9#9#9',P.JobID AS JobID'#13#10#9#9#9#9',ISNUL' +
      'L(Finalized_Amount,0)'#13#10#9#9#9#9',ISNULL(Deposit_Amount,0)'#13#10#9#9#9#9',0'#13#10#9#9 +
      #9#9',2 AS ProductLineID'#13#10#9#9#9'FROM Appliance_Jobs P'#13#10#9#9#9#9'INNER JOIN ' +
      '(SELECT ID FROM PCJobData WHERE JobNum = @JOBNUM AND (Part = @PA' +
      'RT OR Part LIKE @CC)) JD ON JD.ID = P.JobID'#13#10#9#9#9'UNION ALL'#13#10#9#9#9'SE' +
      'LECT'#13#10#9#9#9#9'P.ID AS ProductID'#13#10#9#9#9#9',P.JobID AS JobID'#13#10#9#9#9#9',ISNULL(' +
      'Finalized_Amount,0)'#13#10#9#9#9#9',ISNULL(Deposit_Amount,0)'#13#10#9#9#9#9',0'#13#10#9#9#9#9 +
      ',3 AS ProductLineID'#13#10#9#9#9'FROM CounterTop_Jobs P'#13#10#9#9#9#9'INNER JOIN (' +
      'SELECT ID FROM PCJobData WHERE JobNum = @JOBNUM AND (Part = @PAR' +
      'T OR Part LIKE @CC)) JD ON JD.ID = P.JobID'#13#10#9#9#9'UNION ALL'#13#10#9#9#9'SEL' +
      'ECT'#13#10#9#9#9#9'P.ID AS ProductID'#13#10#9#9#9#9',P.JobID AS JobID'#13#10#9#9#9#9',ISNULL(F' +
      'inalized_Amount,0)'#13#10#9#9#9#9',ISNULL(Deposit_Amount,0)'#13#10#9#9#9#9',0'#13#10#9#9#9#9',' +
      '5 AS ProductLineID'#13#10#9#9#9'FROM Tile_Jobs P'#13#10#9#9#9#9'INNER JOIN (SELECT ' +
      'ID FROM PCJobData WHERE JobNum = @JOBNUM AND (Part = @PART OR Pa' +
      'rt LIKE @CC)) JD ON JD.ID = P.JobID'#13#10#9#9#9'UNION ALL'#13#10#9#9#9'SELECT'#13#10#9#9 +
      #9#9'P.ID AS ProductID'#13#10#9#9#9#9',P.JobID AS JobID'#13#10#9#9#9#9',ISNULL(Finalize' +
      'd_Amount,0)'#13#10#9#9#9#9',ISNULL(Deposit_Amount,0)'#13#10#9#9#9#9',0'#13#10#9#9#9#9',6 AS Pr' +
      'oductLineID'#13#10#9#9#9'FROM Wood_Jobs P'#13#10#9#9#9#9'INNER JOIN (SELECT ID FROM' +
      ' PCJobData WHERE JobNum = @JOBNUM AND (Part = @PART OR Part LIKE' +
      ' @CC)) JD ON JD.ID = P.JobID'#13#10#9#9#9'UNION ALL'#13#10#9#9#9'SELECT'#13#10#9#9#9#9'P.ID ' +
      'AS ProductID'#13#10#9#9#9#9',P.JobID AS JobID'#13#10#9#9#9#9',ISNULL(Finalized_Amoun' +
      't,0)'#13#10#9#9#9#9',ISNULL(Deposit_Amount,0)'#13#10#9#9#9#9',0'#13#10#9#9#9#9',7 AS ProductLi' +
      'neID'#13#10#9#9#9'FROM Carpet_Jobs P'#13#10#9#9#9#9'INNER JOIN (SELECT ID FROM PCJo' +
      'bData WHERE JobNum = @JOBNUM AND (Part = @PART OR Part LIKE @CC)' +
      ') JD ON JD.ID = P.JobID'#13#10#9#9#9'UNION ALL'#13#10#9#9#9'SELECT'#13#10#9#9#9#9'P.ID AS Pr' +
      'oductID'#13#10#9#9#9#9',P.JobID AS JobID'#13#10#9#9#9#9',ISNULL(Finalized_Amount,0)'#13 +
      #10#9#9#9#9',ISNULL(Deposit_Amount,0)'#13#10#9#9#9#9',0'#13#10#9#9#9#9',8 AS ProductLineID'#13 +
      #10#9#9#9'FROM Window_Jobs P'#13#10#9#9#9#9'INNER JOIN (SELECT ID FROM PCJobData' +
      ' WHERE JobNum = @JOBNUM AND (Part = @PART OR Part LIKE @CC)) JD ' +
      'ON JD.ID = P.JobID'#13#10#9#9#9'UNION ALL'#13#10#9#9#9'SELECT'#13#10#9#9#9#9'P.ID AS Product' +
      'ID'#13#10#9#9#9#9',P.JobID AS JobID'#13#10#9#9#9#9',ISNULL(Finalized_Amount,0)'#13#10#9#9#9#9 +
      ',ISNULL(Deposit_Amount,0)'#13#10#9#9#9#9',0'#13#10#9#9#9#9',9 AS ProductLineID'#13#10#9#9#9'F' +
      'ROM Design_Jobs P'#13#10#9#9#9#9'INNER JOIN (SELECT ID FROM PCJobData WHER' +
      'E JobNum = @JOBNUM AND (Part = @PART OR Part LIKE @CC)) JD ON JD' +
      '.ID = P.JobID) F'#13#10#9#9'INNER JOIN PCJobData JD ON JD.ID = F.JobID'#13#10 +
      #9#9'LEFT OUTER JOIN ProductLine PL ON PL.ID = F.ProductLineID'#13#10#9'EN' +
      'D'#13#10#9'ELSE'#13#10#9'BEGIN'#13#10#9#9'SELECT '#13#10#9#9#9'F.JobID'#13#10#9#9#9',JD.JobNum'#13#10#9#9#9',JD.P' +
      'art'#9#9#9#13#10#9#9#9',F.ProductLineID'#13#10#9#9#9',PL.ProductLine'#13#10#9#9#9',(FinalizedA' +
      'mount) AS FinalizedAmount'#13#10#9#9#9',(DepositAmount) AS DepositAmount'#13 +
      #10#9#9#9',(DesignDepositAmount) AS DesignDepositAmount'#13#10#9#9#9',(Finalize' +
      'dAmount) - ((DepositAmount)+(DesignDepositAmount)) AS RemainingB' +
      'alance'#13#10#9#9'FROM '#13#10#9#9#9'(SELECT '#13#10#9#9#9#9'P.ID AS ProductID'#13#10#9#9#9#9',P.ID A' +
      'S JobID'#13#10#9#9#9#9',ISNULL(Finalized_Sales_Amount,0) AS FinalizedAmoun' +
      't'#13#10#9#9#9#9',ISNULL(Deposit_Amount,0) AS DepositAmount'#13#10#9#9#9#9',ISNULL(D' +
      'esign_Deposit_Amount,0) AS DesignDepositAmount'#13#10#9#9#9#9',1 AS Produc' +
      'tLineID'#13#10#9#9#9'FROM PCJobData P'#13#10#9#9#9'WHERE JobNum = @JOBNUM AND (ISN' +
      'UMERIC(SUBSTRING(Part,1,1)) = 0)'#13#10#9#9#9'UNION ALL'#13#10#9#9#9'SELECT'#13#10#9#9#9#9'P' +
      '.ID AS ProductID'#13#10#9#9#9#9',P.JobID AS JobID'#13#10#9#9#9#9',ISNULL(Finalized_A' +
      'mount,0)'#13#10#9#9#9#9',ISNULL(Deposit_Amount,0)'#13#10#9#9#9#9',0'#13#10#9#9#9#9',2 AS Produ' +
      'ctLineID'#13#10#9#9#9'FROM Appliance_Jobs P'#13#10#9#9#9#9'INNER JOIN (SELECT ID FR' +
      'OM PCJobData WHERE JobNum = @JOBNUM AND (ISNUMERIC(SUBSTRING(Par' +
      't,1,1)) = 0)) JD ON JD.ID = P.JobID'#13#10#9#9#9'UNION ALL'#13#10#9#9#9'SELECT'#13#10#9#9 +
      #9#9'P.ID AS ProductID'#13#10#9#9#9#9',P.JobID AS JobID'#13#10#9#9#9#9',ISNULL(Finalize' +
      'd_Amount,0)'#13#10#9#9#9#9',ISNULL(Deposit_Amount,0)'#13#10#9#9#9#9',0'#13#10#9#9#9#9',3 AS Pr' +
      'oductLineID'#13#10#9#9#9'FROM CounterTop_Jobs P'#13#10#9#9#9#9'INNER JOIN (SELECT I' +
      'D FROM PCJobData WHERE JobNum = @JOBNUM AND (ISNUMERIC(SUBSTRING' +
      '(Part,1,1)) = 0)) JD ON JD.ID = P.JobID'#13#10#9#9#9'UNION ALL'#13#10#9#9#9'SELECT' +
      #13#10#9#9#9#9'P.ID AS ProductID'#13#10#9#9#9#9',P.JobID AS JobID'#13#10#9#9#9#9',ISNULL(Fina' +
      'lized_Amount,0)'#13#10#9#9#9#9',ISNULL(Deposit_Amount,0)'#13#10#9#9#9#9',0'#13#10#9#9#9#9',5 A' +
      'S ProductLineID'#13#10#9#9#9'FROM Tile_Jobs P'#13#10#9#9#9#9'INNER JOIN (SELECT ID ' +
      'FROM PCJobData WHERE JobNum = @JOBNUM AND (ISNUMERIC(SUBSTRING(P' +
      'art,1,1)) = 0)) JD ON JD.ID = P.JobID'#13#10#9#9#9'UNION ALL'#13#10#9#9#9'SELECT'#13#10 +
      #9#9#9#9'P.ID AS ProductID'#13#10#9#9#9#9',P.JobID AS JobID'#13#10#9#9#9#9',ISNULL(Finali' +
      'zed_Amount,0)'#13#10#9#9#9#9',ISNULL(Deposit_Amount,0)'#13#10#9#9#9#9',0'#13#10#9#9#9#9',6 AS ' +
      'ProductLineID'#13#10#9#9#9'FROM Wood_Jobs P'#13#10#9#9#9#9'INNER JOIN (SELECT ID FR' +
      'OM PCJobData WHERE JobNum = @JOBNUM AND (ISNUMERIC(SUBSTRING(Par' +
      't,1,1)) = 0)) JD ON JD.ID = P.JobID'#13#10#9#9#9'UNION ALL'#13#10#9#9#9'SELECT'#13#10#9#9 +
      #9#9'P.ID AS ProductID'#13#10#9#9#9#9',P.JobID AS JobID'#13#10#9#9#9#9',ISNULL(Finalize' +
      'd_Amount,0)'#13#10#9#9#9#9',ISNULL(Deposit_Amount,0)'#13#10#9#9#9#9',0'#13#10#9#9#9#9',7 AS Pr' +
      'oductLineID'#13#10#9#9#9'FROM Carpet_Jobs P'#13#10#9#9#9#9'INNER JOIN (SELECT ID FR' +
      'OM PCJobData WHERE JobNum = @JOBNUM AND (ISNUMERIC(SUBSTRING(Par' +
      't,1,1)) = 0)) JD ON JD.ID = P.JobID'#13#10#9#9#9'UNION ALL'#13#10#9#9#9'SELECT'#13#10#9#9 +
      #9#9'P.ID AS ProductID'#13#10#9#9#9#9',P.JobID AS JobID'#13#10#9#9#9#9',ISNULL(Finalize' +
      'd_Amount,0)'#13#10#9#9#9#9',ISNULL(Deposit_Amount,0)'#13#10#9#9#9#9',0'#13#10#9#9#9#9',8 AS Pr' +
      'oductLineID'#13#10#9#9#9'FROM Window_Jobs P'#13#10#9#9#9#9'INNER JOIN (SELECT ID FR' +
      'OM PCJobData WHERE JobNum = @JOBNUM AND (ISNUMERIC(SUBSTRING(Par' +
      't,1,1)) = 0)) JD ON JD.ID = P.JobID'#13#10#9#9#9'UNION ALL'#13#10#9#9#9'SELECT'#13#10#9#9 +
      #9#9'P.ID AS ProductID'#13#10#9#9#9#9',P.JobID AS JobID'#13#10#9#9#9#9',ISNULL(Finalize' +
      'd_Amount,0)'#13#10#9#9#9#9',ISNULL(Deposit_Amount,0)'#13#10#9#9#9#9',0'#13#10#9#9#9#9',9 AS Pr' +
      'oductLineID'#13#10#9#9#9'FROM Design_Jobs P'#13#10#9#9#9#9'INNER JOIN (SELECT ID FR' +
      'OM PCJobData WHERE JobNum = @JOBNUM AND (ISNUMERIC(SUBSTRING(Par' +
      't,1,1)) = 0)) JD ON JD.ID = P.JobID) F'#13#10#9#9'INNER JOIN PCJobData J' +
      'D ON JD.ID = F.JobID'#13#10#9#9'LEFT OUTER JOIN ProductLine PL ON PL.ID ' +
      '= F.ProductLineID'#13#10#9'END'#13#10'END'
    Parameters = <
      item
        Name = 'JobNum'
        DataType = ftInteger
        Size = -1
        Value = 42765
      end
      item
        Name = 'Part'
        DataType = ftString
        Size = 1
        Value = 'A'
      end>
    Left = 176
    Top = 144
  end
  object dsDetails: TDataSource
    DataSet = qryDetails
    Left = 176
    Top = 200
  end
end
