object frmLargeImagePreview: TfrmLargeImagePreview
  Left = 0
  Top = 0
  Caption = 'Preview'
  ClientHeight = 627
  ClientWidth = 966
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 966
    Height = 627
    Align = alClient
    TabOrder = 0
    ExplicitWidth = 1093
    ExplicitHeight = 734
    object imgPreview: TcxDBImage
      Left = 1
      Top = 1
      Align = alClient
      DataBinding.DataField = 'Preview'
      DataBinding.DataSource = dsPreview
      Properties.FitMode = ifmNormal
      Properties.GraphicClassName = 'TdxSmartImage'
      Properties.PopupMenuLayout.MenuItems = [pmiCopy, pmiSave]
      Properties.ReadOnly = True
      Style.LookAndFeel.NativeStyle = True
      StyleDisabled.LookAndFeel.NativeStyle = True
      StyleFocused.LookAndFeel.NativeStyle = True
      StyleHot.LookAndFeel.NativeStyle = True
      StyleReadOnly.LookAndFeel.NativeStyle = True
      TabOrder = 0
      ZoomingOptions.ShowZoomTrackBar = True
      ExplicitLeft = 8
      ExplicitTop = 8
      ExplicitWidth = 500
      ExplicitHeight = 357
      Height = 625
      Width = 964
    end
  end
  object datPreview: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    CommandText = 'SELECT ID, Preview'#13#10'FROM ArchitectDesignerPlans'#13#10'WHERE ID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 160
    Top = 80
  end
  object dsPreview: TDataSource
    DataSet = datPreview
    Left = 160
    Top = 128
  end
end
