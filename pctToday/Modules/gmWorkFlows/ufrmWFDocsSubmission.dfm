object frmWFDocsSubmission: TfrmWFDocsSubmission
  Left = 0
  Top = 0
  Caption = 'SOP & Training Guide Submissions'
  ClientHeight = 762
  ClientWidth = 1116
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
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 1116
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 90
      Height = 39
      Align = alLeft
      AutoSize = True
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
    end
    object Button1: TButton
      Left = 496
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Button1'
      TabOrder = 1
      Visible = False
      OnClick = Button1Click
    end
    object btnDiscontinue: TButton
      Tag = 2
      Left = 758
      Top = 8
      Width = 140
      Height = 25
      Caption = 'Discontinue Workflow'
      TabOrder = 2
      OnClick = btnDiscontinueClick
    end
    object btnRevise: TButton
      Left = 920
      Top = 8
      Width = 145
      Height = 25
      Caption = 'Revise Workflow'
      TabOrder = 3
      OnClick = btnReviseClick
    end
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 41
    Width = 1116
    Height = 721
    Align = alClient
    TabOrder = 1
    Properties.ActivePage = tsTemplate
    Properties.CustomButtons.Buttons = <>
    ClientRectBottom = 721
    ClientRectRight = 1116
    ClientRectTop = 26
    object tsWorkFlows: TcxTabSheet
      Caption = 'Work Flows'
      ImageIndex = 0
      object JvCaptionPanel1: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 1116
        Height = 73
        Align = alTop
        Buttons = []
        Caption = 'Workflow'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        object Label1: TLabel
          Left = 24
          Top = 32
          Width = 91
          Height = 15
          Alignment = taRightJustify
          Caption = 'Work Flow Name'
        end
        object edtWorkFlowName: TcxTextEdit
          Left = 121
          Top = 29
          Enabled = False
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 229
        end
      end
      object JvCaptionPanel2: TJvCaptionPanel
        Left = 0
        Top = 73
        Width = 1116
        Height = 622
        Align = alClient
        Buttons = []
        Caption = 'Workflow Step'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 1
        object sbWorkFlow: TcxScrollBox
          Left = 1
          Top = 24
          Width = 1108
          Height = 591
          Align = alClient
          LookAndFeel.NativeStyle = True
          LookAndFeel.ScrollbarMode = sbmClassic
          LookAndFeel.ScrollMode = scmDefault
          TabOrder = 0
          object pnlSB: TPanel
            Left = 3
            Top = 3
            Width = 1083
            Height = 600
            TabOrder = 0
          end
        end
      end
    end
    object tsTemplate: TcxTabSheet
      Caption = 'Template'
      ImageIndex = 1
      object pnlWorkFlowStepTemplate: TPanel
        Left = 3
        Top = 3
        Width = 1086
        Height = 182
        TabOrder = 0
        object lbSOPStepTemplate: TLabel
          Left = 240
          Top = 40
          Width = 48
          Height = 15
          Caption = 'SOP Step'
        end
        object lbSOPTrainingTemplate: TLabel
          Left = 856
          Top = 40
          Width = 101
          Height = 15
          Caption = 'Training Document'
        end
        object lbSOPDocTemplate: TLabel
          Left = 576
          Top = 40
          Width = 81
          Height = 15
          Caption = 'SOP Document'
        end
        object sbSOPTemplate: TScrollBox
          Left = 160
          Top = 61
          Width = 913
          Height = 107
          TabOrder = 0
          object pnlSOPMainTemplate: TPanel
            Left = 2
            Top = 5
            Width = 904
            Height = 26
            BevelOuter = bvNone
            TabOrder = 0
            object pnlSOPTemplate: TPanel
              Left = 0
              Top = 0
              Width = 904
              Height = 23
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 0
              object edtSOPTemplate: TcxTextEdit
                Left = 0
                Top = 0
                Align = alLeft
                Enabled = False
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Text = 'edtSOPTemplate'
                Width = 350
              end
              object pnlTrainingGuideTemplate: TPanel
                Left = 654
                Top = 0
                Width = 250
                Height = 23
                Align = alRight
                BevelKind = bkTile
                Color = clWindow
                ParentBackground = False
                TabOrder = 1
                StyleElements = [seFont, seBorder]
                object btnDelTrainingGuideTemplate: TButton
                  Left = 223
                  Top = 1
                  Width = 22
                  Height = 17
                  Align = alRight
                  Caption = 'X'
                  TabOrder = 0
                end
              end
              object pnlSOPDocTemplate: TPanel
                Left = 366
                Top = 0
                Width = 250
                Height = 23
                Align = alLeft
                BevelKind = bkTile
                Color = clWindow
                ParentBackground = False
                TabOrder = 2
                StyleElements = [seFont, seBorder]
                object btnSOPDocTemplate: TButton
                  Left = 223
                  Top = 1
                  Width = 22
                  Height = 17
                  Align = alRight
                  Caption = 'X'
                  TabOrder = 0
                end
              end
              object pnlSpacerTemplate: TPanel
                Left = 350
                Top = 0
                Width = 16
                Height = 23
                Align = alLeft
                BevelOuter = bvNone
                TabOrder = 3
              end
            end
          end
        end
        object edtDepartmentTemplate: TcxTextEdit
          Left = 10
          Top = 10
          Properties.Alignment.Horz = taCenter
          TabOrder = 1
          Text = 'edtDepartmentTemplate'
          Width = 155
        end
        object lbWorkFlowStepTemplate: TcxLabel
          Left = 17
          Top = 39
          AutoSize = False
          Caption = 'edt WorkFlow Step Template'
          ParentColor = False
          ParentFont = False
          Style.Color = clHotLight
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindow
          Style.Font.Height = -16
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          Properties.Alignment.Horz = taCenter
          Properties.Alignment.Vert = taVCenter
          Properties.WordWrap = True
          TabOrder = 2
          Height = 114
          Width = 137
          AnchorX = 86
          AnchorY = 96
        end
      end
    end
  end
  object ActionList1: TActionList
    Images = dmWorkFlows.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 328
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
    object acAdd: TAction
      Caption = 'Add'
      Hint = 'Add a new Workflow'
      ImageIndex = 2
    end
  end
  object dsWorkFlow: TDataSource
    DataSet = qryWorkFlow
    Left = 184
    Top = 320
  end
  object qryDepartments: TFDQuery
    Connection = dmWorkFlows.conWorkFlows
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM WorkFlowDepartments')
    Left = 304
    Top = 264
  end
  object dsDepartments: TDataSource
    DataSet = qryDepartments
    Left = 304
    Top = 320
  end
  object qryWorkFlow: TFDQuery
    CachedUpdates = True
    Connection = dmWorkFlows.conWorkFlows
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT *'
      'FROM WorkFlows'
      'WHERE ID = :WorkFlowID'
      'ORDER BY ID DESC')
    Left = 184
    Top = 264
    ParamData = <
      item
        Name = 'WORKFLOWID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object qryWorkFlowSteps: TFDQuery
    CachedUpdates = True
    DetailFields = 'ID'
    Connection = dmWorkFlows.conWorkFlows
    FetchOptions.AssignedValues = [evCache]
    FetchOptions.Cache = [fiBlobs, fiMeta]
    SQL.Strings = (
      'SELECT WFS.*, D.Description AS Department'
      'FROM WorkFlowSteps WFS'
      'LEFT OUTER JOIN WorkFlowDepartments D ON D.ID = WFS.DepartmentID'
      'WHERE WFS.WorkFlowID = :WorkFlowID '
      'ORDER BY ID DESC')
    Left = 224
    Top = 264
    ParamData = <
      item
        Name = 'WORKFLOWID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsWorkFlowSteps: TDataSource
    DataSet = qryWorkFlowSteps
    Left = 224
    Top = 320
  end
  object qrySOPs: TFDQuery
    CachedUpdates = True
    DetailFields = 'ID'
    Connection = dmWorkFlows.conWorkFlows
    FetchOptions.AssignedValues = [evCache]
    FetchOptions.Cache = [fiBlobs, fiMeta]
    SQL.Strings = (
      'SELECT '
      #9'S.ID'
      #9',S.WorkFlowStepID'
      #9',S.Sequence'
      #9',S.SOPName'
      #9',S.TrainingGuideName'
      
        #9',(SELECT TOP 1 [Document] FROM SOPDocSubApproval WHERE SOPID = ' +
        'S.ID ORDER BY ID DESC) AS SOPDocument'
      
        #9',(SELECT TOP 1 [Document] FROM TrainingGuidesSubApproval WHERE ' +
        'SOPID = S.ID ORDER BY ID DESC) AS TrainingGuide'
      'FROM SOPs S'
      'WHERE S.WorkFlowStepID = :WorkFlowStepID'
      'ORDER BY S.ID DESC')
    Left = 264
    Top = 264
    ParamData = <
      item
        Name = 'WORKFLOWSTEPID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsSOPS: TDataSource
    DataSet = qrySOPs
    Left = 264
    Top = 320
  end
  object updWorkFlow: TFDCommand
    Connection = dmWorkFlows.conWorkFlows
    CommandText.Strings = (
      'DECLARE @SOPID INT = :SOPID'
      'DECLARE @SOPDOC VARCHAR(250) = :SOPDoc'
      'DECLARE @GUIDEDOC VARCHAR(250) = :GuideDoc'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      ''
      'IF LEN(@SOPDOC) <> 0'
      'BEGIN'
      #9'BEGIN TRY'
      
        #9#9#9'INSERT INTO SOPDocSubApproval (SOPID,SubmissionDate,Submissio' +
        'nBy,[Document]) VALUES (@SOPID, GETDATE(), @USERID,@SOPDOC)'
      #9'END TRY'
      #9'BEGIN CATCH'
      
        #9#9#9'UPDATE SOPDocSubApproval SET SubmissionDate = GETDATE(), Subm' +
        'issionBy = @USERID, [Document] = @SOPDOC WHERE SOPID = @SOPID'
      #9'END CATCH'#9
      'END'
      ''
      'IF LEN(@GUIDEDOC) <> 0'
      'BEGIN'
      #9'BEGIN TRY'
      
        #9#9#9'INSERT INTO TrainingGuidesSubApproval (SOPID,SubmissionDate,S' +
        'ubmissionBy,[Document]) VALUES (@SOPID, GETDATE(), @USERID, @GUI' +
        'DEDOC)'
      #9'END TRY'
      #9'BEGIN CATCH'
      
        #9#9#9'UPDATE TrainingGuidesSubApproval SET SubmissionDate = GETDATE' +
        '(), SubmissionBy = @USERID, [Document] = @GUIDEDOC WHERE SOPID =' +
        ' @SOPID'
      #9'END CATCH'#9
      'END'
      '')
    ParamData = <
      item
        Name = 'SOPID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SOPDOC'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'GUIDEDOC'
        DataType = ftString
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
    Top = 272
  end
  object memSave: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 76
    Top = 353
    object memSaveSOPID: TIntegerField
      DisplayWidth = 10
      FieldName = 'SOPID'
    end
    object memSaveSOPDocument: TStringField
      FieldName = 'SOPDocument'
      Size = 250
    end
    object memSaveTrainingGuide: TStringField
      FieldName = 'TrainingGuide'
      Size = 250
    end
  end
  object dsSave: TDataSource
    DataSet = memSave
    Left = 76
    Top = 409
  end
  object datNewWorkFlow: TFDQuery
    AfterPost = datNewWorkFlowAfterPost
    Connection = dmWorkFlows.conWorkFlows
    SQL.Strings = (
      'SELECT *'
      'FROM WorkFlows'
      'WHERE ID = :WorkFlowID')
    Left = 400
    Top = 301
    ParamData = <
      item
        Name = 'WORKFLOWID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsNewWorkFlow: TDataSource
    DataSet = datNewWorkFlow
    Left = 400
    Top = 357
  end
  object datNewWorkFlowStep: TFDQuery
    OnNewRecord = datNewWorkFlowStepNewRecord
    Connection = dmWorkFlows.conWorkFlows
    SQL.Strings = (
      'SELECT *'
      'FROM WorkFlowSteps'
      'WHERE WorkFlowID = :WorkFlowID')
    Left = 549
    Top = 306
    ParamData = <
      item
        Name = 'WORKFLOWID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsNewWorkFlowStep: TDataSource
    DataSet = datNewWorkFlowStep
    Left = 549
    Top = 362
  end
  object qryGetSOPName: TFDQuery
    Connection = dmWorkFlows.conWorkFlows
    SQL.Strings = (
      'SELECT SOPName'
      'FROM SOPs'
      'WHERE ID = :SOPID')
    Left = 720
    Top = 459
    ParamData = <
      item
        Name = 'SOPID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object updRevised: TFDCommand
    Connection = dmWorkFlows.conWorkFlows
    CommandText.Strings = (
      'DECLARE @WORKFLOWID INT = :WorkFlowID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      ''
      'DECLARE @NEWWORKFLOWID INT'
      'DECLARE @NEWSTEPID INT'
      ''
      'UPDATE WorkFlows '
      #9'SET DiscontinuedBy = @USERID'
      #9#9',DiscontinuedDate = GETDATE()'
      'WHERE ID = @WORKFLOWID'
      ''
      'INSERT INTO WorkFlows (WorkFlowName)'
      'SELECT WorkFlowName'
      'FROM WorkFlows '
      'WHERE ID = @WORKFLOWID'
      ''
      'SET @NEWWORKFLOWID = @@IDENTITY'
      ''
      'IF CURSOR_STATUS('#39'global'#39','#39'stepTable'#39')>=-1'
      'BEGIN'
      #9'DEALLOCATE stepTable'
      'END'
      ''
      'DECLARE @WORKFLOWSTEPID INT'
      '--DECLARE @WORKFLOWID INT'
      'DECLARE @DEPARTMENTID INT'
      'DECLARE @STEPNAME VARCHAR(150)'
      'DECLARE @STEPSORTORDER INT'
      'DECLARE @OLDDEPARTMENTID INT'
      ''
      'DECLARE stepTable CURSOR FOR'
      'SELECT ID'
      #9',WorkFlowID'
      #9',DepartmentID'
      #9',OldDepartmentID'
      #9',StepName'
      #9',StepSortOrder'
      'FROM WorkFlowSteps'
      'WHERE WorkFlowID = @WORKFLOWID'
      ''
      'OPEN stepTable'
      ''
      '-- Perform the first fetch.'
      
        'FETCH NEXT FROM stepTable INTO @WORKFLOWSTEPID, @WORKFLOWID, @DE' +
        'PARTMENTID, @OLDDEPARTMENTID, @STEPNAME, @STEPSORTORDER'
      ''
      
        '-- Check @@FETCH_STATUS to see if there are any more rows to fet' +
        'ch.'
      'WHILE @@FETCH_STATUS = 0'
      'BEGIN'
      '   -- This is executed as long as the previous fetch succeeds.'
      '   -- Do stuff'
      
        #9'--SELECT  @WORKFLOWSTEPID, @WORKFLOWID, @DEPARTMENTID, @STEPNAM' +
        'E, @STEPSORTORDER, @NEWWORKFLOWID'
      
        #9'INSERT INTO WorkFlowSteps VALUES (@NEWWORKFLOWID, @DEPARTMENTID' +
        ', @OLDDEPARTMENTID, @STEPNAME, @STEPSORTORDER)'
      #9'SET @NEWSTEPID = @@IDENTITY'
      ''
      #9#9'IF CURSOR_STATUS('#39'global'#39','#39'sopTable'#39')>=-1'
      #9#9'BEGIN'
      #9#9#9'DEALLOCATE sopTable'
      #9#9'END'
      ''
      #9#9'DECLARE @ID INT'
      #9#9'--DECLARE @WORKFLOWSTEPID INT'
      #9#9'DECLARE @SOPSORTORDER INT'
      #9#9'DECLARE @SOPNAME VARCHAR(150)'
      #9#9'DECLARE @TRAININGGUIDENAME VARCHAR(150)'
      #9#9'DECLARE @SEQUENCE INT'
      ''
      #9#9'DECLARE sopTable CURSOR FOR'
      #9#9'SELECT ID'
      #9#9#9',WorkFlowStepID'
      #9#9#9',SOPSortOrder'
      #9#9#9',SOPName'
      #9#9#9',TrainingGuideName'
      #9#9#9',Sequence'
      #9#9'FROM SOPs'
      #9#9'WHERE WorkFlowStepID = @WORKFLOWSTEPID'
      ''
      #9#9'OPEN sopTable'
      ''
      #9#9'-- Perform the first fetch.'
      
        #9#9'FETCH NEXT FROM sopTable INTO @ID, @WORKFLOWSTEPID, @SOPSORTOR' +
        'DER, @SOPNAME, @TRAININGGUIDENAME, @SEQUENCE'
      ''
      
        #9#9'-- Check @@FETCH_STATUS to see if there are any more rows to f' +
        'etch.'
      #9#9'WHILE @@FETCH_STATUS = 0'
      #9#9'BEGIN'
      #9#9#9'-- This is executed as long as the previous fetch succeeds.'
      #9#9#9'-- Do stuff'
      
        #9#9#9'INSERT INTO SOPs (WorkFlowStepID,SOPSortOrder,SOPName,Trainin' +
        'gGuideName,Sequence)'
      
        #9#9#9#9'VALUES (@NEWSTEPID,@SOPSORTORDER,@SOPNAME, @TRAININGGUIDENAM' +
        'E, @SEQUENCE )'
      
        #9#9#9'FETCH NEXT FROM sopTable INTO @ID, @WORKFLOWSTEPID, @SOPSORTO' +
        'RDER, @SOPNAME, @TRAININGGUIDENAME, @SEQUENCE'
      #9#9'END'
      ''
      #9#9'CLOSE sopTable;'
      #9#9'DEALLOCATE sopTable;'
      ''
      
        #9'FETCH NEXT FROM stepTable INTO @WORKFLOWSTEPID, @WORKFLOWID, @D' +
        'EPARTMENTID, @OLDDEPARTMENTID, @STEPNAME, @STEPSORTORDER'
      'END'
      ''
      'CLOSE stepTable;'
      'DEALLOCATE stepTable;')
    ParamData = <
      item
        Name = 'WORKFLOWID'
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
    Left = 760
    Top = 307
  end
end
