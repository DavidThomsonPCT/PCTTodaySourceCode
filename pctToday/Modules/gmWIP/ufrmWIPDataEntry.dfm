object frmWIPDataEntry: TfrmWIPDataEntry
  Left = 1106
  Top = 349
  BorderStyle = bsSingle
  Caption = 'WIP Data Entry Form'
  ClientHeight = 646
  ClientWidth = 720
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 720
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Images = dmWIP.imgList
    TabOrder = 0
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 8
      Top = 0
      Action = acSave
    end
    object btnCancel: TToolButton
      Left = 49
      Top = 0
      Action = acCancel
    end
    object ToolButton4: TToolButton
      Left = 90
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object PCTPrint1: TPCTPrint
      Left = 98
      Top = 0
      Hint = 'Print'
      Caption = 'PCTPrint1'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 720
    Height = 172
    DotNetHighlighting = True
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object lblFinalizedAmount: TLabel
      Left = 377
      Top = 27
      Width = 81
      Height = 13
      Caption = 'Finalized Amount'
    end
    object lblFinalizedDate: TLabel
      Left = 391
      Top = 49
      Width = 67
      Height = 13
      Caption = 'Finalized Date'
    end
    object lblShipped: TLabel
      Left = 394
      Top = 93
      Width = 64
      Height = 13
      Caption = 'Shipped Date'
    end
    object lblWIPpercentDate: TLabel
      Left = 14
      Top = 135
      Width = 60
      Height = 13
      Caption = 'WIP % Date'
    end
    object Label6: TLabel
      Left = 390
      Top = 200
      Width = 3
      Height = 13
    end
    object lblCurrentpercent: TLabel
      Left = 213
      Top = 135
      Width = 71
      Height = 13
      Caption = 'Current WIP%'
    end
    object lblCurrentAmount: TLabel
      Left = 358
      Top = 134
      Width = 100
      Height = 13
      Caption = 'Current WIP Amount'
    end
    object lblCurrentWIPLF: TLabel
      Left = 573
      Top = 134
      Width = 74
      Height = 13
      Caption = 'Current WIP LF'
    end
    object Label1: TLabel
      Left = 592
      Top = 27
      Width = 55
      Height = 13
      Caption = 'Finalized LF'
    end
    object lblContractor: TcxLabel
      Left = 18
      Top = 47
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 0
      Transparent = True
    end
    object lblJobnum: TcxLabel
      Left = 42
      Top = 25
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 1
      Transparent = True
    end
    object lblSalesRep: TcxLabel
      Left = 238
      Top = 25
      Caption = 'Sales Rep'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 2
      Transparent = True
    end
    object lblJobName: TcxLabel
      Left = 23
      Top = 69
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 3
      Transparent = True
    end
    object lblJobLocation: TcxLabel
      Left = 7
      Top = 91
      Caption = 'Job  Location'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 4
      Transparent = True
    end
    object lblPart: TcxLabel
      Left = 159
      Top = 25
      Caption = 'Part'
      TabOrder = 5
    end
    object edFinalizedAmount: TcxDBCurrencyEdit
      Left = 464
      Top = 24
      TabStop = False
      DataBinding.DataField = 'Finalized_Sales_Amount'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '$,0;($,0)'
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 100
    end
    object edFinalizedDate: TcxDBDateEdit
      Left = 464
      Top = 46
      TabStop = False
      DataBinding.DataField = 'Finalized_Sales'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 100
    end
    object edShippedDate: TcxDBDateEdit
      Left = 464
      Top = 90
      TabStop = False
      DataBinding.DataField = 'Shipped'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yyyy'
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 100
    end
    object edWIPDate: TcxDBDateEdit
      Left = 80
      Top = 131
      TabStop = False
      DataBinding.DataField = 'WIPDate'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 100
    end
    object edCurrentWIPPercent: TcxDBTextEdit
      Left = 290
      Top = 131
      TabStop = False
      DataBinding.DataField = 'WIPPercent'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 40
    end
    object edCurrentWIPAmount: TcxDBCurrencyEdit
      Left = 464
      Top = 131
      TabStop = False
      DataBinding.DataField = 'WIPAmount'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '$,0;($,0)'
      Properties.ReadOnly = False
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 100
    end
    object edJobnum: TcxDBTextEdit
      Left = 80
      Top = 24
      TabStop = False
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 70
    end
    object edPart: TcxDBTextEdit
      Left = 187
      Top = 24
      TabStop = False
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 40
    end
    object edSalesRep: TcxDBTextEdit
      Left = 290
      Top = 24
      TabStop = False
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 40
    end
    object edContractor: TcxDBTextEdit
      Left = 80
      Top = 46
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 250
    end
    object edJobName: TcxDBTextEdit
      Left = 80
      Top = 68
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 16
      Width = 250
    end
    object edJobLocation: TcxDBTextEdit
      Left = 80
      Top = 90
      TabStop = False
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 17
      Width = 250
    end
    object edFinalizedLF: TcxDBTextEdit
      Left = 653
      Top = 24
      TabStop = False
      DataBinding.DataField = 'LF_Size_Final'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 18
      Width = 50
    end
    object edCurrentWIPLF: TcxDBTextEdit
      Left = 653
      Top = 131
      TabStop = False
      DataBinding.DataField = 'WIP_LF'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 19
      Width = 50
    end
  end
  object gbWIPHistory: TGroupBox
    Left = 0
    Top = 211
    Width = 720
    Height = 435
    Align = alClient
    Caption = 'WIP History Information'
    TabOrder = 1
    object grdWIPCalc: TcxGrid
      Left = 2
      Top = 15
      Width = 716
      Height = 418
      Align = alClient
      TabOrder = 0
      object tvWIPCalc: TcxGridDBTableView
        OnKeyDown = tvWIPCalcKeyDown
        Navigator.Buttons.CustomButtons = <>
        FilterBox.Visible = fvNever
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCanFocusRecord = tvWIPCalcCanFocusRecord
        OnEditing = tvWIPCalcEditing
        OnEditKeyDown = tvWIPCalcEditKeyDown
        DataController.DataSource = dsWIP
        DataController.DetailKeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvWIPCalcAddedAmount
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnMoving = False
        OptionsCustomize.ColumnSorting = False
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmWIP.styOddRow
        OnColumnHeaderClick = tvWIPCalcColumnHeaderClick
        object tvWIPCalcLoggedInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LoggedInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          SortIndex = 0
          SortOrder = soDescending
          Width = 75
        end
        object tvWIPCalcLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 75
        end
        object tvWIPCalcPercentDate: TcxGridDBColumn
          Caption = 'WIP Date'
          DataBinding.FieldName = 'PercentDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          Properties.OnValidate = tvWIPCalcPercentDatePropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvWIPCalcCurrentPercent: TcxGridDBColumn
          Caption = 'Current Percent'
          DataBinding.FieldName = 'CurrentPercent'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.OnValidate = tvWIPCalcCurrentPercentPropertiesValidate
          OnGetDisplayText = tvWIPCalcCurrentPercentGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvWIPCalcCurrentAmount: TcxGridDBColumn
          Caption = 'Current Amount'
          DataBinding.FieldName = 'CurrentAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 90
        end
        object tvWIPCalcCurrentLF: TcxGridDBColumn
          Caption = 'Current LF'
          DataBinding.FieldName = 'CurrentLF'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvWIPCalcAddedPercent: TcxGridDBColumn
          Caption = 'Added Percent'
          DataBinding.FieldName = 'AddedPercent'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          OnGetDisplayText = tvWIPCalcCurrentPercentGetDisplayText
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 60
        end
        object tvWIPCalcAddedAmount: TcxGridDBColumn
          Caption = 'Added Amount'
          DataBinding.FieldName = 'AddedAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Width = 90
        end
        object tvWIPCalcAddedLF: TcxGridDBColumn
          Caption = 'Added LF'
          DataBinding.FieldName = 'AddedLF'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
      end
      object lvWIPCalc: TcxGridLevel
        GridView = tvWIPCalc
      end
    end
  end
  object popWIP: TJvPopupMenu
    Style = msOffice
    ImageMargin.Left = 0
    ImageMargin.Top = 0
    ImageMargin.Right = 0
    ImageMargin.Bottom = 0
    ImageSize.Height = 0
    ImageSize.Width = 0
    Left = 178
    Top = 394
    object DeleteSelectedRecord1: TMenuItem
      Caption = 'Delete Selected WIP Record'
      OnClick = DeleteSelectedRecord1Click
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    PrintTitle = 'Work In Process'
    Version = 0
    Left = 68
    Top = 394
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = Owner
      PrinterPage.CenterOnPageH = True
      PrinterPage.CenterOnPageV = True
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
      ReportDocument.CreationDate = 45600.288151458340000000
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {
        546F6F6C426172310D0A546F6F6C427574746F6E310D0A62746E506F73740D0A
        62746E43616E63656C0D0A546F6F6C427574746F6E340D0A}
      AggregatedReportLinks = {}
    end
  end
  object qryJobInfo: TADODataSet
    Connection = dmWIP.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9'ID'#13#10#9',JobNum'#13#10#9',Part'#13#10#9',Sales_Initial'#13#10#9',Contractor'#13#10#9',' +
      'Job_Name'#13#10#9',Job_Location'#13#10#9',WIPDate'#13#10#9',WIPPercent'#13#10#9',Finalized_S' +
      'ales_Amount'#13#10#9',Finalized_Sales'#13#10#9',LF_Size_Final'#13#10#9',Shipped'#13#10#9',WI' +
      'PAmount'#13#10#9',WIP_LF'#13#10'FROM PCJobData'#13#10'WHERE ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 360
    Top = 389
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 360
    Top = 445
  end
  object datWIP: TADODataSet
    Connection = dmWIP.conMPCS
    CursorType = ctStatic
    BeforePost = datWIPBeforePost
    AfterPost = datWIPAfterPost
    OnNewRecord = datWIPNewRecord
    CommandText = 'SELECT *'#13#10'FROM WIP'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 456
    Top = 389
    object datWIPID: TAutoIncField
      FieldName = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object datWIPJobID: TIntegerField
      FieldName = 'JobID'
    end
    object datWIPJobnum: TFloatField
      FieldName = 'Jobnum'
    end
    object datWIPPart: TStringField
      FieldName = 'Part'
      Size = 50
    end
    object datWIPLoggedInDate: TDateTimeField
      FieldName = 'LoggedInDate'
    end
    object datWIPLoggedInBy: TStringField
      FieldName = 'LoggedInBy'
      Size = 50
    end
    object datWIPPercentDate: TDateTimeField
      FieldName = 'PercentDate'
    end
    object datWIPCurrentPercent: TFloatField
      FieldName = 'CurrentPercent'
    end
    object datWIPCurrentAmount: TBCDField
      FieldName = 'CurrentAmount'
      Precision = 19
    end
    object datWIPAddedPercent: TFloatField
      FieldName = 'AddedPercent'
    end
    object datWIPAddedAmount: TBCDField
      FieldName = 'AddedAmount'
      Precision = 19
    end
    object datWIPCurrentLF: TFloatField
      FieldName = 'CurrentLF'
    end
    object datWIPAddedLF: TFloatField
      FieldName = 'AddedLF'
    end
    object datWIPDate: TDateTimeField
      FieldName = 'Date'
      ReadOnly = True
    end
  end
  object dsWIP: TDataSource
    DataSet = datWIP
    Left = 456
    Top = 445
  end
  object alDB: TActionList
    Images = dmWIP.imgList
    OnUpdate = alDBUpdate
    Left = 360
    Top = 96
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object updPCJobData: TADOCommand
    CommandText = 
      'UPDATE PCJobData'#13#10#9'SET WIPDate = WIP.PercentDate, WIPPercent = C' +
      'urrentPercent'#13#10'FROM PCJobData JD '#13#10#9'INNER JOIN '#13#10#9#9'(SELECT TOP 1' +
      ' * FROM WIP ORDER BY ID DESC) WIP ON WIP.JobID = JD.ID'#13#10'WHERE JD' +
      '.ID = :JobID'
    Connection = dmWIP.conMPCS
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
    Top = 331
  end
end
