object frmPickProject: TfrmPickProject
  Left = 0
  Top = 0
  Caption = 'Pick Project'
  ClientHeight = 132
  ClientWidth = 469
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object Label1: TLabel
    Left = 61
    Top = 19
    Width = 37
    Height = 15
    Caption = 'Builder'
  end
  object Label2: TLabel
    Left = 24
    Top = 48
    Width = 72
    Height = 15
    Caption = 'Project Name'
  end
  object cbContractorID: TcxDBLookupComboBox
    Left = 104
    Top = 16
    DataBinding.DataField = 'ContractorID'
    DataBinding.DataSource = dsBuilderProject
    Properties.Alignment.Horz = taCenter
    Properties.DropDownListStyle = lsFixedList
    Properties.GridMode = True
    Properties.KeyFieldNames = 'ContractorID'
    Properties.ListColumns = <
      item
        FieldName = 'BuilderName'
      end>
    Properties.ListOptions.GridLines = glNone
    Properties.ListOptions.ShowHeader = False
    Properties.ListSource = dsContractors
    TabOrder = 0
    Width = 250
  end
  object cbProjectID: TcxDBLookupComboBox
    Left = 102
    Top = 45
    DataBinding.DataField = 'ProjectID'
    DataBinding.DataSource = dsBuilderProject
    Properties.Alignment.Horz = taCenter
    Properties.DropDownListStyle = lsFixedList
    Properties.GridMode = True
    Properties.KeyFieldNames = 'ID'
    Properties.ListColumns = <
      item
        FieldName = 'ProjectName'
      end>
    Properties.ListOptions.GridLines = glNone
    Properties.ListOptions.ShowHeader = False
    Properties.ListSource = dsProjects
    TabOrder = 1
    Width = 250
  end
  object btnCreate: TButton
    Left = 136
    Top = 88
    Width = 177
    Height = 25
    Caption = 'Create Cost Amendment'
    TabOrder = 2
    OnClick = btnCreateClick
  end
  object qryContractors: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT'#13#10#9'C.ID AS ContractorID'#13#10#9',C.Name AS BuilderName'#13 +
      #10'FROM ProductProjects PP'#13#10#9'INNER JOIN Contractor C ON C.ID = PP.' +
      'BuilderID'#13#10'ORDER BY C.Name'#13#10
    Parameters = <>
    Left = 120
    Top = 8
  end
  object dsContractors: TDataSource
    DataSet = qryContractors
    Left = 120
    Top = 40
  end
  object qryProjects: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'*'#13#10'FROM ProductProjects PP'#13#10'WHERE BuilderID = :Contrac' +
      'torID'#13#10#9' AND Status = '#39'Active'#39
    DataSource = dsContractors
    MasterFields = 'ContractorID'
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned, paNullable]
        DataType = ftBCD
        Precision = 10
        Value = 101740000c
      end>
    Left = 384
    Top = 16
  end
  object dsProjects: TDataSource
    DataSet = qryProjects
    Left = 392
    Top = 72
  end
  object datBuilderProject: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 32
    Top = 16
    object datBuilderProjectContractorID: TIntegerField
      FieldName = 'ContractorID'
    end
    object datBuilderProjectProjectID: TIntegerField
      FieldName = 'ProjectID'
    end
  end
  object dsBuilderProject: TDataSource
    DataSet = datBuilderProject
    Left = 64
    Top = 16
  end
end
