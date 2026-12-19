object frmPODetail: TfrmPODetail
  Left = 0
  Top = 0
  Caption = 'PO Detail'
  ClientHeight = 376
  ClientWidth = 952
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
    Width = 952
    Height = 376
    Align = alClient
    TabOrder = 0
    object tvPODetail: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvPODetailEditing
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
      Styles.ContentOdd = dmFloorPLReport.styOddRow
      object tvPODetailProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvPODetailProductLineStylesGetContentStyle
        Width = 95
      end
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
        Width = 72
      end
      object tvPODetailShippedDate: TcxGridDBColumn
        Caption = 'Shipped Date'
        DataBinding.FieldName = 'ShippedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvPODetailInstallCompleted: TcxGridDBColumn
        Caption = 'Install Date'
        DataBinding.FieldName = 'InstallCompleted'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvPODetailCostDate: TcxGridDBColumn
        Caption = 'Accrued Date'
        DataBinding.FieldName = 'CostDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 72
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
        Caption = 'Install Period'
        DataBinding.FieldName = 'ShippedPeriod'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPODetailInstalledPeriod: TcxGridDBColumn
        Caption = 'Installed Period'
        DataBinding.FieldName = 'InstalledPeriod'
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
    Connection = dmFloorPLReport.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9'ProductLine'#13#10#9',JobID'#13#10#9',PO_NUM'#13#10#9',JobNumPart'#13#10#9',Date_Is' +
      'sued'#13#10#9',ShippedDate'#13#10#9',InstallCompleted'#13#10#9',CostDate'#13#10#9',RIGHT('#39'00' +
      '00'#39'+CAST(YEAR(CostDate) AS VARCHAR(4)),4) +'#39'/'#39'+ RIGHT('#39'00'#39'+CAST(' +
      'MONTH(CostDate) AS VARCHAR(2)),2) AS CostPeriod'#13#10#9',RIGHT('#39'0000'#39'+' +
      'CAST(YEAR(ShippedDate) AS VARCHAR(4)),4) +'#39'/'#39'+  RIGHT('#39'00'#39'+CAST(' +
      'MONTH(ShippedDate) AS VARCHAR(2)),2) AS ShippedPeriod'#13#10#9',RIGHT('#39 +
      '0000'#39'+CAST(YEAR(InstallCompleted) AS VARCHAR(4)),4) +'#39'/'#39'+  RIGHT' +
      '('#39'00'#39'+CAST(MONTH(InstallCompleted) AS VARCHAR(2)),2) AS Installe' +
      'dPeriod'#13#10#13#10#9',RIGHT('#39'0000'#39'+CAST(YEAR(CASE '#13#10#9#9'WHEN CostDate IS NO' +
      'T NULL THEN CostDate ELSE InstallCompleted'#13#10#9'END ) AS VARCHAR(4)' +
      '),4) + '#39'/'#39'+RIGHT('#39'00'#39'+CAST(MONTH(CASE '#13#10#9#9'WHEN CostDate IS NOT N' +
      'ULL THEN CostDate ELSE InstallCompleted'#13#10#9'END ) AS VARCHAR(2)),2' +
      ') AS AccruedPeriod'#13#10#13#10#9',Amount'#13#10#9',CASE WHEN InstallPO = 1 THEN '#39 +
      'Install'#39' ELSE '#39'Product'#39' END AS POType'#13#10'FROM _vMTO_PurchaseOrders' +
      ' '#13#10'WHERE JOBID = :JobID AND ProductLine IN ('#39'Flooring'#39','#39'Tile'#39','#39'W' +
      'ood'#39','#39'Carpet'#39')'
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
  object srProductLines: TcxStyleRepository
    Left = 447
    Top = 112
    PixelsPerInch = 96
    object styDesignService: TcxStyle
      AssignedValues = [svColor]
      Color = 12106214
    end
    object styCabinets: TcxStyle
      AssignedValues = [svColor]
      Color = clSkyBlue
    end
    object stySolidSurface: TcxStyle
      AssignedValues = [svColor]
      Color = clYellow
    end
    object styFloor: TcxStyle
      AssignedValues = [svColor]
      Color = 536920319
    end
    object styAppliances: TcxStyle
      AssignedValues = [svColor]
      Color = clMoneyGreen
    end
    object styWindow: TcxStyle
      AssignedValues = [svColor]
      Color = 546815685
    end
    object styAccountManager: TcxStyle
      AssignedValues = [svColor]
      Color = 4774911
    end
    object styAdmin: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object styWood: TcxStyle
      AssignedValues = [svColor]
      Color = 551207116
    end
    object styCarpet: TcxStyle
      AssignedValues = [svColor]
      Color = 542411668
    end
    object styTile: TcxStyle
      AssignedValues = [svColor]
      Color = 33603839
    end
  end
end
