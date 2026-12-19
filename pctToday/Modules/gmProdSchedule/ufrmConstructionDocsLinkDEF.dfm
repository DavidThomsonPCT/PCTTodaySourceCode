object frmConstructionDocsLinkDEF: TfrmConstructionDocsLinkDEF
  Left = 0
  Top = 0
  Caption = 'Construction Docs Link'
  ClientHeight = 85
  ClientWidth = 880
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 880
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmProdSchedule.imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnPost: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton4: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 41
    Width = 880
    Height = 44
    Align = alClient
    TabOrder = 1
    object Label1: TLabel
      Left = 16
      Top = 11
      Width = 123
      Height = 15
      Caption = 'Construction Docs Link'
    end
    object edtConstructionDocs: TcxDBHyperLinkEdit
      Left = 145
      Top = 8
      DataBinding.DataField = 'ConstructionDocs'
      DataBinding.DataSource = dsPCProjectData
      Properties.UsePrefix = upNever
      TabOrder = 0
      Width = 704
    end
  end
  object ActionList1: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = ActionList1Update
    Left = 228
    Top = 8
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object datPCProjectData: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    OnNewRecord = datPCProjectDataNewRecord
    CommandText = 
      'SELECT JobID, ConstructionDocs'#13#10'FROM PCProjectData'#13#10'WHERE JobID ' +
      '= :JobID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 280
    Top = 9
  end
  object dsPCProjectData: TDataSource
    DataSet = datPCProjectData
    Left = 328
    Top = 9
  end
end
