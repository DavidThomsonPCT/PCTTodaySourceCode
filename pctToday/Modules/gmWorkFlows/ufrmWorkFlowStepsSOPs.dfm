object frmWorkFlowStepsSOPs: TfrmWorkFlowStepsSOPs
  Left = 0
  Top = 0
  Caption = 'Work Flow Creator / Editor'
  ClientHeight = 801
  ClientWidth = 801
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
    Width = 801
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 160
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
      object btnAddWorkFlow: TToolButton
        Left = 90
        Top = 0
        Hint = 'Create a New Workflow'
        Caption = 'btnAddWorkFlow'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        Visible = False
        OnClick = btnAddWorkFlowClick
      end
    end
  end
  object pnlWorkFlow: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 801
    Height = 184
    Align = alTop
    AutoDrag = False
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
    TabOrder = 1
    object edtWorkFlowName: TcxDBTextEdit
      Left = 120
      Top = 24
      DataBinding.DataField = 'WorkFlowName'
      DataBinding.DataSource = dsWorkFlow
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 361
    end
    object cxLabel4: TcxLabel
      Left = 19
      Top = 26
      Caption = 'Work Flow Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 114
    end
    object cxLabel1: TcxLabel
      Left = 551
      Top = 26
      Caption = 'Complete Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 634
    end
    object edtCompleteDate: TcxDBDateEdit
      Left = 640
      Top = 25
      DataBinding.DataField = 'CompleteDate'
      DataBinding.DataSource = dsWorkFlow
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 3
      Width = 90
    end
    object cxLabel2: TcxLabel
      Left = 67
      Top = 54
      Caption = 'Purpose'
      TabOrder = 4
    end
    object mPurpose: TcxDBMemo
      Left = 120
      Top = 53
      DataBinding.DataField = 'Purpose'
      DataBinding.DataSource = dsWorkFlow
      Properties.ScrollBars = ssVertical
      TabOrder = 5
      Height = 116
      Width = 457
    end
  end
  object pnlWorkFlowSteps: TJvCaptionPanel
    Left = 0
    Top = 225
    Width = 801
    Height = 576
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Workflow Steps'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitTop = 105
    ExplicitHeight = 696
    object cxPageControl1: TcxPageControl
      Left = 1
      Top = 24
      Width = 793
      Height = 504
      Align = alClient
      TabOrder = 0
      Properties.ActivePage = tsTemplate
      Properties.CustomButtons.Buttons = <>
      ExplicitHeight = 624
      ClientRectBottom = 504
      ClientRectRight = 793
      ClientRectTop = 26
      object tsWorkFlow: TcxTabSheet
        Caption = 'WorkFlow'
        ImageIndex = 0
        ExplicitHeight = 598
        object pnlMain: TPanel
          Left = 0
          Top = 0
          Width = 793
          Height = 478
          Align = alClient
          TabOrder = 0
          ExplicitHeight = 598
          object sbSteps: TScrollBox
            Left = 1
            Top = 1
            Width = 791
            Height = 476
            Align = alClient
            TabOrder = 0
            ExplicitHeight = 596
          end
        end
      end
      object tsTemplate: TcxTabSheet
        Caption = 'Template'
        ImageIndex = 1
        ExplicitHeight = 598
        object pnlSteps: TdxPanel
          Left = 3
          Top = 3
          Width = 760
          Height = 195
          TabOrder = 0
          object cbDepartmentID: TcxDBLookupComboBox
            Left = 17
            Top = 10
            DataBinding.DataField = 'DepartmentID'
            DataBinding.DataSource = dsSteps
            Properties.Alignment.Horz = taCenter
            Properties.KeyFieldNames = 'ID'
            Properties.ListColumns = <
              item
                FieldName = 'Description'
              end>
            Properties.ListSource = dsDepartments
            TabOrder = 0
            Width = 145
          end
          object mStepName: TcxDBMemo
            Left = 17
            Top = 41
            DataBinding.DataField = 'StepName'
            DataBinding.DataSource = dsSteps
            ParentFont = False
            Properties.Alignment = taCenter
            Style.Color = clMenuHighlight
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -16
            Style.Font.Name = 'Segoe UI'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 1
            Height = 134
            Width = 145
          end
          object grdSOPs: TcxGrid
            Left = 179
            Top = 41
            Width = 558
            Height = 134
            TabOrder = 2
            object tvSOPs: TcxGridDBTableView
              DataController.DataSource = dsSOPs
              DataController.KeyFieldNames = 'ID'
              NewItemRow.InfoText = 'Click here to add a new SOP'
              NewItemRow.Visible = True
              OptionsCustomize.ColumnsQuickCustomization = True
              OptionsView.GroupByBox = False
              Styles.ContentOdd = dmWorkFlows.styOddRow
              Styles.Header = dmWorkFlows.styBold
              object tvSOPsID: TcxGridDBColumn
                Caption = 'SOP ID'
                DataBinding.FieldName = 'ID'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 0
                Properties.DisplayFormat = '0'
                Visible = False
                HeaderAlignmentHorz = taCenter
                Width = 65
              end
              object tvSOPsWorkFlowStepID: TcxGridDBColumn
                Caption = 'Work Flow Step ID'
                DataBinding.FieldName = 'WorkFlowStepID'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 0
                Properties.DisplayFormat = '0'
                Visible = False
                HeaderAlignmentHorz = taCenter
                Width = 85
              end
              object tvSOPsSOPName: TcxGridDBColumn
                Caption = 'SOP Name'
                DataBinding.FieldName = 'SOPName'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                HeaderAlignmentHorz = taCenter
                Width = 450
              end
              object tvSOPsSOPSortOrder: TcxGridDBColumn
                Caption = 'Sort Order'
                DataBinding.FieldName = 'SOPSortOrder'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 0
                Properties.DisplayFormat = '0'
                HeaderAlignmentHorz = taCenter
                Width = 75
              end
            end
            object lvSOPs: TcxGridLevel
              GridView = tvSOPs
            end
          end
          object btnAddSOPName: TButton
            Left = 607
            Top = 8
            Width = 75
            Height = 25
            Caption = 'btnAddSOPName'
            TabOrder = 3
          end
          object edtAddSOPName: TcxTextEdit
            Left = 179
            Top = 10
            TabOrder = 4
            Text = 'edtAddSOPName'
            Width = 401
          end
          object btnDeleteStep: TBitBtn
            Left = 713
            Top = 8
            Width = 24
            Height = 24
            Hint = 'Delete Workflow Step'
            Glyph.Data = {
              36040000424D3604000000000000360000002800000010000000100000000100
              200000000000000400000000000000000000000000000000000000000000131C
              3C471E2B5F700000000000000000000000000000000000000000000000000000
              00000000000000000000000000001F2D6375131C3C4700000000131C3C474260
              D0F64463D8FF1F2D617300000000000000000000000000000000000000000000
              00000000000000000000202E65774463D8FF4260D1F7131C3C472130687B4463
              D8FF4463D8FF4463D8FF1F2D6173000000000000000000000000000000000000
              000000000000202E65774463D8FF4463D8FF4463D8FF212F677A000000002231
              6C7F4463D8FF4463D8FF4463D8FF1F2D61730000000000000000000000000000
              0000202E65774463D8FF4463D8FF4463D8FF22316B7E00000000000000000000
              000022316C7F4463D8FF4463D8FF4463D8FF1F2D61730000000000000000202E
              65774463D8FF4463D8FF4463D8FF22316B7E0000000000000000000000000000
              00000000000022316C7F4463D8FF4463D8FF4463D8FF1F2D6173202E65774463
              D8FF4463D8FF4463D8FF22316B7E000000000000000000000000000000000000
              0000000000000000000022316C7F4463D8FF4463D8FF4463D8FF4463D8FF4463
              D8FF4463D8FF22316B7E00000000000000000000000000000000000000000000
              000000000000000000000000000022316C7F4463D8FF4463D8FF4463D8FF4463
              D8FF22316B7E0000000000000000000000000000000000000000000000000000
              0000000000000000000000000000202E65774463D8FF4463D8FF4463D8FF4463
              D8FF1F2D62740000000000000000000000000000000000000000000000000000
              00000000000000000000202E65774463D8FF4463D8FF4463D8FF4463D8FF4463
              D8FF4463D8FF1F2D627400000000000000000000000000000000000000000000
              000000000000202E65774463D8FF4463D8FF4463D8FF22316B7E22316C7F4463
              D8FF4463D8FF4463D8FF1F2D6274000000000000000000000000000000000000
              0000202E65774463D8FF4463D8FF4463D8FF21316A7D00000000000000002231
              6C7F4463D8FF4463D8FF4463D8FF1F2D6274000000000000000000000000202E
              65774463D8FF4463D8FF4463D8FF21316A7D0000000000000000000000000000
              000022316C7F4463D8FF4463D8FF4463D8FF1F2D6274000000001F2D63754463
              D8FF4463D8FF4463D8FF21316A7D000000000000000000000000000000000000
              00000000000022316C7F4463D8FF4463D8FF4463D8FF1E2C6172151E414D4261
              D3F94463D8FF21316A7D00000000000000000000000000000000000000000000
              0000000000000000000022316C7F4463D8FF4261D3F9151E424E00000000151E
              414D212F677A0000000000000000000000000000000000000000000000000000
              00000000000000000000000000002130687B151E414D00000000}
            TabOrder = 5
          end
        end
        object Memo1: TMemo
          Left = 8
          Top = 216
          Width = 193
          Height = 353
          Lines.Strings = (
            'Memo1')
          TabOrder = 1
        end
        object Button1: TButton
          Left = 272
          Top = 320
          Width = 129
          Height = 25
          Caption = 'Remove Controls'
          TabOrder = 2
          OnClick = Button1Click
        end
        object Button2: TButton
          Left = 272
          Top = 360
          Width = 129
          Height = 25
          Caption = 'List Components'
          TabOrder = 3
          OnClick = Button2Click
        end
        object Button3: TButton
          Left = 272
          Top = 400
          Width = 129
          Height = 25
          Caption = 'Remove FDQ and DS'
          TabOrder = 4
          OnClick = Button3Click
        end
      end
      object tsData: TcxTabSheet
        Caption = 'Data'
        ImageIndex = 2
        ExplicitHeight = 598
        object Splitter1: TSplitter
          Left = 0
          Top = 89
          Width = 793
          Height = 3
          Cursor = crVSplit
          Align = alTop
          ExplicitTop = 153
          ExplicitWidth = 429
        end
        object Splitter2: TSplitter
          Left = 0
          Top = 213
          Width = 793
          Height = 3
          Cursor = crVSplit
          Align = alTop
          ExplicitTop = 277
          ExplicitWidth = 305
        end
        object DBGrid1: TDBGrid
          Left = 0
          Top = 0
          Width = 793
          Height = 89
          Align = alTop
          DataSource = dsWorkFlow
          TabOrder = 0
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -12
          TitleFont.Name = 'Segoe UI'
          TitleFont.Style = []
        end
        object DBGrid2: TDBGrid
          Left = 0
          Top = 92
          Width = 793
          Height = 121
          Align = alTop
          DataSource = dsSteps
          TabOrder = 1
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -12
          TitleFont.Name = 'Segoe UI'
          TitleFont.Style = []
        end
        object DBGrid3: TDBGrid
          Left = 0
          Top = 216
          Width = 793
          Height = 262
          Align = alClient
          DataSource = dsSOPs
          TabOrder = 2
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -12
          TitleFont.Name = 'Segoe UI'
          TitleFont.Style = []
        end
      end
    end
    object pnlAddSteps: TPanel
      Left = 1
      Top = 528
      Width = 793
      Height = 41
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 1
      ExplicitTop = 648
      object btnAddWorkFlowSteps: TButton
        Left = 20
        Top = 6
        Width = 129
        Height = 25
        Caption = 'Add Workflow Steps'
        TabOrder = 0
        OnClick = btnAddWorkFlowStepsClick
      end
    end
  end
  object datWorkFlow: TFDQuery
    BeforePost = datWorkFlowBeforePost
    CachedUpdates = True
    Connection = dmWorkFlows.conWorkFlows
    SQL.Strings = (
      'SELECT *'
      'FROM WorkFlows'
      'WHERE ID = :WorkFlowID')
    Left = 480
    Top = 88
    ParamData = <
      item
        Name = 'WORKFLOWID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 20
      end>
  end
  object datSteps: TFDQuery
    OnNewRecord = datStepsNewRecord
    CachedUpdates = True
    MasterFields = 'ID'
    Connection = dmWorkFlows.conWorkFlows
    SQL.Strings = (
      'SELECT *'
      'FROM WorkFlowSteps'
      'WHERE WorkFlowID = :WorkFlowID'
      'ORDER BY StepSortOrder')
    Left = 512
    Top = 88
    ParamData = <
      item
        Name = 'WORKFLOWID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 20
      end>
  end
  object datSOPs: TFDQuery
    OnNewRecord = datSOPsNewRecord
    CachedUpdates = True
    MasterSource = dsSteps
    MasterFields = 'ID'
    Connection = dmWorkFlows.conWorkFlows
    FetchOptions.AssignedValues = [evCache]
    FetchOptions.Cache = [fiBlobs, fiMeta]
    SQL.Strings = (
      'SELECT ID, WorkFlowStepID, SOPName, SOPSortOrder'
      'FROM SOPs'
      'WHERE WorkFlowStepID = :ID'
      'ORDER BY  SOPSortOrder')
    Left = 544
    Top = 88
    ParamData = <
      item
        Name = 'ID'
        DataType = ftAutoInc
        ParamType = ptInput
        Value = 41
      end>
  end
  object dsWorkFlow: TDataSource
    DataSet = datWorkFlow
    Left = 480
    Top = 112
  end
  object dsSteps: TDataSource
    DataSet = datSteps
    Left = 512
    Top = 112
  end
  object dsSOPs: TDataSource
    DataSet = datSOPs
    Left = 544
    Top = 112
  end
  object qryDepartments: TFDQuery
    Connection = dmWorkFlows.conWorkFlows
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM WorkFlowDepartments'
      'ORDER BY Description'
      '')
    Left = 576
    Top = 88
  end
  object dsDepartments: TDataSource
    DataSet = qryDepartments
    Left = 608
    Top = 88
  end
  object ActionList1: TActionList
    Images = dmWorkFlows.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 288
    Top = 8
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
  object cmdDeleteStep: TFDCommand
    Connection = dmWorkFlows.conWorkFlows
    CommandText.Strings = (
      'DECLARE @STEPID INT = :StepID'
      'DELETE FROM SOPs WHERE WorkFlowStepID = @STEPID'
      'DELETE FROM WorkFlowSteps WHERE ID = @STEPID')
    AfterExecute = cmdDeleteStepAfterExecute
    ParamData = <
      item
        Name = 'STEPID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 593
    Top = 195
  end
end
