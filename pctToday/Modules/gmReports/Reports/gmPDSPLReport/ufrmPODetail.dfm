object frmPODetail: TfrmPODetail
  Left = 0
  Top = 0
  Caption = 'PO Detail'
  ClientHeight = 433
  ClientWidth = 830
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 830
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 125
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmPDSPLReport.imgList
      TabOrder = 0
      object btnCollapseAll: TPCTCollapseAll
        Left = 0
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPODetail
      end
      object btnExpandAll: TPCTExpandAll
        Left = 39
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPODetail
      end
      object ToolButton2: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btmExportToExcel: TToolButton
        Left = 86
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 18
        OnClick = btmExportToExcelClick
      end
    end
  end
  object pnlProductLine: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 830
    Height = 392
    Align = alClient
    Buttons = []
    Caption = 'Product Line'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdPODetail: TcxGrid
      Left = 1
      Top = 24
      Width = 822
      Height = 361
      Align = alClient
      TabOrder = 0
      ExplicitLeft = -2
      object tvPODetail: TcxGridDBTableView
        DataController.DataSource = dsPODetail
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvPODetailPO_NUM
          end
          item
            Format = '$,0.00;($,0.00)'
            Kind = skSum
            Position = spFooter
            Column = tvPODetailAmount
          end>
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
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmPDSPLReport.styOddRow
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
        object tvPODetailWOID: TcxGridDBColumn
          Caption = 'WO#'
          DataBinding.FieldName = 'WOID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '#'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPODetailWOPO: TcxGridDBColumn
          Caption = 'Work Order PO'
          DataBinding.FieldName = 'WOPO'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 55
        end
      end
      object lvPODetail: TcxGridLevel
        GridView = tvPODetail
      end
    end
  end
  object dsPODetail: TDataSource
    DataSet = qryPODetail
    Left = 272
    Top = 200
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 82
    Top = 172
  end
  object qryPODetail: TFDQuery
    Connection = dmPDSPLReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'JobID'
      #9',PO_NUM'
      #9',JobNumPart'
      #9',Date_Issued'
      #9',ShippedDate'
      #9',InstallCompleted'
      #9',CostDate'
      
        #9',RIGHT('#39'0000'#39'+CAST(YEAR(CostDate) AS VARCHAR(4)),4) +'#39'/'#39'+ RIGHT' +
        '('#39'00'#39'+CAST(MONTH(CostDate) AS VARCHAR(2)),2) AS CostPeriod'
      
        #9',RIGHT('#39'0000'#39'+CAST(YEAR(ShippedDate) AS VARCHAR(4)),4) +'#39'/'#39'+  R' +
        'IGHT('#39'00'#39'+CAST(MONTH(ShippedDate) AS VARCHAR(2)),2) AS ShippedPe' +
        'riod'
      
        #9',RIGHT('#39'0000'#39'+CAST(YEAR(InstallCompleted) AS VARCHAR(4)),4) +'#39'/' +
        #39'+  RIGHT('#39'00'#39'+CAST(MONTH(InstallCompleted) AS VARCHAR(2)),2) AS' +
        ' InstallPeriod'
      #9',CAST(RIGHT('#39'00'#39'+CAST(MONTH('
      #9#9'CASE'
      #9#9#9'WHEN CostDate IS NOT NULL THEN CostDate'
      
        #9#9#9'WHEN CostDate IS NULL AND ISNULL(Date_Issued,0) > ISNULL(Ship' +
        'pedDate,0) THEN Date_Issued'
      
        #9#9#9'WHEN CostDate IS NULL AND ISNULL(Date_Issued,0) <= ISNULL(Shi' +
        'ppedDate,0) THEN ShippedDate'
      #9#9'END) AS VARCHAR(2)),2) +'#39'/01/'#39'+ RIGHT('#39'0000'#39'+CAST(YEAR('
      #9#9'CASE'
      #9#9#9'WHEN CostDate IS NOT NULL THEN CostDate'
      
        #9#9#9'WHEN CostDate IS NULL AND ISNULL(Date_Issued,0) > ISNULL(Ship' +
        'pedDate,0) THEN Date_Issued'
      
        #9#9#9'WHEN CostDate IS NULL AND ISNULL(Date_Issued,0) <= ISNULL(Shi' +
        'ppedDate,0) THEN ShippedDate'
      #9#9'END) AS VARCHAR(4)),4) AS DATETIME) AS AccruedPeriodShipped'
      ''
      #9',CAST(RIGHT('#39'00'#39'+CAST(MONTH('
      #9#9'CASE'
      #9#9#9'WHEN CostDate IS NOT NULL THEN CostDate'
      
        #9#9#9'WHEN CostDate IS NULL AND ISNULL(Date_Issued,0) > ISNULL(Inst' +
        'allCompleted,0) THEN Date_Issued'
      
        #9#9#9'WHEN CostDate IS NULL AND ISNULL(Date_Issued,0) <= ISNULL(Ins' +
        'tallCompleted,0) THEN InstallCompleted'
      #9#9'END) AS VARCHAR(2)),2) +'#39'/01/'#39'+ RIGHT('#39'0000'#39'+CAST(YEAR('
      #9#9'CASE'
      #9#9#9'WHEN CostDate IS NOT NULL THEN CostDate'
      
        #9#9#9'WHEN CostDate IS NULL AND ISNULL(Date_Issued,0) > ISNULL(Inst' +
        'allCompleted,0) THEN Date_Issued'
      
        #9#9#9'WHEN CostDate IS NULL AND ISNULL(Date_Issued,0) <= ISNULL(Ins' +
        'tallCompleted,0) THEN InstallCompleted'
      #9#9'END) AS VARCHAR(4)),4) AS DATETIME) AS AccruedPeriodInstalled'
      #9',Amount'
      
        #9',CASE WHEN InstallPO = 1 THEN '#39'Labor'#39' ELSE '#39'Material'#39' END AS PO' +
        'Type'
      #9',ISNULL(WOID,0) AS WOID'
      #9',CASE WHEN ISNULL(WOID,0) = 0 THEN '#39'No'#39' ELSE '#39'Yes'#39' END AS WOPO'
      'FROM _vMTO_PurchaseOrders '
      'WHERE JOBID = :JobID AND ProductLineID = :ProductLineID')
    Left = 272
    Top = 153
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRODUCTLINEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
