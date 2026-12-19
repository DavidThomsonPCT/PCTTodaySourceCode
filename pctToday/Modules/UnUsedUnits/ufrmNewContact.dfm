object frmNewContact: TfrmNewContact
  Left = 601
  Top = 17
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'New Contact'
  ClientHeight = 155
  ClientWidth = 334
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnShow = FormShow
  DesignSize = (
    334
    155)
  PixelsPerInch = 96
  TextHeight = 13
  object lblContactName: TLabel
    Left = 47
    Top = 44
    Width = 68
    Height = 13
    Caption = 'Contact Name'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object lblTitle: TLabel
    Left = 95
    Top = 68
    Width = 20
    Height = 13
    Caption = 'Title'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object lblAssignedSalesPerson: TLabel
    Left = 8
    Top = 90
    Width = 107
    Height = 13
    Caption = 'Assigned Sales Person'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object edTitle: TcxDBTextEdit
    Left = 120
    Top = 64
    DataBinding.DataField = 'Title'
    TabOrder = 1
    Width = 200
  end
  object cbAssignedSalesPerson: TcxDBComboBox
    Left = 120
    Top = 88
    DataBinding.DataField = 'Assigned_Sales_Person'
    Properties.ReadOnly = False
    Properties.Sorted = True
    TabOrder = 2
    Width = 200
  end
  object edContactName: TcxDBTextEdit
    Left = 120
    Top = 40
    DataBinding.DataField = 'Name'
    TabOrder = 0
    Width = 200
  end
  object lblNewContact: TcxLabel
    Left = 0
    Top = 1
    Anchors = [akLeft, akTop, akRight]
    AutoSize = False
    Caption = 'Enter New Contact Information'
    ParentFont = False
    Properties.Alignment.Horz = taCenter
    Properties.Alignment.Vert = taVCenter
    Style.Font.Charset = ANSI_CHARSET
    Style.Font.Color = clWindowText
    Style.Font.Height = -13
    Style.Font.Name = 'Tahoma'
    Style.Font.Style = [fsBold]
    Style.IsFontAssigned = True
    Height = 25
    Width = 332
  end
  object btnOK: TcxButton
    Left = 194
    Top = 121
    Width = 100
    Height = 25
    Caption = 'OK'
    Default = True
    TabOrder = 4
    OnClick = btnOKClick
    LookAndFeel.Kind = lfOffice11
  end
  object btnCancel: TcxButton
    Left = 37
    Top = 123
    Width = 100
    Height = 25
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 3
    LookAndFeel.Kind = lfOffice11
  end
  object qryContractorInfo: TADOQuery
    Parameters = <>
    Left = 28
  end
end
