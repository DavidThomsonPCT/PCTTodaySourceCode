object frmLotAssignmentConfirmation: TfrmLotAssignmentConfirmation
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Lot Assignment Confirmation'
  ClientHeight = 203
  ClientWidth = 387
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object TPanel
    Left = 0
    Top = 162
    Width = 387
    Height = 41
    Align = alBottom
    TabOrder = 0
    DesignSize = (
      387
      41)
    object Button1: TButton
      Left = 216
      Top = 6
      Width = 65
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Yes'
      ModalResult = 6
      TabOrder = 0
    end
    object Button2: TButton
      Left = 312
      Top = 6
      Width = 65
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'No'
      ModalResult = 7
      TabOrder = 1
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 387
    Height = 162
    Align = alClient
    TabOrder = 1
    object cxLabel1: TcxLabel
      Left = 16
      Top = 16
      Caption = 'Are you sure you want to Assign <Lots> to PCO # <PCONumber>?'
      TabOrder = 0
    end
    object cxLabel2: TcxLabel
      Left = 16
      Top = 41
      Caption = 'You are about to change :'
      TabOrder = 1
    end
    object cxLabel3: TcxLabel
      Left = 119
      Top = 66
      Caption = 'Selections Complete Lots'
      TabOrder = 2
    end
    object cxLabel4: TcxLabel
      Left = 119
      Top = 91
      Caption = 'Finalized Lots'
      TabOrder = 3
    end
    object cxLabel5: TcxLabel
      Left = 119
      Top = 116
      Caption = 'Shipped Lots'
      TabOrder = 4
    end
    object lbCompleteCount: TcxDBLabel
      Left = 14
      Top = 66
      AutoSize = True
      DataBinding.DataField = 'SelectionsCompleteCount'
      DataBinding.DataSource = dsConfirm
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 5
      Visible = False
      AnchorX = 113
    end
    object lbFinalizedCount: TcxDBLabel
      Left = 20
      Top = 91
      AutoSize = True
      DataBinding.DataField = 'FinalizedCount'
      DataBinding.DataSource = dsConfirm
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      Visible = False
      AnchorX = 113
    end
    object lbShippedCount: TcxDBLabel
      Left = 23
      Top = 118
      AutoSize = True
      DataBinding.DataField = 'ShippedCount'
      DataBinding.DataSource = dsConfirm
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 7
      Visible = False
      AnchorX = 113
    end
    object lbComplete: TcxLabel
      Left = 47
      Top = 66
      Caption = 'lbComplete'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 8
      AnchorX = 113
    end
    object lbShipped: TcxLabel
      Left = 56
      Top = 116
      Caption = 'lbShipped'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 9
      AnchorX = 113
    end
  end
  object lbFinalized: TcxLabel
    Left = 53
    Top = 91
    Caption = 'lbFinalized'
    Properties.Alignment.Horz = taRightJustify
    TabOrder = 2
    AnchorX = 113
  end
  object qryConfirm: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      
        #9'SUM(CASE WHEN PD.AllSelectionsCompleteDate IS NOT NULL THEN 1 E' +
        'LSE 0 END) AS SelectionsCompleteCount'
      
        #9',SUM(CASE WHEN JD.Finalized_Sales IS NOT NULL THEN 1 ELSE 0 END' +
        ') AS FinalizedCount'
      
        #9',SUM(CASE WHEN JD.Shipped IS NOT NULL THEN 1 ELSE 0 END) AS Shi' +
        'ppedCount'
      ' '#9',COUNT(*) AS LotCount'
      'FROM PCJobData JD'
      #9'INNER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      'WHERE JD.ProjectID =  :ProjectID '
      #9'AND LEN(ISNULL(JD.Lot_Num,'#39#39')) > 0')
    Left = 200
    Top = 96
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsConfirm: TDataSource
    DataSet = qryConfirm
    Left = 232
    Top = 96
  end
end
