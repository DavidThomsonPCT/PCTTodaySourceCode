object frmJobNumPart: TfrmJobNumPart
  Left = 0
  Top = 0
  Caption = 'Enter Job # / Part'
  ClientHeight = 107
  ClientWidth = 345
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  TextHeight = 15
  object edtJobNum: TcxTextEdit
    Left = 44
    Top = 8
    Properties.Alignment.Horz = taCenter
    TabOrder = 0
    OnExit = edtJobNumExit
    Width = 69
  end
  object cxLabel1: TcxLabel
    Left = 9
    Top = 9
    Caption = 'Job#'
    TabOrder = 1
  end
  object edtPart: TcxTextEdit
    Left = 232
    Top = 8
    Properties.Alignment.Horz = taCenter
    TabOrder = 2
    OnExit = edtJobNumExit
    Width = 49
  end
  object cxLabel2: TcxLabel
    Left = 201
    Top = 9
    Caption = 'Part'
    TabOrder = 3
  end
  object btnOK: TcxButton
    Left = 124
    Top = 62
    Width = 75
    Height = 25
    Caption = 'OK'
    Enabled = False
    TabOrder = 4
    OnClick = btnOKClick
  end
  object cxLabel3: TcxLabel
    Left = 2
    Top = 37
    Caption = 'Name'
    TabOrder = 5
  end
  object cxDBLabel1: TcxDBLabel
    Left = 44
    Top = 37
    TabOrder = 6
    Height = 19
    Width = 237
  end
  object qryJobInfo: TFDQuery
    Connection = dmMixedConstruction.conMPCS
    SQL.Strings = (
      'SELECT ID, JobNum, Part, Job_Name'
      'FROM PCJobData'
      'WHERE JobNum = :JobNum AND Part = :Part')
    Left = 224
    Top = 48
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PART'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 256
    Top = 48
  end
end
