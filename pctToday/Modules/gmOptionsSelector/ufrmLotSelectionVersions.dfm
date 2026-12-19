object frmLotSelectionVersions: TfrmLotSelectionVersions
  Left = 0
  Top = 0
  Caption = 'Select Revision'
  ClientHeight = 395
  ClientWidth = 1275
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
    Width = 1275
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 211
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmOptionsSelector.ButtonImageList
      TabOrder = 0
      object btnAdmin: TToolButton
        Left = 0
        Top = 0
        ImageIndex = 12
        Style = tbsCheck
        OnClick = btnAdminClick
      end
      object ToolButton2: TToolButton
        Left = 39
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 13
        Style = tbsSeparator
      end
      object btnNewVersion: TToolButton
        Left = 47
        Top = 0
        Caption = 'btnNewVersion'
        ImageIndex = 2
        OnClick = btnNewVersionClick
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object btnRefresh: TPCTRefreshButton
        Left = 94
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'btnRefresh'
        ParentShowHint = False
        ShowHint = True
        GridLink = grdVersions
      end
    end
    object cxLabel1: TcxLabel
      Left = 264
      Top = 10
      Caption = 'Builder'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 305
    end
    object edtBuilder: TcxDBTextEdit
      Left = 311
      Top = 9
      DataBinding.DataField = 'Builder'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 300
    end
    object cxLabel2: TcxLabel
      Left = 636
      Top = 10
      Caption = 'Job Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 693
    end
    object edtJobName: TcxDBTextEdit
      Left = 699
      Top = 9
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 300
    end
    object cxLabel3: TcxLabel
      Left = 118
      Top = 10
      Caption = 'Job #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 5
      AnchorX = 150
    end
    object edtJobNum: TcxDBTextEdit
      Left = 156
      Top = 9
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 73
    end
    object btnOptionsMenu: TcxButton
      Left = 1037
      Top = 8
      Width = 100
      Height = 25
      Caption = 'Options Menu'
      TabOrder = 7
      OnClick = btnOptionsMenuClick
    end
    object btnBuyerCancelled: TcxButton
      Left = 1156
      Top = 8
      Width = 100
      Height = 25
      Caption = 'Buyer Cancelled'
      Colors.Default = 8421631
      TabOrder = 8
      OnClick = btnBuyerCancelledClick
    end
  end
  object grdVersions: TcxGrid
    Left = 0
    Top = 41
    Width = 1275
    Height = 354
    Align = alClient
    TabOrder = 1
    RootLevelOptions.DetailTabsPosition = dtpTop
    object tvVersions: TcxGridDBTableView
      PopupMenu = pmPORequest
      OnDblClick = tvVersionsDblClick
      OnEditing = tvVersionsEditing
      DataController.DataSource = dsVersions
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'VersionID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsSelection.InvertSelect = False
      OptionsView.ShowEditButtons = gsebAlways
      OptionsView.CellAutoHeight = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmOptionsSelector.styOddRow
      object tvVersionsJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        Width = 55
      end
      object tvVersionsVersionID: TcxGridDBColumn
        Caption = 'Version ID'
        DataBinding.FieldName = 'VersionID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvVersionsVersionStatusID: TcxGridDBColumn
        Caption = 'Revision Status ID'
        DataBinding.FieldName = 'VersionStatusID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvVersionsVersionNumber: TcxGridDBColumn
        Caption = 'Revision #'
        DataBinding.FieldName = 'VersionNumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvVersionsProposalRevisionStatus: TcxGridDBColumn
        Caption = 'Proposal Revision Status'
        DataBinding.FieldName = 'ProposalRevisionStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvVersionsProposalRevisionStatusStylesGetContentStyle
        Width = 150
      end
      object tvVersionsProposalRevsionStatusDate: TcxGridDBColumn
        Caption = 'Proposal Revsion Status Date'
        DataBinding.FieldName = 'ProposalRevisionStatusDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvVersionsCurrentAmount: TcxGridDBColumn
        Caption = 'Proposal Current Amount'
        DataBinding.FieldName = 'UpgradeAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvVersionsComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        HeaderAlignmentHorz = taCenter
        Width = 400
      end
      object tvVersionsFinalVersionDate: TcxGridDBColumn
        Caption = 'Final Rev. Date'
        DataBinding.FieldName = 'FinalVersionDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvVersionsFinalVersionBy: TcxGridDBColumn
        Caption = 'Final Rev. By'
        DataBinding.FieldName = 'FinalVersionBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvVersionsLoginDate: TcxGridDBColumn
        Caption = 'Login Date'
        DataBinding.FieldName = 'LoginDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvVersionsLoginBy: TcxGridDBColumn
        Caption = 'Login By'
        DataBinding.FieldName = 'LoginBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvVersionsProjectOptions: TcxGridDBColumn
        Caption = '# of Project Options'
        DataBinding.FieldName = 'ProjectOptions'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvVersionsLotOptions: TcxGridDBColumn
        Caption = '# of Selected Options'
        DataBinding.FieldName = 'LotOptions'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvVersionsMeetingRequiredBox: TcxGridDBColumn
        Caption = 'Meeting Required'
        DataBinding.FieldName = 'MeetingRequiredBox'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvVersionsFinalize: TcxGridDBColumn
        Caption = 'Finalize'
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Buttons = <
          item
            Caption = 'Finalize'
            Default = True
            Hint = 'Finalize Revision'
            Kind = bkText
          end>
        Visible = False
        OnGetProperties = tvVersionsFinalizeGetProperties
        HeaderAlignmentHorz = taCenter
      end
      object tvVersionsFinalized: TcxGridDBColumn
        DataBinding.FieldName = 'Finalized'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
    end
    object tvHistory: TcxGridDBTableView
      OnEditing = tvHistoryEditing
      DataController.DataSource = dsHistory
      DataController.KeyFieldNames = 'ID'
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsSelection.InvertSelect = False
      OptionsView.CellAutoHeight = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmOptionsSelector.styOddRow
      object tvHistoryVersionID: TcxGridDBColumn
        DataBinding.FieldName = 'VersionID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvHistoryVersionNumber: TcxGridDBColumn
        Caption = 'Revision #'
        DataBinding.FieldName = 'VersionNumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvHistoryProposalRevisionStatus: TcxGridDBColumn
        Caption = 'Proposal Revision Status'
        DataBinding.FieldName = 'ProposalRevisionStatus'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 190
      end
      object tvHistoryProposalRevisionStatusDate: TcxGridDBColumn
        Caption = 'Proposal Revision Status Date'
        DataBinding.FieldName = 'LoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        HeaderAlignmentHorz = taCenter
        Width = 105
      end
      object tvHistoryComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 727
      end
    end
    object lvVersions: TcxGridLevel
      Caption = 'Selector Versions'
      GridView = tvVersions
    end
    object lvHistory: TcxGridLevel
      Caption = 'Revision History'
      GridView = tvHistory
    end
  end
  object dsVersions: TDataSource
    DataSet = qryVersions
    Left = 176
    Top = 72
  end
  object datNewVersion: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      'DECLARE @NEWID INT'
      'DECLARE @NEXTVERSIONUMBER INT = 0'
      ''
      'SELECT @NEXTVERSIONUMBER ='
      #9'CASE '
      #9#9'WHEN MAX(VersionNumber) IS NULL THEN 0  '
      #9'ELSE MAX(VersionNumber) + 1'
      #9'END'
      
        'FROM CompanyOptions.dbo.LotSelectionVersions WHERE JobID = @JOBI' +
        'D'
      ''
      
        'INSERT INTO CompanyOptions.dbo.LotSelectionVersions (JobID, Vers' +
        'ionNumber, LoginDate, LoginBy, VersionStatusID, RevisionStatus, ' +
        'RevisionStatusDate)'
      
        #9'VALUES (@JOBID, @NEXTVERSIONUMBER,GETDATE(), @USERID, 1, '#39'Activ' +
        'e'#39',GETDATE())'
      ''
      'SET @NEWID = @@IDENTITY'
      ''
      'SELECT @NEWID AS VersionID')
    Left = 72
    Top = 176
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object datFinalVersion: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @VERSIONID INT = :VersionID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      ''
      'UPDATE CompanyOptions.dbo.LotSelectionVersions'
      #9'SET FinalVersionDate = GETDATE(), FinalVersionBy = @USERID'
      'WHERE JobID = @JOBID AND ID = @VERSIONID '
      ''
      'UPDATE mpcs.dbo.PCProductionData '
      
        #9'SET AllSelectionsCompleteDate = GETDATE(), AllSelectionsComplet' +
        'eBy = @USERID'
      'WHERE JobID = @JOBID'
      ''
      
        'SELECT @JOBID As JobID, @VERSIONID AS VersionID, @USERID AS User' +
        'ID')
    Left = 72
    Top = 240
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'VERSIONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryVersions: TFDQuery
    AfterOpen = qryVersionsAfterOpen
    Connection = dmOptionsSelector.conMPCS
    SQL.Strings = (
      'SELECT V.ID AS VersionID'
      #9',V.JobID'
      #9',V.VersionNumber'
      #9',V.VersionStatusID'
      #9',S.Description AS ProposalRevisionStatus'
      #9',FORMAT(FL.LoggedDate,'#39'MM/dd/yy'#39') AS ProposalRevisionStatusDate'
      #9',FL.Comments'
      #9',FORMAT(V.FinalVersionDate,'#39'MM/dd/yy'#39') AS FinalVersionDate'
      #9',V.FinalVersionBy'
      #9',FORMAT(V.LoginDate,'#39'MM/dd/yy'#39') AS LoginDate'
      #9',V.LoginBy'
      #9',(SELECT COUNT(PO.ID) '
      #9'  FROM mpcs.dbo.PCJobData JD'
      
        #9#9'INNER JOIN CompanyOptions.dbo.ProjectOptions PO ON PO.ProjectI' +
        'D = JD.ProjectID '
      #9'  WHERE JD.ID = V.JobID) AS ProjectOptions'
      #9',(SELECT COUNT(LO.JobID) '
      #9'  FROM CompanyOptions.dbo.LotOptions LO'
      #9'  WHERE LO.JobID = V.JobID) AS LotOptions'
      #9',JD.pd_MeetingRequiredBox AS MeetingRequiredBox'
      #9',Finalized'
      ' '#9',TUA.UpgradeAmount'
      #9',TUA.ContractAmount'
      'FROM CompanyOptions.dbo.LotSelectionVersions V'
      
        #9'INNER JOIN (SELECT ID, pd_MeetingRequiredBox FROM mpcs.dbo.PCJo' +
        'bData) JD ON JD.ID = V.JobID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.LotVersionStatus S ON S.ID =' +
        ' V.VersionStatusID'
      #9'LEFT OUTER JOIN ('
      
        #9#9'SELECT JobID,CASE WHEN MAX(FinalVersionDate) IS NULL THEN '#39'No'#39 +
        ' ELSE '#39'Yes'#39' END AS Finalized'
      #9#9'FROM CompanyOptions.dbo.LotSelectionVersions'
      #9#9'GROUP BY JobID) F ON F.JobID = V.JobID'
      #9'LEFT OUTER JOIN ('
      #9#9'SELECT JobID'
      #9#9#9',VersionID'
      #9#9#9',LoggedBy'
      #9#9#9',LoggedDate'
      #9#9#9',Comments'
      #9#9'FROM CompanyOptions.dbo.ChangeLog_VersionStatus AS LF1'
      #9#9'WHERE (ID = (SELECT MAX(ID) AS MaxID'
      #9#9#9#9#9' FROM CompanyOptions.dbo.ChangeLog_VersionStatus AS LF2'
      
        #9#9#9#9#9' WHERE (LF2.JobID = LF1.JobID AND LF2.VersionID = LF1.Versi' +
        'onID)'
      #9#9#9#9#9' GROUP BY LF2.JobID, LF2.VersionID))'
      #9#9') AS FL ON FL.JobID = V.JobID AND FL.VersionID = V.ID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.vTotals TUA ON TUA.JobID = V' +
        '.JobID AND TUA.VersionID = V.ID'
      'WHERE V.JobID = :JobID')
    Left = 144
    Top = 72
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 407037
      end>
  end
  object qryJobInfo: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT  = :JobID'
      'SELECT '
      #9' PD.JobID'
      #9',JD.JobNum'
      #9',C.Name AS Builder'
      #9',JD.Job_Name'
      #9',ISNULL(JD.pd_MeetingRequiredBox,0) AS MeetingRequiredBox'
      'FROM mpcs.dbo.PCProductionData PD'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part, Job_Name, ContractorID, pd' +
        '_MeetingRequiredBox FROM PCJobData) JD ON JD.ID = PD.JobID'
      #9'LEFT OUTER JOIN mpcs.dbo.ProjectPlans PP ON PP.ID = PD.PlanID'
      #9'LEFt OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      'WHERE PD.JobID = @JOBID')
    Left = 440
    Top = 296
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 472
    Top = 296
  end
  object cxEditRepository1: TcxEditRepository
    Left = 288
    Top = 216
    PixelsPerInch = 96
    object btnFinalYes: TcxEditRepositoryButtonItem
      Properties.Alignment.Horz = taCenter
      Properties.Buttons = <
        item
          Caption = 'Finalize'
          Default = True
          Kind = bkText
        end>
      Properties.ViewStyle = vsButtonsAutoWidth
    end
    object btnFinalNo: TcxEditRepositoryButtonItem
      Properties.Alignment.Horz = taCenter
      Properties.Buttons = <
        item
          Caption = 'Finalize'
          Default = True
          Enabled = False
          Kind = bkText
        end>
      Properties.ViewStyle = vsButtonsAutoWidth
    end
  end
  object qryRevisionStatus: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM CompanyOptions.dbo.vRevisionStatus '
      'WHERE JobID = :JobID')
    Left = 192
    Top = 264
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object pmPORequest: TPopupMenu
    Left = 600
    Top = 224
    object PORequest1: TMenuItem
      Caption = 'PO Request'
      OnClick = PORequest1Click
    end
  end
  object qryHistory: TFDQuery
    AfterOpen = qryHistoryAfterOpen
    Connection = dmOptionsSelector.conMPCS
    SQL.Strings = (
      'SELECT CL.*'
      #9',V.VersionNumber'
      #9',S.Description AS ProposalRevisionStatus'
      'FROM CompanyOptions.dbo.ChangeLog_VersionStatus CL'
      
        #9'INNER JOIN CompanyOptions.dbo.LotSelectionVersions V ON V.ID = ' +
        'CL.VersionID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.LotVersionStatus S ON S.ID =' +
        ' CL.StatusID'
      'WHERE CL.JobID = :JobID')
    Left = 448
    Top = 136
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 415316
      end>
  end
  object dsHistory: TDataSource
    DataSet = qryHistory
    Left = 520
    Top = 136
  end
  object updBuyerCancelled: TFDCommand
    Connection = dmOptionsSelector.conMPCS
    CommandText.Strings = (
      'DECLARE @JOBID INT = :JobID'
      
        'UPDATE CompanyOptions.dbo.LotOptions SET JobID = JobID * -1 WHER' +
        'E JobID = @JOBID'
      
        'UPDATE CompanyOptions.dbo.LotSelectionVersions SET JobID = JobID' +
        ' * -1 WHERE JobID = @JOBID'
      
        'UPDATE CompanyOptions.dbo.LotFinishChoices1 SET JobID = JobID * ' +
        '-1 WHERE JobID = @JOBID'
      
        'UPDATE CompanyOptions.dbo.LotFinishChoices2 SET JobID = JobID * ' +
        '-1 WHERE JobID = @JOBID'
      
        'UPDATE CompanyOptions.dbo.LotHardwareChoices1 SET JobID = JobID ' +
        '* -1 WHERE JobID = @JOBID'
      
        'UPDATE CompanyOptions.dbo.LotHardwareChoices2 SET JobID = JobID ' +
        '* -1 WHERE JobID = @JOBID'
      
        'UPDATE CompanyOptions.dbo.LotMainCategoryComplete SET JobID = Jo' +
        'bID * -1 WHERE JobID = @JOBID')
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 672
    Top = 152
  end
  object datChangeLog: TFDQuery
    OnNewRecord = datChangeLogNewRecord
    Connection = dmOptionsSelector.conMPCS
    SQL.Strings = (
      'SELECT ID'
      #9',JobID'
      #9',VersionID'
      #9',StatusID'
      #9',LoggedBy'
      #9',LoggedDate'
      #9',Comments'
      'FROM CompanyOptions.dbo.ChangeLog_VersionStatus'
      'WHERE ID = 0')
    Left = 75
    Top = 304
  end
end
