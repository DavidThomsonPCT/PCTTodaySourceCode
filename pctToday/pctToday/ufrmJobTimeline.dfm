inherited frmJobTimeline: TfrmJobTimeline
  Left = 2244
  Top = 80
  Caption = 'Job Timeline'
  ClientHeight = 881
  ClientWidth = 1385
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1403
  ExplicitHeight = 922
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 862
    Width = 1385
    ExplicitTop = 862
    ExplicitWidth = 1267
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1385
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmSalesDashBoard.imgList
    ParentColor = False
    TabOrder = 1
    ExplicitWidth = 1267
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object PCTPrint1: TPCTPrint
      Left = 8
      Top = 0
      Hint = 'Print'
      Caption = 'PCTPrint1'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPrintPreview1: TPCTPrintPreview
      Left = 47
      Top = 0
      Hint = 'Print Preview'
      Caption = 'PCTPrintPreview1'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object ToolButton2: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object btnExport: TToolButton
      Left = 94
      Top = 0
      Hint = 'Export To Excel'
      Caption = 'Export To Excel'
      ImageIndex = 15
      ParentShowHint = False
      ShowHint = True
      OnClick = btnExportClick
    end
    object ToolButton3: TToolButton
      Left = 133
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 16
      Style = tbsSeparator
    end
  end
  object cxGrid1: TcxGrid [2]
    Left = 0
    Top = 39
    Width = 1385
    Height = 823
    Align = alClient
    TabOrder = 2
    LookAndFeel.SkinName = ''
    ExplicitWidth = 1267
    object gvJobTimeline: TcxGridDBBandedTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsJobTimeline
      DataController.KeyFieldNames = 'ctJobID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.GroupFooters = gfVisibleWhenExpanded
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = styOdd
      Bands = <
        item
          Caption = 'Job Information'
        end
        item
          Caption = 'Create Job Number'
        end
        item
          Caption = 'Bid'
        end
        item
          Caption = 'Sold'
        end
        item
          Caption = 'Finalized'
        end>
      object gvJobTimelinectJobID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'ctJobID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 62
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvJobTimelineJobNum: TcxGridDBBandedColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvJobTimelinePart: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvJobTimelineContractor: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Contractor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvJobTimelineOwner: TcxGridDBBandedColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvJobTimelineSales_Initial: TcxGridDBBandedColumn
        Caption = 'Sales Initial'
        DataBinding.FieldName = 'Sales_Initial'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object gvJobTimelineTotalTimeOnJob: TcxGridDBBandedColumn
        Caption = 'Des Eng Hours'
        DataBinding.FieldName = 'TotalTimeOnJob'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvJobTimelineBid_Amount: TcxGridDBBandedColumn
        Caption = 'Bid Amount'
        DataBinding.FieldName = 'bidamount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 0
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object gvJobTimelineDesEng_SalesPerHour: TcxGridDBBandedColumn
        Caption = '$ / Hr'
        DataBinding.FieldName = 'DesEng_BidPerHour'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 0
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object gvJobTimelineloggedin: TcxGridDBBandedColumn
        Caption = 'Log In Job'
        DataBinding.FieldName = 'loggedin'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 63
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvJobTimelineCustomer_Expected_Delivery: TcxGridDBBandedColumn
        Caption = 'Customer Expected Delivery'
        DataBinding.FieldName = 'Customer_Expected_Delivery'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Width = 63
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvJobTimelineBid_LF: TcxGridDBBandedColumn
        Caption = 'LF'
        DataBinding.FieldName = 'Bid_LF'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvJobTimelineBid_LFStylesGetContentStyle
        Width = 63
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvJobTimelineDesignAgreementDate: TcxGridDBBandedColumn
        Caption = 'Design Deposit Agreement'
        DataBinding.FieldName = 'DesignAgreementDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvJobTimelinebidsubmittedStylesGetContentStyle
        Width = 63
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvJobTimelineBid_Drawn: TcxGridDBBandedColumn
        Caption = 'Drawn'
        DataBinding.FieldName = 'Bid_Drawn'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvJobTimelineBid_DrawnStylesGetContentStyle
        Width = 63
        Position.BandIndex = 2
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvJobTimelineApproved_Sales: TcxGridDBBandedColumn
        Caption = 'Signed Estimate'
        DataBinding.FieldName = 'Approved_Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvJobTimelineApproved_SalesStylesGetContentStyle
        Width = 63
        Position.BandIndex = 3
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvJobTimelineDeposit_Received: TcxGridDBBandedColumn
        Caption = 'Deposit'
        DataBinding.FieldName = 'Deposit_Received'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvJobTimelineDeposit_ReceivedStylesGetContentStyle
        Width = 63
        Position.BandIndex = 3
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object gvJobTimelineSales_Field_Measure: TcxGridDBBandedColumn
        Caption = 'Field Measure'
        DataBinding.FieldName = 'Sales_Field_Measure'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvJobTimelineSales_Field_MeasureStylesGetContentStyle
        Width = 63
        Position.BandIndex = 3
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object gvJobTimelineSold_Appliance: TcxGridDBBandedColumn
        Caption = 'Received Appliance'
        DataBinding.FieldName = 'Sold_Appliance'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvJobTimelineSold_ApplianceStylesGetContentStyle
        Width = 63
        Position.BandIndex = 3
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object gvJobTimelineSold_RevDrawings: TcxGridDBBandedColumn
        Caption = 'Revised Drawings'
        DataBinding.FieldName = 'Sold_RevDrawings'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvJobTimelineSold_RevDrawingsStylesGetContentStyle
        Width = 63
        Position.BandIndex = 3
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object gvJobTimelineSold_RevContract: TcxGridDBBandedColumn
        Caption = 'Revised Contract'
        DataBinding.FieldName = 'Sold_RevContract'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvJobTimelineSold_RevContractStylesGetContentStyle
        Width = 63
        Position.BandIndex = 3
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object gvJobTimelineGreen_Folder_Completed: TcxGridDBBandedColumn
        Caption = 'Green Folder Complete'
        DataBinding.FieldName = 'Green_Folder_Completed'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvJobTimelineGreen_Folder_CompletedStylesGetContentStyle
        Width = 63
        Position.BandIndex = 4
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object gvJobTimelineFinalized_Sales: TcxGridDBBandedColumn
        Caption = 'Finalize Job'
        DataBinding.FieldName = 'Finalized_Sales'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = gvJobTimelineFinalized_SalesStylesGetContentStyle
        Width = 63
        Position.BandIndex = 4
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvJobTimeline
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 514
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = cxGrid1
      PrinterPage.DMPaper = 17
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 11000
      PrinterPage.PageSize.Y = 17000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45429.620540671300000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 698
    Top = 7
  end
  object qryJobTimeline: TFDQuery
    Connection = dmSalesDashBoard.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      
        'SELECT *, (nullif([BidAmount],(0))/nullif([TotalTimeOnJob],(0)))' +
        ' AS DesEng_BidPerHour '
      'FROM Job_Timeline_View '
      'ORDER BY Customer_Expected_Delivery'
      '')
    Left = 280
    Top = 258
  end
  object dsJobTimeline: TDataSource
    DataSet = qryJobTimeline
    Left = 378
    Top = 297
  end
  object qryJobTimelinebySalesRep: TFDQuery
    Connection = dmSalesDashBoard.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      
        'SELECT *, (nullif([BidAmount],(0))/nullif([TotalTimeOnJob],(0)))' +
        ' AS DesEng_BidPerHour '
      'FROM Job_Timeline_View '
      'WHERE Sales_Initial = :SalesRep'
      'ORDER BY Customer_Expected_Delivery'
      '')
    Left = 280
    Top = 322
    ParamData = <
      item
        Name = 'SALESREP'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 504
    Top = 176
    PixelsPerInch = 96
    object styComplete: TcxStyle
      AssignedValues = [svColor]
      Color = 7733062
    end
    object styOdd: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
  end
end
