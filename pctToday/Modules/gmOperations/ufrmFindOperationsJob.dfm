object frmFindOperationsJob: TfrmFindOperationsJob
  Left = 392
  Top = 253
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Find Job'
  ClientHeight = 466
  ClientWidth = 1510
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  Scaled = False
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 16
  object pnlButton: TPanel
    Left = 0
    Top = 425
    Width = 1510
    Height = 41
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    ExplicitTop = 424
    ExplicitWidth = 1506
    DesignSize = (
      1510
      41)
    object btnOk: TButton
      Left = 1315
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Ok'
      Default = True
      Enabled = False
      ModalResult = 1
      TabOrder = 0
      OnClick = btnOkClick
      ExplicitLeft = 1311
    end
    object btnCancel: TButton
      Left = 1411
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Cancel = True
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 1
      ExplicitLeft = 1407
    end
  end
  object pnlBody: TPanel
    Left = 0
    Top = 41
    Width = 1510
    Height = 384
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 1506
    ExplicitHeight = 383
    object grd: TcxGrid
      Left = 1
      Top = 1
      Width = 1508
      Height = 382
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 1504
      ExplicitHeight = 381
      object tv: TcxGridDBTableView
        OnDblClick = tvDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvEditing
        DataController.DataSource = dsJob
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'JobID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvJobNum
          end
          item
            Format = '$,0;-$0'
            Kind = skSum
            Position = spFooter
            Column = tvStageAmount
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'MTO'
            Column = tvJobNum
          end
          item
            Format = '$,0;-$0'
            Kind = skSum
            Column = tvStageAmount
          end>
        DataController.Summary.SummaryGroups = <>
        DateTimeHandling.IgnoreTimeForFiltering = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmFloorTracking.styOddRow
        object tvJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 49
        end
        object tvFloorID: TcxGridDBColumn
          Caption = 'Floor ID'
          DataBinding.FieldName = 'FloorID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvProductLineID: TcxGridDBColumn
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
        object tvProductLine: TcxGridDBColumn
          Caption = 'Product Line'
          DataBinding.FieldName = 'ProductLine'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvProductLineStylesGetContentStyle
          Width = 78
        end
        object tvJobNumPart: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNumPart'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 64
        end
        object tvContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 175
        end
        object tvSalesRep: TcxGridDBColumn
          Caption = 'Product Sales Rep'
          DataBinding.FieldName = 'SalesRep'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvJob_Location: TcxGridDBColumn
          Caption = 'Job Location'
          DataBinding.FieldName = 'Job_Location'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvAccountManagerNotes: TcxGridDBColumn
          Caption = 'General Job Description'
          DataBinding.FieldName = 'AccountManagerNotes'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 275
        end
        object tvDescription: TcxGridDBColumn
          Caption = 'Product Scope'
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 275
        end
        object tvStage: TcxGridDBColumn
          DataBinding.FieldName = 'Stage'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 119
        end
        object tvStageDate: TcxGridDBColumn
          Caption = 'Stage Date'
          DataBinding.FieldName = 'StageDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvStageAmount: TcxGridDBColumn
          Caption = 'Stage Amount'
          DataBinding.FieldName = 'StageAmount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object tvCabinetJobStage: TcxGridDBColumn
          Caption = 'Cabinet Stage'
          DataBinding.FieldName = 'CabinetJobStage'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvJobFolderLink: TcxGridDBColumn
          Caption = 'Job Folder Link'
          DataBinding.FieldName = 'JobFolderLink'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          Visible = False
          Width = 413
        end
      end
      object lv: TcxGridLevel
        GridView = tv
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1510
    Height = 41
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 1506
    object Label2: TLabel
      Left = 364
      Top = 12
      Width = 30
      Height = 16
      Caption = 'Job#'
    end
    object edtMTO: TEdit
      Left = 400
      Top = 9
      Width = 185
      Height = 24
      TabOrder = 0
      OnEnter = edtMTOEnter
      OnExit = edtMTOExit
      OnKeyDown = edtMTOKeyDown
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 172
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmOperations.ButtonImageList
      TabOrder = 1
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 86
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
      end
      object btnExpandAll: TPCTExpandAll
        Left = 125
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
      end
      object ToolButton2: TToolButton
        Left = 164
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
    end
  end
  object dsJob: TDataSource
    DataSet = qryJob
    Left = 224
    Top = 160
  end
  object qryJob: TFDQuery
    Connection = dmOperations.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @SEARCH VARCHAR(20) = :SEARCH'
      'DECLARE @JOBID INT'
      
        'SET @JOBID = (SELECT CASE WHEN ISNUMERIC(@SEARCH) = 1 THEN @SEAR' +
        'CH ELSE 0 END)'
      'SET @SEARCH = '#39'%'#39'+@SEARCH+'#39'%'#39
      ''
      'SELECT'
      #9' AJ.ID AS FloorID'
      #9',AJ.JobID'
      #9',AJ.ProductLine'
      #9',AJ.ProductLineID'
      #9',CTL.AccountManagerNotes'
      #9',AJ.Description'
      #9',AJ.Stage'
      #9',AJ.StageDate'
      #9',AJ.StageAmount'
      #9',AJ.SalesRep'
      #9',JD.JobNum'
      #9',JD.Part'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPa' +
        'rt'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Contractor'
      #9',JD.JobFolderLink'
      #9',CS.CabinetJobStage'
      'FROM '
      #9'('
      
        #9'SELECT J.ID, J.ID AS JobID, J.Description, '#39'Cabinets'#39' AS Produc' +
        'tLine, 1 AS ProductLineID, S.CabinetJobStage AS Stage, S.Cabinet' +
        'JobStageDate AS StageDate, S.CabinetJobStageAmount AS StageAmoun' +
        't, Sales_Initial AS SalesRep'
      #9'FROM PCJobData J '
      #9#9'INNER JOIN vCabinetStage S ON S.ID = J.ID '
      #9'UNION ALL'
      
        #9'SELECT J.ID, J.JobID, J.Description, '#39'Appliance'#39' AS ProductLine' +
        ', 2 AS ProductLineID, S.ApplianceStage AS Stage, S.ApplianceStag' +
        'eDate AS StageDate, S.ApplianceStageAmount AS StageAmount, Sales' +
        'Rep '
      #9'FROM Appliance_Jobs J '
      #9#9'INNER JOIN vApplianceStage S ON S.ID = J.ID '
      #9'UNION ALL'
      
        #9'SELECT J.ID, J.JobID, J.Description, '#39'Solid Surface'#39' AS Product' +
        'Line, 3 AS ProductLineID, S.CounterTopStage, S.CounterTopStageDa' +
        'te, S.CounterTopStageAmount AS StageAmount, SalesRep'
      #9'FROM CounterTop_Jobs J '
      #9#9'INNER JOIN vCounterTopStage S ON S.ID = J.ID '
      #9'UNION ALL'
      
        #9'SELECT J.ID, J.JobID, J.Description, '#39'Tile'#39' AS ProductLine, 5 A' +
        'S ProductLineID, S.TileStage, S.TileStageDate, S.TileStageAmount' +
        ' AS StageAmount, SalesRep'
      #9'FROM Tile_Jobs J '
      #9#9'INNER JOIN vTileStage S ON S.ID = J.ID '
      #9'UNION ALL'
      
        #9'SELECT J.ID, J.JobID, J.Description, '#39'Wood'#39' AS ProductLine, 6 A' +
        'S ProductLineID, S.WoodStage, S.WoodStageDate, S.WoodStageAmount' +
        ' AS StageAmount, SalesRep'
      #9'FROM Wood_Jobs J '
      #9#9'INNER JOIN vWoodStage S ON S.ID = J.ID '
      #9'UNION ALL'
      
        #9'SELECT J.ID, J.JobID, J.Description, '#39'Carpet'#39' AS ProductLine, 7' +
        ' AS ProductLineID, S.CarpetStage, S.CarpetStageDate, S.CarpetSta' +
        'geAmount AS StageAmount, SalesRep'
      #9'FROM Carpet_Jobs J '
      #9#9'INNER JOIN vCarpetStage S ON S.ID = J.ID '
      #9'UNION ALL'
      
        #9'SELECT J.ID, J.JobID, J.Description, '#39'Window Covering'#39' AS Produ' +
        'ctLine, 8 AS ProductLineID, S.WindowStage, S.WindowStageDate, S.' +
        'WindowStageAmount AS StageAmount, SalesRep'
      #9'FROM Window_Jobs J '
      #9#9'INNER JOIN vWindowStage S ON S.ID = J.ID '
      #9'UNION ALL'
      
        #9'SELECT J.ID, J.JobID, J.Description, '#39'Design Services'#39' AS Produ' +
        'ctLine, 9 AS ProductLineID, S.DesignStage, S.DesignStageDate, S.' +
        'DesignStageAmount AS StageAmount, SalesRep'
      #9'FROM Design_Jobs J '
      #9#9'INNER JOIN vDesignStage S ON S.ID = J.ID '
      #9') AJ'
      #9'INNER JOIN dbo.PCJobData AS JD ON JD.ID = AJ.JobID'
      #9'INNER JOIN dbo.vCabinetStage AS CS ON CS.ID = AJ.JobID'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = AJ.JobID'
      
        'WHERE (CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR' +
        '(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END)  LIKE' +
        ' @SEARCH '
      #9'OR AJ.JobID = @JOBID'
      
        'ORDER BY AJ.ProductLineID, CASE WHEN LEN(JD.Part) = 0 THEN CAST(' +
        'JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-' +
        #39'+JD.Part END')
    Left = 224
    Top = 113
    ParamData = <
      item
        Name = 'SEARCH'
        DataType = ftString
        ParamType = ptInput
        Value = '6062'
      end>
  end
end
