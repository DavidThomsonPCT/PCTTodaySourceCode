object frmDocumentApproval: TfrmDocumentApproval
  Left = 0
  Top = 0
  Caption = 'Document Approval'
  ClientHeight = 784
  ClientWidth = 1655
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 1655
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 288
      Height = 39
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Images = dmWorkFlows.ButtonImageList
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 41
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 82
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 14
        Style = tbsSeparator
      end
      object btnRefreshGrid: TPCTRefreshButton
        Left = 90
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdApproval
      end
      object btnResetGrid: TPCTResetGrid
        Left = 131
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdApproval
      end
      object ToolButton2: TToolButton
        Left = 172
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 180
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdApproval
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 221
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdApproval
      end
    end
  end
  object grdApproval: TcxGrid
    Left = 0
    Top = 41
    Width = 1655
    Height = 743
    Align = alClient
    TabOrder = 1
    object tvApproval: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvApprovalEditing
      DataController.DataSource = dsApproval
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'UniqueID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvApprovalWorkFlowName
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvApprovalWorkFlowName
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmWorkFlows.styOddRow
      OnCustomDrawColumnHeader = tvApprovalCustomDrawColumnHeader
      object tvApprovalApprovalID: TcxGridDBColumn
        Caption = 'Approval ID'
        DataBinding.FieldName = 'ApprovalID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvApprovalWorkFlowID: TcxGridDBColumn
        Caption = 'Work flow ID '
        DataBinding.FieldName = 'WorkFlowID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvApprovalSOPID: TcxGridDBColumn
        Caption = 'SOP ID'
        DataBinding.FieldName = 'SOPID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvApprovalWorkFlowStepID: TcxGridDBColumn
        Caption = 'Workflow Step ID'
        DataBinding.FieldName = 'WorkFlowStepID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvApprovalWorkFlowName: TcxGridDBColumn
        Caption = 'Workflow'
        DataBinding.FieldName = 'WorkFlowName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 175
      end
      object tvApprovalStepName: TcxGridDBColumn
        Caption = 'Workflow Step'
        DataBinding.FieldName = 'StepName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 175
      end
      object tvApprovalSOPName: TcxGridDBColumn
        Caption = 'SOP Name'
        DataBinding.FieldName = 'SOPName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 175
      end
      object tvApprovalApprovalType: TcxGridDBColumn
        Caption = 'Type'
        DataBinding.FieldName = 'ApprovalType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvApprovalDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvApprovalDocument: TcxGridDBColumn
        Caption = 'Link'
        DataBinding.FieldName = 'Document'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        Properties.OnStartClick = tvApprovalDocumentPropertiesStartClick
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvApprovalSubmissionDate: TcxGridDBColumn
        Caption = 'Submission Date'
        DataBinding.FieldName = 'SubmissionDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvApprovalSubmissionBy: TcxGridDBColumn
        Caption = 'Submission By'
        DataBinding.FieldName = 'SubmissionBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvApprovalApprovalDate: TcxGridDBColumn
        Caption = 'Denied Date'
        DataBinding.FieldName = 'DeniedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvApprovalApprovalBy: TcxGridDBColumn
        Caption = 'Denied By'
        DataBinding.FieldName = 'DeniedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvApprovalPublishedDate: TcxGridDBColumn
        Caption = 'Published Date'
        DataBinding.FieldName = 'PublishedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvApprovalPublishedBy: TcxGridDBColumn
        Caption = 'Published By'
        DataBinding.FieldName = 'PublishedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvApprovalDiscontinuedDate: TcxGridDBColumn
        Caption = 'Discontinued Date'
        DataBinding.FieldName = 'DiscontinuedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 70
      end
      object tvApprovalDataPublishedDate: TcxGridDBColumn
        Caption = 'Published Date'
        DataBinding.FieldName = 'DataPublishedDate'
        DataBinding.IsNullValueType = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 70
      end
      object tvApprovalUniqueID: TcxGridDBColumn
        Caption = 'Unique ID'
        DataBinding.FieldName = 'UniqueID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvApprovalPublishedDenied: TcxGridDBColumn
        Caption = 'Publish Status'
        DataBinding.FieldName = 'PublishedDenied'
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Published'
          'Denied')
        HeaderAlignmentHorz = taCenter
        Width = 78
      end
      object tvApprovalChanged: TcxGridDBColumn
        DataBinding.FieldName = 'Changed'
        HeaderAlignmentHorz = taCenter
        Width = 69
      end
    end
    object lvApproval: TcxGridLevel
      GridView = tvApproval
    end
  end
  object ActionList1: TActionList
    Images = dmWorkFlows.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 368
    Top = 16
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
  object qryApproval: TFDQuery
    BeforePost = qryApprovalBeforePost
    OnCalcFields = qryApprovalCalcFields
    CachedUpdates = True
    Connection = dmWorkFlows.conWorkFlows
    SQL.Strings = (
      'SELECT CAST(TG.ID AS VARCHAR(10)) + '#39'T'#39' AS UniqueID'
      #9',TG.ID AS ApprovalID'
      #9',TG.SOPID'
      #9',TG.SubmissionDate'
      #9',TG.SubmissionBy'
      #9',TG.DeniedDate'
      #9',TG.DeniedBy'
      #9',TG.PublishedDate'
      #9',TG.PublishedBy'
      #9',D.Description AS Department'
      #9',WFS.StepName'
      #9',WF.WorkFlowName'
      #9',WF.DiscontinuedDate'
      #9','#39'Training Guide'#39' AS ApprovalType'
      #9',WFS.ID AS WorkFlowStepID'
      #9',WF.ID AS WorkFlowID'
      #9',S.SOPName'
      #9',TG.[Document] AS Document'
      'FROM TrainingGuidesSubApproval TG'
      #9'LEFT OUTER JOIN SOPs S ON S.ID = TG.SOPID'
      #9'LEFT OUTER JOIN WorkFlowSteps WFS ON WFS.ID = S.WorkFlowStepID'
      
        #9'LEFT OUTER JOIN WorkFlowDepartments D ON D.ID = WFS.DepartmentI' +
        'D'
      #9'LEFT OUTER JOIN WorkFlows WF ON WF.ID = WFS.WorkFlowID'
      ''
      'UNION ALL '
      'SELECT CAST(SD.ID AS VARCHAR(10)) + '#39'S'#39' AS UniqueID'
      #9',SD.ID AS ApprovalID'
      #9',SD.SOPID'
      #9',SD.SubmissionDate'
      #9',SD.SubmissionBy'
      #9',SD.DeniedDate'
      #9',SD.DeniedBy'
      #9',SD.PublishedDate'
      #9',SD.PublishedBy'
      #9',D.Description AS Department'
      #9',WFS.StepName'
      #9',WF.WorkFlowName'
      #9',WF.DiscontinuedDate'
      #9','#39'SOP Document'#39' '
      #9',WFS.ID AS WorkFlowStepID'
      #9',WF.ID AS WorkFlowID'
      #9',S.SOPName'
      #9',SD.[Document]'
      'FROM SOPDocSubApproval SD'
      #9'LEFT OUTER JOIN SOPs S ON S.ID = SD.SOPID'
      #9'LEFT OUTER JOIN WorkFlowSteps WFS ON WFS.ID = S.WorkFlowStepID'
      
        #9'LEFT OUTER JOIN WorkFlowDepartments D ON D.ID = WFS.DepartmentI' +
        'D'
      #9'LEFT OUTER JOIN WorkFlows WF ON WF.ID = WFS.WorkFlowID'
      '')
    Left = 80
    Top = 136
    object qryApprovalUniqueID: TStringField
      FieldName = 'UniqueID'
      KeyFields = 'UniqueID'
      Origin = 'UniqueID'
      ProviderFlags = []
      ReadOnly = True
      Size = 11
    end
    object qryApprovalApprovalID: TIntegerField
      FieldName = 'ApprovalID'
      Origin = 'ApprovalID'
      ReadOnly = True
      Required = True
    end
    object qryApprovalSOPID: TIntegerField
      FieldName = 'SOPID'
      Origin = 'SOPID'
      ReadOnly = True
      Required = True
    end
    object qryApprovalSubmissionDate: TSQLTimeStampField
      FieldName = 'SubmissionDate'
      Origin = 'SubmissionDate'
      ReadOnly = True
    end
    object qryApprovalSubmissionBy: TStringField
      FieldName = 'SubmissionBy'
      Origin = 'SubmissionBy'
      ReadOnly = True
      Size = 50
    end
    object qryApprovalDeniedDate: TSQLTimeStampField
      FieldName = 'DeniedDate'
      Origin = 'DeniedDate'
    end
    object qryApprovalDeniedBy: TStringField
      FieldName = 'DeniedBy'
      Origin = 'DeniedBy'
      Size = 50
    end
    object qryApprovalPublishedDate: TSQLTimeStampField
      FieldName = 'PublishedDate'
      Origin = 'PublishedDate'
    end
    object qryApprovalPublishedBy: TStringField
      FieldName = 'PublishedBy'
      Origin = 'PublishedBy'
      Size = 50
    end
    object qryApprovalDepartment: TStringField
      FieldName = 'Department'
      Origin = 'Department'
      ReadOnly = True
      Size = 150
    end
    object qryApprovalStepName: TStringField
      FieldName = 'StepName'
      Origin = 'StepName'
      ReadOnly = True
      Size = 150
    end
    object qryApprovalWorkFlowName: TStringField
      FieldName = 'WorkFlowName'
      Origin = 'WorkFlowName'
      ReadOnly = True
      Size = 150
    end
    object qryApprovalDiscontinuedDate: TSQLTimeStampField
      FieldName = 'DiscontinuedDate'
      Origin = 'DiscontinuedDate'
      ReadOnly = True
    end
    object qryApprovalApprovalType: TStringField
      FieldName = 'ApprovalType'
      Origin = 'ApprovalType'
      ReadOnly = True
      Required = True
      Size = 14
    end
    object qryApprovalWorkFlowStepID: TIntegerField
      FieldName = 'WorkFlowStepID'
      Origin = 'WorkFlowStepID'
      ReadOnly = True
    end
    object qryApprovalWorkFlowID: TIntegerField
      FieldName = 'WorkFlowID'
      Origin = 'WorkFlowID'
      ReadOnly = True
    end
    object qryApprovalSOPName: TStringField
      FieldName = 'SOPName'
      Origin = 'SOPName'
      ReadOnly = True
      Size = 150
    end
    object qryApprovalDocument: TStringField
      FieldName = 'Document'
      Origin = 'Document'
      ReadOnly = True
      Size = 250
    end
    object qryApprovalChanged: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'Changed'
    end
    object qryApprovalPublishedDenied: TStringField
      DisplayWidth = 10
      FieldKind = fkInternalCalc
      FieldName = 'PublishedDenied'
      Size = 10
    end
  end
  object dsApproval: TDataSource
    DataSet = qryApproval
    Left = 80
    Top = 192
  end
  object updApprovedPublished: TFDCommand
    Connection = dmWorkFlows.conWorkFlows
    CommandText.Strings = (
      'DECLARE @APPROVALID INT = :ApprovalID'
      'DECLARE @PUBLISHEDDENIED VARCHAR(10) = :PublishedDenied'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      'DECLARE @ISTRAINING BIT = :IsTraining'
      ''
      'IF @ISTRAINING = 1 '
      'BEGIN'
      ''
      #9'IF @PUBLISHEDDENIED = '#39'Published'#39
      #9'BEGIN'
      
        #9#9'UPDATE TrainingGuidesSubApproval SET PublishedDate = GETDATE()' +
        ', PublishedBy = @USERID WHERE ID = @APPROVALID'
      #9'END'
      #9'ELSE'
      #9'IF @PUBLISHEDDENIED = '#39'Denied'#39
      #9'BEGIN'
      
        #9#9'UPDATE TrainingGuidesSubApproval SET DeniedDate = GETDATE(), D' +
        'eniedBy = @USERID WHERE ID = @APPROVALID'
      #9'END'
      'END'
      'ELSE'
      'BEGIN'
      #9'IF @PUBLISHEDDENIED = '#39'Published'#39
      #9'BEGIN'
      
        #9#9'UPDATE SOPDocSubApproval SET PublishedDate = GETDATE(), Publis' +
        'hedBy = @USERID WHERE ID = @APPROVALID'
      #9'END'
      #9'ELSE'
      #9'IF @PUBLISHEDDENIED = '#39'Denied'#39
      #9'BEGIN'
      
        #9#9'UPDATE SOPDocSubApproval SET DeniedDate = GETDATE(), DeniedBy ' +
        '= @USERID WHERE ID = @APPROVALID'
      #9'END'
      'END')
    ParamData = <
      item
        Name = 'APPROVALID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PUBLISHEDDENIED'
        DataType = ftString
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
        Name = 'ISTRAINING'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end>
    Left = 80
    Top = 256
  end
end
