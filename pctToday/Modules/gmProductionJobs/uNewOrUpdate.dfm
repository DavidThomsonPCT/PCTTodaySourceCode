object frmNewOrUpdate: TfrmNewOrUpdate
  Left = 0
  Top = 0
  Caption = 'Production Data Entry'
  ClientHeight = 269
  ClientWidth = 315
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poMainFormCenter
  TextHeight = 15
  object btnImportNew: TButton
    Left = 48
    Top = 16
    Width = 209
    Height = 45
    Caption = 'Import New'
    TabOrder = 0
    OnClick = btnImportNewClick
  end
  object frmNewOrUpdate: TButton
    Left = 48
    Top = 96
    Width = 209
    Height = 45
    Caption = 'Import Update'
    TabOrder = 1
    OnClick = frmNewOrUpdateClick
  end
  object btnCustom: TButton
    Left = 48
    Top = 200
    Width = 209
    Height = 45
    Caption = 'Custom Update'
    TabOrder = 2
    OnClick = btnCustomClick
  end
end
