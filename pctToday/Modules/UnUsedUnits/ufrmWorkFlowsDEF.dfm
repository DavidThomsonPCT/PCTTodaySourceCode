object frmWorkFlowsDEF: TfrmWorkFlowsDEF
  Left = 0
  Top = 0
  Caption = 'Work Flow Creator / Editor'
  ClientHeight = 817
  ClientWidth = 642
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 642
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
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 41
    Width = 642
    Height = 776
    Align = alClient
    TabOrder = 1
    Properties.ActivePage = tsWorkFlows
    Properties.CustomButtons.Buttons = <>
    ClientRectBottom = 776
    ClientRectRight = 642
    ClientRectTop = 26
    object tsWorkFlows: TcxTabSheet
      Caption = 'Work Flows'
      ImageIndex = 0
      object JvCaptionPanel1: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 642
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
          TabOrder = 0
          Width = 229
        end
        object btnNewWorkFlow: TButton
          Left = 384
          Top = 28
          Width = 75
          Height = 25
          Action = acAdd
          TabOrder = 1
        end
        object edtNewWorkFlowName: TcxDBTextEdit
          Left = 121
          Top = 29
          DataBinding.DataField = 'WorkFlowName'
          DataBinding.DataSource = dsNewWorkFlow
          Properties.Alignment.Horz = taCenter
          TabOrder = 2
          Width = 216
        end
      end
      object JvCaptionPanel2: TJvCaptionPanel
        Left = 0
        Top = 73
        Width = 642
        Height = 677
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
          Width = 634
          Height = 646
          Align = alClient
          LookAndFeel.NativeStyle = True
          LookAndFeel.ScrollbarMode = sbmClassic
          LookAndFeel.ScrollMode = scmDefault
          TabOrder = 0
          object pnlSB: TPanel
            Left = 3
            Top = 3
            Width = 606
            Height = 638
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
        Width = 631
        Height = 182
        Caption = 'pnlWorkFlowStepTemplate'
        TabOrder = 0
        object lbNameTemplate: TLabel
          Left = 216
          Top = 8
          Width = 32
          Height = 15
          Caption = 'Name'
        end
        object cbDepartmentTemplate: TcxLookupComboBox
          Left = 14
          Top = 10
          Properties.ListColumns = <>
          TabOrder = 0
          Width = 145
        end
        object edtWorkFlowStepTemplate: TcxTextEdit
          Left = 17
          Top = 39
          AutoSize = False
          ParentFont = False
          Style.Color = clHotLight
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clHighlightText
          Style.Font.Height = -16
          Style.Font.Name = 'Segoe UI'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          TabOrder = 1
          Text = 'edtWorkFlowStepTemplate'
          Height = 106
          Width = 137
        end
        object btnAddSOPTemplate: TButton
          Left = 360
          Top = 32
          Width = 75
          Height = 23
          Caption = 'Add'
          TabOrder = 2
        end
        object sbSOPTemplate: TScrollBox
          Left = 160
          Top = 61
          Width = 353
          Height = 107
          TabOrder = 3
          object pnlSOPMainTemplate: TPanel
            Left = 2
            Top = 5
            Width = 313
            Height = 68
            Caption = 'pnlSOPMainTemplate'
            TabOrder = 0
            object pnlSOPTemplate: TPanel
              Left = 1
              Top = 1
              Width = 311
              Height = 23
              Align = alTop
              Caption = 'pnlSOPTemplate'
              TabOrder = 0
              object edtSOPTemplate: TcxTextEdit
                Left = 1
                Top = 1
                Align = alClient
                TabOrder = 0
                Text = 'edtSOPTemplate'
                Width = 287
              end
              object btnDelSOPTemplate: TButton
                Left = 288
                Top = 1
                Width = 22
                Height = 21
                Align = alRight
                Caption = 'X'
                TabOrder = 1
              end
            end
          end
        end
        object edtAddSOPTemplate: TcxTextEdit
          Left = 182
          Top = 32
          TabOrder = 4
          Text = 'edtAddSOPTemplate'
          Width = 155
        end
      end
    end
    object tsData: TcxTabSheet
      Caption = 'Data'
      ImageIndex = 2
      object DBGrid1: TDBGrid
        Left = 3
        Top = 3
        Width = 249
        Height = 89
        DataSource = dsWorkFlow
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = 'Segoe UI'
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'ID'
            Width = 55
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'WorkFlowName'
            Width = 150
            Visible = True
          end>
      end
      object DBGrid2: TDBGrid
        Left = 267
        Top = 3
        Width = 523
        Height = 182
        DataSource = dsWorkFlowSteps
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = 'Segoe UI'
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'ID'
            Width = 55
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'WorkFlowID'
            Width = 129
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DepartmentID'
            Width = 90
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'StepName'
            Width = 121
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Department'
            Width = 75
            Visible = True
          end>
      end
      object DBGrid3: TDBGrid
        Left = 267
        Top = 191
        Width = 523
        Height = 219
        DataSource = dsSOPS
        TabOrder = 2
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = 'Segoe UI'
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'ID'
            Width = 55
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'WorkFlowStepID'
            Width = 55
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SOPName'
            Width = 75
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Sequence'
            Width = 55
            Visible = True
          end>
      end
      object DBGrid6: TDBGrid
        Left = 27
        Top = 416
        Width = 763
        Height = 257
        DataSource = dsSave
        TabOrder = 3
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = 'Segoe UI'
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'RecId'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'WorkFlowID'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'WorkFlowName'
            Width = 150
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'WorkFlowStepID'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Department'
            Width = 65
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'StepName'
            Width = 75
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SOPID'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SOPName'
            Width = 75
            Visible = True
          end>
      end
    end
    object tsSave: TcxTabSheet
      Caption = 'Save'
      ImageIndex = 3
      object Memo1: TMemo
        Left = 0
        Top = 0
        Width = 642
        Height = 305
        Align = alTop
        TabOrder = 0
      end
      object DBGrid4: TDBGrid
        Left = 0
        Top = 305
        Width = 642
        Height = 224
        Align = alTop
        DataSource = dsSave
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = 'Segoe UI'
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'WorkFlowID'
            Title.Caption = 'WFID'
            Width = 55
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'WorkFlowName'
            Width = 150
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'WorkFlowStepID'
            Title.Caption = 'WFSID'
            Width = 55
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Department'
            Title.Caption = 'Dept'
            Width = 75
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'StepName'
            Width = 100
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SOPID'
            Width = 55
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SOPName'
            Width = 100
            Visible = True
          end>
      end
      object DBGrid5: TDBGrid
        Left = 0
        Top = 529
        Width = 642
        Height = 221
        Align = alClient
        DataSource = dsDeleteSOP
        TabOrder = 2
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = 'Segoe UI'
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'WorkFlowStepID'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SOPID'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'edtName'
            Visible = True
          end>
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
      OnExecute = acAddExecute
    end
  end
  object dsWorkFlow: TDataSource
    DataSet = qryWorkFlow
    Left = 104
    Top = 288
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
    Left = 424
    Top = 288
  end
  object dsDepartments: TDataSource
    DataSet = qryDepartments
    Left = 424
    Top = 328
  end
  object qryWorkFlow: TFDQuery
    CachedUpdates = True
    Connection = dmWorkFlows.conWorkFlows
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT *'
      'FROM WorkFlows'
      'WHERE ID = :WorkFlowID')
    Left = 104
    Top = 256
    ParamData = <
      item
        Name = 'WORKFLOWID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 65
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
      'ORDER BY ID  DESC')
    Left = 192
    Top = 256
    ParamData = <
      item
        Name = 'WORKFLOWID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 65
      end>
  end
  object dsWorkFlowSteps: TDataSource
    DataSet = qryWorkFlowSteps
    Left = 192
    Top = 288
  end
  object qrySOPs: TFDQuery
    CachedUpdates = True
    DetailFields = 'ID'
    Connection = dmWorkFlows.conWorkFlows
    FetchOptions.AssignedValues = [evCache]
    FetchOptions.Cache = [fiBlobs, fiMeta]
    SQL.Strings = (
      'SELECT *'
      'FROM SOPs'
      'WHERE WorkFlowStepID = :WorkFlowStepID')
    Left = 304
    Top = 320
    ParamData = <
      item
        Name = 'WORKFLOWSTEPID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 115
      end>
  end
  object dsSOPS: TDataSource
    DataSet = qrySOPs
    Left = 304
    Top = 352
  end
  object updWorkFlow: TFDCommand
    Connection = dmWorkFlows.conWorkFlows
    CommandText.Strings = (
      'DECLARE @WORKFLOWID INT = :WorkFlowID'
      'DECLARE @WORKFLOWNAME VARCHAR(150) = :WorkFlowName'
      'DECLARE @DEPARTMENT VARCHAR(150) = :Department'
      'DECLARE @WORKFLOWSTEPID INT = :WorkFlowStepID'
      'DECLARE @STEPNAME VARCHAR(150) = :StepName'
      'DECLARE @SOPID INT = :SOPID'
      'DECLARE @SOPNAME VARCHAR(150) = :SOPName'
      'DECLARE @SEQUENCE INT = :Sequence'
      ''
      'DECLARE @NEWID INT'
      'DECLARE @DEPARTMENTID INT'
      ''
      
        'SET @DEPARTMENTID = (SELECT ID FROM WorkFlowDepartments WHERE Fri' +
        'endlyName = @DEPARTMENT)'
      ''
      
        ';WITH appData AS (SELECT @WORKFLOWID AS WorkFlowID, @WORKFLOWNAM' +
        'E AS WorkFlowName)'
      ' MERGE WorkFlows WF'
      ' USING appData AD ON WF.ID = AD.WorkFlowID'
      ' WHEN MATCHED THEN UPDATE SET WF.WorkFlowName = AD.WorkFlowName'
      
        ' WHEN NOT MATCHED BY TARGET THEN INSERT (WorkFlowName) VALUES (A' +
        'D.WorkFlowName);'
      ' SET @NEWID = @@IDENTITY'
      ''
      
        ';WITH appData AS (SELECT ISNULL(@WORKFLOWID,@NEWID) AS WorkFlowI' +
        'D, @WORKFLOWSTEPID AS WorkFlowStepID, @STEPNAME AS StepName, @DE' +
        'PARTMENTID AS DepartmentID)'
      ' MERGE WorkFlowSteps WFS'
      
        ' USING appData AD ON WFS.WorkFlowID = AD.WorkFlowID AND WFS.ID =' +
        ' AD.WorkFlowStepID'
      
        ' WHEN MATCHED THEN UPDATE SET WFS.StepName = AD.StepName, WFS.De' +
        'partmentID = AD.DepartmentID'
      
        ' WHEN NOT MATCHED BY TARGET THEN INSERT (WorkFLowID, DepartmentI' +
        'D, StepName) VALUES (AD.WorkFlowID, AD.DepartmentID, AD.StepName' +
        ');'
      ' SET @NEWID = @@IDENTITY'
      ''
      
        ';WITH appData AS (SELECT ISNULL(@WORKFLOWSTEPID, @NEWID) AS Work' +
        'FlowStepID, @SOPID AS SOPID, @SOPNAME AS SOPName, @SEQUENCE AS S' +
        'equence)'
      ' MERGE SOPs SOP'
      
        ' USING appData AD ON SOP.ID = AD.SOPID AND SOP.WorkFlowStepID = ' +
        'AD.WorkFlowStepID'
      
        ' WHEN MATCHED THEN UPDATE SET SOP.SOPName = AD.SOPName, SOP.Sequ' +
        'ence = AD.Sequence'
      
        ' WHEN NOT MATCHED BY TARGET THEN INSERT (WorkFLowStepID, SOPName' +
        ', Sequence) VALUES (AD.WorkFlowStepID, AD.SOPName, AD.Sequence);'
      '')
    ParamData = <
      item
        Name = 'WORKFLOWID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'WORKFLOWNAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DEPARTMENT'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'WORKFLOWSTEPID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'STEPNAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SOPID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SOPNAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SEQUENCE'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 48
    Top = 320
  end
  object memSave: TdxMemData
    Indexes = <
      item
        FieldName = 'SOPID'
        SortOptions = [soDesc]
      end
      item
        SortOptions = []
      end>
    SortOptions = []
    SortedFields = 'RecID'
    Left = 156
    Top = 345
    object memSaveWorkFlowID: TIntegerField
      DisplayWidth = 10
      FieldName = 'WorkFlowID'
    end
    object memSaveWorkFlowName: TStringField
      FieldName = 'WorkFlowName'
      Size = 150
    end
    object memSaveWorkFlowStepID: TIntegerField
      DisplayWidth = 14
      FieldName = 'WorkFlowStepID'
    end
    object memSaveDepartment: TStringField
      DisplayWidth = 150
      FieldName = 'Department'
      Size = 150
    end
    object memSaveStepName: TStringField
      DisplayWidth = 150
      FieldName = 'StepName'
      Size = 150
    end
    object memSaveSOPID: TIntegerField
      DisplayWidth = 10
      FieldName = 'SOPID'
    end
    object memSaveSOPName: TStringField
      DisplayWidth = 150
      FieldName = 'SOPName'
      Size = 150
    end
  end
  object dsSave: TDataSource
    DataSet = memSave
    Left = 156
    Top = 377
  end
  object datNewWorkFlow: TFDQuery
    AfterPost = datNewWorkFlowAfterPost
    Connection = dmWorkFlows.conWorkFlows
    SQL.Strings = (
      'SELECT *'
      'FROM WorkFlows'
      'WHERE ID = :WorkFlowID')
    Left = 376
    Top = 365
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
    Left = 376
    Top = 397
  end
  object datNewWorkFlowStep: TFDQuery
    OnNewRecord = datNewWorkFlowStepNewRecord
    Connection = dmWorkFlows.conWorkFlows
    SQL.Strings = (
      'SELECT *'
      'FROM WorkFlowSteps'
      'WHERE WorkFlowID = :WorkFlowID')
    Left = 533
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
    Left = 533
    Top = 346
  end
  object memDeleteSOP: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 240
    Top = 347
    object memDeleteSOPWorkFlowStepID: TIntegerField
      FieldName = 'WorkFlowStepID'
    end
    object memDeleteSOPSOPID: TIntegerField
      FieldName = 'SOPID'
    end
    object memDeleteSOPedtName: TStringField
      FieldName = 'edtName'
      Size = 50
    end
  end
  object dsDeleteSOP: TDataSource
    DataSet = memDeleteSOP
    Left = 240
    Top = 379
  end
  object delSOPs: TFDCommand
    Connection = dmWorkFlows.conWorkFlows
    CommandText.Strings = (
      'DECLARE @WORKFLOWSTEPID INT = :WorkFlowStepID'
      'DECLARE @SOPID INT = :SOPID'
      ''
      'DELETE FROM SOPs '
      'WHERE WorkFlowStepID = @WORKFLOWSTEPID '
      #9'AND ID = @SOPID')
    ParamData = <
      item
        Name = 'WORKFLOWSTEPID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SOPID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 48
    Top = 355
  end
end
