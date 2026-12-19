object frmArchitecturalImage: TfrmArchitecturalImage
  Left = 0
  Top = 0
  Caption = 'Architectural Image'
  ClientHeight = 560
  ClientWidth = 826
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
    Width = 826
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
      Images = dmProjectPlansAmendments.ButtonImageList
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
        ImageIndex = 27
        Style = tbsSeparator
      end
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 41
    Width = 826
    Height = 519
    Align = alClient
    TabOrder = 1
    DesignSize = (
      826
      519)
    object iLogo: TDBImage
      Left = 7
      Top = 5
      Width = 812
      Height = 507
      Anchors = [akLeft, akTop, akRight, akBottom]
      DataField = 'Image'
      DataSource = dsImage
      TabOrder = 0
    end
  end
  object dsImage: TDataSource
    DataSet = datImage
    Left = 72
    Top = 104
  end
  object alDB: TActionList
    Images = dmProjectPlansAmendments.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 68
    Top = 164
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
    object acClearLogo: TAction
      Category = 'DBAction'
      Caption = 'Clear Logo'
      ImageIndex = 12
      OnExecute = acClearLogoExecute
    end
  end
  object datImage: TFDQuery
    OnNewRecord = FDQuery1NewRecord
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT ID, Image '
      'FROM ProjectArchitecturalPlan'
      'WHERE ID = :ArchitecturalPlanID'
      '')
    Left = 72
    Top = 57
    ParamData = <
      item
        Name = 'ARCHITECTURALPLANID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
