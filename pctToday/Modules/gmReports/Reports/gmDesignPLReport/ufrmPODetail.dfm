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
      Styles.ContentOdd = dmDesignPLReport.styOddRow
      object tvPODetailJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPODetailPO_NUM: TcxGridDBColumn
        Caption = 'PO#'
        DataBinding.FieldName = 'PO_NUM'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPODetailJobNumPart: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNumPart'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPODetailDate_Issued: TcxGridDBColumn
        Caption = 'Date Issued'
        DataBinding.FieldName = 'Date_Issued'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvPODetailShippedDate: TcxGridDBColumn
        Caption = 'Shipped Date'
        DataBinding.FieldName = 'ShippedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvPODetailCostDate: TcxGridDBColumn
        Caption = 'Accrued Date'
        DataBinding.FieldName = 'CostDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvPODetailCostPeriod: TcxGridDBColumn
        Caption = 'Accrued Period'
        DataBinding.FieldName = 'CostPeriod'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPODetailShippedPeriod: TcxGridDBColumn
        Caption = 'Shipped Period'
        DataBinding.FieldName = 'ShippedPeriod'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPODetailAccruedPeriod: TcxGridDBColumn
        Caption = 'Calc. Accrued Period'
        DataBinding.FieldName = 'AccruedPeriod'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPODetailPOType: TcxGridDBColumn
        Caption = 'PO Type'
        DataBinding.FieldName = 'POType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPODetailAmount: TcxGridDBColumn
        DataBinding.FieldName = 'Amount'
        DataBinding.IsNullValueType = True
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
    Connection = dmDesignPLReport.dbMPCS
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
      'TH(InstallCompleted) AS VARCHAR(2)),2) AS InstallPeriod'#13#10#9',RIGHT' +
      '('#39'0000'#39'+CAST(YEAR(CASE '#13#10#9#9'WHEN CostDate IS NOT NULL THEN CostDa' +
      'te'#13#10#9#9'WHEN CostDate IS NULL AND ISNULL(Date_Issued,0) <= ISNULL(' +
      'InstallCompleted,0) THEN InstallCompleted'#13#10#9'END ) AS VARCHAR(4))' +
      ',4) + '#39'/'#39'+RIGHT('#39'00'#39'+CAST(MONTH(CASE '#13#10#9#9'WHEN CostDate IS NOT NU' +
      'LL THEN CostDate'#13#10#9#9'WHEN CostDate IS NULL AND ISNULL(Date_Issued' +
      ',0) <= ISNULL(InstallCompleted,0) THEN InstallCompleted'#13#10#9'END ) ' +
      'AS VARCHAR(2)),2) AS AccruedPeriod'#13#10#9',Amount'#13#10#9',CASE WHEN Instal' +
      'lPO = 1 THEN '#39'Labor'#39' ELSE '#39'Material'#39' END AS POType'#13#10'FROM _vMTO_P' +
      'urchaseOrders '#13#10'WHERE JOBID = :JobID AND ProductLineID = 9'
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
