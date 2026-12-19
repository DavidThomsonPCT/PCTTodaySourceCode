object frmOptionsProgramRules: TfrmOptionsProgramRules
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Options Program Rules'
  ClientHeight = 128
  ClientWidth = 293
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  TextHeight = 15
  object TPanel
    Left = 0
    Top = 0
    Width = 293
    Height = 128
    Align = alClient
    TabOrder = 0
    ExplicitLeft = 32
    ExplicitTop = 32
    ExplicitWidth = 513
    ExplicitHeight = 281
    object cxButton1: TcxButton
      Left = 48
      Top = 24
      Width = 201
      Height = 25
      Caption = 'Structural Options'
      TabOrder = 0
      OnClick = cxButton1Click
    end
    object cxButton2: TcxButton
      Left = 48
      Top = 72
      Width = 201
      Height = 25
      Caption = 'Group Options'
      TabOrder = 1
      OnClick = cxButton2Click
    end
  end
end
