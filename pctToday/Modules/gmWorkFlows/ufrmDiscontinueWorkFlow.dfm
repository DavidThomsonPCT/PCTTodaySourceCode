object frmDiscontinueWorkFlow: TfrmDiscontinueWorkFlow
  Left = 0
  Top = 0
  Caption = 'Discontinue Work Flow'
  ClientHeight = 149
  ClientWidth = 505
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
  object Label1: TLabel
    Left = 26
    Top = 55
    Width = 91
    Height = 15
    Alignment = taRightJustify
    Caption = 'Work Flow Name'
  end
  object Label2: TLabel
    Left = 93
    Top = 84
    Width = 24
    Height = 15
    Alignment = taRightJustify
    Caption = 'Date'
  end
  object Label3: TLabel
    Left = 104
    Top = 113
    Width = 13
    Height = 15
    Alignment = taRightJustify
    Caption = 'By'
  end
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 505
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
  object edtWorkFlowName: TcxDBTextEdit
    Left = 123
    Top = 52
    DataBinding.DataField = 'WorkFlowName'
    DataBinding.DataSource = dsWorkFlow
    Properties.Alignment.Horz = taCenter
    TabOrder = 1
    Width = 300
  end
  object edtDiscontinuedBy: TcxDBTextEdit
    Left = 123
    Top = 110
    DataBinding.DataField = 'DiscontinuedBy'
    DataBinding.DataSource = dsWorkFlow
    Enabled = False
    Properties.Alignment.Horz = taCenter
    StyleDisabled.TextColor = clWindowText
    TabOrder = 2
    Width = 121
  end
  object edtDiscontinuedDate: TcxDBDateEdit
    Left = 123
    Top = 81
    DataBinding.DataField = 'DiscontinuedDate'
    DataBinding.DataSource = dsWorkFlow
    Properties.Alignment.Horz = taCenter
    Properties.DateButtons = [btnClear, btnToday]
    Properties.DisplayFormat = 'mm/dd/yy'
    Properties.OnChange = edtDiscontinuedDatePropertiesChange
    TabOrder = 3
    Width = 121
  end
  object ActionList1: TActionList
    Images = dmWorkFlows.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 248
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
  object datWorkFlow: TFDQuery
    Connection = dmWorkFlows.conWorkFlows
    SQL.Strings = (
      'SELECT ID'
      #9',WorkFlowName'
      #9',DiscontinuedDate'
      #9',DiscontinuedBy'
      'FROM WorkFlows'
      'WHERE ID  = :WorkFlowID')
    Left = 264
    Top = 80
    ParamData = <
      item
        Name = 'WORKFLOWID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsWorkFlow: TDataSource
    DataSet = datWorkFlow
    Left = 296
    Top = 80
  end
end
