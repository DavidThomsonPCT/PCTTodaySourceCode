object frmNewOptionPricingItem: TfrmNewOptionPricingItem
  Left = 0
  Top = 0
  Caption = 'New Option Pricing Item'
  ClientHeight = 113
  ClientWidth = 419
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object Label1: TLabel
    Left = 59
    Top = 20
    Width = 25
    Height = 15
    Alignment = taRightJustify
    Caption = 'Type'
  end
  object Label2: TLabel
    Left = 17
    Top = 46
    Width = 67
    Height = 15
    Alignment = taRightJustify
    Caption = 'Terminology'
  end
  object btnCreate: TButton
    Left = 176
    Top = 80
    Width = 75
    Height = 25
    Caption = 'Create'
    TabOrder = 0
    OnClick = btnCreateClick
  end
  object cbTypes: TcxLookupComboBox
    Left = 90
    Top = 16
    Properties.Alignment.Horz = taCenter
    Properties.KeyFieldNames = 'Type'
    Properties.ListColumns = <
      item
        FieldName = 'Type'
      end>
    Properties.ListOptions.GridLines = glNone
    Properties.ListOptions.ShowHeader = False
    Properties.ListSource = dsTypes
    TabOrder = 1
    Width = 247
  end
  object edtTerminology: TcxTextEdit
    Left = 90
    Top = 42
    Properties.Alignment.Horz = taCenter
    TabOrder = 2
    Width = 247
  end
  object qryTypes: TADODataSet
    Connection = dmOptionsPricing.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT [Type] '#13#10'FROM OptionsPricing'#13#10'WHERE [Type] IS NO' +
      'T NULL'#13#10'ORDER BY [Type] '
    Parameters = <>
    Left = 264
    Top = 40
  end
  object dsTypes: TDataSource
    DataSet = qryTypes
    Left = 304
    Top = 40
  end
end
