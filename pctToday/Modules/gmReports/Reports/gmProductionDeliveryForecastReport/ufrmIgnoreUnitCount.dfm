object frmIgnoreUnitCount: TfrmIgnoreUnitCount
  Left = 0
  Top = 0
  Caption = 'Ignore Unit Count'
  ClientHeight = 252
  ClientWidth = 392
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
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 392
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitLeft = 304
    ExplicitTop = 200
    ExplicitWidth = 185
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 78
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmProductionDeliveryForecastReport.ButtonImageList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton2: TToolButton
        Left = 39
        Top = 0
        Action = acCancel
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 392
    Height = 211
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Ignore Unit Count'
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
      Left = 48
      Top = 32
      Caption = 'Job #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 80
    end
    object cxLabel2: TcxLabel
      Left = 210
      Top = 32
      Caption = 'Part'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 235
    end
    object cxLabel3: TcxLabel
      Left = 19
      Top = 61
      Caption = 'Contractor'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 80
    end
    object cxLabel4: TcxLabel
      Left = 4
      Top = 90
      Caption = 'Project Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 80
    end
    object cxLabel5: TcxLabel
      Left = 23
      Top = 119
      Caption = 'Job Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 80
    end
    object edtJobNum: TcxDBTextEdit
      Left = 86
      Top = 31
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 95
    end
    object edtPart: TcxDBTextEdit
      Left = 241
      Top = 31
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 72
    end
    object edtContractor: TcxDBTextEdit
      Left = 86
      Top = 60
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 227
    end
    object edtProjectName: TcxDBTextEdit
      Left = 86
      Top = 89
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 227
    end
    object edtJob_Name: TcxDBTextEdit
      Left = 86
      Top = 118
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 227
    end
    object cxLabel6: TcxLabel
      Left = 86
      Top = 167
      Caption = 'Ignore Unit Count'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 10
      AnchorX = 185
    end
    object cbIgnoreUnitCount: TcxDBImageComboBox
      Left = 191
      Top = 165
      DataBinding.DataField = 'IgnoreUnitCount'
      DataBinding.DataSource = dsProdcutionInfo
      Properties.Alignment.Horz = taCenter
      Properties.Items = <
        item
          Description = 'Yes'
          ImageIndex = 0
          Value = True
        end
        item
          Description = 'No'
          Value = False
        end
        item
        end>
      TabOrder = 11
      Width = 104
    end
  end
  object qryJobInfo: TFDQuery
    Connection = dmProductionDeliveryForecastReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',C.NAme As Contractor'
      #9',P.ProjectName'
      #9',JD.Job_Name'
      'FROM PCJobData JD'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      'WHERE JD.ID = :JobID')
    Left = 176
    Top = 105
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datProductionInfo: TFDQuery
    Connection = dmProductionDeliveryForecastReport.conMPCS
    SQL.Strings = (
      'SELECT JobID'
      #9',IgnoreUnitCount'
      'FROM PCProductionData'
      'WHERE JobID = :JobID')
    Left = 176
    Top = 137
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
    Left = 208
    Top = 105
  end
  object dsProdcutionInfo: TDataSource
    DataSet = datProductionInfo
    Left = 208
    Top = 137
  end
  object ActionList1: TActionList
    Images = dmProductionDeliveryForecastReport.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 56
    Top = 113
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
end
