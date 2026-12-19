object frmLotSelectionVersionsOld: TfrmLotSelectionVersionsOld
  Left = 0
  Top = 0
  Caption = 'Select Version'
  ClientHeight = 330
  ClientWidth = 1170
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
    Width = 1170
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
      object btnNewVersion: TToolButton
        Left = 0
        Top = 0
        Caption = 'btnNewVersion'
        ImageIndex = 2
        OnClick = btnNewVersionClick
      end
      object btnSave: TToolButton
        Left = 39
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 78
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 117
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 125
        Top = 0
        ImageIndex = 12
        Style = tbsCheck
        OnClick = btnAdminClick
      end
      object ToolButton2: TToolButton
        Left = 164
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 13
        Style = tbsSeparator
      end
      object btnRefresh: TPCTRefreshButton
        Left = 172
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'btnRefresh'
        ParentShowHint = False
        ShowHint = True
        GridLink = grdVersions
      end
    end
    object cxLabel1: TcxLabel
      Left = 220
      Top = 11
      Caption = 'Builder'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 261
    end
    object edtBuilder: TcxDBTextEdit
      Left = 267
      Top = 10
      DataBinding.DataField = 'Builder'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 300
    end
    object cxLabel2: TcxLabel
      Left = 583
      Top = 11
      Caption = 'Job Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 640
    end
    object edtJobName: TcxDBTextEdit
      Left = 646
      Top = 10
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 300
    end
    object cxLabel3: TcxLabel
      Left = 963
      Top = 11
      Caption = 'Job #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 5
      AnchorX = 995
    end
    object edtJobNum: TcxDBTextEdit
      Left = 1001
      Top = 10
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 73
    end
  end
  object grdVersions: TcxGrid
    Left = 0
    Top = 41
    Width = 1170
    Height = 289
    Align = alClient
    TabOrder = 1
    object tvVersions: TcxGridDBTableView
      OnDblClick = tvVersionsDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvVersionsEditing
      DataController.DataSource = dsVersions
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsSelection.InvertSelect = False
      OptionsView.ShowEditButtons = gsebAlways
      OptionsView.CellAutoHeight = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmOptionsSelector.styOddRow
      object tvVersionsID: TcxGridDBColumn
        Caption = 'Version ID'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvVersionsVersionNumber: TcxGridDBColumn
        Caption = 'Proposal Rev #'
        DataBinding.FieldName = 'VersionNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvVersionsJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvVersionsDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvVersionsRevisionStatus: TcxGridDBColumn
        Caption = 'Proposal Rev. Status'
        DataBinding.FieldName = 'RevisionStatus'
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.Items.Strings = (
          'Active'
          'Submitted'
          'Approved'
          'Cancelled')
        Properties.OnEditValueChanged = tvVersionsRevisionStatusPropertiesEditValueChanged
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvVersionsRevisionStatusStylesGetContentStyle
        Width = 110
      end
      object tvVersionsRevisionStatusDate: TcxGridDBColumn
        Caption = 'Proposal Rev. StatusDate'
        DataBinding.FieldName = 'RevisionStatusDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvVersionsLoginDate: TcxGridDBColumn
        Caption = 'Login Date'
        DataBinding.FieldName = 'LoginDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvVersionsLoginBy: TcxGridDBColumn
        Caption = 'Login By'
        DataBinding.FieldName = 'LoginBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvVersionsLastUpdatedDate: TcxGridDBColumn
        Caption = 'Last Updated Date'
        DataBinding.FieldName = 'LastUpdatedDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvVersionsLastUpdateBy: TcxGridDBColumn
        Caption = 'Last Update By'
        DataBinding.FieldName = 'LastUpdateBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvVersionsLastUpdateComments: TcxGridDBColumn
        Caption = 'Last Update Comments'
        DataBinding.FieldName = 'LastUpdateComments'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvVersionsFinalVersionDate: TcxGridDBColumn
        Caption = 'Final Rev # Date'
        DataBinding.FieldName = 'FinalVersionDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvVersionsFinalVersionBy: TcxGridDBColumn
        Caption = 'Final Rev # By'
        DataBinding.FieldName = 'FinalVersionBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvVersionCurrentAmount: TcxGridDBColumn
        Caption = 'Proposal Current Amount'
        DataBinding.FieldName = 'CurrentAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 98
      end
      object tvVersionsProjectOptions: TcxGridDBColumn
        Caption = '# of Project Options'
        DataBinding.FieldName = 'ProjectOptions'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvVersionsEdit: TcxGridDBColumn
        Caption = 'Open Edit'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Buttons = <
          item
            Caption = 'Edit'
            Default = True
            Kind = bkText
          end>
        Properties.ViewStyle = vsButtonsAutoWidth
        OnGetProperties = tvVersionsEditGetProperties
        HeaderAlignmentHorz = taCenter
      end
      object tvVersionsNew: TcxGridDBColumn
        Caption = 'Open Copy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Buttons = <
          item
            Caption = 'New'
            Default = True
            Kind = bkText
          end>
        Properties.ViewStyle = vsButtonsAutoWidth
        OnGetProperties = tvVersionsNewGetProperties
        HeaderAlignmentHorz = taCenter
      end
      object tvVersionsFinal: TcxGridDBColumn
        Caption = 'Final'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Buttons = <
          item
            Caption = 'Final'
            Default = True
            Kind = bkText
          end>
        Properties.ViewStyle = vsButtonsAutoWidth
        OnGetProperties = tvVersionsFinalGetProperties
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
    object lvVersions: TcxGridLevel
      GridView = tvVersions
    end
  end
  object dsVersions: TDataSource
    DataSet = datVersions
    Left = 104
    Top = 240
  end
  object cmdCopyVersion: TFDCommand
    Connection = dmOptionsSelector.conMPCS
    CommandText.Strings = (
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
        'sionNumber, LoginBy, LoginDate)'
      #9'VALUES (@JOBID, @NEXTVERSION, @USERID, GETDATE())'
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
      #9#9',Comments'
      #9'FROM [CompanyOptions].[dbo].[LotOptions]'
      #9'WHERE JobID = @JOBID AND VersionID = @VERSIONID'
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
      ''
      '')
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
    Left = 72
    Top = 160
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
        'ionNumber, LoginDate, LoginBy)'
      #9'VALUES (@JOBID, @NEXTVERSIONUMBER,GETDATE(), @USERID)'
      ''
      'SET @NEWID = @@IDENTITY'
      ''
      'SELECT @NEWID AS VersionID')
    Left = 216
    Top = 168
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
  object datCopyVersion: TFDQuery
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
        'sionNumber, LoginBy, LoginDate)'
      #9'VALUES (@JOBID, @NEXTVERSION, @USERID, GETDATE())'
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
      #9#9',Comments'
      #9'FROM [CompanyOptions].[dbo].[LotOptions]'
      #9'WHERE JobID = @JOBID AND VersionID = @VERSIONID'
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
      ''
      '')
    Left = 216
    Top = 128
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
    Left = 216
    Top = 224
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
  object cxEditRepository1: TcxEditRepository
    Left = 496
    Top = 184
    PixelsPerInch = 96
    object btnEditYes: TcxEditRepositoryButtonItem
      Properties.Alignment.Horz = taCenter
      Properties.Buttons = <
        item
          Caption = 'Edit'
          Default = True
          Kind = bkText
        end>
      Properties.ViewStyle = vsButtonsAutoWidth
      Properties.OnButtonClick = btnEditYesPropertiesButtonClick
    end
    object btnEditNo: TcxEditRepositoryButtonItem
      Properties.Alignment.Horz = taCenter
      Properties.Buttons = <
        item
          Caption = 'Edit'
          Default = True
          Enabled = False
          Kind = bkText
        end>
      Properties.ViewStyle = vsButtonsAutoWidth
    end
    object btnCopyYes: TcxEditRepositoryButtonItem
      Properties.Alignment.Horz = taCenter
      Properties.Buttons = <
        item
          Caption = 'Copy'
          Default = True
          Kind = bkText
        end>
      Properties.ViewStyle = vsButtonsAutoWidth
      Properties.OnButtonClick = btnOpenCopyYesPropertiesButtonClick
    end
    object btnCopyNo: TcxEditRepositoryButtonItem
      Properties.Alignment.Horz = taCenter
      Properties.Buttons = <
        item
          Caption = 'Copy'
          Default = True
          Enabled = False
          Kind = bkText
        end>
      Properties.ViewStyle = vsButtonsAutoWidth
    end
    object btnFinalYes: TcxEditRepositoryButtonItem
      Properties.Alignment.Horz = taCenter
      Properties.Buttons = <
        item
          Caption = 'Finalize'
          Default = True
          Kind = bkText
        end>
      Properties.ViewStyle = vsButtonsAutoWidth
      Properties.OnButtonClick = btnFinalYesPropertiesButtonClick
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
  object ActionList1: TActionList
    Images = dmOptionsSelector.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 336
    Top = 120
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
  end
  object datVersions: TFDQuery
    AfterOpen = datVersionsAfterOpen
    Connection = dmOptionsSelector.conMPCS
    SQL.Strings = (
      'SELECT V.*'
      #9',F.Finalized'
      #9',(SELECT COUNT(PO.ID) '
      #9'  FROM mpcs.dbo.PCJobData JD'
      
        #9#9'INNER JOIN CompanyOptions.dbo.ProjectOptions PO ON PO.ProjectI' +
        'D = JD.ProjectID '
      #9'  WHERE JD.ID = V.JobID) AS ProjectOptions'
      'FROM CompanyOptions.dbo.LotSelectionVersions V'
      #9'LEFT OUTER JOIN ('
      
        #9#9'SELECT JobID,CASE WHEN MAX(FinalVersionDate) IS NULL THEN '#39'No'#39 +
        ' ELSE '#39'Yes'#39' END AS Finalized'
      #9#9'FROM CompanyOptions.dbo.LotSelectionVersions'
      #9#9'GROUP BY JobID) F ON F.JobID = V.JobID'
      'WHERE V.JobID = :JobID')
    Left = 64
    Top = 240
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object datVersionsID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datVersionsJobID: TIntegerField
      FieldName = 'JobID'
      Origin = 'JobID'
    end
    object datVersionsVersionNumber: TIntegerField
      FieldName = 'VersionNumber'
      Origin = 'VersionNumber'
    end
    object datVersionsDescription: TStringField
      FieldName = 'Description'
      Origin = 'Description'
      Size = 250
    end
    object datVersionsLoginDate: TSQLTimeStampField
      FieldName = 'LoginDate'
      Origin = 'LoginDate'
    end
    object datVersionsLoginBy: TStringField
      FieldName = 'LoginBy'
      Origin = 'LoginBy'
      Size = 50
    end
    object datVersionsLastUpdatedDate: TSQLTimeStampField
      FieldName = 'LastUpdatedDate'
      Origin = 'LastUpdatedDate'
    end
    object datVersionsLastUpdateBy: TStringField
      FieldName = 'LastUpdateBy'
      Origin = 'LastUpdateBy'
      Size = 50
    end
    object datVersionsFinalVersionDate: TSQLTimeStampField
      FieldName = 'FinalVersionDate'
      Origin = 'FinalVersionDate'
    end
    object datVersionsFinalVersionBy: TStringField
      FieldName = 'FinalVersionBy'
      Origin = 'FinalVersionBy'
      Size = 50
    end
    object datVersionsLastUpdateComments: TStringField
      FieldName = 'LastUpdateComments'
      Origin = 'LastUpdateComments'
      Size = 1000
    end
    object datVersionsRevisionStatus: TStringField
      FieldName = 'RevisionStatus'
      Origin = 'RevisionStatus'
      Size = 50
    end
    object datVersionsRevisionStatusDate: TSQLTimeStampField
      FieldName = 'RevisionStatusDate'
      Origin = 'RevisionStatusDate'
    end
    object datVersionsFinalized: TStringField
      FieldName = 'Finalized'
      Origin = 'Finalized'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
    object datVersionsProjectOptions: TIntegerField
      FieldName = 'ProjectOptions'
      Origin = 'ProjectOptions'
      ReadOnly = True
    end
    object datVersionsCurrentAmount: TCurrencyField
      FieldKind = fkLookup
      FieldName = 'CurrentAmount'
      LookupDataSet = qryCurrentAmount
      LookupKeyFields = 'VersionID'
      LookupResultField = 'CurrentAmount'
      KeyFields = 'ID'
      Lookup = True
    end
  end
  object qryJobInfo: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT  = :JobID'
      ''
      'SELECT '
      #9' PD.JobID'
      #9',JD.JobNum'
      #9',C.Name AS Builder'
      #9',JD.Job_Name'
      'FROM mpcs.dbo.PCProductionData PD'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part, Job_Name, ContractorID FRO' +
        'M PCJobData) JD ON JD.ID = PD.JobID'
      #9'LEFT OUTER JOIN mpcs.dbo.ProjectPlans PP ON PP.ID = PD.PlanID'
      #9'LEFt OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      'WHERE PD.JobID = @JOBID')
    Left = 680
    Top = 168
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
    Left = 680
    Top = 224
  end
  object qryCurrentAmount: TFDQuery
    Connection = dmOptionsSelector.conMPCS
    SQL.Strings = (
      'DECLARE @JOBID INT  = :JobID'
      ''
      
        'SELECT LO.JobID, LO.VersionID, SUM(CEILING((LO.Price * ISNULL(LO' +
        '.Qty,1)) + ((LO.Price * ISNULL(LO.Qty,1)) * (P.MarkUp / 100)))) ' +
        'AS CurrentAmount'
      'FROM CompanyOptions.dbo.LotOptions LO'
      
        #9'INNER JOIN CompanyOptions.dbo.ProjectOptions PO ON PO.ID = LO.P' +
        'rojectOptionsID'
      
        #9'INNER JOIN CompanyOptions.dbo.BuilderOptions BO ON BO.ID = PO.B' +
        'uilderOptionsID'
      #9'INNER JOIN CompanyOptions.dbo.Options O ON O.ID = BO.OptionID'
      
        #9'INNER JOIN CompanyOptions.dbo.OptionsAllCategories AC ON AC.ID ' +
        '= O.CategoriesID'
      #9'INNER JOIN mpcs.dbo.ProductProjects P ON P.ID = PO.ProjectID'
      'WHERE LO.JobID = @JOBID AND AC.MainCategoryID <> 1'
      'GROUP BY '
      #9'LO.JobID'
      #9',LO.VersionID')
    Left = 784
    Top = 168
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsCurrentAmount: TDataSource
    DataSet = qryCurrentAmount
    Left = 784
    Top = 224
  end
end