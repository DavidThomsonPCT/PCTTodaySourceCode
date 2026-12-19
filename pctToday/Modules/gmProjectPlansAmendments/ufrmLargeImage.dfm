object frmLargeImage: TfrmLargeImage
  Left = 0
  Top = 0
  Caption = 'Photo'
  ClientHeight = 512
  ClientWidth = 612
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 612
    Height = 471
    Align = alClient
    TabOrder = 0
    object img: TcxDBImage
      Left = 1
      Top = 1
      Align = alClient
      DataBinding.DataField = 'Image'
      DataBinding.DataSource = dsRoomImage
      Properties.FitMode = ifmProportionalStretch
      Properties.GraphicClassName = 'TdxSmartImage'
      TabOrder = 0
      Height = 469
      Width = 610
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 471
    Width = 612
    Height = 41
    Align = alBottom
    TabOrder = 1
    object btnOK: TButton
      Left = 257
      Top = 6
      Width = 75
      Height = 25
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
    end
  end
  object qryRoomImage: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID'
      #9',Image'
      'FROM mpcs.dbo.PlanRooms'
      'WHERE ID = :RoomID'
      '')
    Left = 232
    Top = 128
    ParamData = <
      item
        Name = 'ROOMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsRoomImage: TDataSource
    DataSet = qryRoomImage
    Left = 232
    Top = 168
  end
end
