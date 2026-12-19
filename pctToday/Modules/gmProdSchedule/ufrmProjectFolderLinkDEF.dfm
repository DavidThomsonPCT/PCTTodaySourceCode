object frmProjectFolderLinkDEF: TfrmProjectFolderLinkDEF
  Left = 0
  Top = 0
  Caption = 'Project Folder Link'
  ClientHeight = 110
  ClientWidth = 807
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
    Width = 807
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
    Width = 807
    Height = 69
    Align = alClient
    TabOrder = 1
    object Label1: TLabel
      Left = 16
      Top = 24
      Width = 98
      Height = 15
      Caption = 'Project Folder Link'
    end
    object edtProjectFolderLink: TcxDBTextEdit
      Left = 120
      Top = 21
      DataBinding.DataField = 'ProjectFolderLink'
      DataBinding.DataSource = dsProductProjects
      TabOrder = 0
      Width = 641
    end
  end
  object ActionList1: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = ActionList1Update
    Left = 188
    Top = 16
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
  object datProductProjects: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    BeforePost = datProductProjectsBeforePost
    CommandText = 
      'SELECT ID, ProjectFolderLink'#13#10'FROM ProductProjects'#13#10'WHERE ID = :' +
      'ProjectID'#13#10
    Parameters = <
      item
        Name = 'ProjectID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 280
    Top = 9
  end
  object dsProductProjects: TDataSource
    DataSet = datProductProjects
    Left = 328
    Top = 9
  end
end
