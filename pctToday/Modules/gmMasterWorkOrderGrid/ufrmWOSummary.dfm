object frmWOSummary: TfrmWOSummary
  Left = 0
  Top = 0
  Caption = 'WO Summary'
  ClientHeight = 609
  ClientWidth = 1124
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1124
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1120
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 336
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmMasterWorkOrderGrid.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdWOSummary
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdWOSummary
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
      end
      object btnPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
      end
      object btnPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton3: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdWOSummary
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdWOSummary
      end
      object ToolButton2: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object btnExcel: TToolButton
        Left = 297
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 11
        OnClick = btnExcelClick
      end
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1124
    Height = 88
    Align = alTop
    Buttons = []
    Caption = 'Job Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 1120
    object lbljobnum: TLabel
      Left = 50
      Top = 25
      Width = 28
      Height = 15
      Alignment = taRightJustify
      Caption = 'Job #'
    end
    object lblcontractor: TLabel
      Left = 845
      Top = 25
      Width = 57
      Height = 15
      Alignment = taRightJustify
      Caption = 'Contractor'
    end
    object Label5: TLabel
      Left = 322
      Top = 25
      Width = 32
      Height = 15
      Alignment = taRightJustify
      Caption = 'Name'
    end
    object lblcity: TLabel
      Left = 576
      Top = 25
      Width = 46
      Height = 15
      Alignment = taRightJustify
      Caption = 'Location'
    end
    object Label1: TLabel
      Left = 216
      Top = 25
      Width = 26
      Height = 15
      Alignment = taRightJustify
      Caption = 'Sales'
    end
    object Label2: TLabel
      Left = 55
      Top = 54
      Width = 23
      Height = 15
      Alignment = taRightJustify
      Caption = 'Plan'
    end
    object Label3: TLabel
      Left = 306
      Top = 54
      Width = 48
      Height = 15
      Alignment = taRightJustify
      Caption = 'Elevation'
    end
    object Label4: TLabel
      Left = 586
      Top = 54
      Width = 36
      Height = 15
      Alignment = taRightJustify
      Caption = 'Layout'
    end
    object edtJobNum: TcxDBTextEdit
      Left = 84
      Top = 22
      DataBinding.DataField = 'JobNumPart'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 93
    end
    object edContractor: TcxDBTextEdit
      Left = 908
      Top = 22
      DataBinding.DataField = 'ContractorName'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 200
    end
    object edtJobName: TcxDBTextEdit
      Left = 360
      Top = 22
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 200
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 628
      Top = 22
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 200
    end
    object edtSalesInitial: TcxDBTextEdit
      Left = 248
      Top = 22
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 36
    end
    object edtPlan: TcxDBTextEdit
      Left = 84
      Top = 51
      DataBinding.DataField = 'pd_Plan'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 200
    end
    object edtElevation: TcxDBTextEdit
      Left = 360
      Top = 51
      DataBinding.DataField = 'Elevation'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 200
    end
    object edtLayout: TcxDBTextEdit
      Left = 628
      Top = 51
      DataBinding.DataField = 'Layout'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 200
    end
  end
  object grdWOSummary: TcxGrid
    Left = 0
    Top = 129
    Width = 1124
    Height = 480
    Align = alClient
    TabOrder = 2
    ExplicitWidth = 1120
    ExplicitHeight = 366
    object tvWOSummary: TcxGridDBTableView
      OnDblClick = tvWOSummaryDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvWOSummaryEditing
      DataController.DataSource = dsWOSummary
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'KeyField'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvWOSummaryProductline
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvWOSummaryProductline
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmMasterWorkOrderGrid.styOddRow
      object tvWOSummaryKeyField: TcxGridDBColumn
        Caption = 'Key Field'
        DataBinding.FieldName = 'KeyField'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWOSummaryWOID: TcxGridDBColumn
        DataBinding.FieldName = 'WOID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvWOSummaryJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWOSummaryProductID: TcxGridDBColumn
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
      object tvWOSummaryProductline: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'Productline'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvWOSummaryProductlineStylesGetContentStyle
        Width = 164
      end
      object tvWOSummaryWONum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'WONum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 93
      end
      object tvWOSummaryProductlineID: TcxGridDBColumn
        DataBinding.FieldName = 'ProductlineID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWOSummaryWOTypeClass: TcxGridDBColumn
        Caption = 'WO Type/Class'
        DataBinding.FieldName = 'WOTypeClass'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 119
      end
      object tvWOSummaryStage: TcxGridDBColumn
        Caption = 'WO Stage'
        DataBinding.FieldName = 'Stage'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvWOSummaryDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvWOSummaryAppointmentDate: TcxGridDBColumn
        Caption = 'Appointment Date'
        DataBinding.FieldName = 'AppointmentDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
    end
    object lvWOSummary: TcxGridLevel
      GridView = tvWOSummary
    end
  end
  object qryJobInfo: TFDQuery
    Connection = dmOperations.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      
        ' '#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10)' +
        ') ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumP' +
        'art'
      #9',JD.Sales_Initial'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.ContractorID'
      #9',C.Name AS ContractorName'
      #9',JD.pd_Plan'
      #9',JD.Elevation'
      #9',JD.Layout'
      'FROM PCJobData JD'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      'WHERE JD.ID = :JobID')
    Left = 654
    Top = 89
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 402563
      end>
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 655
    Top = 121
  end
  object qryWOSummary: TFDQuery
    Connection = dmMasterWorkOrderGrid.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'WO.JobID'
      #9',WO.JobNum'
      #9',WO.Part'
      #9',WO.WOID'
      #9',WO.WONum'
      #9',WO.KeyField'
      #9',WO.ProductlineID'
      #9',Wo.Productline'
      #9',WO.Contractor'
      #9',WO.JobName'
      #9',WO.JobLocation'
      #9',WO.CabinetSalesRep'
      #9',WO.Description'
      #9',WO.WOTypeClass'
      #9',WO.Region'
      #9',WO.TargetShopDate'
      #9',WO.ReceivedDate'
      #9',WO.BinNum'
      #9',WO.AppointmentDate'
      #9',WO.AppointmentTime'
      #9',WO.StopNum'
      #9',WO.Technician'
      #9',WO.QuantityParts'
      #9',WO.NumberOfPOs'
      #9',WO.JobFolderLink'
      #9',WO.GreenFolderPDF'
      #9',WO.CompleteDate'
      #9',WO.CancelledDate'
      #9',WO.ProductID'
      #9',CASE '
      
        #9#9'WHEN WO.Stage IN ('#39'1 - Customer Requests'#39','#39'1 - Requested'#39') THE' +
        'N '#39'1 - Requested'#39
      
        #9#9'WHEN WO.Stage IN ('#39'2 - Processed'#39','#39'2 - Processing'#39') THEN '#39'2 - ' +
        'Processed'#39
      
        #9#9'WHEN WO.Stage IN ('#39'3 - Manufacturing'#39','#39'3 - Ready To Schedule'#39')' +
        ' THEN '#39'3 - Material Complete'#39
      
        #9#9'WHEN WO.Stage IN ('#39'4 - Scheduling'#39','#39'4 - Started'#39') THEN '#39'4 - In' +
        'stall Start'#39
      
        #9#9'WHEN WO.Stage IN ('#39'5 - Complete'#39','#39'5 - Scoring'#39') THEN '#39'5 - Comp' +
        'lete'#39
      #9#9'ELSE WO.Stage '
      #9' END AS Stage'
      'FROM '
      #9'(SELECT '
      #9#9'JD.ID AS JobID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',WO.ID AS WOID'
      #9#9',WO.WONum'
      #9#9','#39'CWO'#39'+CAST(WO.WONum AS VARCHAR(10)) AS KeyField'
      #9#9',1 AS ProductlineID'
      #9#9','#39'Cabinets'#39' AS Productline'
      #9#9',C.Name AS Contractor'
      #9#9',JD.Job_Name AS JobName'
      #9#9',JD.Job_Location AS JobLocation'
      #9#9',JD.Sales_Initial AS CabinetSalesRep'
      #9#9',WO.woCOmments AS Description'
      #9#9',WO.woclass AS WOTypeClass'
      #9#9',WO.woRegion AS Region'
      #9#9',WO.woTargetedShopComplete AS TargetShopDate'
      #9#9',WO.woReceived AS ReceivedDate'
      #9#9',WO.wobinnum AS BinNum'
      #9#9',WO.woapptdate AS AppointmentDate'
      
        #9#9',CASE WHEN WO.woApptTime = '#39'0'#39' THEN NULL ELSE woApptTime END A' +
        'S AppointmentTime'
      #9#9',CAST(WO.Stop_Num AS VARCHAR(20)) AS StopNum'
      #9#9',WO.woby AS Technician'
      #9#9',WO.woDescription AS QuantityParts'
      #9#9',0 AS NumberOfPOs'
      #9#9',JD.JobFolderLink'
      #9#9',CTL.GreenFolderLink AS GreenFolderPDF'
      #9#9',WO.woappt_completedate AS CompleteDate'
      #9#9',WO.woCancel AS CancelledDate'
      ' '#9#9',WO.Stage'
      #9#9',JD.ID AS ProductID'
      #9'FROM dbo.workorder WO'
      #9#9'LEFT OUTER JOIN dbo.PCJobData JD ON JD.ID = WO.woJobID'
      #9#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      
        #9#9'LEFT OUTER JOIN dbo.customteamlog CTL ON CTL.jobnum = WO.woJob' +
        'ID'
      #9'WHERE WO.woappt_completedate IS NULL AND WO.woCancel IS NULL'
      #9'UNION ALL'
      ''
      #9'SELECT '
      #9#9'JD.ID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',WO.ID AS WOID'
      #9#9',WO.ID AS WONum'
      #9#9','#39'PWO'#39'+CAST(WO.ID AS VARCHAR(10)) AS KeyField'
      #9#9',WO.ProductLineID'
      #9#9',PL.Productline'
      #9#9',C.Name AS Contractor'
      #9#9',JD.Job_Name AS JobName'
      #9#9',JD.Job_Location AS JobLocation'
      #9#9',JD.Sales_Initial AS CabinetSalesRep'
      #9#9',WO.Description'
      #9#9',PAT.Description AS WOTypeClass'
      #9#9',NULL AS Region'
      #9#9',NULL AS TargetShopDate'
      #9#9',JSD.MaterialReceivedDate AS ReceivedDate'
      #9#9',NULL AS BinNum'
      #9#9',WO.AppointmentDate AS AppointmentDate'
      
        #9#9',CASE WHEN CAST(WO.AppointmentDate as TIME) = '#39'00:00:00.000000' +
        '0'#39' THEN NULL ELSE WO.AppointmentDate END AS AppointmentTime'
      #9#9',CAST(WO.StopNumber AS VARCHAR(20)) AS StopNum'
      #9#9',WO.Technician'
      #9#9',NULL AS QuantityParts'
      #9#9',WPO.WOPOCount AS  NumberOfPOs'
      #9#9',JD.JobFolderLink'
      #9#9',NULL AS GreenFolderPDF'
      #9#9',WO.CompleteDate'
      #9#9',WO.CancelledDate'
      ' '#9#9',WO.Stage'
      #9#9',P.ProductID'
      #9'FROM ProductWorkOrders WO'
      
        #9#9'INNER JOIN (SELECT ID, JobNum, Part, Job_Name, ContractorID, J' +
        'ob_Location, Sales_Initial, JobFolderLInk FROM PCJobData) JD ON ' +
        'JD.ID = WO.JobID'
      #9#9'LEFT OUTER JOIN ProductWOType PAT ON PAT.ID = WO.TypeID'
      #9#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9#9'LEFT OUTER JOIN ProductLine PL ON PL.ID = WO.ProductLineID'
      #9#9'LEFT OUTER JOIN '
      #9#9#9'(SELECT '
      #9#9#9#9'J.ID AS ProductID'
      #9#9#9#9',J.JobID'
      #9#9#9#9',J.Description As ProductDescription'
      #9#9#9#9',S.ApplianceStage AS Stage'
      #9#9#9#9',S.ApplianceStageDate AS StageDate'
      #9#9#9#9',2 AS ProductLineID'
      #9#9#9'FROM Appliance_Jobs J'
      #9#9#9#9'INNER JOIN vApplianceStage S ON S.ID = J.ID'
      #9#9#9'UNION ALL'
      #9#9#9'SELECT '
      #9#9#9#9'J.ID AS ProductID'
      #9#9#9#9',J.JobID'
      #9#9#9#9',J.Description As ProductDescription'
      #9#9#9#9',S.CounterTopStage AS Stage'
      #9#9#9#9',S.CounterTopStageDate AS StageDate'
      #9#9#9#9',3 AS ProductLineID'
      #9#9#9'FROM CounterTop_Jobs J'
      #9#9#9#9'INNER JOIN vCounterTopStage S ON S.ID = J.ID'
      #9#9#9'UNION ALL'
      #9#9#9'SELECT '
      #9#9#9#9'J.ID AS ProductID'
      #9#9#9#9',J.JobID'
      #9#9#9#9',J.Description As ProductDescription'
      #9#9#9#9',S.TileStage AS Stage'
      #9#9#9#9',S.TileStageDate AS StageDate'
      #9#9#9#9',5 AS ProductLineID'
      #9#9#9'FROM Tile_Jobs J'
      #9#9#9#9'INNER JOIN vTileStage S ON S.ID = J.ID'
      #9#9#9'UNION ALL'
      #9#9#9'SELECT '
      #9#9#9#9'J.ID AS ProductID'
      #9#9#9#9',J.JobID'
      #9#9#9#9',J.Description As ProductDescription'
      #9#9#9#9',S.WoodStage AS Stage'
      #9#9#9#9',S.WoodStageDate AS StageDate'
      #9#9#9#9',6 AS ProductLineID'
      #9#9#9'FROM Wood_Jobs J'
      #9#9#9#9'INNER JOIN vWoodStage S ON S.ID = J.ID'
      #9#9#9'UNION ALL'
      #9#9#9'SELECT '
      #9#9#9#9'J.ID AS ProductID'
      #9#9#9#9',J.JobID'
      #9#9#9#9',J.Description As ProductDescription'
      #9#9#9#9',S.CarpetStage AS Stage'
      #9#9#9#9',S.CarpetStageDate AS StageDate'
      #9#9#9#9',7 AS ProductLineID'
      #9#9#9'FROM Carpet_Jobs J'
      #9#9#9#9'INNER JOIN vCarpetStage S ON S.ID = J.ID'
      #9#9#9'UNION ALL'
      #9#9#9'SELECT '
      #9#9#9#9'J.ID AS ProductID'
      #9#9#9#9',J.JobID'
      #9#9#9#9',J.Description As ProductDescription'
      #9#9#9#9',S.WindowStage AS Stage'
      #9#9#9#9',S.WindowStageDate AS StageDate'
      #9#9#9#9',8 AS ProductLineID'
      #9#9#9'FROM Window_Jobs J'
      
        #9#9#9#9'INNER JOIN vWindowStage S ON S.ID = J.ID) P ON P.JobID = WO.' +
        'JobID AND P.ProductID = WO.ProductID AND P.ProductLineID =  WO.P' +
        'roductLineID'
      
        #9#9'LEFT OUTER JOIN dbo.vJobScheduleDates AS JSD ON JSD.JobID = P.' +
        'JobID AND JSD.ProductLineID = P.ProductLineID'
      
        #9#9'LEFT OUTER JOIN (SELECT WOID, COUNT(*) WOPOCount FROM _MTO_Pur' +
        'chaseOrders GROUP BY WOID) WPO ON WPO.WOID = WO.ID'
      #9'WHERE WO.CompleteDate IS NULL AND WO.CancelledDate IS NULL'
      ') WO'
      'WHERE WO.JobID = :JobID')
    Left = 128
    Top = 208
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsWOSummary: TDataSource
    DataSet = qryWOSummary
    Left = 128
    Top = 264
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 480
    Top = 156
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdWOSummary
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
        'WO Summary')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45183.323431770830000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 248
    Top = 248
  end
end
