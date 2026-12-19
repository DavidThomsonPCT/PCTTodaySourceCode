object frmProductReworksSummary: TfrmProductReworksSummary
  Left = 0
  Top = 0
  Caption = 'Product Process Improvement'
  ClientHeight = 579
  ClientWidth = 1219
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
    Width = 1219
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1215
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
      Images = dmProductReworks.ButtonImageList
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
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdWO
      end
      object btnResetFrid: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'btnResetFrid'
        ImageIndex = 4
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
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 9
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
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdWO
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 5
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
    object btnAddRework: TButton
      Left = 326
      Top = 10
      Width = 147
      Height = 25
      Caption = 'Add Process Improvement'
      TabOrder = 1
      OnClick = btnAddReworkClick
    end
    object btnJobFolderLink: TButton
      Left = 1101
      Top = 9
      Width = 97
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Job Folder Link'
      TabOrder = 2
      OnClick = btnJobFolderLinkClick
      ExplicitLeft = 1097
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1219
    Height = 77
    Align = alTop
    Buttons = []
    Caption = 'Job Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 1215
    object Label1: TLabel
      Left = 17
      Top = 24
      Width = 28
      Height = 13
      Caption = 'Job #'
    end
    object Label2: TLabel
      Left = 242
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
    object Label14: TLabel
      Left = 17
      Top = 51
      Width = 28
      Height = 13
      Caption = 'Plan#'
    end
    object Label15: TLabel
      Left = 225
      Top = 52
      Width = 44
      Height = 13
      Caption = 'Elevation'
    end
    object Label16: TLabel
      Left = 476
      Top = 51
      Width = 33
      Height = 13
      Caption = 'Layout'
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
      Left = 275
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
    object edtpdPlan: TcxDBTextEdit
      Left = 51
      Top = 48
      DataBinding.DataField = 'pd_Plan'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 165
    end
    object edtElevation: TcxDBTextEdit
      Left = 275
      Top = 48
      DataBinding.DataField = 'Elevation'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 175
    end
    object edtLayout: TcxDBTextEdit
      Left = 515
      Top = 48
      DataBinding.DataField = 'Layout'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 175
    end
  end
  object pnlWorkOrders: TJvCaptionPanel
    Left = 0
    Top = 118
    Width = 1219
    Height = 461
    Align = alClient
    Buttons = []
    Caption = 'Reworks'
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
    ExplicitWidth = 1215
    ExplicitHeight = 460
    object grdWO: TcxGrid
      Left = 1
      Top = 24
      Width = 1211
      Height = 430
      Align = alClient
      TabOrder = 0
      ExplicitLeft = -2
      object tvWO: TcxGridDBTableView
        OnDblClick = tvWODblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvWOEditing
        DataController.DataSource = dsProduct
        DataController.KeyFieldNames = 'ReworkID'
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
        OnCustomDrawColumnHeader = tvWOCustomDrawColumnHeader
        object tvWOReworkID: TcxGridDBColumn
          Caption = 'Process Improve. #'
          DataBinding.FieldName = 'ReworkID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvWOReworkDescription: TcxGridDBColumn
          Caption = 'Process Improvement Description'
          DataBinding.FieldName = 'ReworkDescription'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          Properties.Alignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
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
          DataBinding.FieldName = 'WOID'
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
          Caption = 'WO Assigned To'
          DataBinding.FieldName = 'WOAssignedTo'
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
        object tvWOComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          Properties.Alignment = taCenter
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
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 464
    Top = 232
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 456
    Top = 352
  end
  object dsProduct: TDataSource
    DataSet = qryApplianceWOs
    Left = 64
    Top = 264
  end
  object qryReworkCount: TFDQuery
    Connection = dmProductReworks.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS ReworkCount'
      'FROM ProductReWorks'
      'WHERE WOID = :WOID')
    Left = 304
    Top = 238
    ParamData = <
      item
        Name = 'WOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryJobInfo: TFDQuery
    Connection = dmProductReworks.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'
      #9'JD.ID '
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+ JD.Part END AS JobNumP' +
        'art'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Contractor'
      #9',JD.Sales_Initial'
      #9',JD.JobFolderLink'
      #9',JD.pd_Plan'
      #9',JD.Elevation'
      #9',JD.Layout'
      'FROM  PCJobData JD '
      'WHERE JD.ID = :JobID')
    Left = 456
    Top = 310
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryProductJobExists: TFDQuery
    Connection = dmProductReworks.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @PRODUCTLINEID INT = :ProductLineID'
      'DECLARE @EXISTS INT = 0'
      ''
      'IF @PRODUCTLINEID = 1'
      'BEGIN'
      
        #9'SET @EXISTS = (SELECT COUNT(ID) FROM PCJobData WHERE ID = @JOBI' +
        'D)'
      'END'
      ''
      'IF @PRODUCTLINEID = 2'
      'BEGIN'
      
        #9'SET @EXISTS = (SELECT COUNT(ID) FROM Appliance_Jobs WHERE JobID' +
        ' = @JOBID)'
      'END'
      ''
      'IF @PRODUCTLINEID = 3'
      'BEGIN'
      
        #9'SET @EXISTS = (SELECT COUNT(ID) FROM CounterTop_Jobs WHERE JobI' +
        'D = @JOBID)'
      'END'
      ''
      'IF @PRODUCTLINEID = 4'
      'BEGIN'
      
        #9'SET @EXISTS = (SELECT COUNT(ID) FROM Floor_Jobs WHERE JobID = @' +
        'JOBID)'
      'END'
      ''
      'IF @PRODUCTLINEID = 5'
      'BEGIN'
      
        #9'SET @EXISTS = (SELECT COUNT(ID) FROM Tile_Jobs WHERE JobID = @J' +
        'OBID)'
      'END'
      ''
      'IF @PRODUCTLINEID = 6'
      'BEGIN'
      
        #9'SET @EXISTS = (SELECT COUNT(ID) FROM Wood_Jobs WHERE JobID = @J' +
        'OBID)'
      'END'
      ''
      'IF @PRODUCTLINEID = 7'
      'BEGIN'
      
        #9'SET @EXISTS = (SELECT COUNT(ID) FROM Carpet_Jobs WHERE JobID = ' +
        '@JOBID)'
      'END'
      ''
      'IF @PRODUCTLINEID = 8'
      'BEGIN'
      
        #9'SET @EXISTS = (SELECT COUNT(ID) FROM Window_Jobs WHERE JobID = ' +
        '@JOBID)'
      'END'
      ''
      'IF @PRODUCTLINEID = 9'
      'BEGIN'
      
        #9'SET @EXISTS = (SELECT COUNT(ID) FROM Design_Jobs WHERE JobID = ' +
        '@JOBID)'
      'END'
      ''
      'SELECT @EXISTS AS JobExists')
    Left = 64
    Top = 414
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
  object qryApplianceWOs: TFDQuery
    Connection = dmProductReworks.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'SELECT '
      #9' RW.ID AS ReworkID'
      #9',RW.JobID'
      #9',RW.WOID'
      #9',RW.Description AS ReworkDescription'
      #9',RW.LoginBy'
      #9',RW.LoginDate'
      #9',RW.ProductLineID'
      #9',TJ.ID AS ProductID'
      #9',WO.LoginBy AS WOLoginBy'
      #9',WO.LoginDate AS WOLoginDate'
      #9',WO.AssignedToID'
      #9',PAS.Description AS WOAssignedTo'
      #9',WO.TypeID'
      #9',PT.Description AS WOType'
      #9',WO.Comments'
      #9',WO.ClosedBy'
      #9',WO.ClosedDate'
      #9',PL.ProductLine'
      #9',PO.NoOfPOs'
      #9',PO.NoOfMaterialPOs'
      #9',PO.NoOfLaborPOs'
      #9',PO.TotalPOCost'
      #9',PO.MaterialCost'
      #9',PO.LaborCost'
      'FROM ProductReworks RW'
      #9'INNER JOIN ProductLine PL ON PL.ID = RW.ProductLineID'
      #9'INNER JOIN Appliance_Jobs TJ ON TJ.JobID = RW.JobID'
      #9'INNER JOIN vApplianceStage TS ON TS.ID = TJ.ID'
      #9'LEFT OUTER JOIN ProductWorkOrders WO ON WO.ID = RW.WOID'
      
        #9'LEFT OUTER JOIN ProductWOAssignedTo PAS ON PAS.ID = WO.Assigned' +
        'ToID'
      #9'LEFT OUTER JOIN ProductWOType PT ON PT.ID = WO.TypeID'
      #9'LEFT OUTER JOIN'
      #9#9'(SELECT '
      #9#9#9'WOID'
      #9#9#9',COUNT(PO_Num) AS NoOFPOs'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 1 THEN 1 ELSE 0 END) AS ' +
        'NoOfLaborPOs'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0 END) AS ' +
        'NoOfMaterialPOs'
      #9#9#9',SUM(Amount) AS TotalPOCost'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 1 THEN Amount ELSE 0 END' +
        ') AS LaborCost'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 0 THEN Amount ELSE 0 END' +
        ') AS MaterialCost'
      #9#9'FROM _MTO_PurchaseOrders'
      #9#9'WHERE CancelledDate IS NULL'
      
        #9#9'GROUP BY WOID) PO ON PO.WOID = WO.ID AND WO.ProductLineID = RW' +
        '.ProductLineID'
      'WHERE TJ.JobID = @JOBID'
      '')
    Left = 184
    Top = 302
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryCounterTopWOs: TFDQuery
    Connection = dmProductReworks.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'SELECT '
      #9' RW.ID AS ReworkID'
      #9',RW.JobID'
      #9',RW.WOID'
      #9',RW.Description AS ReworkDescription'
      #9',RW.LoginBy'
      #9',RW.LoginDate'
      #9',RW.ProductLineID'
      #9',TJ.ID AS ProductID'
      #9',WO.LoginBy AS WOLoginBy'
      #9',WO.LoginDate AS WOLoginDate'
      #9',WO.AssignedToID'
      #9',PAS.Description AS WOAssignedTo'
      #9',WO.TypeID'
      #9',PT.Description AS WOType'
      #9',WO.Comments'
      #9',WO.ClosedBy'
      #9',WO.ClosedDate'
      #9',PL.ProductLine'
      #9',PO.NoOfPOs'
      #9',PO.NoOfMaterialPOs'
      #9',PO.NoOfLaborPOs'
      #9',PO.TotalPOCost'
      #9',PO.MaterialCost'
      #9',PO.LaborCost'
      'FROM ProductReworks RW'
      #9'INNER JOIN ProductLine PL ON PL.ID = RW.ProductLineID'
      #9'INNER JOIN CounterTop_Jobs TJ ON TJ.JobID = RW.JobID'
      #9'INNER JOIN vCounterTopStage TS ON TS.ID = TJ.ID'
      #9'LEFT OUTER JOIN ProductWorkOrders WO ON WO.ID = RW.WOID'
      
        #9'LEFT OUTER JOIN ProductWOAssignedTo PAS ON PAS.ID = WO.Assigned' +
        'ToID'
      #9'LEFT OUTER JOIN ProductWOType PT ON PT.ID = WO.TypeID'
      #9'LEFT OUTER JOIN'
      #9#9'(SELECT '
      #9#9#9'WOID'
      #9#9#9',COUNT(PO_Num) AS NoOFPOs'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 1 THEN 1 ELSE 0 END) AS ' +
        'NoOfLaborPOs'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0 END) AS ' +
        'NoOfMaterialPOs'
      #9#9#9',SUM(Amount) AS TotalPOCost'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 1 THEN Amount ELSE 0 END' +
        ') AS LaborCost'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 0 THEN Amount ELSE 0 END' +
        ') AS MaterialCost'
      #9#9'FROM _MTO_PurchaseOrders'
      #9#9'WHERE CancelledDate IS NULL'
      
        #9#9'GROUP BY WOID) PO ON PO.WOID = WO.ID AND WO.ProductLineID = RW' +
        '.ProductLineID'
      'WHERE TJ.JobID = @JOBID')
    Left = 216
    Top = 318
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryTileWOs: TFDQuery
    Connection = dmProductReworks.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'SELECT '
      #9' RW.ID AS ReworkID'
      #9',RW.JobID'
      #9',RW.WOID'
      #9',RW.Description AS ReworkDescription'
      #9',RW.LoginBy'
      #9',RW.LoginDate'
      #9',RW.ProductLineID'
      #9',TJ.ID AS ProductID'
      #9',WO.LoginBy AS WOLoginBy'
      #9',WO.LoginDate AS WOLoginDate'
      #9',WO.AssignedToID'
      #9',PAS.Description AS WOAssignedTo'
      #9',WO.TypeID'
      #9',PT.Description AS WOType'
      #9',WO.Comments'
      #9',WO.ClosedBy'
      #9',WO.ClosedDate'
      #9',PL.ProductLine'
      #9',PO.NoOfPOs'
      #9',PO.NoOfMaterialPOs'
      #9',PO.NoOfLaborPOs'
      #9',PO.TotalPOCost'
      #9',PO.MaterialCost'
      #9',PO.LaborCost'
      'FROM ProductReworks RW'
      #9'INNER JOIN ProductLine PL ON PL.ID = RW.ProductLineID'
      #9'INNER JOIN Tile_Jobs TJ ON TJ.JobID = RW.JobID'
      #9'INNER JOIN vTileStage TS ON TS.ID = TJ.ID'
      #9'LEFT OUTER JOIN ProductWorkOrders WO ON WO.ID = RW.WOID'
      
        #9'LEFT OUTER JOIN ProductWOAssignedTo PAS ON PAS.ID = WO.Assigned' +
        'ToID'
      #9'LEFT OUTER JOIN ProductWOType PT ON PT.ID = WO.TypeID'
      #9'LEFT OUTER JOIN'
      #9#9'(SELECT '
      #9#9#9'WOID'
      #9#9#9',COUNT(PO_Num) AS NoOFPOs'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 1 THEN 1 ELSE 0 END) AS ' +
        'NoOfLaborPOs'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0 END) AS ' +
        'NoOfMaterialPOs'
      #9#9#9',SUM(Amount) AS TotalPOCost'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 1 THEN Amount ELSE 0 END' +
        ') AS LaborCost'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 0 THEN Amount ELSE 0 END' +
        ') AS MaterialCost'
      #9#9'FROM _MTO_PurchaseOrders'
      #9#9'WHERE CancelledDate IS NULL'
      
        #9#9'GROUP BY WOID) PO ON PO.WOID = WO.ID AND WO.ProductLineID = RW' +
        '.ProductLineID'
      'WHERE TJ.JobID = @JOBID'
      '')
    Left = 248
    Top = 334
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryWoodWOs: TFDQuery
    Connection = dmProductReworks.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'SELECT '
      #9' RW.ID AS ReworkID'
      #9',RW.JobID'
      #9',RW.WOID'
      #9',RW.Description AS ReworkDescription'
      #9',RW.LoginBy'
      #9',RW.LoginDate'
      #9',RW.ProductLineID'
      #9',TJ.ID AS ProductID'
      #9',WO.LoginBy AS WOLoginBy'
      #9',WO.LoginDate AS WOLoginDate'
      #9',WO.AssignedToID'
      #9',PAS.Description AS WOAssignedTo'
      #9',WO.TypeID'
      #9',PT.Description AS WOType'
      #9',WO.Comments'
      #9',WO.ClosedBy'
      #9',WO.ClosedDate'
      #9',PL.ProductLine'
      #9',PO.NoOfPOs'
      #9',PO.NoOfMaterialPOs'
      #9',PO.NoOfLaborPOs'
      #9',PO.TotalPOCost'
      #9',PO.MaterialCost'
      #9',PO.LaborCost'
      'FROM ProductReworks RW'
      #9'INNER JOIN ProductLine PL ON PL.ID = RW.ProductLineID'
      #9'INNER JOIN Wood_Jobs TJ ON TJ.JobID = RW.JobID'
      #9'INNER JOIN vWoodStage TS ON TS.ID = TJ.ID'
      #9'LEFT OUTER JOIN ProductWorkOrders WO ON WO.ID = RW.WOID'
      
        #9'LEFT OUTER JOIN ProductWOAssignedTo PAS ON PAS.ID = WO.Assigned' +
        'ToID'
      #9'LEFT OUTER JOIN ProductWOType PT ON PT.ID = WO.TypeID'
      #9'LEFT OUTER JOIN'
      #9#9'(SELECT '
      #9#9#9'WOID'
      #9#9#9',COUNT(PO_Num) AS NoOFPOs'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 1 THEN 1 ELSE 0 END) AS ' +
        'NoOfLaborPOs'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0 END) AS ' +
        'NoOfMaterialPOs'
      #9#9#9',SUM(Amount) AS TotalPOCost'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 1 THEN Amount ELSE 0 END' +
        ') AS LaborCost'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 0 THEN Amount ELSE 0 END' +
        ') AS MaterialCost'
      #9#9'FROM _MTO_PurchaseOrders'
      #9#9'WHERE CancelledDate IS NULL'
      
        #9#9'GROUP BY WOID) PO ON PO.WOID = WO.ID AND WO.ProductLineID = RW' +
        '.ProductLineID'
      'WHERE TJ.JobID = @JOBID'
      '')
    Left = 280
    Top = 358
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryCarpetWOs: TFDQuery
    Connection = dmProductReworks.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'SELECT '
      #9' RW.ID AS ReworkID'
      #9',RW.JobID'
      #9',RW.WOID'
      #9',RW.Description AS ReworkDescription'
      #9',RW.LoginBy'
      #9',RW.LoginDate'
      #9',RW.ProductLineID'
      #9',TJ.ID AS ProductID'
      #9',WO.LoginBy AS WOLoginBy'
      #9',WO.LoginDate AS WOLoginDate'
      #9',WO.AssignedToID'
      #9',PAS.Description AS WOAssignedTo'
      #9',WO.TypeID'
      #9',PT.Description AS WOType'
      #9',WO.Comments'
      #9',WO.ClosedBy'
      #9',WO.ClosedDate'
      #9',PL.ProductLine'
      #9',PO.NoOfPOs'
      #9',PO.NoOfMaterialPOs'
      #9',PO.NoOfLaborPOs'
      #9',PO.TotalPOCost'
      #9',PO.MaterialCost'
      #9',PO.LaborCost'
      'FROM ProductReworks RW'
      #9'INNER JOIN ProductLine PL ON PL.ID = RW.ProductLineID'
      #9'INNER JOIN Carpet_Jobs TJ ON TJ.JobID = RW.JobID'
      #9'INNER JOIN vCarpetStage TS ON TS.ID = TJ.ID'
      #9'LEFT OUTER JOIN ProductWorkOrders WO ON WO.ID = RW.WOID'
      
        #9'LEFT OUTER JOIN ProductWOAssignedTo PAS ON PAS.ID = WO.Assigned' +
        'ToID'
      #9'LEFT OUTER JOIN ProductWOType PT ON PT.ID = WO.TypeID'
      #9'LEFT OUTER JOIN'
      #9#9'(SELECT '
      #9#9#9'WOID'
      #9#9#9',COUNT(PO_Num) AS NoOFPOs'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 1 THEN 1 ELSE 0 END) AS ' +
        'NoOfLaborPOs'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0 END) AS ' +
        'NoOfMaterialPOs'
      #9#9#9',SUM(Amount) AS TotalPOCost'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 1 THEN Amount ELSE 0 END' +
        ') AS LaborCost'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 0 THEN Amount ELSE 0 END' +
        ') AS MaterialCost'
      #9#9'FROM _MTO_PurchaseOrders'
      #9#9'WHERE CancelledDate IS NULL'
      
        #9#9'GROUP BY WOID) PO ON PO.WOID = WO.ID AND WO.ProductLineID = RW' +
        '.ProductLineID'
      'WHERE TJ.JobID = @JOBID'
      '')
    Left = 312
    Top = 374
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryWindowWOs: TFDQuery
    Connection = dmProductReworks.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'SELECT '
      #9' RW.ID AS ReworkID'
      #9',RW.JobID'
      #9',RW.WOID'
      #9',RW.Description AS ReworkDescription'
      #9',RW.LoginBy'
      #9',RW.LoginDate'
      #9',RW.ProductLineID'
      #9',TJ.ID AS ProductID'
      #9',WO.LoginBy AS WOLoginBy'
      #9',WO.LoginDate AS WOLoginDate'
      #9',WO.AssignedToID'
      #9',PAS.Description AS WOAssignedTo'
      #9',WO.TypeID'
      #9',PT.Description AS WOType'
      #9',WO.Comments'
      #9',WO.ClosedBy'
      #9',WO.ClosedDate'
      #9',PL.ProductLine'
      #9',PO.NoOfPOs'
      #9',PO.NoOfMaterialPOs'
      #9',PO.NoOfLaborPOs'
      #9',PO.TotalPOCost'
      #9',PO.MaterialCost'
      #9',PO.LaborCost'
      'FROM ProductReworks RW'
      #9'INNER JOIN ProductLine PL ON PL.ID = RW.ProductLineID'
      #9'INNER JOIN Window_Jobs TJ ON TJ.JobID = RW.JobID'
      #9'INNER JOIN vWindowStage TS ON TS.ID = TJ.ID'
      #9'LEFT OUTER JOIN ProductWorkOrders WO ON WO.ID = RW.WOID'
      
        #9'LEFT OUTER JOIN ProductWOAssignedTo PAS ON PAS.ID = WO.Assigned' +
        'ToID'
      #9'LEFT OUTER JOIN ProductWOType PT ON PT.ID = WO.TypeID'
      #9'LEFT OUTER JOIN'
      #9#9'(SELECT '
      #9#9#9'WOID'
      #9#9#9',COUNT(PO_Num) AS NoOFPOs'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 1 THEN 1 ELSE 0 END) AS ' +
        'NoOfLaborPOs'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0 END) AS ' +
        'NoOfMaterialPOs'
      #9#9#9',SUM(Amount) AS TotalPOCost'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 1 THEN Amount ELSE 0 END' +
        ') AS LaborCost'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 0 THEN Amount ELSE 0 END' +
        ') AS MaterialCost'
      #9#9'FROM _MTO_PurchaseOrders'
      #9#9'WHERE CancelledDate IS NULL'
      
        #9#9'GROUP BY WOID) PO ON PO.WOID = WO.ID AND WO.ProductLineID = RW' +
        '.ProductLineID'
      'WHERE TJ.JobID = @JOBID'
      '')
    Left = 592
    Top = 454
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryDesignWOs: TFDQuery
    Connection = dmProductReworks.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'SELECT '
      #9' RW.ID AS ReworkID'
      #9',RW.JobID'
      #9',RW.WOID'
      #9',RW.Description AS ReworkDescription'
      #9',RW.LoginBy'
      #9',RW.LoginDate'
      #9',RW.ProductLineID'
      #9',TJ.ID AS ProductID'
      #9',WO.LoginBy AS WOLoginBy'
      #9',WO.LoginDate AS WOLoginDate'
      #9',WO.AssignedToID'
      #9',PAS.Description AS WOAssignedTo'
      #9',WO.TypeID'
      #9',PT.Description AS WOType'
      #9',WO.Comments'
      #9',WO.ClosedBy'
      #9',WO.ClosedDate'
      #9',PL.ProductLine'
      #9',PO.NoOfPOs'
      #9',PO.NoOfMaterialPOs'
      #9',PO.NoOfLaborPOs'
      #9',PO.TotalPOCost'
      #9',PO.MaterialCost'
      #9',PO.LaborCost'
      'FROM ProductReworks RW'
      #9'INNER JOIN ProductLine PL ON PL.ID = RW.ProductLineID'
      #9'INNER JOIN Design_Jobs TJ ON TJ.JobID = RW.JobID'
      #9'INNER JOIN vDesignStage TS ON TS.ID = TJ.ID'
      #9'LEFT OUTER JOIN ProductWorkOrders WO ON WO.ID = RW.WOID'
      
        #9'LEFT OUTER JOIN ProductWOAssignedTo PAS ON PAS.ID = WO.Assigned' +
        'ToID'
      #9'LEFT OUTER JOIN ProductWOType PT ON PT.ID = WO.TypeID'
      #9'LEFT OUTER JOIN'
      #9#9'(SELECT '
      #9#9#9'WOID'
      #9#9#9',COUNT(PO_Num) AS NoOFPOs'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 1 THEN 1 ELSE 0 END) AS ' +
        'NoOfLaborPOs'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0 END) AS ' +
        'NoOfMaterialPOs'
      #9#9#9',SUM(Amount) AS TotalPOCost'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 1 THEN Amount ELSE 0 END' +
        ') AS LaborCost'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 0 THEN Amount ELSE 0 END' +
        ') AS MaterialCost'
      #9#9'FROM _MTO_PurchaseOrders'
      #9#9'WHERE CancelledDate IS NULL'
      
        #9#9'GROUP BY WOID) PO ON PO.WOID = WO.ID AND WO.ProductLineID = RW' +
        '.ProductLineID'
      'WHERE TJ.JobID = @JOBID'
      '')
    Left = 656
    Top = 454
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
