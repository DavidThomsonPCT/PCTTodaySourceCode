object frmJobActivity: TfrmJobActivity
  Left = 0
  Top = 0
  Caption = 'Contractor Job Activity Form'
  ClientHeight = 709
  ClientWidth = 1474
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = True
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox2: TGroupBox
    Left = 0
    Top = 65
    Width = 1474
    Height = 644
    Align = alClient
    Caption = 'Activity Information'
    TabOrder = 0
    object cxGrid1: TcxGrid
      Left = 2
      Top = 15
      Width = 1470
      Height = 627
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object gvActivities: TcxGridDBTableView
        OnDblClick = gvActivitiesDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsActivities
        DataController.KeyFieldNames = 'ctjobid'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Kind = skCount
            Position = spFooter
            Column = gvActivitiesJobNum
          end
          item
            Format = '$0,'
            Kind = skSum
            Position = spFooter
            Column = gvActivitiesbidamount
          end
          item
            Format = '$0,'
            Kind = skSum
            Position = spFooter
            Column = gvActivitiesSales_Amount
          end
          item
            Format = '$0,'
            Kind = skSum
            Position = spFooter
            Column = gvActivitiesFinalized_Sales_Amount
          end
          item
            Kind = skSum
            Position = spFooter
            Column = gvActivitiesLFbid
          end
          item
            Kind = skSum
            Position = spFooter
            Column = gvActivitiesLF_SIZE
          end
          item
            Kind = skSum
            Position = spFooter
            Column = gvActivitiesLF_Size_Final
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
            Column = gvActivitiesJobNum
          end
          item
            Format = '$0,'
            Kind = skSum
            Column = gvActivitiesbidamount
          end
          item
            Format = '$0,'
            Kind = skSum
            Column = gvActivitiesSales_Amount
          end
          item
            Format = '$0,'
            Kind = skSum
            Column = gvActivitiesFinalized_Sales_Amount
          end
          item
            Kind = skSum
            Column = gvActivitiesLFbid
          end
          item
            Kind = skSum
            Column = gvActivitiesLF_SIZE
          end
          item
            Kind = skSum
            Column = gvActivitiesLF_Size_Final
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmLeads.styOddRowColor
        OnCustomDrawColumnHeader = gvActivitiesCustomDrawColumnHeader
        object gvActivitiesJobStage: TcxGridDBColumn
          Caption = 'Stage'
          DataBinding.FieldName = 'JobStage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvActivitiesctjobid: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'ctjobid'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvActivitiesJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvActivitiesPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object gvActivitiesbidtype: TcxGridDBColumn
          Caption = 'Market'
          DataBinding.FieldName = 'bidtype'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvActivitiesSales_Initial: TcxGridDBColumn
          Caption = 'Sales Rep'
          DataBinding.FieldName = 'Sales_Initial'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 35
        end
        object gvActivitiesJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 115
        end
        object gvActivitiesStreet_Num: TcxGridDBColumn
          Caption = 'Street#'
          DataBinding.FieldName = 'Street_Num'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object gvActivitiesStreet_Name: TcxGridDBColumn
          Caption = 'Street Name'
          DataBinding.FieldName = 'Street_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 139
        end
        object gvActivitiesJob_Location: TcxGridDBColumn
          Caption = 'Job Location (City)'
          DataBinding.FieldName = 'Job_Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object gvActivitiesCustomer_Expected_Delivery: TcxGridDBColumn
          Caption = 'Customer Expected Delivery Date'
          DataBinding.FieldName = 'Customer_Expected_Delivery'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 70
        end
        object gvActivitiesnextfollowupdate: TcxGridDBColumn
          Caption = 'Follow-Up Date'
          DataBinding.FieldName = 'nextfollowupdate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvActivitiesbidsubmitted: TcxGridDBColumn
          Caption = 'Bid Date'
          DataBinding.FieldName = 'bidsubmitted'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvActivitiesbidamount: TcxGridDBColumn
          Caption = 'Bid Amount'
          DataBinding.FieldName = 'bidamount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taRightJustify
          Properties.DecimalPlaces = 0
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvActivitiesLFbid: TcxGridDBColumn
          Caption = 'Bid LF'
          DataBinding.FieldName = 'LFbid'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object gvActivitiesApproved_Sales: TcxGridDBColumn
          Caption = 'Sales Date'
          DataBinding.FieldName = 'Approved_Sales'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvActivitiesSales_Amount: TcxGridDBColumn
          Caption = 'Sales Amount'
          DataBinding.FieldName = 'Sales_Amount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taRightJustify
          Properties.DecimalPlaces = 0
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvActivitiesLF_SIZE: TcxGridDBColumn
          Caption = 'Sales LF'
          DataBinding.FieldName = 'LF_SIZE'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object gvActivitiesFinalized_Sales: TcxGridDBColumn
          Caption = 'Finalized Sales Date'
          DataBinding.FieldName = 'Finalized_Sales'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvActivitiesFinalized_Sales_Amount: TcxGridDBColumn
          Caption = 'Finalized Sales Amount'
          DataBinding.FieldName = 'Finalized_Sales_Amount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taRightJustify
          Properties.DecimalPlaces = 0
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvActivitiesLF_Size_Final: TcxGridDBColumn
          Caption = 'Final LF'
          DataBinding.FieldName = 'LF_Size_Final'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object gvActivitiesbidresultdate: TcxGridDBColumn
          Caption = 'Lost Bid Date'
          DataBinding.FieldName = 'bidresultdate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvActivitiesLost_Sales_Date: TcxGridDBColumn
          Caption = 'Lost Sales Date'
          DataBinding.FieldName = 'Lost_Sales_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvActivitiesbidresult: TcxGridDBColumn
          Caption = 'Lost Bid Reason'
          DataBinding.FieldName = 'bidresult'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 97
        end
        object gvActivitiesClose_Detail_ID: TcxGridDBColumn
          Caption = 'Lost Bid Detail'
          DataBinding.FieldName = 'Close_Detail_ID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Detail'
            end>
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 135
        end
        object gvActivitiesawardedto: TcxGridDBColumn
          Caption = 'Awarded To'
          DataBinding.FieldName = 'awardedto'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 136
        end
        object gvActivitiesawardreason: TcxGridDBColumn
          Caption = 'Lost Comments'
          DataBinding.FieldName = 'awardreason'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = gvActivities
      end
    end
  end
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 1474
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar2: TToolBar
      Left = 1
      Top = 1
      Width = 392
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmLeads.imgLstNavButtons
      TabOrder = 0
      Transparent = False
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton2: TToolButton
        Left = 39
        Top = 0
        Action = acCancel
      end
      object btnRefreshGrid: TPCTRefreshButton
        Left = 78
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'btnRefreshGrid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = cxGrid1
      end
      object btnResetFilters: TPCTResetGrid
        Left = 117
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'btnResetFilters'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = cxGrid1
        FileLocation = '\\pctshare\pcti$\Applications\File Streams\gmLeads\'
        StoredLocation = soFile
      end
      object btnPrint: TPCTPrint
        Left = 156
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object Separator1: TToolButton
        Left = 195
        Top = 0
        Width = 8
        Caption = 'Separator1'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnPrintPreview: TPCTPrintPreview
        Left = 203
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 242
        Top = 0
        Hint = 'Page Setup'
        Caption = 'btnPageSetup'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 281
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 289
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = cxGrid1
      end
      object btnExpandAll: TPCTExpandAll
        Left = 328
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = cxGrid1
      end
      object ToolButton4: TToolButton
        Left = 367
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 0
        Style = tbsSeparator
      end
    end
    object GroupBox1: TGroupBox
      Left = 509
      Top = 1
      Width = 948
      Height = 39
      Align = alLeft
      Caption = 'Closed '
      TabOrder = 1
      object Label1: TLabel
        Left = 233
        Top = 15
        Width = 27
        Height = 13
        Caption = 'Date:'
      end
      object Label4: TLabel
        Left = 14
        Top = 15
        Width = 40
        Height = 13
        Caption = 'Reason:'
      end
      object Label2: TLabel
        Left = 382
        Top = 15
        Width = 54
        Height = 13
        Caption = 'Comments:'
      end
      object edtClosedDate: TcxDBDateEdit
        Left = 266
        Top = 12
        DataBinding.DataField = 'ClosedDate'
        DataBinding.DataSource = dsPermit
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = []
        Properties.ReadOnly = True
        Properties.SaveTime = False
        Properties.ShowTime = False
        Style.Color = clBtnShadow
        TabOrder = 0
        Width = 81
      end
      object edtClosedReason: TcxDBLookupComboBox
        Left = 60
        Top = 12
        DataBinding.DataField = 'ClosedReasonID'
        DataBinding.DataSource = dsPermit
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'PermitClosedReasonID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsPermitClosedReason
        TabOrder = 1
        OnEnter = edtClosedReasonEnter
        Width = 145
      end
      object mClosedComments: TcxDBMemo
        Left = 442
        Top = 12
        DataBinding.DataField = 'ClosedComments'
        DataBinding.DataSource = dsPermit
        TabOrder = 2
        Height = 21
        Width = 495
      end
    end
    object GroupBox3: TGroupBox
      Left = 393
      Top = 1
      Width = 116
      Height = 39
      Align = alLeft
      Caption = 'Assign'
      TabOrder = 2
      object Label3: TLabel
        Left = 18
        Top = 17
        Width = 29
        Height = 13
        Caption = 'Job#:'
      end
      object lbJobNumPart: TLabel
        Left = 56
        Top = 17
        Width = 35
        Height = 13
        Caption = '00000'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
  end
  object pnlAssignedClosed: TPanel
    Left = 0
    Top = 41
    Width = 1474
    Height = 24
    Align = alTop
    TabOrder = 2
    object lbStreetNumber: TLabel
      Left = 109
      Top = 6
      Width = 14
      Height = 13
      Caption = '76'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnDblClick = lbStreetNumberDblClick
    end
    object lbStreetName: TLabel
      Left = 160
      Top = 6
      Width = 84
      Height = 13
      Caption = 'Woodilee Road'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = lbStreetNameClick
    end
    object Label9: TLabel
      Left = 40
      Top = 6
      Width = 60
      Height = 13
      Caption = 'Permit Addr:'
    end
    object lbCity: TLabel
      Left = 300
      Top = 6
      Width = 56
      Height = 13
      Caption = 'Newarthill'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      OnDblClick = lbCityDblClick
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 208
    Top = 191
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = cxGrid1
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 300
      PrinterPage.Margins.Left = 300
      PrinterPage.Margins.Right = 400
      PrinterPage.Margins.Top = 300
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44585.325079641200000000
      OptionsSize.AutoWidth = True
      OptionsView.FilterBar = False
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object alDB: TActionList
    Images = dmLeads.imgLstNavButtons
    OnUpdate = alDBUpdate
    Left = 296
    Top = 288
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 19
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 18
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object datPermit: TADODataSet
    Connection = dmLeads.ConnPermits
    CursorType = ctStatic
    CommandText = 
      'SELECT '#13#10#9' ID'#13#10#9',ClosedDate'#13#10#9',ClosedReasonID'#13#10#9',ClosedComments'#13 +
      #10#9',LinkedJobID'#13#10#9',ContractorID'#13#10#9',ClosedBy'#13#10'FROM Permits'#13#10'WHERE ' +
      'ID = :PermitID'
    Parameters = <
      item
        Name = 'PermitID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Prepared = True
    Left = 440
    Top = 312
    object datPermitID: TAutoIncField
      FieldName = 'ID'
      ProviderFlags = [pfInKey]
      ReadOnly = True
    end
    object datPermitClosedDate: TDateTimeField
      FieldName = 'ClosedDate'
    end
    object datPermitClosedComments: TWideStringField
      FieldName = 'ClosedComments'
      Size = 500
    end
    object datPermitLinkedJobID: TIntegerField
      FieldName = 'LinkedJobID'
    end
    object datPermitClosedReasonID: TIntegerField
      FieldName = 'ClosedReasonID'
    end
    object datPermitContractorID: TIntegerField
      FieldName = 'ContractorID'
    end
    object datPermitClosedBy: TWideStringField
      FieldName = 'ClosedBy'
      Size = 50
    end
  end
  object dspPermit: TDataSetProvider
    DataSet = datPermit
    UpdateMode = upWhereKeyOnly
    Left = 440
    Top = 360
  end
  object cdsPermit: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspPermit'
    BeforePost = cdsPermitBeforePost
    Left = 440
    Top = 408
  end
  object dsPermit: TDataSource
    DataSet = cdsPermit
    Left = 440
    Top = 464
  end
  object dsPCJobData: TDataSource
    DataSet = qryPCJobData
    Left = 336
    Top = 457
  end
  object qryPCJobData: TADODataSet
    Connection = dmLeads.ConnMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',JobNum'#13#10#9',Part'#13#10#9',CAST(JobNum AS VARCHAR(10)) + ' +
      #39'-'#39' + CAST(Part AS VARCHAR(10)) '#13#10#9',CASE '#13#10#9#9'WHEN LEN(CAST(Part ' +
      'AS VARCHAR(10)) ) = 0 THEN CAST(JobNum AS VARCHAR(10)) '#13#10#9' ELSE ' +
      'CAST(JobNum AS VARCHAR(10))+'#39'-'#39'+CAST(Part AS VARCHAR(10)) '#13#10#9' EN' +
      'D AS JobNumPart '#13#10'FROM PCJobData'#13#10'WHERE ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 336
    Top = 409
  end
  object qryPermitClosedReason: TADODataSet
    Connection = dmLeads.ConnPermits
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * FROM PermitClosedReason'
    Parameters = <>
    Left = 224
    Top = 409
  end
  object dsPermitClosedReason: TDataSource
    DataSet = qryPermitClosedReason
    Left = 224
    Top = 457
  end
  object qryActivities: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'CS.CabinetJobStage AS JobStage'#13#10#9',SRV.ctjobid'#13#10#9',SRV.J' +
      'obNum'#13#10#9',SRV.Sales_Initial'#13#10#9',SRV.Customer_Expected_Delivery'#13#10#9',' +
      'SRV.Part'#13#10#9',SRV.Job_Name'#13#10#9',SRV.Job_Location'#13#10#9',SRV.Site_Ready_D' +
      'ate'#13#10#9',SRV.nextfollowupdate'#13#10#9',SRV.bidsubmitted'#13#10#9',SRV.bidamount' +
      #13#10#9',SRV.LFbid'#13#10#9',SRV.Approved_Sales'#13#10#9',SRV.Sales_Amount'#13#10#9',SRV.L' +
      'F_SIZE'#13#10#9',SRV.Finalized_Sales'#13#10#9',SRV.Finalized_Sales_Amount'#13#10#9',S' +
      'RV.LF_Size_Final'#13#10#9',SRV.bidresultdate'#13#10#9',SRV.Lost_Sales_Date'#13#10#9',' +
      'SRV.loggedin'#13#10#9',SRV.bidtype'#13#10#9',SRV.bidresult'#13#10#9',SRV.close_detail' +
      '_ID'#13#10#9',SRV.Awardedto'#13#10#9',SRV.AwardReason'#13#10#9',SRV.Street_Num'#13#10#9',SRV' +
      '.Street_Name'#13#10'FROM mpcs.dbo.SalesReports_View SRV'#13#10#9'INNER JOIN m' +
      'pcs.dbo.vCabinetStage CS ON CS.ID = SRV.ctjobid'#13#10'WHERE SRV.Contr' +
      'actorID = :ContractorID'#13#10'ORDER BY SRV.loggedin DESC'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned, paNullable]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = 4420000c
      end>
    Left = 64
    Top = 297
  end
  object dsActivities: TDataSource
    DataSet = qryActivities
    Left = 64
    Top = 353
  end
end
