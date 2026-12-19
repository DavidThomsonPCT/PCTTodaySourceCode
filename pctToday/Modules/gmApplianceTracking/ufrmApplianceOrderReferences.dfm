object frmApplianceOrderReferences: TfrmApplianceOrderReferences
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Order References'
  ClientHeight = 273
  ClientWidth = 621
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 621
    Height = 273
    Align = alClient
    Buttons = []
    Caption = 'Order References'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    Resizable = False
    TabOrder = 0
    object grdRefs: TcxGrid
      Left = 1
      Top = 26
      Width = 613
      Height = 240
      Align = alClient
      TabOrder = 0
      object tvRefs: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsOrderRefs
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvRefsPO_Num
          end
          item
            Format = '$,0.00'
            Kind = skSum
            Column = tvRefsAmount
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmApplianceTracking.styOddRow
        object tvRefsJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvRefsPO_Num: TcxGridDBColumn
          Caption = 'PO#'
          DataBinding.FieldName = 'PO_Num'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 53
        end
        object tvRefsOrderReference: TcxGridDBColumn
          Caption = 'Order Reference'
          DataBinding.FieldName = 'OrderReference'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvRefsAmount: TcxGridDBColumn
          DataBinding.FieldName = 'Amount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvRefsPOType: TcxGridDBColumn
          Caption = 'PO Type'
          DataBinding.FieldName = 'POType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvRefsApprovedBy: TcxGridDBColumn
          Caption = 'Approved By'
          DataBinding.FieldName = 'ApprovedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvRefsApprovedDate: TcxGridDBColumn
          Caption = 'Approved Date'
          DataBinding.FieldName = 'ApprovedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 64
        end
        object tvRefsCancelledBy: TcxGridDBColumn
          Caption = 'Cancelled By'
          DataBinding.FieldName = 'CancelledBy'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvRefsCancelledDate: TcxGridDBColumn
          Caption = 'Cancelled Date'
          DataBinding.FieldName = 'CancelledDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 64
        end
      end
      object lvRefs: TcxGridLevel
        GridView = tvRefs
      end
    end
  end
  object dsOrderRefs: TDataSource
    DataSet = qryOrderRefs
    Left = 192
    Top = 168
  end
  object qryOrderRefs: TFDQuery
    Connection = dmApplianceTracking.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'JobID'
      #9',PO_Num'
      #9',OrderReference'
      #9',Amount'
      
        #9',CASE WHEN InstallPO = 1 THEN '#39'Install'#39' ELSE '#39'Product'#39' END AS P' +
        'OType'
      #9',ApprovedBy'
      #9',ApprovedDate'
      #9',CancelledBy'
      #9',CancelledDate '
      'FROM _MTO_PurchaseOrders '
      
        'WHERE JobID = :JobID AND ProductLine = '#39'Appliance'#39' AND OrderRefe' +
        'rence IS NOT NULL')
    Left = 136
    Top = 168
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
