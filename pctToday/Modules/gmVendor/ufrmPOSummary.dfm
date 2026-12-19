object frmPOSummary: TfrmPOSummary
  Left = 0
  Top = 0
  Caption = 'Purchase Order Summary'
  ClientHeight = 797
  ClientWidth = 1827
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
    Width = 1827
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 424
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmVendor.imgList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefresh: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPOSummary
      end
      object btnReset: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPOSummary
      end
      object ToolButton3: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 94
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPOSummary
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 133
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPOSummary
      end
      object ToolButton2: TToolButton
        Left = 172
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 180
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
      end
      object btnPrintPreview: TPCTPrintPreview
        Left = 219
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
      end
      object btnPrintSetup: TPCTPageSetup
        Left = 258
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Print Setup'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton5: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 8
        Style = tbsSeparator
      end
    end
  end
  object grdPOSummary: TcxGrid
    Left = 0
    Top = 100
    Width = 1827
    Height = 697
    Align = alClient
    TabOrder = 1
    object tvPOSummary: TcxGridDBTableView
      OnMouseDown = tvPOSummaryMouseDown
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      OnEditing = tvPOSummaryEditing
      DataController.DataSource = dsPOSummary
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'PO_Num'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = tvPOSummaryPONumMain
        end
        item
          Format = '$,0'
          Kind = skSum
          Position = spFooter
          Column = tvPOSummaryAmount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = tvPOSummaryPONumMain
        end
        item
          Format = '$,0'
          Kind = skSum
          Column = tvPOSummaryAmount
        end>
      DataController.OnCompare = tvPOSummaryDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentEven = dmVendor.styOddRow
      OnCustomDrawColumnHeader = tvPOSummaryCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvPOSummaryCustomDrawGroupCell
      object tvPOSummaryJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPOSummaryJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPOSummaryPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvPOSummaryProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvPOSummaryProductLineStylesGetContentStyle
        Width = 100
      end
      object tvPOSummaryProductStage: TcxGridDBColumn
        Caption = 'Job Stage'
        DataBinding.FieldName = 'ProductStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 140
      end
      object tvPOSummaryProductStageDate: TcxGridDBColumn
        Caption = 'Job Stage Date'
        DataBinding.FieldName = 'ProductStageDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPOSummaryPONum: TcxGridDBColumn
        Caption = 'PO ID'
        DataBinding.FieldName = 'PO_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Width = 55
      end
      object tvPOSummaryPONumMain: TcxGridDBColumn
        Caption = 'PO#'
        DataBinding.FieldName = 'PONumMain'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPOSummarySplitCount: TcxGridDBColumn
        Caption = 'Part Count'
        DataBinding.FieldName = 'SplitCount'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPOSummaryJobInHouseLabor: TcxGridDBColumn
        Caption = 'Job In House Labor'
        DataBinding.FieldName = 'JobInHouseLabor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPOSummaryPOInhouseVendor: TcxGridDBColumn
        Caption = 'PO In House Vendor'
        DataBinding.FieldName = 'POInhouseVendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPOSummaryPOStage: TcxGridDBColumn
        Caption = 'PO Stage'
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 155
      end
      object tvPOSummaryPOStageDate: TcxGridDBColumn
        Caption = 'PO Stage Date'
        DataBinding.FieldName = 'POStageDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPOSummarySplitNumber: TcxGridDBColumn
        Caption = 'Part'
        DataBinding.FieldName = 'SplitNumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '#'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPOSummaryInstallPO: TcxGridDBColumn
        Caption = 'PO Type'
        DataBinding.FieldName = 'InstallPO'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Labor'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'Material'
            Value = False
          end
          item
          end>
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPOSummaryPOClass: TcxGridDBColumn
        Caption = 'PO Class'
        DataBinding.FieldName = 'POClass'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPOSummaryOperationsLateRegular: TcxGridDBColumn
        Caption = 'Operations Late\Regular'
        DataBinding.FieldName = 'OperationsLateRegular'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvPOSummaryDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvPOSummaryAmount: TcxGridDBColumn
        Caption = 'PO Amount'
        DataBinding.FieldName = 'Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvPOSummaryDaysInStage: TcxGridDBColumn
        Caption = 'Days In Stage'
        DataBinding.FieldName = 'DaysInStage'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPOSummaryContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPOSummaryJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPOSummaryJob_Location: TcxGridDBColumn
        Caption = 'City'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvPOSummaryPCTJobRep: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPOSummaryPDSJobRep: TcxGridDBColumn
        Caption = 'Product Sales Rep'
        DataBinding.FieldName = 'ProductSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPOSummaryPOCategory: TcxGridDBColumn
        Caption = 'PO Category'
        DataBinding.FieldName = 'POCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvPOSummaryProductLineID: TcxGridDBColumn
        Caption = 'Product Line ID'
        DataBinding.FieldName = 'ProductLineID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPOSummaryDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 135
      end
      object tvPOSummaryVendorID: TcxGridDBColumn
        Caption = 'Vendor ID'
        DataBinding.FieldName = 'VendorID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvPOSummaryVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 175
      end
      object tvPOSummaryProductLineVendor: TcxGridDBColumn
        Caption = 'Product Line Vendor'
        DataBinding.FieldName = 'ProductLineVendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 175
      end
      object tvPOSummaryShippedDate: TcxGridDBColumn
        Caption = 'Job Shipped Date'
        DataBinding.FieldName = 'ShippedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPOSummaryActionNeeded: TcxGridDBColumn
        Caption = 'Acct. Action Needed'
        DataBinding.FieldName = 'ActionNeeded'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 130
      end
      object tvPOSummaryNextFollowUp: TcxGridDBColumn
        Caption = 'Next Follow-Up Date'
        DataBinding.FieldName = 'NextFollowUp'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPOSummaryNextFollowUpComments: TcxGridDBColumn
        Caption = 'Next Follow-Up Comments'
        DataBinding.FieldName = 'NextFollowUpComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvPOSummaryDate_Issued: TcxGridDBColumn
        Caption = 'Date Issued'
        DataBinding.FieldName = 'Date_Issued'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.SaveTime = False
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPOSummaryIssued_By: TcxGridDBColumn
        Caption = 'Issued By'
        DataBinding.FieldName = 'Issued_By'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPOSummarySentToVendorDate: TcxGridDBColumn
        Caption = 'Sent To Vendor Date'
        DataBinding.FieldName = 'SentToVendorDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPOSummarySentToVendorBy: TcxGridDBColumn
        Caption = 'Sent To Vendor By'
        DataBinding.FieldName = 'SentToVendorBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPOSummaryAckByVendorDate: TcxGridDBColumn
        Caption = 'Ack. By Vendor Date'
        DataBinding.FieldName = 'AckByVendorDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPOSummaryAckByVendorBy: TcxGridDBColumn
        Caption = 'Ack. By Vendor By'
        DataBinding.FieldName = 'AckByVendorBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPOSummaryCompleteDate: TcxGridDBColumn
        Caption = 'PO Complete Date'
        DataBinding.FieldName = 'CompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPOSummaryJobPOOrderComplete: TcxGridDBColumn
        Caption = 'Job PO Order Complete'
        DataBinding.FieldName = 'JobPOOrderComplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPOSummaryCompleteBy: TcxGridDBColumn
        Caption = 'Complete By'
        DataBinding.FieldName = 'CompleteBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPOSummaryMaterialDeliveryDate: TcxGridDBColumn
        Caption = 'Sched. Material Delivery'
        DataBinding.FieldName = 'MaterialDeliveryDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPOSummaryMaterialReceivedDate: TcxGridDBColumn
        Caption = 'Material Received Date'
        DataBinding.FieldName = 'MaterialReceivedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPOSummaryMaterialReceivedBy: TcxGridDBColumn
        Caption = 'Material Received By'
        DataBinding.FieldName = 'MaterialReceivedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPOSummaryMaterialDeliveredDate: TcxGridDBColumn
        Caption = 'Material Del to Job Date'
        DataBinding.FieldName = 'MaterialDeliveredDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPOSummaryMaterialDeliveredBy: TcxGridDBColumn
        Caption = 'Material Del to Job By'
        DataBinding.FieldName = 'MaterialDeliveredBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPOSummaryCancelledDate: TcxGridDBColumn
        Caption = 'Cancelled Date'
        DataBinding.FieldName = 'CancelledDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPOSummaryCancelledBy: TcxGridDBColumn
        Caption = 'Cancelled By'
        DataBinding.FieldName = 'CancelledBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvPOSummaryCancelledReason: TcxGridDBColumn
        Caption = 'Cancelled Reason'
        DataBinding.FieldName = 'CancelledReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvPOSummaryLatePOReason: TcxGridDBColumn
        Caption = 'Late PO Reason  '
        DataBinding.FieldName = 'LatePOReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPOSummaryLatePOBy: TcxGridDBColumn
        Caption = 'Late PO By'
        DataBinding.FieldName = 'LatePOBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPOSummaryLatePODate: TcxGridDBColumn
        Caption = 'Late PO Date'
        DataBinding.FieldName = 'LatePODate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPOSummaryInstallCompleted: TcxGridDBColumn
        Caption = 'Job Install Completed'
        DataBinding.FieldName = 'InstallCompleted'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPOSummaryInvoiceReceivedDate: TcxGridDBColumn
        Caption = 'Invoice Received Date'
        DataBinding.FieldName = 'InvoiceReceivedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPOSummaryInvoiceReceivedBy: TcxGridDBColumn
        Caption = 'Invoice Received By'
        DataBinding.FieldName = 'InvoiceReceivedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPOSummaryAccruedDate: TcxGridDBColumn
        Caption = 'Auto Accrued Date'
        DataBinding.FieldName = 'AccruedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPOSummaryCostDate: TcxGridDBColumn
        Caption = 'Accrued Date'
        DataBinding.FieldName = 'CostDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPOSummaryPaidDate: TcxGridDBColumn
        Caption = 'Paid Date'
        DataBinding.FieldName = 'PaidDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPOSummaryPaidBy: TcxGridDBColumn
        Caption = 'Paid By'
        DataBinding.FieldName = 'PaidBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvPOSummaryJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        Width = 250
      end
      object tvPOSummaryWOID: TcxGridDBColumn
        Caption = 'WO#'
        DataBinding.FieldName = 'WOID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '#'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPOSummaryWorkOrderType: TcxGridDBColumn
        Caption = 'Work Order Type'
        DataBinding.FieldName = 'WorkOrderType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvPOSummaryActive: TcxGridDBColumn
        Caption = 'Activity'
        DataBinding.FieldName = 'Active'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object lvPOSummary: TcxGridLevel
      GridView = tvPOSummary
    end
  end
  object pnlVendorInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1827
    Height = 59
    Align = alTop
    Buttons = []
    Caption = 'Vendor Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object cxLabel1: TcxLabel
      Left = 18
      Top = 25
      Caption = 'Vendor Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 86
    end
    object edtCompanyName: TcxDBTextEdit
      Left = 92
      Top = 25
      DataBinding.DataField = 'CompanyName'
      DataBinding.DataSource = dsVendorInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 273
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 468
      Top = 25
      DataBinding.DataField = 'Contact'
      DataBinding.DataSource = dsVendorInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 273
    end
    object cxLabel2: TcxLabel
      Left = 420
      Top = 25
      Caption = 'Contact'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 462
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 416
    Top = 161
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = grdPOSummary
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Purchase Order Summary')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryPOSummary: TADODataSet
    Connection = dmVendor.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @TABLE TABLE (PONum INT, MaxSplit INT)'#13#10#13#10'INSERT INTO @T' +
      'ABLE'#13#10'SELECT ISNULL(PONumMain, PO_Num), MAX(SplitNumber) FROM _M' +
      'TO_PurchaseOrders WHERE SplitNumber > 1 GROUP BY ISNULL(PONumMai' +
      'n, PO_Num)'#13#10#13#10'SELECT PO.PO_Num'#13#10#9',ISNULL(PO.PONumMain, PO.PO_Num' +
      ') AS PONumMain'#13#10#9',PO.SplitNumber'#13#10#9',PO.Date_Issued'#13#10#9',PO.Issued_' +
      'By'#13#10#9',PO.JobID'#13#10#9',PO.Department'#13#10#9',PO.VendorID'#13#10#9',ISNULL(V.Compa' +
      'nyName, PO.Vendor) AS Vendor'#13#10#9',CASE WHEN PO.ProductLineID IN (2' +
      ',3,4,5,6,7,8,9) THEN VPL.CompanyName ELSE PO.Vendor END AS Produ' +
      'ctLineVendor'#13#10#9',PO.Description'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Job' +
      'FolderLink'#13#10#9',JD.Sales_Initial '#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Locatio' +
      'n'#13#10#9',C.Name AS Contractor'#13#10#9',CAST(PL.SortOrder AS VARCHAR(4))+ '#39 +
      ' - '#39'+PL.ProductLine AS Productline'#13#10#9',PO.Amount'#13#10#9',PO.OrderRefer' +
      'ence'#13#10#9',PO.CostDate'#13#10#9',PO.InstallPO'#13#10#9',CASE WHEN ISNULL(UN.InHou' +
      'seLabor, 0) = 0 THEN '#39'No'#39' ELSE '#39'Yes'#39' END AS JobInHouseLabor'#13#10#9',P' +
      'O.ClosedBy'#13#10#9',PO.ClosedDate'#13#10#9',PO.POType'#13#10#9',PO.ApprovedDate'#13#10#9',P' +
      'O.ApprovedBy'#13#10#9',PO.Stage'#13#10#9',PO.StageDate AS POStageDate'#13#10#9',PO.Ex' +
      'ceptionResolved'#13#10#9',CASE WHEN ISNULL(PO.VendorID,0) = 148 THEN '#39'Y' +
      'es'#39' ELSE '#39'No'#39' END AS POInhouseVendor'#13#10#9',UN.CommittedDeliveryDate' +
      #13#10#9',UN.ShippedDate'#13#10#9',UN.InstallCompleted'#13#10#9',UN.ProductSalesRep'#13 +
      #10#9',UN.Stage AS ProductStage'#13#10#9',UN.StageDate AS ProductStageDate'#13 +
      #10#9',UN.JobPOOrderComplete'#13#10#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST' +
      '(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10)) +' +
      ' '#39'-'#39' + JD.Part END AS JobNumPart'#13#10#9',PO.ExceptionResolvedDate'#13#10#9',' +
      'PO.ExceptionResolvedBy'#13#10#9',PO.ExceptionReason'#13#10#9',PO.OriginalPO_Nu' +
      'm'#13#10#9',PO.AdjustmentReason'#13#10#9',PO.CancelledDate'#13#10#9',PO.CancelledBy'#13#10 +
      #9',PO.CancelledReason'#13#10#9',PO.CostBy'#13#10#9',PO.CompleteBy'#13#10#9',PO.Complet' +
      'eDate'#13#10#9',CASE WHEN PO.CompleteDate IS NULL THEN 0 ELSE 1 END AS ' +
      'POComplete'#13#10#9',PO.ProductLineID'#13#10#9',CAST(RIGHT('#39'00'#39' + CAST(MONTH(C' +
      'ASE WHEN CostDate IS NOT NULL THEN CostDate WHEN CostDate IS NUL' +
      'L'#13#10#9#9#9#9#9#9#9'AND ISNULL(Date_Issued, 0) <= ISNULL(InstallCompleted,' +
      ' 0) THEN InstallCompleted END) AS VARCHAR(2)), 2) + '#39'/01/'#39' + RIG' +
      'HT('#39'0000'#39' + CAST(YEAR(CASE WHEN CostDate IS NOT NULL THEN CostDa' +
      'te WHEN CostDate IS NULL'#13#10#9#9#9#9#9#9#9'AND ISNULL(Date_Issued, 0) <= I' +
      'SNULL(InstallCompleted, 0) THEN InstallCompleted END) AS VARCHAR' +
      '(4)), 4) AS DATETIME) AS AccruedDate'#13#10#9',PO.WOID'#13#10#9',W.WorkOrderTy' +
      'pe'#13#10#9',PO.SentToVendorDate'#13#10#9',PO.AckByVendorDate'#13#10#9',PO.MaterialRe' +
      'ceivedDate'#13#10#9',PO.MaterialDeliveredDate'#13#10#9',PO.InstallStartDate'#13#10#9 +
      ',PO.InstallCompleteDate'#13#10#9',PO.InvoiceReceivedDate'#13#10#9',PO.PaidDate' +
      #13#10#9',CASE WHEN ISNULL(PO.WOID, 0) = 0 THEN '#39'Job PO'#39' ELSE '#39'WO PO'#39' ' +
      'END AS POClass'#13#10#9',PO.LatePOBy'#13#10#9',PO.LatePODate'#13#10#9',PO.LatePOReaso' +
      'n'#13#10' '#9',CASE WHEN PO.Date_Issued > PO.CompleteDate THEN '#39'Late'#39'ELSE' +
      ' '#39'Regular'#39' END AS OperationsLateRegular'#13#10#9',CASE WHEN T.MaxSplit ' +
      'IS NULL THEN '#39'1 of 1'#39' ELSE  CAST(PO.SplitNumber AS VARCHAR(10))+' +
      #39' of '#39'+CAST(T.MaxSplit AS VARCHAR(10)) END AS SplitCount'#13#10#9',NF.N' +
      'extFollowUp'#13#10#9',NF.Comments AS NextFollowUpComments'#13#10#9',CASE '#13#10#9#9'W' +
      'HEN LEFT(PO.Stage,2) = '#39'01'#39' AND isnull(PO.InstallPO, (0)) = (0) ' +
      'THEN  DATEDIFF(dd, PO.Date_Issued, ISNULL(PO.SentToVendorDate,GE' +
      'TDATE()))'#13#10#9#9'WHEN LEFT(PO.Stage,2) = '#39'02'#39' AND isnull(PO.InstallP' +
      'O, (0)) = (0) THEN  DATEDIFF(dd, PO.SentToVendorDate, ISNULL(PO.' +
      'AckByVendorDate,GETDATE()))'#13#10#9#9'WHEN LEFT(PO.Stage,2) = '#39'03'#39' AND ' +
      'isnull(PO.InstallPO, (0)) = (0) THEN  DATEDIFF(dd, PO.AckByVendo' +
      'rDate, ISNULL(PO.CompleteDate,GETDATE()))'#13#10#9#9'WHEN LEFT(PO.Stage,' +
      '2) = '#39'04'#39' AND isnull(PO.InstallPO, (0)) = (0) THEN  DATEDIFF(dd,' +
      ' PO.CompleteDate, ISNULL(PO.MaterialReceivedDate,GETDATE()))'#13#10#9#9 +
      'WHEN LEFT(PO.Stage,2) = '#39'05'#39' AND isnull(PO.InstallPO, (0)) = (0)' +
      ' THEN  DATEDIFF(dd, PO.MaterialReceivedDate, ISNULL(PO.MaterialD' +
      'eliveredDate,GETDATE()))'#13#10#9#9'WHEN LEFT(PO.Stage,2) = '#39'06'#39' AND isn' +
      'ull(PO.InstallPO, (0)) = (0) THEN  DATEDIFF(dd, PO.MaterialDeliv' +
      'eredDate, ISNULL(PO.InvoiceReceivedDate,GETDATE()))'#13#10#9#9'WHEN LEFT' +
      '(PO.Stage,2) = '#39'09'#39' AND isnull(PO.InstallPO, (0)) = (0) THEN  DA' +
      'TEDIFF(dd, PO.InvoiceReceivedDate, ISNULL(PO.PaidDate,GETDATE())' +
      ')'#13#10#9#9'WHEN LEFT(PO.Stage,2) = '#39'10'#39' AND isnull(PO.InstallPO, (0)) ' +
      '= (0) THEN  DATEDIFF(dd, PO.PaidDate, ISNULL(PO.CancelledDate,GE' +
      'TDATE()))'#13#10#9#9'WHEN LEFT(PO.Stage,2) = '#39'11'#39' AND isnull(PO.InstallP' +
      'O, (0)) = (0) THEN  DATEDIFF(dd, PO.CancelledDate, GETDATE())'#13#10#13 +
      #10#9#9'WHEN LEFT(PO.Stage,2) = '#39'01'#39' AND isnull(PO.InstallPO, (0)) = ' +
      '(1) THEN  DATEDIFF(dd, PO.Date_Issued, ISNULL(PO.SentToVendorDat' +
      'e,GETDATE()))'#13#10#9#9'WHEN LEFT(PO.Stage,2) = '#39'02'#39' AND isnull(PO.Inst' +
      'allPO, (0)) = (1) THEN  DATEDIFF(dd, PO.SentToVendorDate, ISNULL' +
      '(PO.AckByVendorDate,GETDATE()))'#13#10#9#9'WHEN LEFT(PO.Stage,2) = '#39'03'#39' ' +
      'AND isnull(PO.InstallPO, (0)) = (1) THEN  DATEDIFF(dd, PO.AckByV' +
      'endorDate, ISNULL(PO.CompleteDate,GETDATE()))'#13#10#9#9'WHEN LEFT(PO.St' +
      'age,2) = '#39'04'#39' AND isnull(PO.InstallPO, (0)) = (1) THEN  DATEDIFF' +
      '(dd, PO.CompleteDate, ISNULL(PO.MaterialReceivedDate,GETDATE()))' +
      #13#10#9#9'WHEN LEFT(PO.Stage,2) = '#39'05'#39' AND isnull(PO.InstallPO, (0)) =' +
      ' (1) THEN  DATEDIFF(dd, PO.MaterialReceivedDate, ISNULL(PO.Mater' +
      'ialDeliveredDate,GETDATE()))'#13#10#9#9'WHEN LEFT(PO.Stage,2) = '#39'06'#39' AND' +
      ' isnull(PO.InstallPO, (0)) = (1) THEN  DATEDIFF(dd, PO.MaterialD' +
      'eliveredDate, ISNULL(PO.InstallStartDate,GETDATE()))'#13#10#9#9'WHEN LEF' +
      'T(PO.Stage,2) = '#39'07'#39' AND isnull(PO.InstallPO, (0)) = (1) THEN  D' +
      'ATEDIFF(dd, PO.InstallStartDate, ISNULL(PO.InstallCompleteDate,G' +
      'ETDATE()))'#13#10#9#9'WHEN LEFT(PO.Stage,2) = '#39'08'#39' AND isnull(PO.Install' +
      'PO, (0)) = (1) THEN  DATEDIFF(dd, PO.InstallCompleteDate, ISNULL' +
      '(PO.InvoiceReceivedDate,GETDATE()))'#13#10#9#9'WHEN LEFT(PO.Stage,2) = '#39 +
      '09'#39' AND isnull(PO.InstallPO, (0)) = (1) THEN  DATEDIFF(dd, PO.In' +
      'voiceReceivedDate, ISNULL(PO.PaidDate,GETDATE()))'#13#10#9#9'WHEN LEFT(P' +
      'O.Stage,2) = '#39'10'#39' AND isnull(PO.InstallPO, (0)) = (1) THEN  DATE' +
      'DIFF(dd, PO.PaidDate, ISNULL(PO.CancelledDate,GETDATE()))'#13#10#9#9'WHE' +
      'N LEFT(PO.Stage,2) = '#39'11'#39' AND isnull(PO.InstallPO, (0)) = (1) TH' +
      'EN  DATEDIFF(dd, PO.CancelledDate, GETDATE())'#13#10#9#9'END AS DaysInSt' +
      'age'#13#10#9#9',CASE '#13#10#9#9#9'WHEN LEFT(PO.Stage,2) IN ('#39'01'#39','#39'02'#39','#39'03'#39','#39'04'#39',' +
      #39'05'#39','#39'07'#39') THEN '#39'Active'#39#13#10#9#9#9'WHEN LEFT(PO.Stage,2) IN ('#39'06'#39','#39'08'#39 +
      ') THEN '#39'Complete'#39#13#10#9#9#9'WHEN LEFT(PO.Stage,2) IN ('#39'10'#39') THEN '#39'Paid' +
      #39#13#10#9#9#9'WHEN LEFT(PO.Stage,2) IN ('#39'11'#39') THEN '#39'Cancelled'#39#13#10#9#9'END AS' +
      ' Active'#13#10#9',CASE '#13#10#9#9'WHEN PO.CancelledDate IS NOT NULL THEN '#39'5 - ' +
      'Cancelled'#39' '#13#10#13#10#9#9'WHEN PO.ProductLineID IN (2,3,4,5,6,7,8,9) AND ' +
      'PO.CostDate IS NULL AND UN.InstallCompleted IS NOT NULL THEN '#39'1 ' +
      '- Critical to Accrue'#39' '#13#10#9#9'WHEN PO.ProductLineID IN (2,3,4,5,6,7,' +
      '8,9) AND PO.CostDate IS NULL THEN '#39'2 - Waiting to Accrue'#39' '#13#10#9#9'WH' +
      'EN PO.ProductLineID IN (2,3,4,5,6,7,8,9) AND PO.PaidDate IS NULL' +
      ' THEN '#39'3 - Waiting to Pay'#39' '#13#10#9#9'WHEN PO.ProductLineID IN (2,3,4,5' +
      ',6,7,8,9) AND PO.CostDate IS NOT NULL AND PO.PaidDate IS NOT NUL' +
      'L THEN '#39'4 - Complete'#39' '#13#10#9#9'WHEN PO.CostDate IS NOT NULL AND PO.Pa' +
      'idDate IS NOT NULL THEN '#39'4 - Complete'#39' '#13#10' '#9' ELSE '#39'No Action Requ' +
      'ired'#39' '#13#10#9' END AS ActionNeeded'#13#10'FROM dbo._MTO_PurchaseOrders AS P' +
      'O'#13#10'LEFT OUTER JOIN ('#13#10#9'SELECT PC.ID AS ProductID'#13#10#9#9',PC.ID AS Jo' +
      'bID'#13#10#9#9',PC.Committed_Delivery_Date AS CommittedDeliveryDate'#13#10#9#9',' +
      'PC.Shipped AS ShippedDate'#13#10#9#9',PC.InstallScorecardDate AS Install' +
      'Completed'#13#10#9#9',NULL AS JobPOOrderComplete'#13#10#9#9',PC.Sales_Initial AS' +
      ' ProductSalesRep'#13#10#9#9',1 AS ProductlineID'#13#10#9#9',NULL AS InHouseLabor' +
      #13#10#9#9',S.CabinetJobStage AS Stage'#13#10#9#9',S.CabinetJobStageDate AS Sta' +
      'geDate'#13#10#9'FROM dbo.PCJobData AS PC'#13#10#9'INNER JOIN dbo.vCabinetStage' +
      ' AS S ON S.ID = PC.ID'#13#10#9#13#10#9'UNION ALL'#13#10#9#13#10#9'SELECT P.ID AS Product' +
      'ID'#13#10#9#9',P.JobID'#13#10#9#9',P.DeliveryInstall_Scheduled AS CommittedDeliv' +
      'eryDate'#13#10#9#9',P.DeliveryInstall_Complete AS ShippedDate'#13#10#9#9',P.Inst' +
      'allInspected_Complete AS InstallCompleted'#13#10#9#9',P.OrderComplete_Da' +
      'te AS JobPOOrderComplete'#13#10#9#9',P.SalesRep AS ProductSalesRep'#13#10#9#9',2' +
      ' AS ProductLineID'#13#10#9#9',P.InHouseLabor'#13#10#9#9',S.ApplianceStage AS Sta' +
      'ge'#13#10#9#9',S.ApplianceStageDate AS StageDate'#13#10#9'FROM dbo.Appliance_Jo' +
      'bs AS P'#13#10#9'INNER JOIN dbo.vApplianceStage AS S ON S.ID = P.ID'#13#10#9#13 +
      #10#9'UNION ALL'#13#10#9#13#10#9'SELECT P.ID'#13#10#9#9',P.JobID'#13#10#9#9',P.DeliveryInstall_S' +
      'cheduled AS CommittedDeliveryDate'#13#10#9#9',P.DeliveryInstall_Complete' +
      ' AS ShippedDate'#13#10#9#9',P.InstallInspected_Complete AS InstallComple' +
      'ted'#13#10#9#9',P.OrderComplete_Date AS JobPOOrderComplete'#13#10#9#9',P.SalesRe' +
      'p AS ProductSalesRep'#13#10#9#9',3 AS ProductLineID'#13#10#9#9',P.InHouseLabor'#13#10 +
      #9#9',S.CounterTopStage AS Stage'#13#10#9#9',S.CounterTopStageDate AS Stage' +
      'Date'#13#10#9'FROM dbo.CounterTop_Jobs AS P'#13#10#9'INNER JOIN dbo.vCounterTo' +
      'pStage AS S ON S.ID = P.ID'#13#10#9#13#10#9'UNION ALL'#13#10#9#13#10#9'SELECT P.ID'#13#10#9#9',P' +
      '.JobID'#13#10#9#9',P.DeliveryInstall_Scheduled AS CommittedDeliveryDate'#13 +
      #10#9#9',P.DeliveryInstall_Complete AS ShippedDate'#13#10#9#9',P.InstallInspe' +
      'cted_Complete AS InstallCompleted'#13#10#9#9',NULL AS JobPOOrderComplete' +
      #13#10#9#9',P.SalesRep AS ProductSalesRep'#13#10#9#9',4 AS ProductLineID'#13#10#9#9',P.' +
      'InHouseLabor'#13#10#9#9',S.FloorStage AS Stage'#13#10#9#9',S.FloorStageDate AS S' +
      'tageDate'#13#10#9'FROM dbo.Floor_Jobs AS P'#13#10#9'INNER JOIN dbo.vFloorStage' +
      ' AS S ON S.ID = P.ID'#13#10#9#13#10#9'UNION ALL'#13#10#9#13#10#9'SELECT P.ID'#13#10#9#9',P.JobID' +
      #13#10#9#9',P.DeliveryInstall_Scheduled AS CommittedDeliveryDate'#13#10#9#9',P.' +
      'DeliveryInstall_Complete AS ShippedDate'#13#10#9#9',P.InstallInspected_C' +
      'omplete AS InstallCompleted'#13#10#9#9',P.OrderComplete_Date AS JobPOOrd' +
      'erComplete'#13#10#9#9',P.SalesRep AS ProductSalesRep'#13#10#9#9',5 AS ProductLin' +
      'eID'#13#10#9#9',P.InHouseLabor'#13#10#9#9',S.TileStage AS Stage'#13#10#9#9',S.TileStageD' +
      'ate AS StageDate'#13#10#9'FROM dbo.Tile_Jobs AS P'#13#10#9'INNER JOIN dbo.vTil' +
      'eStage AS S ON S.ID = P.ID'#13#10#9#13#10#9'UNION ALL'#13#10#9#13#10#9'SELECT P.ID'#13#10#9#9',P' +
      '.JobID'#13#10#9#9',P.DeliveryInstall_Scheduled AS CommittedDeliveryDate'#13 +
      #10#9#9',P.DeliveryInstall_Complete AS ShippedDate'#13#10#9#9',P.InstallInspe' +
      'cted_Complete AS InstallCompleted'#13#10#9#9',P.OrderComplete_Date AS Jo' +
      'bPOOrderComplete'#13#10#9#9',P.SalesRep AS ProductSalesRep'#13#10#9#9',6 AS Prod' +
      'uctLineID'#13#10#9#9',P.InHouseLabor'#13#10#9#9',S.WoodStage AS Stage'#13#10#9#9',S.Wood' +
      'StageDate AS StageDate'#13#10#9'FROM dbo.Wood_Jobs AS P'#13#10#9'INNER JOIN db' +
      'o.vWoodStage AS S ON S.ID = P.ID'#13#10#9#13#10#9'UNION ALL'#13#10#9#13#10#9'SELECT P.ID' +
      #13#10#9#9',P.JobID'#13#10#9#9',P.DeliveryInstall_Scheduled AS CommittedDeliver' +
      'yDate'#13#10#9#9',P.DeliveryInstall_Complete AS ShippedDate'#13#10#9#9',P.Instal' +
      'lInspected_Complete AS InstallCompleted'#13#10#9#9',P.OrderComplete_Date' +
      ' AS JobPOOrderComplete'#13#10#9#9',P.SalesRep AS ProductSalesRep'#13#10#9#9',7 A' +
      'S ProductLineID'#13#10#9#9',P.InHouseLabor'#13#10#9#9',S.CarpetStage AS Stage'#13#10#9 +
      #9',S.CarpetStageDate AS StageDate'#13#10#9'FROM dbo.Carpet_Jobs AS P'#13#10#9'I' +
      'NNER JOIN dbo.vCarpetStage AS S ON S.ID = P.ID'#13#10#9#13#10#9'UNION ALL'#13#10#9 +
      #13#10#9'SELECT P.ID'#13#10#9#9',P.JobID'#13#10#9#9',P.DeliveryInstall_Scheduled AS Co' +
      'mmittedDeliveryDate'#13#10#9#9',P.DeliveryInstall_Complete AS ShippedDat' +
      'e'#13#10#9#9',P.InstallInspected_Complete AS InstallCompleted'#13#10#9#9',P.Orde' +
      'rComplete_Date AS JobPOOrderComplete'#13#10#9#9',P.SalesRep AS ProductSa' +
      'lesRep'#13#10#9#9',9 AS ProductLineID'#13#10#9#9',P.InHouseLabor'#13#10#9#9',S.DesignSta' +
      'ge AS Stage'#13#10#9#9',S.DesignStageDate AS StageDate'#13#10#9'FROM dbo.Design' +
      '_Jobs AS P'#13#10#9'INNER JOIN dbo.vDesignStage AS S ON S.ID = P.ID'#13#10#9#13 +
      #10#9'UNION ALL'#13#10#9#13#10#9'SELECT P.ID'#13#10#9#9',P.JobID'#13#10#9#9',P.DeliveryInstall_S' +
      'cheduled AS CommittedDeliveryDate'#13#10#9#9',P.DeliveryInstall_Complete' +
      ' AS ShippedDate'#13#10#9#9',P.InstallInspected_Complete AS InstallComple' +
      'ted'#13#10#9#9',P.OrderComplete_Date AS JobPOOrderComplete'#13#10#9#9',P.SalesRe' +
      'p AS ProductSalesRep'#13#10#9#9',8 AS ProductLineID'#13#10#9#9',P.InHouseLabor'#13#10 +
      #9#9',S.WindowStage AS Stage'#13#10#9#9',S.WindowStageDate AS StageDate'#13#10#9'F' +
      'ROM dbo.Window_Jobs AS P'#13#10#9'INNER JOIN dbo.vWindowStage AS S ON S' +
      '.ID = P.ID'#13#10#9') AS UN ON PO.JobID = UN.JobID'#13#10#9'AND COALESCE(PO.Pr' +
      'oductLineID, 1) = UN.ProductlineID'#13#10'LEFT OUTER JOIN dbo.PCJobDat' +
      'a AS JD ON PO.JobID = JD.ID'#13#10'LEFT OUTER JOIN Contractor C ON C.I' +
      'D = JD.ContractorID'#13#10'LEFT OUTER JOIN dbo.ProductLine AS PL ON PL' +
      '.ID = PO.ProductLineID'#13#10'LEFT OUTER JOIN @TABLE T ON T.PONum = IS' +
      'NULL(PO.PONumMain, PO.PO_Num)'#13#10'LEFT OUTER JOIN ('#13#10#9'SELECT V.Vend' +
      'orID'#13#10#9#9',V.CompanyName'#13#10#9#9',VP.ProductLineID'#13#10#9'FROM dbo.Vendor AS' +
      ' V'#13#10#9'LEFT OUTER JOIN dbo.VendorProductLines AS VP ON VP.VendorID' +
      ' = V.VendorID'#13#10#9'LEFT OUTER JOIN dbo.ProductLine AS PL ON PL.ID =' +
      ' VP.ProductLineID'#13#10#9') AS VPL ON VPL.VendorID = PO.VendorID'#13#10#9'AND' +
      ' VPL.ProductLineID = PO.ProductLineID'#13#10'LEFT OUTER JOIN dbo.Vendo' +
      'r AS V ON V.VendorID = PO.VendorID'#13#10'LEFT OUTER JOIN ('#13#10#9'SELECT P' +
      'WO.ID'#13#10#9#9',PWO.TypeID'#13#10#9#9',WT.Description AS WorkOrderType'#13#10#9'FROM ' +
      'dbo.ProductWorkOrders AS PWO'#13#10#9'INNER JOIN dbo.ProductWOType AS W' +
      'T ON PWO.TypeID = WT.ID'#13#10#9') AS W ON W.ID = PO.WOID'#13#10#9'LEFT OUTER ' +
      'JOIN ('#13#10#9#9'SELECT ID'#13#10#9#9#9',PO_Num'#13#10#9#9#9',Comments'#13#10#9#9#9',NextFollowUp'#13 +
      #10#9#9'FROM _MTO_PO_Followup AS CL1'#13#10#9#9'WHERE ('#13#10#9#9#9#9'ID = ('#13#10#9#9#9#9#9'SEL' +
      'ECT MAX(ID) AS MaxID'#13#10#9#9#9#9#9'FROM dbo._MTO_PO_Followup AS CL2'#13#10#9#9#9 +
      #9#9'WHERE (CL1.PO_Num = PO_Num)'#13#10#9#9#9#9#9'GROUP BY PO_Num'#13#10#9#9#9#9#9')'#13#10#9#9#9 +
      #9')'#13#10#9#9') AS NF ON PO.PO_Num = NF.PO_Num'#13#10'WHERE PO.VendorID = :Ven' +
      'dorID'
    Parameters = <
      item
        Name = 'VendorID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 34
      end>
    Left = 216
    Top = 232
  end
  object dsPOSummary: TDataSource
    DataSet = qryPOSummary
    Left = 216
    Top = 304
  end
  object qryVendorInfo: TADODataSet
    Connection = dmVendor.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT VendorID'#13#10#9',CompanyName'#13#10#9',Contact'#13#10'FROM Vendor'#13#10'WHERE Ve' +
      'ndorID = :VendorID'
    Parameters = <
      item
        Name = 'VendorID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 15
      end>
    Left = 440
    Top = 73
  end
  object dsVendorInfo: TDataSource
    DataSet = qryVendorInfo
    Left = 496
    Top = 73
  end
  object pmPeriod: TPopupMenu
    Images = imgLstSortGlyphs
    Left = 146
    Top = 366
    object GroupByDayMeet: TMenuItem
      Caption = 'Group By Day'
      Checked = True
      ImageIndex = 0
      OnClick = GroupByDayMeetClick
    end
    object GroupByWeekMeet: TMenuItem
      Caption = 'Group By Week'
      ImageIndex = 1
      OnClick = GroupByWeekMeetClick
    end
    object GroupByMonthMeet: TMenuItem
      Caption = 'Group By Month'
      ImageIndex = 2
      OnClick = GroupByMonthMeetClick
    end
    object GroupByQuarterMeet: TMenuItem
      Caption = 'Group By Quarter'
      ImageIndex = 4
      OnClick = GroupByQuarterMeetClick
    end
    object GroupYearMeet: TMenuItem
      Caption = 'Group By Year'
      ImageIndex = 3
      OnClick = GroupYearMeetClick
    end
  end
  object imgLstSortGlyphs: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 27787408
    ImageInfo = <
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00000000000000
          000000000000FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF0000000000FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF0000000000FF00FF00FF00FF00FF00FF000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF0000000000000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF0000000000000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00BDBDBD00A5A5A500A5A5A500A5A5A500A5A5
          A50042424200FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C9C9C00DEDEDE00CECECE00DEDEDE00EFEFEF00DEDEDE00DEDE
          DE00C6C6C6006363630063636300FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF009C9C9C00CECECE00C6C6C6009C9C9C00ADADAD00ADADAD00ADADAD009494
          9400CECECE00C6C6C6009494940063636300FF00FF00FF00FF00FF00FF009C9C
          9C00CECECE00C6C6C600C6C6C600CECECE00B5B5B500C6C6C600C6C6C600C6C6
          C600B5B5B500A5A5A500C6C6C6009494940063636300FF00FF00FF00FF00CECE
          CE00C6C6C600C6C6C600C6C6C600CECECE00ADADAD00C6C6C600C6C6C600C6C6
          C600CECECE00CECECE00A5A5A500C6C6C60052525200FF00FF00FF00FF00DEDE
          DE00CECECE00CECECE00C6C6C600C6C6C600DEDEDE00A5A5A500C6C6C600C6C6
          C600CECECE00CECECE00DEDEDE00CECECE0063636300FF00FF00BDBDBD00C6C6
          C600CECECE00CECECE00CECECE00B5B5B500FF00FF0094949400C6C6C600C6C6
          C600CECECE00A5A5A500C6C6C600C6C6C600C6C6C60042424200BDBDBD00C6C6
          C600C6C6C600C6C6C600C6C6C600DEDEDE00B5B5B500ADADAD00A5A5A500ADAD
          AD00ADADAD00C6C6C600C6C6C600C6C6C600C6C6C60042424200BDBDBD00C6C6
          C600C6C6C600C6C6C600CECECE00DEDEDE00C6C6C600CECECE00CECECE00C6C6
          C600BDBDBD00BDBDBD00C6C6C600C6C6C600C6C6C600424242009C9C9C00CECE
          CE00C6C6C600C6C6C600C6C6C600BDBDBD00A5A5A500C6C6C600B5B5B500A5A5
          A500BDBDBD00CECECE00C6C6C600C6C6C6009494940063636300FF00FF00DEDE
          DE00C6C6C600C6C6C600C6C6C600DEDEDE00BDBDBD00B5B5B500C6C6C600C6C6
          C600BDBDBD00C6C6C600C6C6C600C6C6C60063636300FF00FF00FF00FF00BDBD
          BD00C6C6C600C6C6C600CECECE00C6C6C600EFEFEF00CECECE00B5B5B500ADAD
          AD00CECECE00C6C6C600C6C6C600C6C6C60042424200FF00FF00FF00FF00FF00
          FF00CECECE00CECECE00CECECE00CECECE00CECECE00DEDEDE00CECECE00C6C6
          C600C6C6C600DEDEDE00CECECE0052525200FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00CECECE00CECECE00DEDEDE00DEDEDE00CECECE00DEDEDE00DEDE
          DE00EFEFEF00CECECE0052525200FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00BDBDBD00DEDEDE00CECECE00CECECE00DEDEDE00C6C6
          C600FF00FF0063636300FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end>
  end
end
