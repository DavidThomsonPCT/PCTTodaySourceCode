object frmSetProjectPath: TfrmSetProjectPath
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Project Path'
  ClientHeight = 90
  ClientWidth = 590
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 590
    Height = 49
    Align = alClient
    TabOrder = 0
    ExplicitLeft = 8
    ExplicitTop = 8
    ExplicitWidth = 689
    ExplicitHeight = 65
    object JvDirectoryEdit1: TJvDirectoryEdit
      Left = 13
      Top = 13
      Width = 556
      Height = 21
      TabOrder = 0
      Text = 'JvDirectoryEdit1'
    end
  end
  object pnlBottom: TPanel
    Left = 0
    Top = 49
    Width = 590
    Height = 41
    Align = alBottom
    TabOrder = 1
    ExplicitLeft = 200
    ExplicitTop = 112
    ExplicitWidth = 185
    DesignSize = (
      590
      41)
    object btnOK: TButton
      Left = 32
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Ok'
      TabOrder = 0
      OnClick = btnOKClick
    end
    object btnCancel: TButton
      Left = 494
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Cancel'
      TabOrder = 1
      OnClick = btnCancelClick
      ExplicitLeft = 664
    end
  end
end
