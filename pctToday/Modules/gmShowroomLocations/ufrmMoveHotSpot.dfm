object frmMoveHotSpot: TfrmMoveHotSpot
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Move a Hotspot'
  ClientHeight = 221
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
  object pnlFooter: TPanel
    Left = 0
    Top = 180
    Width = 348
    Height = 41
    Align = alBottom
    TabOrder = 0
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
    Top = 0
    Width = 348
    Height = 180
    Align = alClient
    TabOrder = 1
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
    object Label6: TLabel
      Left = 31
      Top = 99
      Width = 71
      Height = 13
      Caption = 'Current Height'
    end
    object stHeight: TDBText
      Left = 109
      Top = 99
      Width = 50
      Height = 17
      Alignment = taCenter
      DataField = 'Height'
      DataSource = dsHotspot
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 187
      Top = 99
      Width = 55
      Height = 13
      Caption = 'New Height'
    end
    object Label8: TLabel
      Left = 34
      Top = 131
      Width = 68
      Height = 13
      Caption = 'Current Width'
    end
    object stWidth: TDBText
      Left = 109
      Top = 131
      Width = 50
      Height = 17
      Alignment = taCenter
      DataField = 'Width'
      DataSource = dsHotspot
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label9: TLabel
      Left = 187
      Top = 131
      Width = 52
      Height = 13
      Caption = 'New Width'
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
    object seHeight: TcxSpinEdit
      Left = 248
      Top = 96
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 57
    end
    object seWidth: TcxSpinEdit
      Left = 248
      Top = 128
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      Width = 57
    end
  end
  object dsHotspot: TDataSource
    DataSet = datHotspot
    Left = 80
    Top = 24
  end
  object datHotspot: TFDQuery
    Connection = dmShowroomLocations.conMPCS
    SQL.Strings = (
      'SELECT'
      #9'HS.HotSpotID'
      #9',HS.X'
      #9',HS.Y'
      #9',HS.Height'
      #9',HS.Width'
      'FROM dbo.ShowroomHotSpot HS'
      'WHERE HS.HotSpotID =  :HotSpotID'
      '')
    Left = 48
    Top = 25
    ParamData = <
      item
        Name = 'HOTSPOTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object cmdWork: TFDCommand
    Connection = dmShowroomLocations.conMPCS
    Left = 64
    Top = 81
  end
end
