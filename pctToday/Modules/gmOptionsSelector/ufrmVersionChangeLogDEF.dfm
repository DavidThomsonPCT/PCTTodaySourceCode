object frmVersionChangeLogDEF: TfrmVersionChangeLogDEF
  Left = 0
  Top = 0
  Caption = 'Status Change Comments'
  ClientHeight = 310
  ClientWidth = 495
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 495
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 86
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmOptionsSelector.ButtonImageList
      TabOrder = 0
      object btnNewVersion: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton1: TToolButton
        Left = 39
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
        Style = tbsCheck
      end
    end
  end
  object mComments: TcxDBMemo
    Left = 0
    Top = 41
    Align = alClient
    DataBinding.DataField = 'Comments'
    DataBinding.DataSource = dsChangeLog
    TabOrder = 1
    Height = 269
    Width = 495
  end
  object ActionList1: TActionList
    Images = dmOptionsSelector.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 72
    Top = 80
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'acCancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
  end
  object dsChangeLog: TDataSource
    DataSet = datChangeLog
    OnUpdateData = dsChangeLogUpdateData
    Left = 272
    Top = 80
  end
  object datChangeLog: TFDQuery
    BeforePost = datChangeLogBeforePost
    AfterPost = datChangeLogAfterPost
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
    Left = 243
    Top = 80
  end
  object qryGetStatusID: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    SQL.Strings = (
      'SELECT ID'
      #9',Description'
      'FROM CompanyOptions.dbo.LotVersionStatus'
      'WHERE Description = :Description')
    Left = 72
    Top = 136
    ParamData = <
      item
        Name = 'DESCRIPTION'
        DataType = ftString
        ParamType = ptInput
        Value = 'Active'
      end>
  end
  object updLotSelectionVersions: TFDCommand
    Connection = dmOptionsSelector.conMPCS
    CommandText.Strings = (
      'DECLARE @STATUS VARCHAR(150)'
      'DECLARE @VERSIONSTATUSID INT = :VersionStatusID'
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @VERSIONID INT = :VersionID'
      ''
      
        'SET @STATUS = (SELECT Description FROM CompanyOptions.dbo.LotVer' +
        'sionStatus WHERE ID = @VERSIONSTATUSID)'
      ''
      'UPDATE CompanyOptions.dbo.LotSelectionVersions '
      #9'SET VersionStatusID = @VERSIONSTATUSID '
      #9#9',RevisionStatus = @STATUS'
      #9#9',RevisionStatusDate = GETDATE()'
      'WHERE JobID = @JOBID AND ID = @VERSIONID')
    ParamData = <
      item
        Name = 'VERSIONSTATUSID'
        DataType = ftInteger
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
        Name = 'VERSIONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 72
    Top = 192
  end
  object datCopyVersion: TFDQuery
    AfterPost = datCopyVersionAfterPost
    Connection = dmOptionsSelector.conMPCS
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @VERSIONID INT = :VersionID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      'DECLARE @NEWID INT'
      ''
      'BEGIN TRANSACTION;'
      ''
      #9'-- Get Current Version Number'
      #9'DECLARE @CURRENTVERSION INT'
      
        #9'SET @CURRENTVERSION = (SELECT MAX(VersionNumber) FROM CompanyOp' +
        'tions.dbo.LotSelectionVersions WHERE JobID = @JOBID)'
      ''
      #9'-- Get Next Version Number'
      #9'DECLARE @NEXTVERSION INT'
      #9'SET @NEXTVERSION = ISNULL(@CURRENTVERSION,0) + 1'
      ''
      #9'-- Create New Version'
      
        #9'INSERT INTO CompanyOptions.dbo.LotSelectionVersions (JobID, Ver' +
        'sionNumber, LoginBy, LoginDate, VersionStatusID)'
      #9'VALUES (@JOBID, @NEXTVERSION, @USERID, GETDATE(), 1)'
      ''
      #9'SET @NEWID = @@IDENTITY'
      ''
      #9'INSERT INTO CompanyOptions.dbo.LotFinishChoices1'
      #9'SELECT JobID'
      #9#9',@NEWID AS VersionID'
      #9#9',ProjectOptionsID'
      #9#9',WoodTypeID'
      #9#9',FinishID'
      #9'FROM CompanyOptions.dbo.LotFinishChoices1'
      #9'WHERE JobID = @JOBID AND VersionID = @VERSIONID'
      ''
      #9'INSERT INTO CompanyOptions.dbo.LotFinishChoices2'
      #9'SELECT JobID'
      #9#9',@NEWID AS VersionID'
      #9#9',ProjectOptionsID'
      #9#9',DoorStyleID'
      #9'FROM CompanyOptions.dbo.LotFinishChoices2'
      #9'WHERE JobID = @JOBID AND VersionID = @VERSIONID'
      ''
      #9'INSERT INTO CompanyOptions.dbo.LotHardwareChoices1'
      #9'SELECT '
      #9#9' JobID'
      #9#9',@NEWID AS VersionID'
      #9#9',ProjectOptionsID'
      #9#9',StyleID'
      #9#9',SizeID'
      #9#9',CenterID'
      #9'FROM CompanyOptions.dbo.LotHardwareChoices1'
      #9'WHERE JobID = @JOBID AND VersionID = @VERSIONID'
      ''
      #9'INSERT INTO CompanyOptions.dbo.LotHardwareChoices2'
      #9'SELECT JobID'
      #9#9',@NEWID AS VersionID'
      #9#9',ProjectOptionsID'
      #9#9',FinishID'
      #9'FROM CompanyOptions.dbo.LotHardwareChoices2'
      #9'WHERE JobID = @JOBID AND VersionID = @VERSIONID'
      ''
      #9'INSERT INTO CompanyOptions.dbo.LotOptions'
      #9'SELECT JobID'
      #9#9',ProjectOptionsPricingProgramID'
      #9#9',PlanID'
      #9#9',ProjectOptionsID'
      #9#9',@NEWID AS VersionID'
      #9#9',LocationID'
      #9#9',Qty'
      #9#9',Price'
      #9#9',BuilderPrice'
      #9#9',RetailPrice'
      #9#9',Comments'
      #9'FROM [CompanyOptions].[dbo].[LotOptions]'
      #9'WHERE JobID = @JOBID AND VersionID = @VERSIONID'
      ''
      #9'-- Create ChangeLog'
      #9'INSERT INTO CompanyOptions.dbo.ChangeLog_VersionStatus VALUES'
      #9#9'(@JOBID, @NEWID, 1, @USERID, GETDATE(), '#39'New Copy'#39')'
      ''
      #9'UPDATE CompanyOptions.dbo.LotSelectionVersions '
      #9#9'SET VersionStatusID = 1 '
      #9#9#9',RevisionStatus = '#39'Active'#39
      #9#9#9',RevisionStatusDate = GETDATE()'
      #9'WHERE JobID = @JOBID AND ID = @NEWID'
      ''
      #9'SELECT @NEWID AS NewID'
      ''
      'IF @@ERROR <>0'
      'BEGIN'
      '   ROLLBACK TRANSACTION;'
      '   SELECT 0 AS VersionID'
      'END'
      'ELSE'
      'BEGIN'
      '   COMMIT TRANSACTION;'
      '   SELECT @NEWID AS VersionID'
      'END'
      '')
    Left = 256
    Top = 144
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
        DataType = ftInteger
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
      'DECLARE @STATUS VARCHAR(50) = :Status'
      ''
      'IF @STATUS = '#39'Cancelled'#39
      'BEGIN'
      #9'UPDATE CompanyOptions.dbo.LotSelectionVersions'
      #9#9'SET FinalVersionDate = NULL, FinalVersionBy = NULL'
      #9'WHERE JobID = @JOBID AND ID = @VERSIONID '
      ''
      #9'UPDATE mpcs.dbo.PCProductionData '
      
        #9#9'SET AllSelectionsCompleteDate = NULL, AllSelectionsCompleteBy ' +
        '= NULL'
      #9'WHERE JobID = @JOBID'
      'END'
      'ELSE'
      'BEGIN'
      #9'UPDATE CompanyOptions.dbo.LotSelectionVersions'
      #9#9'SET FinalVersionDate = GETDATE(), FinalVersionBy = @USERID'
      #9'WHERE JobID = @JOBID AND ID = @VERSIONID '
      ''
      #9'UPDATE mpcs.dbo.PCProductionData '
      
        #9#9'SET AllSelectionsCompleteDate = GETDATE(), AllSelectionsComple' +
        'teBy = @USERID'
      #9'WHERE JobID = @JOBID'
      'END'
      ''
      ''
      
        'SELECT @JOBID As JobID, @VERSIONID AS VersionID, @USERID AS User' +
        'ID')
    Left = 256
    Top = 200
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
      end
      item
        Name = 'STATUS'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end
