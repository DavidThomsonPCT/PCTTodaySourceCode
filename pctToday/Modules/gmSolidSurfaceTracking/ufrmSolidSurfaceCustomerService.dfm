object frmSolidSurfaceCustomerService: TfrmSolidSurfaceCustomerService
  Left = 0
  Top = 0
  Caption = 'Solid Surface Customer Service'
  ClientHeight = 511
  ClientWidth = 1057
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
    Width = 1057
    Height = 41
    Align = alTop
    TabOrder = 0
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
      Images = dmSolidSurfaceTracking.imgList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object PCTRefreshButton1: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'PCTRefreshButton1'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        GridLink = grdCS
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdCS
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
        GridLink = grdCS
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        GridLink = grdCS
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
    object btnAddCS: TButton
      Left = 326
      Top = 7
      Width = 131
      Height = 25
      Caption = 'Add Customer Service'
      TabOrder = 1
      OnClick = btnAddCSClick
    end
  end
  object grdCS: TcxGrid
    Left = 0
    Top = 94
    Width = 1057
    Height = 417
    Align = alClient
    TabOrder = 1
    ExplicitHeight = 212
    object tvCS: TcxGridDBTableView
      OnDblClick = tvCSDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvCSEditing
      DataController.DataSource = dsSolidSurfaceCSs
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmSolidSurfaceTracking.styOddRow
      OnCustomDrawColumnHeader = tvCSCustomDrawColumnHeader
      object tvCSID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvCSSolidSurfaceID: TcxGridDBColumn
        Caption = 'SolidSurface ID'
        DataBinding.FieldName = 'SolidSurfaceID'
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvCSLoginBy: TcxGridDBColumn
        Caption = 'Login By'
        DataBinding.FieldName = 'LoginBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCSLoginDate: TcxGridDBColumn
        Caption = 'Login Date'
        DataBinding.FieldName = 'LoginDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvCSAssignedTo: TcxGridDBColumn
        Caption = 'Assigned To'
        DataBinding.FieldName = 'AssignedTo'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvCSDescription: TcxGridDBColumn
        Caption = 'Type'
        DataBinding.FieldName = 'CSType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvCSFollowUpDate: TcxGridDBColumn
        Caption = 'Follow Up Date'
        DataBinding.FieldName = 'FollowUpDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvCSComments: TcxGridDBColumn
        Caption = 'Cust. Serv. Description'
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 550
      end
      object tvCSClosedBy: TcxGridDBColumn
        Caption = 'Closed By'
        DataBinding.FieldName = 'ClosedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvCSClosedDate: TcxGridDBColumn
        Caption = 'Closed Date'
        DataBinding.FieldName = 'ClosedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvCSFollowUpNotes: TcxGridDBColumn
        Caption = 'FollowUp Notes'
        DataBinding.FieldName = 'FollowUpNotes'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
    end
    object lvCS: TcxGridLevel
      GridView = tvCS
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1057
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
    TabOrder = 2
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
  object qrySolidSurfaceCSs: TADODataSet
    Connection = dmSolidSurfaceTracking.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT CS.ID'#13#10'      ,CS.CounterTopID'#13#10'      ,CS.LoginBy'#13#10'      ,' +
      'CS.LoginDate'#13#10'      ,AST.Description AS AssignedTo'#13#10'      ,CST.D' +
      'escription AS CSType'#13#10'      ,CS.Comments'#13#10'      ,CS.ClosedBy'#13#10'  ' +
      '    ,CS.ClosedDate'#13#10#9'  ,NF.FollowUpDate'#13#10#9'  ,NF.FollowUpNotes'#13#10'F' +
      'ROM CounterTop_CustomerService CS'#13#10#9'INNER JOIN CounterTop_CS_Ass' +
      'ignedTo AST ON AST.ID = CS.AssignedToID'#13#10#9'INNER JOIN CounterTop_' +
      'CS_Type CST ON CST.ID = CS.TypeID'#13#10#9'INNER JOIN CounterTop_Jobs A' +
      'J ON AJ.ID = CS.CounterTopID'#13#10#9'LEFT OUTER JOIN ('#13#10#9#9'SELECT *'#13#10#9#9 +
      'FROM CounterTop_CS_FollowUp AS FU1'#13#10#9#9'WHERE (ID = (SELECT MAX(ID' +
      ') AS MaxID'#13#10#9#9#9#9#9' FROM CounterTop_CS_FollowUp AS CL2'#13#10#9#9#9#9#9' WHER' +
      'E (FU1.CustomerServiceID = CustomerServiceID)'#13#10#9#9#9#9#9' GROUP BY Co' +
      'unterTopID))) NF ON NF.CustomerServiceID = CS.ID'#13#10'WHERE AJ.JobID' +
      ' = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 397281
      end>
    Left = 144
    Top = 208
  end
  object dsSolidSurfaceCSs: TDataSource
    DataSet = qrySolidSurfaceCSs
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
    Connection = dmSolidSurfaceTracking.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9'JD.ID '#13#10#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNu' +
      'm AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+ JD.Pa' +
      'rt END AS JobNumPart'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.Con' +
      'tractor'#13#10#9',JD.Sales_Initial'#13#10'FROM  PCJobData JD '#13#10'WHERE JD.ID = ' +
      ':JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 424
    Top = 136
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 376
    Top = 200
  end
end
