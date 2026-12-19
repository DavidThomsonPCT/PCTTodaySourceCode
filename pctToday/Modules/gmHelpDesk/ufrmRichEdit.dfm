object frmRichEdit: TfrmRichEdit
  Left = 0
  Top = 0
  Caption = 'Rich Edit'
  ClientHeight = 428
  ClientWidth = 635
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnDestroy = FormDestroy
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 41
    Width = 635
    Height = 346
    Align = alClient
    TabOrder = 0
    object cxRichEdit1: TcxRichEdit
      Left = 1
      Top = 1
      Align = alClient
      Properties.AllowObjects = True
      Lines.Strings = (
        'cxRichEdit1')
      TabOrder = 0
      Height = 344
      Width = 633
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 387
    Width = 635
    Height = 41
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      635
      41)
    object btnOK: TButton
      Left = 24
      Top = 8
      Width = 75
      Height = 25
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
    end
    object btnCancel: TButton
      Left = 536
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 1
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 0
    Width = 635
    Height = 41
    Align = alTop
    Caption = 'Toolbar for Bold, Font size, etc.  Not currently supported.'
    TabOrder = 2
  end
end
