object frmLots: TfrmLots
  Left = 0
  Top = 0
  Caption = 'Lots'
  ClientHeight = 830
  ClientWidth = 977
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 977
    Height = 41
    Align = alTop
    TabOrder = 0
    DesignSize = (
      977
      41)
    object lbPCO: TLabel
      Left = 265
      Top = 13
      Width = 130
      Height = 15
      Caption = 'PCO Change Comments'
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 164
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmPCOs.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object btnRefresh: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Data'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdLots
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton2: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 86
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdLots
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 125
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdLots
      end
    end
    object btnSelectAll: TButton
      Left = 806
      Top = 9
      Width = 158
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Assign Lots to PCO # 99'
      TabOrder = 1
      OnClick = btnSelectAllClick
    end
    object edtComments: TcxTextEdit
      Left = 401
      Top = 10
      TabOrder = 2
      Width = 394
    end
  end
  object grdLots: TcxGrid
    Left = 0
    Top = 41
    Width = 977
    Height = 789
    Align = alClient
    TabOrder = 1
    object tvLots: TcxGridDBTableView
      OnDblClick = tvLotsDblClick
      OnEditing = tvLotsEditing
      DataController.DataSource = dsLots
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvLotsJobNum
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvLotsJobNum
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmPCOs.styOddRow
      OnCustomDrawColumnHeader = tvLotsCustomDrawColumnHeader
      object tvLotsID: TcxGridDBColumn
        Caption = 'JobID'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLotsJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 56
      end
      object tvLotsPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvLotsProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvLotsLot_Num: TcxGridDBColumn
        Caption = 'Lot #'
        DataBinding.FieldName = 'Lot_Num'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLotsPlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLotsStage: TcxGridDBColumn
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 160
      end
      object tvLotspdRelease: TcxGridDBColumn
        Caption = 'Release'
        DataBinding.FieldName = 'pd_Release'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvLotspd_BuildSequence: TcxGridDBColumn
        Caption = 'Build Sequence'
        DataBinding.FieldName = 'pd_BuildSequence'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLotsCommittedDeliveryDate: TcxGridDBColumn
        Caption = 'Committed Delivery Date'
        DataBinding.FieldName = 'Committed_Delivery_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvLotsPCONumber: TcxGridDBColumn
        Caption = 'PCO #'
        DataBinding.FieldName = 'PCONumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLotsPCOID: TcxGridDBColumn
        DataBinding.FieldName = 'PCOID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLotsShipped: TcxGridDBColumn
        DataBinding.FieldName = 'Shipped'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvLotsPCOLoggedBy: TcxGridDBColumn
        Caption = 'PCO Logged By'
        DataBinding.FieldName = 'PCOLoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLotsPCOLoggedDate: TcxGridDBColumn
        Caption = 'PCO Logged Date'
        DataBinding.FieldName = 'PCOLoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvLotsFinalizedSales: TcxGridDBColumn
        Caption = 'Finalized Sales Date'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvLotsAllSelectionsCompleteDate: TcxGridDBColumn
        Caption = 'All Selections Complete Date'
        DataBinding.FieldName = 'AllSelectionsCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvLotsProjectID: TcxGridDBColumn
        DataBinding.FieldName = 'ProjectID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvLotsUpdated: TcxGridDBColumn
        DataBinding.FieldName = 'Updated'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
    end
    object lvLots: TcxGridLevel
      GridView = tvLots
    end
  end
  object datLots: TFDQuery
    CachedUpdates = True
    Connection = dmPCOs.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.ProjectID'
      #9',PP.ProjectName'
      #9',JD.Lot_Num'
      #9',JD.Shipped'
      #9',JD.Finalized_Sales'
      #9',PL.[Plan]'
      #9',PCO.PCONumber'
      #9',PD.PCOID'
      #9',CASE'
      #9#9'WHEN Shipped IS NOT NULL THEN '#39'6 - Shipped'#39
      #9#9'WHEN Finalized_Sales IS NOT NULL THEN '#39'5 - Manufacturing'#39
      
        #9#9'WHEN Green_Folder_Completed IS NOT NULL THEN '#39'4 - Green Folder' +
        ' Complete'#39
      
        #9#9'WHEN pd_POApproval IS NOT NULL AND Final_Field_Measure IS NOT ' +
        'NULL THEN '#39'3 - Order Processing'#39
      
        #9#9'WHEN pd_ConstructionReleaseDate IS NOT NULL THEN '#39'2 - Released' +
        #39
      #9#9'WHEN pd_ConstructionReleaseDate IS NULL THEN '#39'1 - Unreleased'#39
      #9'ELSE '#39'No Stage'#39' END AS Stage'
      #9',PD.PCOLoggedBy'
      #9',PD.PCOLoggedDate'
      #9',PD.AllSelectionsCompleteDate'
      #9',JD.pd_Release'
      #9',JD.pd_BuildSequence'
      #9',JD.Committed_Delivery_Date'
      'FROM PCJobData JD'
      #9'INNER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      #9'INNER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN ProjectPlans PL ON PL.ID = PD.PlanID'
      #9'LEFT OUTER JOIN PCOs PCO ON PCO.ID = PD.PCOID'
      'WHERE JD.ProjectID = :ProjectID '
      #9'AND LEN(ISNULL(JD.Lot_Num,'#39#39')) > 0')
    Left = 56
    Top = 144
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 31
      end>
    object datLotsID: TFMTBCDField
      AutoGenerateValue = arAutoInc
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
      Precision = 19
      Size = 0
    end
    object datLotsJobNum: TFloatField
      FieldName = 'JobNum'
      Origin = 'JobNum'
      ProviderFlags = []
      ReadOnly = True
      Required = True
    end
    object datLotsPart: TWideStringField
      FieldName = 'Part'
      Origin = 'Part'
      ProviderFlags = []
      ReadOnly = True
      Required = True
      Size = 10
    end
    object datLotsProjectName: TStringField
      FieldName = 'ProjectName'
      Origin = 'ProjectName'
      ProviderFlags = []
      ReadOnly = True
      Size = 150
    end
    object datLotsLot_Num: TWideStringField
      FieldName = 'Lot_Num'
      Origin = 'Lot_Num'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object datLotsPlan: TStringField
      FieldName = 'Plan'
      Origin = '[Plan]'
      ProviderFlags = []
      ReadOnly = True
      Size = 150
    end
    object datLotsPCONumber: TIntegerField
      FieldName = 'PCONumber'
      Origin = 'PCONumber'
    end
    object datLotsPCOID: TIntegerField
      FieldName = 'PCOID'
      Origin = 'PCOID'
    end
    object datLotsStage: TStringField
      FieldName = 'Stage'
      Origin = 'Stage'
      ReadOnly = True
      Required = True
      Size = 25
    end
    object datLotsShipped: TSQLTimeStampField
      FieldName = 'Shipped'
      Origin = 'Shipped'
    end
    object datLotspd_Release: TIntegerField
      FieldName = 'pd_Release'
      Origin = 'pd_Release'
    end
    object datLotspd_BuildSequence: TFloatField
      FieldName = 'pd_BuildSequence'
      Origin = 'pd_BuildSequence'
    end
    object datLotsCommitted_Delivery_Date: TSQLTimeStampField
      FieldName = 'Committed_Delivery_Date'
      Origin = 'Committed_Delivery_Date'
    end
    object datLotsPCOLoggedBy: TStringField
      FieldName = 'PCOLoggedBy'
      Origin = 'PCOLoggedBy'
      Size = 50
    end
    object datLotsPCOLoggedDate: TSQLTimeStampField
      FieldName = 'PCOLoggedDate'
      Origin = 'PCOLoggedDate'
    end
    object datLotsProjectID: TIntegerField
      FieldName = 'ProjectID'
      Origin = 'ProjectID'
    end
    object datLotsFinalized_Sales: TSQLTimeStampField
      FieldName = 'Finalized_Sales'
      Origin = 'Finalized_Sales'
    end
    object datLotsAllSelectionsCompleteDate: TSQLTimeStampField
      FieldName = 'AllSelectionsCompleteDate'
      Origin = 'AllSelectionsCompleteDate'
    end
    object datLotsUpdated: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'Updated'
    end
  end
  object dsLots: TDataSource
    DataSet = datLots
    Left = 104
    Top = 144
  end
  object updPCProductionData: TFDCommand
    Connection = dmPCOs.conMPCS
    CommandText.Strings = (
      'DECLARE @USERID VARCHAR(10) = :UserID'
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @PCOID INT = :PCOID'
      'DECLARE @COMMENTS VARCHAR(300) = :Comments'
      ''
      'UPDATE PCProductionData '
      
        #9'SET PCOID = @PCOID, PCOLoggedBy = @USERID, PCOLoggedDate = GETD' +
        'ATE() '
      'WHERE JobID = @JOBID'
      ''
      
        'INSERT INTO ChangeLog_LotPCO (JobID,PCOID,LoggedInDate,LoggedInB' +
        'y,Comments)'
      'VALUES (@JOBID, @PCOID, GETDATE(), @USERID, @COMMENTS)')
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PCOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COMMENTS'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 72
    Top = 200
  end
  object qryHasSelections: TFDQuery
    Connection = dmPCOs.conMPCS
    SQL.Strings = (
      
        'SELECT LO.JobID, COUNT(DISTINCT LO.ProjectOptionsPricingProgramI' +
        'D) AS Pricings, JD.JobNum, JD.Part'
      'FROM CompanyOptions.dbo.LotOptions LO'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part FROM mpcs.dbo.PCJobData) JD' +
        ' ON JD.ID = LO.JobID'
      'WHERE JobID = :JobID'
      'GROUP BY LO.JobID, JD.JobNum, JD.Part'
      'HAVING COUNT(DISTINCT LO.ProjectOptionsPricingProgramID) > 1')
    Left = 224
    Top = 176
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
