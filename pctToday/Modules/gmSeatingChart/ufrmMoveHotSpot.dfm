object frmMoveHotSpot: TfrmMoveHotSpot
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Move a Hotspot'
  ClientHeight = 196
  ClientWidth = 348
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  PrintScale = poNone
  Scaled = False
  OnShow = FormShow
  TextHeight = 13
  object pnlHeader: TPanel
    Left = 0
    Top = 0
    Width = 348
    Height = 41
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 16
      Width = 82
      Height = 13
      Caption = 'Current Occupier'
    end
    object dtDBStaticText1: TDBText
      Left = 107
      Top = 16
      Width = 93
      Height = 13
      AutoSize = True
      DataField = 'Occupier'
      DataSource = dsHotspot
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object pnlFooter: TPanel
    Left = 0
    Top = 155
    Width = 348
    Height = 41
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      348
      41)
    object btnCancel: TButton
      Left = 260
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Cancel'
      TabOrder = 0
      OnClick = btnCancelClick
    end
    object btnOk: TButton
      Left = 179
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Ok'
      TabOrder = 1
      OnClick = btnOkClick
    end
  end
  object pnlBody: TPanel
    Left = 0
    Top = 41
    Width = 348
    Height = 114
    Align = alClient
    TabOrder = 2
    object Label2: TLabel
      Left = 16
      Top = 35
      Width = 86
      Height = 13
      Caption = 'Current X Position'
    end
    object Label3: TLabel
      Left = 16
      Top = 67
      Width = 86
      Height = 13
      Caption = 'Current Y Position'
    end
    object Label4: TLabel
      Left = 172
      Top = 35
      Width = 70
      Height = 13
      Caption = 'New X Position'
    end
    object Label5: TLabel
      Left = 172
      Top = 67
      Width = 70
      Height = 13
      Caption = 'New Y Position'
    end
    object stXPos: TDBText
      Left = 109
      Top = 35
      Width = 50
      Height = 17
      Alignment = taCenter
      DataField = 'X'
      DataSource = dsHotspot
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object stYPos: TDBText
      Left = 109
      Top = 67
      Width = 50
      Height = 17
      Alignment = taCenter
      DataField = 'Y'
      DataSource = dsHotspot
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object seXPos: TcxSpinEdit
      Left = 248
      Top = 32
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 57
    end
    object seYPos: TcxSpinEdit
      Left = 248
      Top = 64
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 57
    end
  end
  object dsHotspot: TDataSource
    DataSet = datHotspot
    Left = 224
    Top = 8
  end
  object datHotspot: TFDQuery
    Connection = dmSeatingChart.conHR
    SQL.Strings = (
      'SELECT'
      #9'HS.HotSpotID'
      #9',HS.FKPlanID'
      #9',CASE'
      #9#9'WHEN HS.FKOccupierID IS NULL THEN '#39'** Empty **'#39
      #9#9'ELSE RTRIM(E.FirstName + '#39' '#39' + E.LastName)'
      #9'END AS Occupier'
      #9',HS.X'
      #9',HS.Y'
      #9',HS.Height'
      #9',HS.Width'
      'FROM dbo.HotSpot HS'
      #9'LEFT OUTER JOIN vEmployeeList E ON (E.ID = HS.FKOccupierID)'
      'WHERE HS.HotSpotID =  :HotSpotID'
      '')
    Left = 176
    Top = 9
    ParamData = <
      item
        Name = 'HOTSPOTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object cmdWork: TFDCommand
    Connection = dmSeatingChart.conHR
    Left = 216
    Top = 65
  end
end
