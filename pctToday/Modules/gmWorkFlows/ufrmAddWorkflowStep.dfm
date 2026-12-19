object frmAddWorkflowStep: TfrmAddWorkflowStep
  Left = 0
  Top = 0
  Caption = 'Add Workflow Step'
  ClientHeight = 224
  ClientWidth = 268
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
    Width = 268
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
  object pnlWorkflowStep: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 268
    Height = 181
    Align = alTop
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
    object cbDepartmentID: TcxDBLookupComboBox
      Left = 53
      Top = 27
      DataBinding.DataField = 'DepartmentID'
      DataBinding.DataSource = dsWorkFlowStep
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsDepartments
      TabOrder = 1
      Width = 145
    end
    object edtStepName: TcxDBTextEdit
      Left = 53
      Top = 56
      AutoSize = False
      DataBinding.DataField = 'StepName'
      DataBinding.DataSource = dsWorkFlowStep
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Color = clHotLight
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clHighlightText
      Style.Font.Height = -16
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 0
      Height = 97
      Width = 145
    end
  end
  object ActionList1: TActionList
    Images = dmWorkFlows.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 136
    Top = 79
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
  object datWorkFlowStep: TFDQuery
    OnNewRecord = datWorkFlowStepNewRecord
    Connection = dmWorkFlows.conWorkFlows
    SQL.Strings = (
      'SELECT *'
      'FROM WorkFlowSteps'
      'WHERE ID = :WorkFlowStepID '
      #9'AND WorkFlowID = :WorkFlowID')
    Left = 56
    Top = 104
    ParamData = <
      item
        Name = 'WORKFLOWSTEPID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'WORKFLOWID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsWorkFlowStep: TDataSource
    DataSet = datWorkFlowStep
    Left = 88
    Top = 104
  end
  object dsDepartments: TDataSource
    DataSet = qryDepartments
    Left = 88
    Top = 160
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
    Left = 56
    Top = 160
  end
end
