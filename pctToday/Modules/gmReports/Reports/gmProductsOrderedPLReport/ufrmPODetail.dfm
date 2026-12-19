object frmPODetail: TfrmPODetail
  Left = 0
  Top = 0
  Caption = 'PO Detail'
  ClientHeight = 258
  ClientWidth = 794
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
  object grdPODetail: TcxGrid
    Left = 0
    Top = 0
    Width = 794
    Height = 258
    Align = alClient
    TabOrder = 0
    ExplicitWidth = 692
    ExplicitHeight = 207
    object tvPODetail: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsPODetail
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvPODetailPO_NUM
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = tvPODetailAmount
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmProductsOrderedPLReport.styOddRow
      object tvPODetailJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPODetailPO_NUM: TcxGridDBColumn
        Caption = 'PO#'
        DataBinding.FieldName = 'PO_NUM'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPODetailJobNumPart: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNumPart'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPODetailDate_Issued: TcxGridDBColumn
        Caption = 'Date Issued'
        DataBinding.FieldName = 'Date_Issued'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPODetailShippedDate: TcxGridDBColumn
        Caption = 'Shipped Date'
        DataBinding.FieldName = 'ShippedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPODetailInstallCompleted: TcxGridDBColumn
        Caption = 'Installed Date'
        DataBinding.FieldName = 'InstallCompleted'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPODetailCostDate: TcxGridDBColumn
        Caption = 'Accrued Date'
        DataBinding.FieldName = 'CostDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPODetailAccruedPeriodShipped: TcxGridDBColumn
        Caption = 'Accrued Period (Shipped)'
        DataBinding.FieldName = 'AccruedPeriodShipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/yyyy'
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvPODetailAccruedPeriodInstalled: TcxGridDBColumn
        Caption = 'Accrued Period (Installed)'
        DataBinding.FieldName = 'AccruedPeriodInstalled'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/yyyy'
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvPODetailPOType: TcxGridDBColumn
        Caption = 'PO Type'
        DataBinding.FieldName = 'POType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPODetailAmount: TcxGridDBColumn
        DataBinding.FieldName = 'Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
      end
    end
    object lvPODetail: TcxGridLevel
      GridView = tvPODetail
    end
  end
  object qryPODetail: TADODataSet
    Active = True
    Connection = dmProductsOrderedPLReport.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'JobID'#13#10#9',PO_NUM'#13#10#9',JobNumPart'#13#10#9',Date_Issued'#13#10#9',Shippe' +
      'dDate'#13#10#9',InstallCompleted'#13#10#9',CostDate'#13#10#9',RIGHT('#39'0000'#39'+CAST(YEAR(' +
      'CostDate) AS VARCHAR(4)),4) +'#39'/'#39'+ RIGHT('#39'00'#39'+CAST(MONTH(CostDate' +
      ') AS VARCHAR(2)),2) AS CostPeriod'#13#10#9',RIGHT('#39'0000'#39'+CAST(YEAR(Ship' +
      'pedDate) AS VARCHAR(4)),4) +'#39'/'#39'+  RIGHT('#39'00'#39'+CAST(MONTH(ShippedD' +
      'ate) AS VARCHAR(2)),2) AS ShippedPeriod'#13#10#9',RIGHT('#39'0000'#39'+CAST(YEA' +
      'R(InstallCompleted) AS VARCHAR(4)),4) +'#39'/'#39'+  RIGHT('#39'00'#39'+CAST(MON' +
      'TH(InstallCompleted) AS VARCHAR(2)),2) AS InstallPeriod'#13#10#9',CAST(' +
      'RIGHT('#39'00'#39'+CAST(MONTH('#13#10#9#9'CASE'#13#10#9#9#9'WHEN CostDate IS NOT NULL THE' +
      'N CostDate'#13#10#9#9#9'WHEN CostDate IS NULL AND ISNULL(Date_Issued,0) >' +
      ' ISNULL(ShippedDate,0) THEN Date_Issued'#13#10#9#9#9'WHEN CostDate IS NUL' +
      'L AND ISNULL(Date_Issued,0) <= ISNULL(ShippedDate,0) THEN Shippe' +
      'dDate'#13#10#9#9'END) AS VARCHAR(2)),2) +'#39'/01/'#39'+ RIGHT('#39'0000'#39'+CAST(YEAR(' +
      #13#10#9#9'CASE'#13#10#9#9#9'WHEN CostDate IS NOT NULL THEN CostDate'#13#10#9#9#9'WHEN Co' +
      'stDate IS NULL AND ISNULL(Date_Issued,0) > ISNULL(ShippedDate,0)' +
      ' THEN Date_Issued'#13#10#9#9#9'WHEN CostDate IS NULL AND ISNULL(Date_Issu' +
      'ed,0) <= ISNULL(ShippedDate,0) THEN ShippedDate'#13#10#9#9'END) AS VARCH' +
      'AR(4)),4) AS DATETIME) AS AccruedPeriodShipped'#13#10#13#10#9',CAST(RIGHT('#39 +
      '00'#39'+CAST(MONTH('#13#10#9#9'CASE'#13#10#9#9#9'WHEN CostDate IS NOT NULL THEN CostD' +
      'ate'#13#10#9#9#9'WHEN CostDate IS NULL AND ISNULL(Date_Issued,0) > ISNULL' +
      '(InstallCompleted,0) THEN Date_Issued'#13#10#9#9#9'WHEN CostDate IS NULL ' +
      'AND ISNULL(Date_Issued,0) <= ISNULL(InstallCompleted,0) THEN Ins' +
      'tallCompleted'#13#10#9#9'END) AS VARCHAR(2)),2) +'#39'/01/'#39'+ RIGHT('#39'0000'#39'+CA' +
      'ST(YEAR('#13#10#9#9'CASE'#13#10#9#9#9'WHEN CostDate IS NOT NULL THEN CostDate'#13#10#9#9 +
      #9'WHEN CostDate IS NULL AND ISNULL(Date_Issued,0) > ISNULL(Instal' +
      'lCompleted,0) THEN Date_Issued'#13#10#9#9#9'WHEN CostDate IS NULL AND ISN' +
      'ULL(Date_Issued,0) <= ISNULL(InstallCompleted,0) THEN InstallCom' +
      'pleted'#13#10#9#9'END) AS VARCHAR(4)),4) AS DATETIME) AS AccruedPeriodIn' +
      'stalled'#13#10#9',Amount'#13#10#9',CASE WHEN InstallPO = 1 THEN '#39'Labor'#39' ELSE '#39 +
      'Material'#39' END AS POType'#13#10'FROM _vMTO_PurchaseOrders '#13#10'WHERE JOBID' +
      ' = :JobID AND ProductLineID = :ProductLineID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '397448'
      end
      item
        Name = 'ProductLineID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 2
      end>
    Left = 296
    Top = 72
  end
  object dsPODetail: TDataSource
    DataSet = qryPODetail
    Left = 296
    Top = 120
  end
end
