object frmProductWorkOrders: TfrmProductWorkOrders
  Left = 0
  Top = 0
  Caption = 'Product Work Orders'
  ClientHeight = 579
  ClientWidth = 1290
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
    Width = 1290
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1286
    DesignSize = (
      1290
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
      Images = dmProductLines.imgLstNavButtons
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
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdWO
      end
      object btnResetFrid: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'btnResetFrid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdWO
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
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 5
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
      object btnCollapseAll: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdWO
      end
      object btnExpandAll: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdWO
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
    object btnAddWo: TButton
      Left = 326
      Top = 7
      Width = 75
      Height = 25
      Caption = 'Add WO'
      TabOrder = 1
      OnClick = btnAddWoClick
    end
    object btnJobFolderLink: TButton
      Left = 1160
      Top = 9
      Width = 97
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Job Folder Link'
      TabOrder = 2
      OnClick = btnJobFolderLinkClick
      ExplicitLeft = 1156
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1290
    Height = 79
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
    ExplicitWidth = 1286
    object Label1: TLabel
      Left = 17
      Top = 24
      Width = 28
      Height = 13
      Caption = 'Job #'
    end
    object Label2: TLabel
      Left = 247
      Top = 24
      Width = 27
      Height = 13
      Caption = 'Name'
    end
    object Label3: TLabel
      Left = 482
      Top = 24
      Width = 40
      Height = 13
      Caption = 'Location'
    end
    object Label4: TLabel
      Left = 726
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
    object Label16: TLabel
      Left = 489
      Top = 51
      Width = 33
      Height = 13
      Caption = 'Layout'
    end
    object Label15: TLabel
      Left = 230
      Top = 51
      Width = 44
      Height = 13
      Caption = 'Elevation'
    end
    object Label14: TLabel
      Left = 17
      Top = 51
      Width = 28
      Height = 13
      Caption = 'Plan#'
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
      Left = 280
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
      Left = 528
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
      Left = 784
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
    object edtLayout: TcxDBTextEdit
      Left = 528
      Top = 48
      DataBinding.DataField = 'Layout'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 175
    end
    object edtElevation: TcxDBTextEdit
      Left = 280
      Top = 48
      DataBinding.DataField = 'Elevation'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 175
    end
    object edtpdPlan: TcxDBTextEdit
      Left = 51
      Top = 48
      DataBinding.DataField = 'pd_Plan'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 165
    end
  end
  object pnlWorkOrders: TJvCaptionPanel
    Left = 0
    Top = 120
    Width = 1290
    Height = 459
    Align = alClient
    Buttons = []
    Caption = 'WorkOrders'
    CaptionColor = clGradientActiveCaption
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 1286
    ExplicitHeight = 458
    object grdWO: TcxGrid
      Left = 1
      Top = 24
      Width = 1282
      Height = 428
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 1278
      ExplicitHeight = 427
      object tvWO: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCellDblClick = tvWOCellDblClick
        OnEditing = tvWOEditing
        DataController.DataSource = dsProduct
        DataController.KeyFieldNames = 'ProductID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
          end
          item
            Format = '$,0;$-,0'
            Kind = skSum
          end>
        DataController.Summary.SummaryGroups = <>
        DateTimeHandling.IgnoreTimeForFiltering = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProductLines.styOdd
        OnCustomDrawColumnHeader = tvWOCustomDrawColumnHeader
        object tvWOJobID: TcxGridDBColumn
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
        object tvWOProductLine: TcxGridDBColumn
          Caption = 'Product Line'
          DataBinding.FieldName = 'ProductLine'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvWOProductLineStylesGetContentStyle
          Width = 120
        end
        object tvWOWONum: TcxGridDBColumn
          Caption = 'WO#'
          DataBinding.FieldName = 'WONum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
        end
        object tvWOProductID: TcxGridDBColumn
          Caption = 'Product ID'
          DataBinding.FieldName = 'ProductID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvWOProductLineID: TcxGridDBColumn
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
        object tvWOLoginBy: TcxGridDBColumn
          Caption = 'Login By'
          DataBinding.FieldName = 'LoginBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvWOLoginDate: TcxGridDBColumn
          Caption = 'Login Date'
          DataBinding.FieldName = 'LoginDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvWOAssignedToID: TcxGridDBColumn
          DataBinding.FieldName = 'AssignedToID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvWOAssignedTo: TcxGridDBColumn
          Caption = 'Assigned To'
          DataBinding.FieldName = 'AssignedTo'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 109
        end
        object tvWOTypeID: TcxGridDBColumn
          DataBinding.FieldName = 'TypeID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvWOWOType: TcxGridDBColumn
          Caption = 'WO Type'
          DataBinding.FieldName = 'WOType'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 106
        end
        object tvWOStage: TcxGridDBColumn
          Caption = 'WO Stage'
          DataBinding.FieldName = 'Stage'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWOComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
        object tvWONoOfPOs: TcxGridDBColumn
          Caption = 'No Of POs'
          DataBinding.FieldName = 'NoOfPOs'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
        end
        object tvWONoOfMaterialPOs: TcxGridDBColumn
          Caption = 'No Of Material POs'
          DataBinding.FieldName = 'NoOfMaterialPOs'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
        end
        object tvWONoOfLaborPOs: TcxGridDBColumn
          Caption = 'No Of Labor POs'
          DataBinding.FieldName = 'NoOfLaborPOs'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
        end
        object tvWOTotalPOCost: TcxGridDBColumn
          Caption = 'Total PO Cost'
          DataBinding.FieldName = 'TotalPOCost'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWOMaterialCost: TcxGridDBColumn
          Caption = 'Material Cost'
          DataBinding.FieldName = 'MaterialCost'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWOLaborCost: TcxGridDBColumn
          Caption = 'Labor Cost'
          DataBinding.FieldName = 'LaborCost'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWOClosedBy: TcxGridDBColumn
          Caption = 'Closed By'
          DataBinding.FieldName = 'ClosedBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvWOClosedDate: TcxGridDBColumn
          Caption = 'Closed Date'
          DataBinding.FieldName = 'ClosedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvWOCancelledBy: TcxGridDBColumn
          Caption = 'Cancelled By'
          DataBinding.FieldName = 'CancelledBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvWOCancelledDate: TcxGridDBColumn
          DataBinding.FieldName = 'CancelledDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvWOCancelledReason: TcxGridDBColumn
          Caption = 'Cancelled Reason'
          DataBinding.FieldName = 'CancelledReason'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
      end
      object lvWO: TcxGridLevel
        GridView = tvWO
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
  object qryTileWOs: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @PRODUCTLINEID INT = :Produ' +
      'ctLineID'#13#10'SELECT '#13#10#9' TJ.JobID'#13#10#9',WO.ID AS WONum'#13#10#9',TJ.ID AS Prod' +
      'uctID'#13#10#9',WO.ProductLineID'#13#10#9',WO.LoginBy'#13#10#9',WO.LoginDate'#13#10#9',WO.As' +
      'signedToID'#13#10#9',PAS.Description AS AssignedTo'#13#10#9',WO.TypeID'#13#10#9',PT.D' +
      'escription AS WOType'#13#10#9',WO.Comments'#13#10#9',WO.ClosedBy'#13#10#9',WO.ClosedD' +
      'ate'#13#10#9',WO.Stage'#13#10#9',WO.CancelledDate'#13#10#9',WO.CancelledBy'#13#10#9',WO.Canc' +
      'elledReason'#13#10#9',PL.ProductLine'#13#10#9',PO.NoOfPOs'#13#10#9',PO.NoOfMaterialPO' +
      's'#13#10#9',PO.NoOfLaborPOs'#13#10#9',PO.TotalPOCost'#13#10#9',PO.MaterialCost'#13#10#9',PO.' +
      'LaborCost'#13#10'FROM Tile_Jobs TJ'#13#10#9'INNER JOIN vTileStage TS ON TS.ID' +
      ' = TJ.ID'#13#10#9'INNER JOIN ProductWorkOrders WO ON WO.JobID = TJ.JobI' +
      'D AND WO.ProductLineID = @PRODUCTLINEID'#13#10#9'INNER JOIN ProductLine' +
      ' PL ON PL.ID = @PRODUCTLINEID'#13#10#9'LEFT OUTER JOIN ProductWOAssigne' +
      'dTo PAS ON PAS.ID = WO.AssignedToID'#13#10#9'LEFT OUTER JOIN ProductWOT' +
      'ype PT ON PT.ID = WO.TypeID'#13#10#9'LEFT OUTER JOIN'#13#10#9#9'(SELECT '#13#10#9#9#9'WO' +
      'ID'#13#10#9#9#9',COUNT(PO_Num) AS NoOFPOs'#13#10#9#9#9',SUM(CASE WHEN ISNULL(Insta' +
      'llPO,0) = 1 THEN 1 ELSE 0 END) AS NoOfLaborPOs'#13#10#9#9#9',SUM(CASE WHE' +
      'N ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0 END) AS NoOfMaterialPOs'#13 +
      #10#9#9#9',SUM(Amount) AS TotalPOCost'#13#10#9#9#9',SUM(CASE WHEN ISNULL(Instal' +
      'lPO,0) = 1 THEN Amount ELSE 0 END) AS LaborCost'#13#10#9#9#9',SUM(CASE WH' +
      'EN ISNULL(InstallPO,0) = 0 THEN Amount ELSE 0 END) AS MaterialCo' +
      'st'#13#10#9#9'FROM _MTO_PurchaseOrders'#13#10#9#9'WHERE CancelledDate IS NULL'#13#10#9 +
      #9'GROUP BY WOID) PO ON WOID = WO.ID'#13#10'WHERE TJ.JobID = @JOBID '#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 399919
      end
      item
        Name = 'ProductLineID'
        DataType = ftInteger
        Size = -1
        Value = 5
      end>
    Left = 208
    Top = 312
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 528
    Top = 200
  end
  object qryJobInfo: TADODataSet
    Connection = dmProductLines.conMPCS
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
    Left = 456
    Top = 304
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 456
    Top = 352
  end
  object qryWoodWOs: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @PRODUCTLINEID INT = :Produ' +
      'ctLineID'#13#10'SELECT '#13#10#9' TJ.JobID'#13#10#9',WO.ID AS WONum'#13#10#9',TJ.ID AS Prod' +
      'uctID'#13#10#9',WO.ProductLineID'#13#10#9',WO.LoginBy'#13#10#9',WO.LoginDate'#13#10#9',WO.As' +
      'signedToID'#13#10#9',PAS.Description AS AssignedTo'#13#10#9',WO.TypeID'#13#10#9',PT.D' +
      'escription AS WOType'#13#10#9',WO.Comments'#13#10#9',WO.ClosedBy'#13#10#9',WO.ClosedD' +
      'ate'#13#10#9',WO.Stage'#13#10#9',WO.CancelledDate'#13#10#9',WO.CancelledBy'#13#10#9',WO.Canc' +
      'elledReason'#13#10#9',PL.ProductLine'#13#10#9',PO.NoOfPOs'#13#10#9',PO.NoOfMaterialPO' +
      's'#13#10#9',PO.NoOfLaborPOs'#13#10#9',PO.TotalPOCost'#13#10#9',PO.MaterialCost'#13#10#9',PO.' +
      'LaborCost'#13#10'FROM Wood_Jobs TJ'#13#10#9'INNER JOIN vWoodStage TS ON TS.ID' +
      ' = TJ.ID'#13#10#9'INNER JOIN ProductWorkOrders WO ON WO.JobID = TJ.JobI' +
      'D AND WO.ProductLineID = @PRODUCTLINEID '#13#10#9'INNER JOIN ProductLin' +
      'e PL ON PL.ID = @PRODUCTLINEID'#13#10#9'LEFT OUTER JOIN ProductWOAssign' +
      'edTo PAS ON PAS.ID = WO.AssignedToID'#13#10#9'LEFT OUTER JOIN ProductWO' +
      'Type PT ON PT.ID = WO.TypeID'#13#10#9'LEFT OUTER JOIN'#13#10#9#9'(SELECT '#13#10#9#9#9'W' +
      'OID'#13#10#9#9#9',COUNT(PO_Num) AS NoOFPOs'#13#10#9#9#9',SUM(CASE WHEN ISNULL(Inst' +
      'allPO,0) = 1 THEN 1 ELSE 0 END) AS NoOfLaborPOs'#13#10#9#9#9',SUM(CASE WH' +
      'EN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0 END) AS NoOfMaterialPOs' +
      #13#10#9#9#9',SUM(Amount) AS TotalPOCost'#13#10#9#9#9',SUM(CASE WHEN ISNULL(Insta' +
      'llPO,0) = 1 THEN Amount ELSE 0 END) AS LaborCost'#13#10#9#9#9',SUM(CASE W' +
      'HEN ISNULL(InstallPO,0) = 0 THEN Amount ELSE 0 END) AS MaterialC' +
      'ost'#13#10#9#9'FROM _MTO_PurchaseOrders'#13#10#9#9'WHERE CancelledDate IS NULL'#13#10 +
      #9#9'GROUP BY WOID) PO ON WOID = WO.ID'#13#10'WHERE TJ.JobID = @JOBID '#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 399919
      end
      item
        Name = 'ProductLineID'
        DataType = ftInteger
        Size = -1
        Value = 6
      end>
    Left = 248
    Top = 320
  end
  object qryCarpetWOs: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @PRODUCTLINEID INT = :Produ' +
      'ctLineID'#13#10'SELECT '#13#10#9' TJ.JobID'#13#10#9',WO.ID AS WONum'#13#10#9',TJ.ID AS Prod' +
      'uctID'#13#10#9',WO.ProductLineID'#13#10#9',WO.LoginBy'#13#10#9',WO.LoginDate'#13#10#9',WO.As' +
      'signedToID'#13#10#9',PAS.Description AS AssignedTo'#13#10#9',WO.TypeID'#13#10#9',PT.D' +
      'escription AS WOType'#13#10#9',WO.Comments'#13#10#9',WO.ClosedBy'#13#10#9',WO.ClosedD' +
      'ate'#13#10#9',WO.Stage'#13#10#9',WO.CancelledDate'#13#10#9',WO.CancelledBy'#13#10#9',WO.Canc' +
      'elledReason'#13#10#9',PL.ProductLine'#13#10#9',PO.NoOfPOs'#13#10#9',PO.NoOfMaterialPO' +
      's'#13#10#9',PO.NoOfLaborPOs'#13#10#9',PO.TotalPOCost'#13#10#9',PO.MaterialCost'#13#10#9',PO.' +
      'LaborCost'#13#10'FROM Carpet_Jobs TJ'#13#10#9'INNER JOIN vCarpetStage TS ON T' +
      'S.ID = TJ.ID'#13#10#9'INNER JOIN ProductWorkOrders WO ON WO.JobID = TJ.' +
      'JobID AND WO.ProductLineID = @PRODUCTLINEID '#13#10#9'INNER JOIN Produc' +
      'tLine PL ON PL.ID = @PRODUCTLINEID'#13#10#9'LEFT OUTER JOIN ProductWOAs' +
      'signedTo PAS ON PAS.ID = WO.AssignedToID'#13#10#9'LEFT OUTER JOIN Produ' +
      'ctWOType PT ON PT.ID = WO.TypeID'#13#10#9'LEFT OUTER JOIN'#13#10#9#9'(SELECT '#13#10 +
      #9#9#9'WOID'#13#10#9#9#9',COUNT(PO_Num) AS NoOFPOs'#13#10#9#9#9',SUM(CASE WHEN ISNULL(' +
      'InstallPO,0) = 1 THEN 1 ELSE 0 END) AS NoOfLaborPOs'#13#10#9#9#9',SUM(CAS' +
      'E WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0 END) AS NoOfMateria' +
      'lPOs'#13#10#9#9#9',SUM(Amount) AS TotalPOCost'#13#10#9#9#9',SUM(CASE WHEN ISNULL(I' +
      'nstallPO,0) = 1 THEN Amount ELSE 0 END) AS LaborCost'#13#10#9#9#9',SUM(CA' +
      'SE WHEN ISNULL(InstallPO,0) = 0 THEN Amount ELSE 0 END) AS Mater' +
      'ialCost'#13#10#9#9'FROM _MTO_PurchaseOrders'#13#10#9#9'WHERE CancelledDate IS NU' +
      'LL'#13#10#9#9'GROUP BY WOID) PO ON WOID = WO.ID'#13#10'WHERE TJ.JobID = @JOBID' +
      ' '#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 399919
      end
      item
        Name = 'ProductLineID'
        DataType = ftInteger
        Size = -1
        Value = 7
      end>
    Left = 280
    Top = 328
  end
  object qryCounterTopWOs: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @PRODUCTLINEID INT = :Produ' +
      'ctLineID'#13#10'SELECT '#13#10#9' TJ.JobID'#13#10#9',WO.ID AS WONum'#13#10#9',TJ.ID AS Prod' +
      'uctID'#13#10#9',WO.ProductLineID'#13#10#9',WO.LoginBy'#13#10#9',WO.LoginDate'#13#10#9',WO.As' +
      'signedToID'#13#10#9',PAS.Description AS AssignedTo'#13#10#9',WO.TypeID'#13#10#9',PT.D' +
      'escription AS WOType'#13#10#9',WO.Comments'#13#10#9',WO.ClosedBy'#13#10#9',WO.ClosedD' +
      'ate'#13#10#9',WO.Stage'#13#10#9',WO.CancelledDate'#13#10#9',WO.CancelledBy'#13#10#9',WO.Canc' +
      'elledReason'#13#10#9',PL.ProductLine'#13#10#9',PO.NoOfPOs'#13#10#9',PO.NoOfMaterialPO' +
      's'#13#10#9',PO.NoOfLaborPOs'#13#10#9',PO.TotalPOCost'#13#10#9',PO.MaterialCost'#13#10#9',PO.' +
      'LaborCost'#13#10'FROM CounterTop_Jobs TJ'#13#10#9'INNER JOIN vCounterTopStage' +
      ' TS ON TS.ID = TJ.ID'#13#10#9'INNER JOIN ProductWorkOrders WO ON WO.Job' +
      'ID = TJ.JobID AND WO.ProductLineID = @PRODUCTLINEID'#13#10#9'INNER JOIN' +
      ' ProductLine PL ON PL.ID = @PRODUCTLINEID'#13#10#9'LEFT OUTER JOIN Prod' +
      'uctWOAssignedTo PAS ON PAS.ID = WO.AssignedToID'#13#10#9'LEFT OUTER JOI' +
      'N ProductWOType PT ON PT.ID = WO.TypeID'#13#10#9'LEFT OUTER JOIN'#13#10#9#9'(SE' +
      'LECT '#13#10#9#9#9'WOID'#13#10#9#9#9',COUNT(PO_Num) AS NoOFPOs'#13#10#9#9#9',SUM(CASE WHEN ' +
      'ISNULL(InstallPO,0) = 1 THEN 1 ELSE 0 END) AS NoOfLaborPOs'#13#10#9#9#9',' +
      'SUM(CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0 END) AS NoOf' +
      'MaterialPOs'#13#10#9#9#9',SUM(Amount) AS TotalPOCost'#13#10#9#9#9',SUM(CASE WHEN I' +
      'SNULL(InstallPO,0) = 1 THEN Amount ELSE 0 END) AS LaborCost'#13#10#9#9#9 +
      ',SUM(CASE WHEN ISNULL(InstallPO,0) = 0 THEN Amount ELSE 0 END) A' +
      'S MaterialCost'#13#10#9#9'FROM _MTO_PurchaseOrders'#13#10#9#9'WHERE CancelledDat' +
      'e IS NULL'#13#10#9#9'GROUP BY WOID) PO ON WOID = WO.ID'#13#10'WHERE TJ.JobID =' +
      ' @JOBID '#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 399919
      end
      item
        Name = 'ProductLineID'
        DataType = ftInteger
        Size = -1
        Value = 3
      end>
    Left = 168
    Top = 304
  end
  object qryApplianceWOs: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @PRODUCTLINEID INT = :Produ' +
      'ctLineID'#13#10'SELECT '#13#10#9' TJ.JobID'#13#10#9',WO.ID AS WONum'#13#10#9',TJ.ID AS Prod' +
      'uctID'#13#10#9',WO.ProductLineID'#13#10#9',WO.LoginBy'#13#10#9',WO.LoginDate'#13#10#9',WO.As' +
      'signedToID'#13#10#9',PAS.Description AS AssignedTo'#13#10#9',WO.TypeID'#13#10#9',PT.D' +
      'escription AS WOType'#13#10#9',WO.Comments'#13#10#9',WO.ClosedBy'#13#10#9',WO.ClosedD' +
      'ate'#13#10#9',WO.Stage'#13#10#9',WO.CancelledDate'#13#10#9',WO.CancelledBy'#13#10#9',WO.Canc' +
      'elledReason'#13#10#9',PL.ProductLine'#13#10#9',PO.NoOfPOs'#13#10#9',PO.NoOfMaterialPO' +
      's'#13#10#9',PO.NoOfLaborPOs'#13#10#9',PO.TotalPOCost'#13#10#9',PO.MaterialCost'#13#10#9',PO.' +
      'LaborCost'#13#10'FROM Appliance_Jobs TJ'#13#10#9'INNER JOIN vApplianceStage T' +
      'S ON TS.ID = TJ.ID'#13#10#9'INNER JOIN ProductWorkOrders WO ON WO.JobID' +
      ' = TJ.JobID AND WO.ProductLineID = @PRODUCTLINEID'#13#10#9'INNER JOIN P' +
      'roductLine PL ON PL.ID = @PRODUCTLINEID'#13#10#9'LEFT OUTER JOIN Produc' +
      'tWOAssignedTo PAS ON PAS.ID = WO.AssignedToID'#13#10#9'LEFT OUTER JOIN ' +
      'ProductWOType PT ON PT.ID = WO.TypeID'#13#10#9'LEFT OUTER JOIN'#13#10#9#9'(SELE' +
      'CT '#13#10#9#9#9'WOID'#13#10#9#9#9',COUNT(PO_Num) AS NoOFPOs'#13#10#9#9#9',SUM(CASE WHEN IS' +
      'NULL(InstallPO,0) = 1 THEN 1 ELSE 0 END) AS NoOfLaborPOs'#13#10#9#9#9',SU' +
      'M(CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0 END) AS NoOfMa' +
      'terialPOs'#13#10#9#9#9',SUM(Amount) AS TotalPOCost'#13#10#9#9#9',SUM(CASE WHEN ISN' +
      'ULL(InstallPO,0) = 1 THEN Amount ELSE 0 END) AS LaborCost'#13#10#9#9#9',S' +
      'UM(CASE WHEN ISNULL(InstallPO,0) = 0 THEN Amount ELSE 0 END) AS ' +
      'MaterialCost'#13#10#9#9'FROM _MTO_PurchaseOrders'#13#10#9#9'WHERE CancelledDate ' +
      'IS NULL'#13#10#9#9'GROUP BY WOID) PO ON WOID = WO.ID'#13#10'WHERE TJ.JobID = @' +
      'JOBID '#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 399919
      end
      item
        Name = 'ProductLineID'
        DataType = ftInteger
        Size = -1
        Value = 2
      end>
    Left = 136
    Top = 296
  end
  object qryWindowWOs: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @PRODUCTLINEID INT = :Produ' +
      'ctLineID'#13#10'SELECT '#13#10#9' TJ.JobID'#13#10#9',WO.ID AS WONum'#13#10#9',TJ.ID AS Prod' +
      'uctID'#13#10#9',WO.ProductLineID'#13#10#9',WO.LoginBy'#13#10#9',WO.LoginDate'#13#10#9',WO.As' +
      'signedToID'#13#10#9',PAS.Description AS AssignedTo'#13#10#9',WO.TypeID'#13#10#9',PT.D' +
      'escription AS WOType'#13#10#9',WO.Comments'#13#10#9',WO.ClosedBy'#13#10#9',WO.ClosedD' +
      'ate'#13#10#9',WO.Stage'#13#10#9',WO.CancelledDate'#13#10#9',WO.CancelledBy'#13#10#9',WO.Canc' +
      'elledReason'#13#10#9',PL.ProductLine'#13#10#9',PO.NoOfPOs'#13#10#9',PO.NoOfMaterialPO' +
      's'#13#10#9',PO.NoOfLaborPOs'#13#10#9',PO.TotalPOCost'#13#10#9',PO.MaterialCost'#13#10#9',PO.' +
      'LaborCost'#13#10'FROM Window_Jobs TJ'#13#10#9'INNER JOIN vWindowStage TS ON T' +
      'S.ID = TJ.ID'#13#10#9'INNER JOIN ProductWorkOrders WO ON WO.JobID = TJ.' +
      'JobID AND WO.ProductLineID = @PRODUCTLINEID'#13#10#9'INNER JOIN Product' +
      'Line PL ON PL.ID = @PRODUCTLINEID'#13#10#9'LEFT OUTER JOIN ProductWOAss' +
      'ignedTo PAS ON PAS.ID = WO.AssignedToID'#13#10#9'LEFT OUTER JOIN Produc' +
      'tWOType PT ON PT.ID = WO.TypeID'#13#10#9'LEFT OUTER JOIN'#13#10#9#9'(SELECT '#13#10#9 +
      #9#9'WOID'#13#10#9#9#9',COUNT(PO_Num) AS NoOFPOs'#13#10#9#9#9',SUM(CASE WHEN ISNULL(I' +
      'nstallPO,0) = 1 THEN 1 ELSE 0 END) AS NoOfLaborPOs'#13#10#9#9#9',SUM(CASE' +
      ' WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0 END) AS NoOfMaterial' +
      'POs'#13#10#9#9#9',SUM(Amount) AS TotalPOCost'#13#10#9#9#9',SUM(CASE WHEN ISNULL(In' +
      'stallPO,0) = 1 THEN Amount ELSE 0 END) AS LaborCost'#13#10#9#9#9',SUM(CAS' +
      'E WHEN ISNULL(InstallPO,0) = 0 THEN Amount ELSE 0 END) AS Materi' +
      'alCost'#13#10#9#9'FROM _MTO_PurchaseOrders'#13#10#9#9'WHERE CancelledDate IS NUL' +
      'L'#13#10#9#9'GROUP BY WOID) PO ON WOID = WO.ID'#13#10'WHERE TJ.JobID = @JOBID ' +
      #13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 399919
      end
      item
        Name = 'ProductLineID'
        DataType = ftInteger
        Size = -1
        Value = 8
      end>
    Left = 312
    Top = 336
  end
  object dsProduct: TDataSource
    DataSet = qryTileWOs
    Left = 64
    Top = 264
  end
  object qryProductJobExists: TADODataSet
    Connection = dmProductLines.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @PRODUCTLINEID INT = :Produ' +
      'ctLineID'#13#10'DECLARE @EXISTS INT = 0'#13#10#13#10'IF @PRODUCTLINEID = 1'#13#10'BEGI' +
      'N'#13#10#9'SET @EXISTS = (SELECT COUNT(ID) FROM PCJobData WHERE ID = @J' +
      'OBID)'#13#10'END'#13#10#13#10'IF @PRODUCTLINEID = 2'#13#10'BEGIN'#13#10#9'SET @EXISTS = (SELE' +
      'CT COUNT(ID) FROM Appliance_Jobs WHERE JobID = @JOBID)'#13#10'END'#13#10#13#10'I' +
      'F @PRODUCTLINEID = 3'#13#10'BEGIN'#13#10#9'SET @EXISTS = (SELECT COUNT(ID) FR' +
      'OM CounterTop_Jobs WHERE JobID = @JOBID)'#13#10'END'#13#10#13#10'IF @PRODUCTLINE' +
      'ID = 4'#13#10'BEGIN'#13#10#9'SET @EXISTS = (SELECT COUNT(ID) FROM Floor_Jobs ' +
      'WHERE JobID = @JOBID)'#13#10'END'#13#10#13#10'IF @PRODUCTLINEID = 5'#13#10'BEGIN'#13#10#9'SET' +
      ' @EXISTS = (SELECT COUNT(ID) FROM Tile_Jobs WHERE JobID = @JOBID' +
      ')'#13#10'END'#13#10#13#10'IF @PRODUCTLINEID = 6'#13#10'BEGIN'#13#10#9'SET @EXISTS = (SELECT C' +
      'OUNT(ID) FROM Wood_Jobs WHERE JobID = @JOBID)'#13#10'END'#13#10#13#10'IF @PRODUC' +
      'TLINEID = 7'#13#10'BEGIN'#13#10#9'SET @EXISTS = (SELECT COUNT(ID) FROM Carpet' +
      '_Jobs WHERE JobID = @JOBID)'#13#10'END'#13#10#13#10'IF @PRODUCTLINEID = 8'#13#10'BEGIN' +
      #13#10#9'SET @EXISTS = (SELECT COUNT(ID) FROM Window_Jobs WHERE JobID ' +
      '= @JOBID)'#13#10'END'#13#10#13#10'IF @PRODUCTLINEID = 9'#13#10'BEGIN'#13#10#9'SET @EXISTS = (' +
      'SELECT COUNT(ID) FROM Design_Jobs WHERE JobID = @JOBID)'#13#10'END'#13#10#13#10 +
      'SELECT @EXISTS AS JobExists'
    Parameters = <
      item
        Name = 'JobID'
        Size = -1
        Value = Null
      end
      item
        Name = 'ProductLineID'
        Size = -1
        Value = Null
      end>
    Left = 48
    Top = 350
  end
  object qryDesignWOs: TADODataSet
    Connection = dmProductLines.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @PRODUCTLINEID INT = :Produ' +
      'ctLineID'#13#10'SELECT '#13#10#9' TJ.JobID'#13#10#9',WO.ID AS WONum'#13#10#9',TJ.ID AS Prod' +
      'uctID'#13#10#9',WO.ProductLineID'#13#10#9',WO.LoginBy'#13#10#9',WO.LoginDate'#13#10#9',WO.As' +
      'signedToID'#13#10#9',PAS.Description AS AssignedTo'#13#10#9',WO.TypeID'#13#10#9',PT.D' +
      'escription AS WOType'#13#10#9',WO.Comments'#13#10#9',WO.ClosedBy'#13#10#9',WO.ClosedD' +
      'ate'#13#10#9',WO.Stage'#13#10#9',WO.CancelledDate'#13#10#9',WO.CancelledBy'#13#10#9',WO.Canc' +
      'elledReason'#13#10#9',PL.ProductLine'#13#10#9',PO.NoOfPOs'#13#10#9',PO.NoOfMaterialPO' +
      's'#13#10#9',PO.NoOfLaborPOs'#13#10#9',PO.TotalPOCost'#13#10#9',PO.MaterialCost'#13#10#9',PO.' +
      'LaborCost'#13#10'FROM Design_Jobs TJ'#13#10#9'INNER JOIN vDesignStage TS ON T' +
      'S.ID = TJ.ID'#13#10#9'INNER JOIN ProductWorkOrders WO ON WO.JobID = TJ.' +
      'JobID AND WO.ProductLineID = @PRODUCTLINEID '#13#10#9'INNER JOIN Produc' +
      'tLine PL ON PL.ID = @PRODUCTLINEID'#13#10#9'LEFT OUTER JOIN ProductWOAs' +
      'signedTo PAS ON PAS.ID = WO.AssignedToID'#13#10#9'LEFT OUTER JOIN Produ' +
      'ctWOType PT ON PT.ID = WO.TypeID'#13#10#9'LEFT OUTER JOIN'#13#10#9#9'(SELECT '#13#10 +
      #9#9#9'WOID'#13#10#9#9#9',COUNT(PO_Num) AS NoOFPOs'#13#10#9#9#9',SUM(CASE WHEN ISNULL(' +
      'InstallPO,0) = 1 THEN 1 ELSE 0 END) AS NoOfLaborPOs'#13#10#9#9#9',SUM(CAS' +
      'E WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0 END) AS NoOfMateria' +
      'lPOs'#13#10#9#9#9',SUM(Amount) AS TotalPOCost'#13#10#9#9#9',SUM(CASE WHEN ISNULL(I' +
      'nstallPO,0) = 1 THEN Amount ELSE 0 END) AS LaborCost'#13#10#9#9#9',SUM(CA' +
      'SE WHEN ISNULL(InstallPO,0) = 0 THEN Amount ELSE 0 END) AS Mater' +
      'ialCost'#13#10#9#9'FROM _MTO_PurchaseOrders'#13#10#9#9'WHERE CancelledDate IS NU' +
      'LL'#13#10#9#9'GROUP BY WOID) PO ON WOID = WO.ID'#13#10'WHERE TJ.JobID = @JOBID' +
      ' '#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 399919
      end
      item
        Name = 'ProductLineID'
        DataType = ftInteger
        Size = -1
        Value = 9
      end>
    Left = 344
    Top = 344
  end
end
