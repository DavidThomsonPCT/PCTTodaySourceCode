object frmPODetail: TfrmPODetail
  Left = 0
  Top = 0
  Caption = 'PO Detail'
  ClientHeight = 207
  ClientWidth = 692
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
    Width = 692
    Height = 207
    Align = alClient
    TabOrder = 0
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
      Styles.ContentOdd = dmSolidSurfacePLReport.styOddRow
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
        Width = 64
      end
      object tvPODetailShippedDate: TcxGridDBColumn
        Caption = 'Shipped Date'
        DataBinding.FieldName = 'ShippedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvPODetailCostDate: TcxGridDBColumn
        Caption = 'Accrued Date'
        DataBinding.FieldName = 'CostDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvPODetailCostPeriod: TcxGridDBColumn
        Caption = 'Accrued Period'
        DataBinding.FieldName = 'CostPeriod'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPODetailShippedPeriod: TcxGridDBColumn
        Caption = 'Shipped Period'
        DataBinding.FieldName = 'ShippedPeriod'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPODetailAccruedPeriod: TcxGridDBColumn
        Caption = 'Calc. Accrued Period'
        DataBinding.FieldName = 'AccruedPeriod'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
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
    Connection = dmSolidSurfacePLReport.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'JobID'#13#10#9',PO_NUM'#13#10#9',JobNumPart'#13#10#9',Date_Issued'#13#10#9',Shippe' +
      'dDate'#13#10#9',CostDate'#13#10#9',RIGHT('#39'0000'#39'+CAST(YEAR(CostDate) AS VARCHAR' +
      '(4)),4) +'#39'/'#39'+ RIGHT('#39'00'#39'+CAST(MONTH(CostDate) AS VARCHAR(2)),2) ' +
      'AS CostPeriod'#13#10#9',RIGHT('#39'0000'#39'+CAST(YEAR(ShippedDate) AS VARCHAR(' +
      '4)),4) +'#39'/'#39'+  RIGHT('#39'00'#39'+CAST(MONTH(ShippedDate) AS VARCHAR(2)),' +
      '2) AS ShippedPeriod'#13#10#9',RIGHT('#39'0000'#39'+CAST(YEAR(CASE '#13#10#9#9'WHEN Cost' +
      'Date IS NOT NULL THEN CostDate'#13#10#9#9'WHEN CostDate IS NULL AND ISNU' +
      'LL(Date_Issued,0) > ISNULL(ShippedDate,0) THEN Date_Issued'#13#10#9#9'WH' +
      'EN CostDate IS NULL AND ISNULL(Date_Issued,0) <= ISNULL(ShippedD' +
      'ate,0) THEN ShippedDate'#13#10#9'END ) AS VARCHAR(4)),4) + '#39'/'#39'+RIGHT('#39'0' +
      '0'#39'+CAST(MONTH(CASE '#13#10#9#9'WHEN CostDate IS NOT NULL THEN CostDate'#13#10 +
      #9#9'WHEN CostDate IS NULL AND ISNULL(Date_Issued,0) > ISNULL(Shipp' +
      'edDate,0) THEN Date_Issued'#13#10#9#9'WHEN CostDate IS NULL AND ISNULL(D' +
      'ate_Issued,0) <= ISNULL(ShippedDate,0) THEN ShippedDate'#13#10#9'END ) ' +
      'AS VARCHAR(2)),2) AS AccruedPeriod'#13#10#9',Amount'#13#10#9',CASE WHEN Instal' +
      'lPO = 1 THEN '#39'Install'#39' ELSE '#39'Product'#39' END AS POType'#13#10'FROM _vMTO_' +
      'PurchaseOrders '#13#10'WHERE JOBID = :JobID AND ProductLine = '#39'Solid S' +
      'urface'#39
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '397448'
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
