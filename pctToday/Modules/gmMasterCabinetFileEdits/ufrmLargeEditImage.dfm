object frmLargeEditImage: TfrmLargeEditImage
  Left = 0
  Top = 0
  Caption = 'Edit Image'
  ClientHeight = 754
  ClientWidth = 958
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 41
    Width = 958
    Height = 713
    Align = alClient
    TabOrder = 0
    object imgPreview: TcxDBImage
      Left = 1
      Top = 1
      Align = alClient
      DataBinding.DataField = 'EditImage'
      DataBinding.DataSource = dsPreview
      Properties.FitMode = ifmNormal
      Properties.GraphicClassName = 'TdxSmartImage'
      Properties.PopupMenuLayout.MenuItems = [pmiCopy, pmiPaste, pmiDelete, pmiSave]
      Properties.ReadOnly = False
      Style.LookAndFeel.NativeStyle = True
      StyleDisabled.LookAndFeel.NativeStyle = True
      StyleFocused.LookAndFeel.NativeStyle = True
      StyleHot.LookAndFeel.NativeStyle = True
      StyleReadOnly.LookAndFeel.NativeStyle = True
      TabOrder = 0
      ZoomingOptions.ShowZoomTrackBar = True
      Height = 711
      Width = 956
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 958
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar2: TToolBar
      Left = 1
      Top = 1
      Width = 144
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar2'
      Images = dmMasterCabinetFileEdits.ButtonImageList
      TabOrder = 0
      object ToolButton2: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton4: TToolButton
        Left = 39
        Top = 0
        Action = acCancel
      end
      object ToolButton3: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Action = acNew
      end
    end
  end
  object dsPreview: TDataSource
    DataSet = datPreview
    Left = 208
    Top = 144
  end
  object datPreview: TFDQuery
    AfterPost = datPreviewAfterPost
    OnNewRecord = datPreviewNewRecord
    Connection = dmMasterCabinetFileEdits.conMPCS
    SQL.Strings = (
      'SELECT ID'
      #9',EditID'
      #9',EditImage'
      'FROM MasterCabinetFileEditImages'
      'WHERE ID = :ID')
    Left = 208
    Top = 80
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object alDB: TActionList
    Images = dmMasterCabinetFileEdits.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 320
    Top = 72
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object delImageRecord: TFDCommand
    Connection = dmMasterCabinetFileEdits.conMPCS
    CommandText.Strings = (
      'DELETE FROM MasterCabinetFileEditImages WHERE ID = :ID')
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 136
    Top = 249
  end
end
