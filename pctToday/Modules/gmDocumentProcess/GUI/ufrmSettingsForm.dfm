object frmSettingsForm: TfrmSettingsForm
  Left = 0
  Top = 0
  Caption = 'Settings'
  ClientHeight = 340
  ClientWidth = 584
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object lblServer: TLabel
    Left = 112
    Top = 21
    Width = 32
    Height = 15
    Caption = 'Server'
  end
  object lblRootFolder: TLabel
    Left = 83
    Top = 61
    Width = 61
    Height = 15
    Caption = 'Root Folder'
  end
  object lblInboundFolder: TLabel
    Left = 63
    Top = 101
    Width = 81
    Height = 15
    Caption = 'Inbound Folder'
  end
  object lblServiceServer: TLabel
    Left = 72
    Top = 141
    Width = 72
    Height = 15
    Caption = 'Service Server'
  end
  object lblEmailServer: TLabel
    Left = 72
    Top = 181
    Width = 64
    Height = 15
    Caption = 'Email Server'
  end
  object lblEmailPort: TLabel
    Left = 72
    Top = 221
    Width = 54
    Height = 15
    Caption = 'Email Port'
  end
  object edtServer: TEdit
    Left = 150
    Top = 18
    Width = 350
    Height = 23
    TabOrder = 0
  end
  object edtRootFolder: TEdit
    Left = 150
    Top = 58
    Width = 350
    Height = 23
    TabOrder = 1
  end
  object edtInboundFolder: TEdit
    Left = 150
    Top = 98
    Width = 350
    Height = 23
    TabOrder = 2
  end
  object edtServiceServer: TEdit
    Left = 150
    Top = 138
    Width = 350
    Height = 23
    TabOrder = 6
  end
  object edtEmailServer: TEdit
    Left = 150
    Top = 178
    Width = 350
    Height = 23
    TabOrder = 7
  end
  object edtEmailPort: TEdit
    Left = 150
    Top = 218
    Width = 100
    Height = 23
    TabOrder = 5
  end
  object btnSave: TButton
    Left = 308
    Top = 292
    Width = 100
    Height = 25
    Caption = 'Save'
    TabOrder = 3
    OnClick = btnSaveClick
  end
  object btnCancel: TButton
    Left = 418
    Top = 292
    Width = 100
    Height = 25
    Caption = 'Cancel'
    TabOrder = 4
    OnClick = btnCancelClick
  end
end
