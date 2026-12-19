object frmReassign: TfrmReassign
  Left = 0
  Top = 0
  Caption = 'Reassign'
  ClientHeight = 149
  ClientWidth = 423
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
    Width = 423
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmProdSchedule.imgList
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
    end
    object btnNew: TcxButton
      Left = 115
      Top = 9
      Width = 100
      Height = 25
      Action = acNew
      TabOrder = 1
    end
  end
  object cxLabel1: TcxLabel
    Left = 49
    Top = 54
    Caption = 'Project'
    Properties.Alignment.Horz = taRightJustify
    TabOrder = 1
    AnchorX = 90
  end
  object cxLabel2: TcxLabel
    Left = 38
    Top = 83
    Caption = 'Category'
    Properties.Alignment.Horz = taRightJustify
    TabOrder = 2
    AnchorX = 90
  end
  object cxLabel3: TcxLabel
    Left = 48
    Top = 112
    Caption = 'Version'
    Properties.Alignment.Horz = taRightJustify
    TabOrder = 3
    AnchorX = 90
  end
  object edtProjectName: TcxDBTextEdit
    Left = 96
    Top = 53
    DataBinding.DataField = 'ProjectName'
    DataBinding.DataSource = dsProject
    Enabled = False
    Properties.Alignment.Horz = taCenter
    StyleDisabled.TextColor = clWindowText
    TabOrder = 4
    Width = 250
  end
  object edtCategory: TcxTextEdit
    Left = 96
    Top = 82
    Enabled = False
    Properties.Alignment.Horz = taCenter
    StyleDisabled.TextColor = clWindowText
    TabOrder = 5
    Text = 'edtCategory'
    Width = 250
  end
  object cbVersions: TcxDBLookupComboBox
    Left = 96
    Top = 111
    DataBinding.DataField = 'ContractAddendum'
    DataBinding.DataSource = dsShareHolders
    Properties.Alignment.Horz = taCenter
    Properties.DropDownListStyle = lsFixedList
    Properties.GridMode = True
    Properties.KeyFieldNames = 'ID'
    Properties.ListColumns = <
      item
        FieldName = 'Addendum'
      end>
    Properties.ListOptions.GridLines = glNone
    Properties.ListOptions.ShowHeader = False
    Properties.ListSource = dsVersions
    TabOrder = 6
    Width = 105
  end
  object alDB: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = alDBUpdate
    Left = 64
    Top = 48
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
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New Version'
      OnExecute = acNewExecute
    end
  end
  object qryProject: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID, ProjectName'#13#10'FROM ProductProjects'#13#10'WHERE ID = :Projec' +
      'tID'
    Parameters = <
      item
        Name = 'ProjectID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 112
    Top = 48
  end
  object dsProject: TDataSource
    DataSet = qryProject
    Left = 152
    Top = 48
  end
  object datShareHolders: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    BeforePost = datShareHoldersBeforePost
    CommandText = 
      'DECLARE @PCOID INT = :PCOID'#13#10'DECLARE @PROJECTID INT = :ProjectID' +
      #13#10#13#10'SELECT *'#13#10'FROM PCOProjectStakeHolders'#13#10'WHERE PCOID = @PCOID'#13 +
      #10#9'AND ProjectID = @PROJECTID'
    Parameters = <
      item
        Name = 'PCOID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'ProjectID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 344
    Top = 40
  end
  object dsShareHolders: TDataSource
    DataSet = datShareHolders
    Left = 344
    Top = 72
  end
  object qryVersions: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID'#13#10#9',Addendum'#13#10'FROM ProjectContractAddendum'#13#10'WHERE Proje' +
      'ctID = 403'
    Parameters = <>
    Left = 216
    Top = 88
  end
  object dsVersions: TDataSource
    DataSet = qryVersions
    Left = 248
    Top = 88
  end
end
