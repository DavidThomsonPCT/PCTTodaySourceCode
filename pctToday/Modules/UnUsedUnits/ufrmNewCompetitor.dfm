object frmNewCompetitor: TfrmNewCompetitor
  Left = 0
  Top = 0
  Caption = 'Add a New Competitor'
  ClientHeight = 372
  ClientWidth = 755
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 755
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitLeft = 6
    ExplicitTop = 8
    ExplicitWidth = 749
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmCompetitors.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnSave: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
  end
  object ActionList1: TActionList
    Images = dmCompetitors.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 40
    Top = 56
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changed'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Caption = 'New Competitor'
      Hint = 'Add a New Competitor'
      ImageIndex = 6
      OnExecute = acNewExecute
    end
  end
  object datCompetitor: TADODataSet
    Connection = dmCompetitors.conMPCS
    CommandText = 'SELECT *'#13#10'FROM Competitors'#13#10'WHERE ID = :CompetitorID'
    Parameters = <
      item
        Name = 'CompetitorID'
        Size = -1
        Value = Null
      end>
    Left = 40
    Top = 112
  end
  object dsCompetitor: TDataSource
    DataSet = datCompetitor
    Left = 40
    Top = 160
  end
end
