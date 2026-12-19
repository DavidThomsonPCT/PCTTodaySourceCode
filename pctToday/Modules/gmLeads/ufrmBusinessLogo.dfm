object frmBusinessLogo: TfrmBusinessLogo
  Left = 0
  Top = 0
  Caption = 'Business Logo'
  ClientHeight = 334
  ClientWidth = 337
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 337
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
      Images = dmLeads.imgLstNavButtons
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
      object btnAdmin: TToolButton
        Left = 99
        Top = 0
        Caption = 'Admin'
        ImageIndex = 20
        Style = tbsCheck
        OnClick = btnAdminClick
      end
      object ToolButton4: TToolButton
        Left = 140
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnPasteLogo: TToolButton
        Left = 148
        Top = 0
        Caption = 'Paste Logo'
        Enabled = False
        ImageIndex = 26
        OnClick = btnPasteLogoClick
      end
      object ToolButton3: TToolButton
        Left = 189
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 27
        Style = tbsSeparator
      end
      object btnClearLogo: TToolButton
        Left = 197
        Top = 0
        Action = acClearLogo
      end
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 41
    Width = 337
    Height = 293
    Align = alClient
    TabOrder = 1
    DesignSize = (
      337
      293)
    object iLogo: TDBImage
      Left = 7
      Top = 5
      Width = 323
      Height = 281
      Anchors = [akLeft, akTop, akRight, akBottom]
      DataField = 'Logo'
      DataSource = dsLogo
      TabOrder = 0
    end
  end
  object datLogo: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    AfterOpen = datLogoAfterOpen
    OnNewRecord = datLogoNewRecord
    CommandText = 
      'SELECT BusinessID, Logo '#13#10'FROM BusinessLogo '#13#10'WHERE BusinessID =' +
      ' :BusinessID'
    Parameters = <
      item
        Name = 'BusinessID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 72
    Top = 56
  end
  object dsLogo: TDataSource
    DataSet = datLogo
    Left = 72
    Top = 104
  end
  object alDB: TActionList
    Images = dmLeads.imgLstNavButtons
    OnUpdate = alDBUpdate
    Left = 68
    Top = 156
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 19
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 18
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acClearLogo: TAction
      Category = 'DBAction'
      Caption = 'Clear Logo'
      ImageIndex = 42
      OnExecute = acClearLogoExecute
    end
  end
end
