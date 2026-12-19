object frmFileInfo: TfrmFileInfo
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'File Info'
  ClientHeight = 103
  ClientWidth = 750
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 750
    Height = 103
    Align = alClient
    Buttons = []
    Caption = 'Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitLeft = 8
    ExplicitTop = 8
    ExplicitWidth = 689
    ExplicitHeight = 129
    object Label1: TLabel
      Left = 31
      Top = 32
      Width = 72
      Height = 13
      Alignment = taRightJustify
      Caption = 'File Path/Name'
    end
    object Label2: TLabel
      Left = 30
      Top = 59
      Width = 73
      Height = 13
      Alignment = taRightJustify
      Caption = 'File Association'
    end
    object Label3: TLabel
      Left = 616
      Top = 32
      Width = 101
      Height = 13
      Caption = 'File does not Exist'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object edtFileName: TEdit
      Left = 109
      Top = 29
      Width = 500
      Height = 21
      ReadOnly = True
      TabOrder = 0
    end
    object edtFileAssociation: TEdit
      Left = 109
      Top = 56
      Width = 500
      Height = 21
      ReadOnly = True
      TabOrder = 1
    end
  end
end
