object frmPurchaseOrders: TfrmPurchaseOrders
  Left = 0
  Top = 0
  Caption = 'Purchase Orders'
  ClientHeight = 446
  ClientWidth = 685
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 685
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmOperations.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 8
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPO
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 47
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPO
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
  end
  object pnlPO: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 685
    Height = 405
    Align = alClient
    Buttons = []
    Caption = 'Purchase Orders'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdPO: TcxGrid
      Left = 1
      Top = 24
      Width = 677
      Height = 374
      Align = alClient
      TabOrder = 0
      object tvPO: TcxGridDBTableView
        OnDblClick = tvPODblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvPOEditing
        DataController.DataSource = dsPOs
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvPOPONum
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Position = spFooter
            Column = tvPOAmount
          end
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvPOAckByVendorDate
          end
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvPOCompleteDate
          end
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvPODate_Issued
          end
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvPOMaterialDeliveredDate
          end
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvPOMaterialReceivedDate
          end
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvPOSentToVendorDate
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvPOAmount
          end
          item
            Format = ',0'
            Kind = skCount
            Column = tvPOPONum
          end
          item
            Format = ',0'
            Kind = skCount
            Column = tvPOCompleteDate
          end
          item
            Format = ',0'
            Kind = skCount
            Column = tvPODate_Issued
          end
          item
            Format = ',0'
            Kind = skCount
            Column = tvPOSentToVendorDate
          end
          item
            Format = ',0'
            Kind = skCount
            Column = tvPOAckByVendorDate
          end
          item
            Format = ',0'
            Kind = skCount
            Column = tvPOMaterialReceivedDate
          end
          item
            Format = ',0'
            Kind = skCount
            Column = tvPOMaterialDeliveredDate
          end>
        DataController.Summary.SummaryGroups = <>
        DataController.Summary.Options = [soNullIgnore]
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsSelection.CellSelect = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmOperations.styOddRow
        OnCustomDrawColumnHeader = tvPOCustomDrawColumnHeader
        object tvPOJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 59
        end
        object tvPOPONum: TcxGridDBColumn
          Caption = 'PO#'
          DataBinding.FieldName = 'PO_Num'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 53
        end
        object tvPOProductLineID: TcxGridDBColumn
          Caption = 'Product LineID'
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
        object tvPOProductLine: TcxGridDBColumn
          DataBinding.FieldName = 'ProductLine'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 69
        end
        object tvPODate_Issued: TcxGridDBColumn
          Caption = 'PO Issued'
          DataBinding.FieldName = 'Date_Issued'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvPOSentToVendorDate: TcxGridDBColumn
          Caption = 'Sent To Vendor'
          DataBinding.FieldName = 'SentToVendorDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvPOAckByVendorDate: TcxGridDBColumn
          Caption = 'Ack By Vendor'
          DataBinding.FieldName = 'AckByVendorDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvPOCompleteDate: TcxGridDBColumn
          Caption = 'Order Complete'
          DataBinding.FieldName = 'CompleteDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvPOMaterialReceivedDate: TcxGridDBColumn
          Caption = 'Material Received'
          DataBinding.FieldName = 'MaterialReceivedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvPOMaterialDeliveredDate: TcxGridDBColumn
          Caption = 'Material Delivered'
          DataBinding.FieldName = 'MaterialDeliveredDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvPOMatLab: TcxGridDBColumn
          Caption = 'Materials / Labor'
          DataBinding.FieldName = 'MatLab'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 66
        end
        object tvPOAmount: TcxGridDBColumn
          DataBinding.FieldName = 'Amount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvPO: TcxGridLevel
        GridView = tvPO
      end
    end
  end
  object dsPOs: TDataSource
    DataSet = qryPOs
    Left = 592
    Top = 263
  end
  object qryPOs: TFDQuery
    Connection = dmOperations.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT JobID'
      #9',PO_Num'
      #9',ProductLine'
      #9',ProductLineID'
      #9',Date_Issued'
      #9',CompleteDate'
      #9',SentToVendorDate'
      #9',AckByVendorDate'
      #9',MaterialReceivedDate'
      #9',MaterialDeliveredDate'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN '#39'Materials'#39' ELSE '#39'Labor' +
        #39' END AS MatLab'
      #9',Amount'
      'FROM _MTO_PurchaseOrders'
      'WHERE JobID = :JobID'
      #9'AND CancelledDate IS NULL'
      #9'AND ProductLineID = :ProductLineID'
      'ORDER BY ProductLine'
      #9',InstallPO')
    Left = 528
    Top = 263
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 405029
      end
      item
        Name = 'PRODUCTLINEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 5
      end>
  end
end
