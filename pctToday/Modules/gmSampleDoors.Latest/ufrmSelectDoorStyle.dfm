object frmSelectDoorStyle: TfrmSelectDoorStyle
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Select Door Style'
  ClientHeight = 74
  ClientWidth = 418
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
    Left = 48
    Top = 9
    Caption = 'Door Style'
    TabOrder = 0
  end
  object btnOK: TcxButton
    Left = 159
    Top = 37
    Width = 105
    Height = 24
    Caption = 'OK'
    ModalResult = 1
    TabOrder = 1
  end
  object cbOPID: TcxLookupComboBox
    Left = 112
    Top = 8
    Properties.Alignment.Horz = taCenter
    Properties.ClearKey = 46
    Properties.DropDownListStyle = lsFixedList
    Properties.KeyFieldNames = 'OPID'
    Properties.ListColumns = <
      item
        FieldName = 'Terminology'
      end>
    Properties.ListOptions.GridLines = glNone
    Properties.ListOptions.ShowHeader = False
    Properties.ListSource = dsStyles
    Properties.OnChange = cbOPIDPropertiesChange
    TabOrder = 2
    Width = 200
  end
  object qryStyles: TFDQuery
    Connection = dmSampleDoors.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DS.OPID'
      #9',OP.Terminology'
      'FROM DoorStyles DS'
      #9'INNER JOIN OptionsPricing OP ON OP.OPID = DS.OPID '
      'ORDER BY TRY_CONVERT(INT, DoorLinkValue), Terminology'
      '')
    Left = 272
    Top = 8
  end
  object dsStyles: TDataSource
    DataSet = qryStyles
    Left = 312
    Top = 8
  end
end
