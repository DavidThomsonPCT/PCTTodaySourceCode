object frmAddJob: TfrmAddJob
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Add Job'
  ClientHeight = 115
  ClientWidth = 220
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object cxLabel1: TcxLabel
    Left = 59
    Top = 8
    Caption = 'Select Job to Add'
    Properties.Alignment.Horz = taCenter
    TabOrder = 0
    AnchorX = 107
  end
  object cbJobToAdd: TcxComboBox
    Left = 14
    Top = 40
    Properties.Alignment.Horz = taCenter
    Properties.DropDownListStyle = lsFixedList
    Properties.Items.Strings = (
      'Project'
      'Thomas James Job'
      'Misc Job'
      'Add-On'
      'R Job')
    TabOrder = 1
    Width = 185
  end
  object btnOK: TcxButton
    Left = 69
    Top = 72
    Width = 75
    Height = 25
    Caption = 'OK'
    TabOrder = 2
    OnClick = btnOKClick
  end
end
