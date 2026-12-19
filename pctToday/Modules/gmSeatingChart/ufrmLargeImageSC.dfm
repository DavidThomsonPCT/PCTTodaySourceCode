object frmLargeImageSC: TfrmLargeImageSC
  Left = 0
  Top = 0
  Caption = 'Photo'
  ClientHeight = 512
  ClientWidth = 612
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
    Width = 612
    Height = 471
    Align = alClient
    TabOrder = 0
    object img: TcxImage
      Left = 1
      Top = 1
      Align = alClient
      Properties.FitMode = ifmFill
      Properties.GraphicClassName = 'TdxSmartImage'
      TabOrder = 0
      Height = 469
      Width = 610
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 471
    Width = 612
    Height = 41
    Align = alBottom
    TabOrder = 1
    object btnOK: TButton
      Left = 257
      Top = 6
      Width = 75
      Height = 25
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
    end
  end
end
