object frmPOSplits: TfrmPOSplits
  Left = 0
  Top = 0
  Caption = 'Purchase Order Splits'
  ClientHeight = 424
  ClientWidth = 1350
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
    Width = 1350
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1346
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
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 47
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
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
    object btnSplitPO: TButton
      Left = 136
      Top = 10
      Width = 97
      Height = 25
      Caption = 'Add Part to PO'
      TabOrder = 1
      OnClick = btnSplitPOClick
    end
    object pnlProductLine: TPanel
      Left = 1164
      Top = 1
      Width = 185
      Height = 39
      Align = alRight
      Caption = 'Window Covering'
      Color = clBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 2
      ExplicitLeft = 1160
    end
  end
  object pnlPO: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1350
    Height = 383
    Align = alClient
    Buttons = []
    Caption = 'Purchase Order Splits'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 1346
    ExplicitHeight = 382
    object grdPO: TcxGrid
      Left = 1
      Top = 24
      Width = 1342
      Height = 352
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 1338
      ExplicitHeight = 351
      object tvPO: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsPOSplits
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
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
        object tvPOPO_Num: TcxGridDBColumn
          Caption = 'POID'
          DataBinding.FieldName = 'PO_Num'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOPONumMain: TcxGridDBColumn
          Caption = 'PO#'
          DataBinding.FieldName = 'PONumMain'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOSplitNumber: TcxGridDBColumn
          Caption = 'Part'
          DataBinding.FieldName = 'SplitNumber'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '#'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOJobID: TcxGridDBColumn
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
        object tvPOProductLineID: TcxGridDBColumn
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
        object tvPOInstallPO: TcxGridDBColumn
          Caption = 'PO Type'
          DataBinding.FieldName = 'POType'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOProductLine: TcxGridDBColumn
          Caption = 'Product Line'
          DataBinding.FieldName = 'ProductLine'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvPOJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvPOVendor: TcxGridDBColumn
          DataBinding.FieldName = 'Vendor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvPOSplitBy: TcxGridDBColumn
          Caption = 'Split By'
          DataBinding.FieldName = 'SplitBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOSplitDate: TcxGridDBColumn
          Caption = 'Split Date'
          DataBinding.FieldName = 'SplitDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvPOSplitReason: TcxGridDBColumn
          Caption = 'Split Reason'
          DataBinding.FieldName = 'SplitReason'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvPOVendorID: TcxGridDBColumn
          Caption = 'Vendor ID'
          DataBinding.FieldName = 'VendorID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPODescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 321
        end
        object tvPOAmount: TcxGridDBColumn
          DataBinding.FieldName = 'Amount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvPODate_Issued: TcxGridDBColumn
          Caption = 'PO Issued Date'
          DataBinding.FieldName = 'Date_Issued'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvPOIssued_By: TcxGridDBColumn
          Caption = 'Issued By'
          DataBinding.FieldName = 'Issued_By'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOStage: TcxGridDBColumn
          Caption = 'PO Stage'
          DataBinding.FieldName = 'Stage'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvPOStageDate: TcxGridDBColumn
          Caption = 'PO Stage Date'
          DataBinding.FieldName = 'StageDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvPOSentToVendorDate: TcxGridDBColumn
          Caption = 'Sent To Vendor Date'
          DataBinding.FieldName = 'SentToVendorDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvPOSentToVendorBy: TcxGridDBColumn
          Caption = 'Sent To Vendor By'
          DataBinding.FieldName = 'SentToVendorBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOAckByVendorDate: TcxGridDBColumn
          Caption = 'Ack By Vendor Date'
          DataBinding.FieldName = 'AckByVendorDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvPOAckByVendorBy: TcxGridDBColumn
          Caption = 'Ack By Vendor By'
          DataBinding.FieldName = 'AckByVendorBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOMaterialReceivedDate: TcxGridDBColumn
          Caption = 'Material Received Date'
          DataBinding.FieldName = 'MaterialReceivedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvPOMaterialReceivedBy: TcxGridDBColumn
          Caption = 'Material Received By'
          DataBinding.FieldName = 'MaterialReceivedBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOMaterialDeliveredDate: TcxGridDBColumn
          Caption = 'Material Delivered Date'
          DataBinding.FieldName = 'MaterialDeliveredDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvPOMaterialDeliveredBy: TcxGridDBColumn
          Caption = 'Material Delivered By'
          DataBinding.FieldName = 'MaterialDeliveredBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOInstallStartDate: TcxGridDBColumn
          Caption = 'Install Start Date'
          DataBinding.FieldName = 'InstallStartDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvPOInstallStartBy: TcxGridDBColumn
          Caption = 'Install Start By'
          DataBinding.FieldName = 'InstallStartBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOInstallCompleteDate: TcxGridDBColumn
          Caption = 'Install Complete Date'
          DataBinding.FieldName = 'InstallCompleteDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvPOInstallCompleteBy: TcxGridDBColumn
          Caption = 'Install Complete By'
          DataBinding.FieldName = 'InstallCompleteBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOInvoiceReceivedDate: TcxGridDBColumn
          Caption = 'Invoice Received Date'
          DataBinding.FieldName = 'InvoiceReceivedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvPOInvoiceReceivedBy: TcxGridDBColumn
          Caption = 'Invoice Received By'
          DataBinding.FieldName = 'InvoiceReceivedBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOCostDate: TcxGridDBColumn
          Caption = 'Accrued Date'
          DataBinding.FieldName = 'CostDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvPOCostBy: TcxGridDBColumn
          Caption = 'Accrued By'
          DataBinding.FieldName = 'CostBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOPaidDate: TcxGridDBColumn
          Caption = 'Paid Date'
          DataBinding.FieldName = 'PaidDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvPOPaidBy: TcxGridDBColumn
          Caption = 'Paid By'
          DataBinding.FieldName = 'PaidBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPOOriginalPOAmount: TcxGridDBColumn
          Caption = 'Original PO Amount'
          DataBinding.FieldName = 'OriginalAmount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
        end
        object tvPOSplitReasonID: TcxGridDBColumn
          Caption = 'Split Reason ID'
          DataBinding.FieldName = 'SplitReasonID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object lvPO: TcxGridLevel
        GridView = tvPO
      end
    end
  end
  object qryPOSplits: TFDQuery
    AfterOpen = qryPOSplitsAfterOpen
    Connection = dmOperations.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @PONUM INT = :PONum'
      'SELECT'
      #9'PO.PO_Num'
      #9',ISNULL(PO.PONumMain,PO.PO_Num) AS PONumMain'
      #9',PO.SplitNumber'
      #9',PO.Date_Issued'
      #9',PO.Issued_By'
      #9',PO.JobID'
      #9',PO.Department'
      #9',PO.VendorID'
      #9',PO.Description'
      #9',PO.Amount'
      #9',PO.CostDate'
      #9',PO.CostBy'
      
        #9',CASE WHEN ISNULL(PO.InstallPO,0) = 1 THEN '#39'Labor'#39' ELSE '#39'Materi' +
        'al'#39' END AS POType'
      #9',PO.ClosedBy'
      #9',PO.ClosedDate'
      #9',PO.Stage'
      #9',PO.StageDate'
      #9',PO.CompleteDate'
      #9',PO.CompleteBy'
      #9',PO.ProductLineID'
      #9',PO.SentToVendorDate'
      #9',PO.SentToVendorBy'
      #9',PO.AckByVendorDate'
      #9',PO.AckByVendorBy'
      #9',PO.MaterialReceivedDate'
      #9',PO.MaterialReceivedBy'
      #9',PO.MaterialDeliveredDate'
      #9',PO.MaterialDeliveredBy'
      #9',PO.InstallStartDate'
      #9',PO.InstallStartBy'
      #9',PO.InstallCompleteDate'
      #9',PO.InstallCompleteBy'
      #9',PO.InvoiceReceivedDate'
      #9',PO.InvoiceReceivedBy'
      #9',PO.PaidDate'
      #9',PO.PaidBy'
      #9',PO.CancelledDate'
      #9',PO.CancelledBy'
      #9',PO.CancelledReason'
      #9',PO.WOID'
      #9',PO.ReworkDate'
      #9',PO.ReworkBy'
      #9',PO.ReworkComments'
      #9',PO.OriginalAmount'
      #9',PO.SplitReasonID'
      #9',PO.SplitBy'
      #9',PO.SplitDate'
      #9',PL.ProductLine'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',V.CompanyName AS Vendor'
      #9',SR.SplitReason'
      'FROM _MTO_PurchaseOrders PO'
      
        #9'LEFT OUTER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON ' +
        'JD.ID = PO.JobID'
      #9'LEFT OUTER JOIN ProductLine PL ON PL.ID = PO.ProductLineID'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = PO.VendorID'
      
        #9'LEFT OUTER JOIN _MTO_Split_Reasons SR ON SR.ID = PO.SplitReason' +
        'ID'
      'WHERE PO.PONumMain = @PONUM OR PO.PO_Num = @PONUM')
    Left = 112
    Top = 225
    ParamData = <
      item
        Name = 'PONUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsPOSplits: TDataSource
    DataSet = qryPOSplits
    Left = 176
    Top = 225
  end
end
