inherited frm: Tfrm
  Left = 2104
  Top = 53
  Caption = 'Parts - Construction Type'
  ClientHeight = 599
  ClientWidth = 1235
  ExplicitWidth = 1253
  ExplicitHeight = 639
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 580
    Width = 1235
    ExplicitTop = 345
    ExplicitWidth = 863
  end
  object Panel1: TPanel [1]
    Left = 24
    Top = 24
    Width = 1203
    Height = 65
    ParentBackground = False
    TabOrder = 1
  end
  object Panel2: TPanel [2]
    Left = 24
    Top = 104
    Width = 1203
    Height = 449
    ParentBackground = False
    TabOrder = 2
    object grd: TcxGrid
      Left = 8
      Top = 16
      Width = 401
      Height = 305
      TabOrder = 0
      object tv: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        DataController.DataSource = dsPartsConstruction
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        object tvDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          Width = 174
        end
        object tvFramed: TcxGridDBColumn
          DataBinding.FieldName = 'Framed'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.ValueChecked = '1'
          Properties.ValueUnchecked = '0'
          HeaderAlignmentHorz = taCenter
        end
        object tvEuro: TcxGridDBColumn
          DataBinding.FieldName = 'Euro'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.ValueChecked = '1'
          Properties.ValueUnchecked = '0'
          HeaderAlignmentHorz = taCenter
        end
        object tvCloset: TcxGridDBColumn
          DataBinding.FieldName = 'Closet'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.ValueChecked = '1'
          Properties.ValueUnchecked = '0'
          HeaderAlignmentHorz = taCenter
        end
      end
      object lv: TcxGridLevel
        GridView = tv
      end
    end
    object Button1: TButton
      Left = 1048
      Top = 32
      Width = 75
      Height = 25
      Caption = 'Button1'
      TabOrder = 1
      OnClick = Button1Click
    end
    object DBGrid1: TDBGrid
      Left = 432
      Top = 16
      Width = 553
      Height = 417
      DataSource = dsParts
      TabOrder = 2
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'PartID'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Description'
          Width = 150
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ConstructionTypeID'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'PartTypeID'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DisplaySequence'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Active'
          Visible = True
        end>
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 62
    Top = 88
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 62
    Top = 126
  end
  inherited tmrCheckUpdate: TTimer
    Left = 62
    Top = 52
  end
  object qryPartsConstruction: TADODataSet
    Connection = dmParts.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'P.Description'#13#10#9',MAX(CASE WHEN P.ConstructionTypeID = ' +
      '1 THEN 1 ELSE 0 END) AS Framed'#13#10#9',MAX(CASE WHEN P.ConstructionTy' +
      'peID = 2 THEN 1 ELSE 0 END) AS Euro'#13#10#9',MAX(CASE WHEN P.Construct' +
      'ionTypeID = 3 THEN 1 ELSE 0 END) AS Closet'#13#10'FROM _MfgPart P'#13#10#9'LE' +
      'FT OUTER JOIN _MfgConstructionType CT ON CT.ConstructionTypeID =' +
      ' P.ConstructionTypeID'#13#10'WHERE P.Description LIKE '#39'Part Test'#39#13#10'GRO' +
      'UP BY P.Description'
    Parameters = <>
    Left = 192
    Top = 208
  end
  object dsPartsConstruction: TDataSource
    DataSet = cdsPartsConstruction
    Left = 288
    Top = 208
  end
  object dspPartsConstruction: TDataSetProvider
    DataSet = qryPartsConstruction
    Left = 224
    Top = 208
  end
  object cdsPartsConstruction: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspPartsConstruction'
    Left = 256
    Top = 208
  end
  object datParts: TADODataSet
    Connection = dmParts.conMPCS
    CursorType = ctStatic
    CommandText = 'SELECT * FROM _MfgPart ORDER BY PartID DESC'
    Parameters = <>
    Left = 192
    Top = 248
  end
  object dspParts: TDataSetProvider
    DataSet = datParts
    Left = 224
    Top = 248
  end
  object cdsParts: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspParts'
    Left = 256
    Top = 248
  end
  object dsParts: TDataSource
    DataSet = cdsParts
    Left = 288
    Top = 248
  end
end
