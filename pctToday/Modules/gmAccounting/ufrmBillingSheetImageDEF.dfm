object frmBillingSheetImageDEF: TfrmBillingSheetImageDEF
  Left = 0
  Top = 0
  Caption = 'Billing Sheet'
  ClientHeight = 640
  ClientWidth = 1048
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 1048
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 238
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmAccounting.imgList
      ParentColor = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 9
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnPost: TToolButton
        Left = 9
        Top = 0
        Action = acSave
        ParentShowHint = False
        ShowHint = True
      end
      object btnCancel: TToolButton
        Left = 50
        Top = 0
        Action = acCancel
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton2: TToolButton
        Left = 91
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object btnClearLogo: TToolButton
        Left = 99
        Top = 0
        Action = acClearLogo
      end
      object ToolButton3: TToolButton
        Left = 140
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 19
        Style = tbsSeparator
      end
      object ToolButton4: TToolButton
        Left = 148
        Top = 0
        Action = acNew
      end
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 41
    Width = 1048
    Height = 599
    Align = alClient
    TabOrder = 1
    object iLogo: TDBImage
      Left = 92
      Top = 1
      Width = 955
      Height = 597
      Align = alClient
      DataField = 'Image'
      DataSource = dsImage
      TabOrder = 0
    end
    object grdImages: TcxGrid
      Left = 1
      Top = 1
      Width = 91
      Height = 597
      Align = alLeft
      TabOrder = 1
      object tvImages: TcxGridDBTableView
        DataController.DataSource = dsImage
        DataController.KeyFieldNames = 'ID'
        OptionsView.CellAutoHeight = True
        OptionsView.GridLines = glNone
        OptionsView.GroupByBox = False
        Styles.ContentOdd = dmAccounting.styOddRow
        object tvImagesID: TcxGridDBColumn
          Caption = 'Version'
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
      end
      object lvImages: TcxGridLevel
        GridView = tvImages
      end
    end
  end
  object dsImage: TDataSource
    DataSet = datImage
    Left = 328
    Top = 152
  end
  object alDB: TActionList
    Images = dmAccounting.imgList
    OnUpdate = alDBUpdate
    Left = 332
    Top = 212
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acClearLogo: TAction
      Category = 'DBAction'
      Caption = 'Clear Logo'
      ImageIndex = 18
      OnExecute = acClearLogoExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New Image'
      Hint = 'New Image'
      ImageIndex = 19
      OnExecute = acNewExecute
    end
  end
  object datImage: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    CommandText = 'SELECT ID'#13#10#9',[Image]'#13#10'FROM LotBillingSheetImages'
    Parameters = <>
    Left = 328
    Top = 89
  end
end
