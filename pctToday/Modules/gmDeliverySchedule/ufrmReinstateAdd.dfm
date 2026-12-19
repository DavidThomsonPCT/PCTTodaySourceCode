object frmReinstateAdd: TfrmReinstateAdd
  Left = 1404
  Top = 326
  Caption = 'Add New Reinstate'
  ClientHeight = 176
  ClientWidth = 198
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OnCreate = FormCreate
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 198
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = frmDeliverySchedule.Images
    TabOrder = 0
    ExplicitWidth = 206
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 8
      Top = 0
      Caption = 'btnPost'
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object ToolButton2: TToolButton
      Left = 47
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 1
      Style = tbsSeparator
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 39
    Width = 198
    Height = 142
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 206
    object Label1: TLabel
      Left = 16
      Top = 19
      Width = 28
      Height = 13
      Caption = 'Job #'
    end
    object Label2: TLabel
      Left = 130
      Top = 19
      Width = 20
      Height = 13
      Caption = 'Part'
    end
    object Label3: TLabel
      Left = 16
      Top = 43
      Width = 172
      Height = 13
      Caption = 'Reinstate Committed Delivery Date:'
    end
    object lblServices: TLabel
      Left = 45
      Top = 84
      Width = 113
      Height = 13
      Caption = 'Services to be Provided'
    end
    object edJobnum: TcxTextEdit
      Left = 47
      Top = 16
      TabOrder = 0
      Width = 70
    end
    object edPart: TcxTextEdit
      Left = 156
      Top = 16
      TabOrder = 1
      Width = 31
    end
    object edReCommittedDelDT: TcxDateEdit
      Left = 36
      Top = 60
      Properties.ShowTime = False
      TabOrder = 2
      Width = 135
    end
    object cbServices: TcxComboBox
      Left = 36
      Top = 103
      Properties.Items.Strings = (
        'Delivery/Install'
        'Delivery Only'
        'Install Only')
      TabOrder = 3
      Width = 135
    end
  end
end
