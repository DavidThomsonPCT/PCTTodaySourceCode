object frmJobsAssignedToPermit: TfrmJobsAssignedToPermit
  Left = 0
  Top = 0
  Caption = 'Jobs Assigned to Permit'
  ClientHeight = 434
  ClientWidth = 1393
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
    Width = 1393
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar2: TToolBar
      Left = 1
      Top = 1
      Width = 874
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmLeads.imgLstNavButtons
      TabOrder = 0
      Transparent = False
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'btnRefreshGrid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdJobs
      end
      object btnResetFilters: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'btnResetFilters'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdJobs
        FileLocation = '\\pctshare\pcti$\Applications\File Streams\gmLeads\'
        StoredLocation = soFile
      end
      object Separator1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'Separator1'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPrintPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'btnPageSetup'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdJobs
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdJobs
      end
      object ToolButton4: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 0
        Style = tbsSeparator
      end
    end
  end
  object grdJobs: TcxGrid
    Left = 0
    Top = 123
    Width = 1393
    Height = 311
    Align = alClient
    TabOrder = 1
    object tvJobs: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvJobsEditing
      DataController.DataSource = dsJobs
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvJobsJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvJobsbidamount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvJobsJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvJobsbidamount
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmJobLeads.styOddRow
      OnCustomDrawColumnHeader = tvJobsCustomDrawColumnHeader
      object tvJobsJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 48
      end
      object tvJobsPermitID: TcxGridDBColumn
        DataBinding.FieldName = 'PermitID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 49
      end
      object tvJobsJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 47
      end
      object tvJobsPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 37
      end
      object tvJobsJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvJobsStreet_Num: TcxGridDBColumn
        Caption = 'Street#'
        DataBinding.FieldName = 'Street_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvJobsStreet_Name: TcxGridDBColumn
        Caption = 'Street Name'
        DataBinding.FieldName = 'Street_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvJobsJob_Location: TcxGridDBColumn
        Caption = 'City'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvJobsContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvJobsArchitect: TcxGridDBColumn
        DataBinding.FieldName = 'Architect'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvJobsDesigner: TcxGridDBColumn
        DataBinding.FieldName = 'Designer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvJobsOwner: TcxGridDBColumn
        DataBinding.FieldName = 'Owner'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvJobsCabinetJobStage: TcxGridDBColumn
        Caption = 'Cab. Stage'
        DataBinding.FieldName = 'CabinetJobStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 106
      end
      object tvJobsLoggedIn: TcxGridDBColumn
        DataBinding.FieldName = 'LoggedIn'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 53
      end
      object tvJobsbidtype: TcxGridDBColumn
        Caption = 'Project Type'
        DataBinding.FieldName = 'bidtype'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvJobsbidamount: TcxGridDBColumn
        Caption = 'Bid Amoun'
        DataBinding.FieldName = 'bidamount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvJobsSales_Initial: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 48
      end
    end
    object lvJobs: TcxGridLevel
      GridView = tvJobs
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1393
    Height = 82
    Align = alTop
    Buttons = []
    Caption = 'Permit Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object Label5: TLabel
      Left = 13
      Top = 19
      Width = 36
      Height = 26
      Alignment = taRightJustify
      Caption = 'Report Date'
      WordWrap = True
    end
    object Label6: TLabel
      Left = 18
      Top = 52
      Width = 31
      Height = 13
      Alignment = taRightJustify
      Caption = 'Status'
    end
    object Label7: TLabel
      Left = 220
      Top = 22
      Width = 39
      Height = 13
      Alignment = taRightJustify
      Caption = 'Address'
    end
    object Label1: TLabel
      Left = 669
      Top = 25
      Width = 47
      Height = 13
      Caption = 'Closed By'
    end
    object Label4: TLabel
      Left = 191
      Top = 52
      Width = 68
      Height = 13
      Alignment = taRightJustify
      Caption = 'Work Includes'
    end
    object edtPermitStatus: TcxDBTextEdit
      Left = 55
      Top = 49
      DataBinding.DataField = 'PermitStatus'
      DataBinding.DataSource = dsPermitInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 121
    end
    object edtSiteStreetNumber: TcxDBTextEdit
      Left = 265
      Top = 19
      DataBinding.DataField = 'SiteStreetNumber'
      DataBinding.DataSource = dsPermitInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 53
    end
    object edtSiteStreetName: TcxDBTextEdit
      Left = 324
      Top = 19
      DataBinding.DataField = 'SiteStreetName'
      DataBinding.DataSource = dsPermitInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 181
    end
    object edtSiteCity: TcxDBTextEdit
      Left = 511
      Top = 19
      DataBinding.DataField = 'SiteCity'
      DataBinding.DataSource = dsPermitInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 107
    end
    object edtReportDate: TcxDBDateEdit
      Left = 55
      Top = 22
      DataBinding.DataField = 'ReportDate'
      DataBinding.DataSource = dsPermitInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 72
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 722
      Top = 22
      DataBinding.DataField = 'ClosedBy'
      DataBinding.DataSource = dsPermitInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 107
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 835
      Top = 22
      DataBinding.DataField = 'ClosedDate'
      DataBinding.DataSource = dsPermitInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 72
    end
    object cxDBTextEdit2: TcxDBTextEdit
      Left = 913
      Top = 22
      DataBinding.DataField = 'ClosedReason'
      DataBinding.DataSource = dsPermitInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 228
    end
    object cxDBTextEdit3: TcxDBTextEdit
      Left = 265
      Top = 49
      DataBinding.DataField = 'WorkIncludes'
      DataBinding.DataSource = dsPermitInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 240
    end
    object cxDBCurrencyEdit1: TcxDBCurrencyEdit
      Left = 511
      Top = 49
      DataBinding.DataField = 'WorkValuation'
      DataBinding.DataSource = dsPermitInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '$,0;($,0)'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 107
    end
  end
  object qryJobs: TADODataSet
    Connection = dmJobLeads.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' JD.ID AS JobID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Job_Name' +
      #13#10#9',JD.Job_Location'#13#10#9',CTL.Street_Num'#13#10#9',CTL.Street_Name'#13#10#9',CS.C' +
      'abinetJobStage'#13#10#9',CTL.LoggedIn'#13#10#9',CTL.bidtype'#13#10#9',CTL.bidamount'#13#10 +
      #9',C.Name AS Contractor'#13#10#9',A.Name AS Architect'#13#10#9',D.Name AS Desig' +
      'ner'#13#10#9',JD.Owner'#13#10#9',JD.Sales_Initial'#13#10#9',JD.PermitID'#13#10'FROM PCJobDa' +
      'ta JD'#13#10#9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'#13#10#9'LEF' +
      'T OUTER JOIN vCabinetStage CS ON CS.ID = JD.ID'#13#10#9'LEFT OUTER JOIN' +
      ' Contractor C ON C.ID = JD.ContractorID'#13#10#9'LEFT OUTER JOIN Contra' +
      'ctor A ON A.ID = JD.ArchitectID'#13#10#9'LEFT OUTER JOIN Contractor D O' +
      'N D.ID = JD.DesignerID'#13#10'WHERE JD.PermitID = :PermitID'#13#10
    Parameters = <
      item
        Name = 'PermitID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 371198
      end>
    Left = 368
    Top = 280
  end
  object dsJobs: TDataSource
    DataSet = qryJobs
    Left = 440
    Top = 280
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 192
    Top = 295
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdJobs
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Duplicate Bids')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45558.541656018520000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryPermitInfo: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' P.ID'#13#10#9',P.ClosedDate'#13#10#9',P.ClosedReason'#13#10#9',P.ClosedCom' +
      'ments'#13#10#9',P.ContractorID'#13#10#9',P.ClosedBy'#13#10#9',P.ReportDate'#13#10#9',P.Permi' +
      'tStatus'#13#10#9',P.SiteStreetNumber'#13#10#9',P.SiteStreetName'#13#10#9',P.SiteCity'#13 +
      #10#9',P.WorkIncludes'#13#10#9',P.WorkValuation'#13#10#9',P.ContractorName'#13#10#9',C.Na' +
      'me AS PCTContractor'#13#10#9',P.OwnerFirstName'#13#10#9',P.OwnerLastName'#13#10'FROM' +
      ' JobLeads.dbo.vPermits P'#13#10#9'LEFT OUTER JOIN mpcs.dbo.Contractor C' +
      ' ON C.ID = P.ContractorID'#13#10'WHERE P.ID = :PermitID'
    Parameters = <
      item
        Name = 'PermitID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 371198
      end>
    Left = 584
    Top = 288
  end
  object dsPermitInfo: TDataSource
    DataSet = qryPermitInfo
    Left = 704
    Top = 288
  end
end
