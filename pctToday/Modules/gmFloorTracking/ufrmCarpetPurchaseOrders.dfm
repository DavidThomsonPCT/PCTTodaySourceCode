object frmCarpetPurchaseOrders: TfrmCarpetPurchaseOrders
  Left = 0
  Top = 0
  Caption = 'Carpet Purchase Orders'
  ClientHeight = 461
  ClientWidth = 1219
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
    Width = 1219
    Height = 41
    Align = alTop
    TabOrder = 0
    DesignSize = (
      1219
      41)
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 305
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmFloorTracking.imgList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefreshGrid: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'btnRefreshGrid'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPO
      end
      object btnResetFrid: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'btnResetFrid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPO
      end
      object ToolButton2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 94
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPO
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPO
      end
      object ToolButton4: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 9
        Style = tbsSeparator
      end
    end
    object btnAddPO: TButton
      Left = 326
      Top = 7
      Width = 75
      Height = 25
      Caption = 'Add PO'
      TabOrder = 1
      OnClick = btnAddPOClick
    end
    object btnJobFolderLink: TButton
      Left = 1105
      Top = 9
      Width = 97
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Job Folder Link'
      TabOrder = 2
      OnClick = btnJobFolderLinkClick
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1219
    Height = 53
    Align = alTop
    Buttons = []
    Caption = 'Job Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label1: TLabel
      Left = 17
      Top = 24
      Width = 28
      Height = 13
      Caption = 'Job #'
    end
    object Label2: TLabel
      Left = 234
      Top = 24
      Width = 27
      Height = 13
      Caption = 'Name'
    end
    object Label3: TLabel
      Left = 469
      Top = 24
      Width = 40
      Height = 13
      Caption = 'Location'
    end
    object Label4: TLabel
      Left = 713
      Top = 24
      Width = 52
      Height = 13
      Caption = 'Contractor'
    end
    object Label5: TLabel
      Left = 146
      Top = 24
      Width = 25
      Height = 13
      Caption = 'Sales'
    end
    object edtJobNum: TcxDBTextEdit
      Left = 51
      Top = 21
      DataBinding.DataField = 'JobNumPart'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 78
    end
    object edtJobName: TcxDBTextEdit
      Left = 267
      Top = 21
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 175
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 515
      Top = 21
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 175
    end
    object edtContractor: TcxDBTextEdit
      Left = 771
      Top = 21
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 200
    end
    object edtSalesInitials: TcxDBTextEdit
      Left = 177
      Top = 21
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 28
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 94
    Width = 1219
    Height = 367
    Align = alClient
    Buttons = []
    Caption = 'Carpet Purchase Orders'
    CaptionColor = 542411668
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitLeft = 32
    ExplicitTop = 112
    ExplicitWidth = 617
    ExplicitHeight = 161
    object grdPO: TcxGrid
      Left = 1
      Top = 24
      Width = 1211
      Height = 336
      Align = alClient
      TabOrder = 0
      ExplicitLeft = 99
      ExplicitTop = 70
      ExplicitWidth = 787
      ExplicitHeight = 157
      object tvPO: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCellDblClick = tvPOCellDblClick
        OnEditing = tvPOEditing
        DataController.DataSource = dsCarpetPOs
        DataController.KeyFieldNames = 'PO_Num'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvPOPO_Num
          end
          item
            Format = '$,0;$-,0'
            Kind = skSum
            Column = tvPOAmount
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmFloorTracking.styOddRow
        OnCustomDrawColumnHeader = tvPOCustomDrawColumnHeader
        object tvPOJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPOJobNumPart: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNumPart'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPOInstallPO: TcxGridDBColumn
          Caption = 'Product / Install'
          DataBinding.FieldName = 'InstallPO'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 56
        end
        object tvPOPO_Num: TcxGridDBColumn
          Caption = 'PO #'
          DataBinding.FieldName = 'PO_Num'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvPOAmount: TcxGridDBColumn
          Caption = 'PO Amount'
          DataBinding.FieldName = 'Amount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPOOrder_Reference: TcxGridDBColumn
          Caption = 'Vendor Ref. #'
          DataBinding.FieldName = 'OrderReference'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvPOCost_Date: TcxGridDBColumn
          Caption = 'Cost Date'
          DataBinding.FieldName = 'CostDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPODate_Issued: TcxGridDBColumn
          Caption = 'PO Issued Date'
          DataBinding.FieldName = 'Date_Issued'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPOIssued_By: TcxGridDBColumn
          Caption = 'PO Issued By'
          DataBinding.FieldName = 'Issued_By'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPOVendor: TcxGridDBColumn
          DataBinding.FieldName = 'Vendor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvPODescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 365
        end
        object tvPOCancelledBy: TcxGridDBColumn
          Caption = 'Cancelled By'
          DataBinding.FieldName = 'CancelledBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPOCancelledDate: TcxGridDBColumn
          Caption = 'Cancelled Date'
          DataBinding.FieldName = 'CancelledDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPOCancelledReason: TcxGridDBColumn
          Caption = 'Cancelled Reason'
          DataBinding.FieldName = 'CancelledReason'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvPOItemCount: TcxGridDBColumn
          Caption = '# of Items'
          DataBinding.FieldName = 'ItemsCount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
      end
      object lvPO: TcxGridLevel
        GridView = tvPO
      end
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 488
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryCarpetPOs: TADODataSet
    Connection = dmFloorTracking.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' AJ.JobID'#13#10#9',PO.PO_Num'#13#10#9',PO.Date_Issued'#13#10#9',PO.Issued_' +
      'By'#13#10#9',PO.JobID'#13#10#9',PO.Department'#13#10#9',PO.Vendor'#13#10#9',PO.Description'#13#10 +
      #9',PO.JobNum'#13#10#9',PO.Part'#13#10#9',PO.ProductLine'#13#10#9',PO.Amount'#13#10#9',PO.Orde' +
      'rReference'#13#10#9',PO.CostDate'#13#10#9',CASE WHEN ISNULL(PO.InstallPO,0) = ' +
      '1 THEN '#39'Install'#39' ELSE '#39'Product'#39' END AS InstallPO'#13#10#9',CASE WHEN LE' +
      'N(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.' +
      'JobNum AS VARCHAR(10))+'#39'-'#39'+ JD.Part END AS JobNumPart'#13#10#9',JD.Job_' +
      'Name'#13#10#9',JD.Job_Location'#13#10#9',JD.Contractor'#13#10#9',JD.Sales_Initial'#13#10#9',' +
      'PO.CancelledBy'#13#10#9',PO.CancelledDate'#13#10#9',PO.CancelledReason'#13#10#9',(SEL' +
      'ECT COUNT(*) FROM _MTO_PurchaseOrders_Items POI WHERE POI.PO_Num' +
      ' = PO.PO_NUM) AS ItemsCount'#13#10'FROM Carpet_Jobs AJ'#13#10#9'INNER JOIN _M' +
      'TO_PurchaseOrders PO ON PO.JobID = AJ.JobID'#13#10#9'INNER JOIN (SELECT' +
      ' ID, JobNum, Part, Job_Name, Job_Location, Contractor, Sales_Ini' +
      'tial FROM PCJobData) JD ON JD.ID = AJ.JobID'#13#10'WHERE AJ.JobID = :J' +
      'obID AND PO.ProductLine = '#39'Carpet'#39
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 399919
      end>
    Left = 144
    Top = 208
  end
  object dsCarpetPOs: TDataSource
    DataSet = qryCarpetPOs
    Left = 272
    Top = 208
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 528
    Top = 200
  end
  object qryJobInfo: TADODataSet
    Connection = dmFloorTracking.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9'JD.ID '#13#10#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNu' +
      'm AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+ JD.Pa' +
      'rt END AS JobNumPart'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.Con' +
      'tractor'#13#10#9',JD.Sales_Initial'#13#10#9',JD.JobFolderLink'#13#10'FROM  PCJobData' +
      ' JD '#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 376
    Top = 152
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 376
    Top = 200
  end
end
