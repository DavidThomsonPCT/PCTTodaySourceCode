object frmWorkFlowDEF: TfrmWorkFlowDEF
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'New Work Flow'
  ClientHeight = 272
  ClientWidth = 624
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
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 624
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
      end
    end
    object btnSteps: TButton
      Left = 456
      Top = 8
      Width = 123
      Height = 25
      Action = acSteps
      TabOrder = 1
    end
  end
  object pnlNewWOrkflow: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 624
    Height = 231
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Workflow Name'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object cxLabel1: TcxLabel
      Left = 8
      Top = 25
      Caption = 'Workflow Name'
      TabOrder = 0
    end
    object edtWorkFlowName: TcxDBTextEdit
      Left = 104
      Top = 24
      DataBinding.DataField = 'WorkFlowName'
      DataBinding.DataSource = dsWorkFlow
      TabOrder = 1
      Width = 457
    end
    object cxLabel2: TcxLabel
      Left = 51
      Top = 54
      Caption = 'Purpose'
      TabOrder = 2
    end
    object mPurpose: TcxDBMemo
      Left = 104
      Top = 53
      DataBinding.DataField = 'Purpose'
      DataBinding.DataSource = dsWorkFlow
      Properties.ScrollBars = ssVertical
      TabOrder = 3
      Height = 164
      Width = 457
    end
  end
  object ActionList1: TActionList
    Images = dmWorkFlows.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 376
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
    object acSteps: TAction
      Caption = 'Workflow Steps'
      Hint = 'Add/Edit Workflow Steps'
      OnExecute = acStepsExecute
    end
  end
  object datWorkFlow: TFDQuery
    AfterPost = datWorkFlowAfterPost
    Connection = dmWorkFlows.conWorkFlows
    SQL.Strings = (
      'SELECT *'
      'FROM WorkFlows'
      'WHERE ID = -1')
    Left = 232
    Top = 16
  end
  object dsWorkFlow: TDataSource
    DataSet = datWorkFlow
    Left = 264
    Top = 16
  end
end
