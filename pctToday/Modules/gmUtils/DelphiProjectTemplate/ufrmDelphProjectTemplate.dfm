object ufrmDelphiProjectTemplate: TufrmDelphiProjectTemplate
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Delphi Project Template'
  ClientHeight = 72
  ClientWidth = 468
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Menu = MainMenu1
  Position = poMainFormCenter
  OnShow = FormShow
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 468
    Height = 72
    Align = alClient
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 40
      Width = 68
      Height = 13
      Caption = 'Project Name:'
    end
    object Label2: TLabel
      Left = 19
      Top = 13
      Width = 65
      Height = 13
      Caption = 'Project Type:'
    end
    object edtProjectName: TEdit
      Left = 90
      Top = 37
      Width = 207
      Height = 21
      TabOrder = 1
      TextHint = 'New Project Name e.g. gmNumpty'
    end
    object btnCreateProject: TButton
      Left = 360
      Top = 8
      Width = 91
      Height = 25
      Caption = 'Create Project'
      TabOrder = 2
      OnClick = btnCreateProjectClick
    end
    object cbProjectType: TcxImageComboBox
      Left = 90
      Top = 10
      Properties.Items = <>
      TabOrder = 0
      Width = 199
    end
  end
  object qryTemplate: TFDQuery
    Connection = dmTemplate.conn
    FetchOptions.AssignedValues = [evCache]
    FetchOptions.Cache = [fiBlobs, fiMeta]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ProjectTemplate'
      'WHERE ProjectTypeID = :ID')
    Left = 168
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsTemplate: TDataSource
    DataSet = qryTemplate
    Left = 224
  end
  object MainMenu1: TMainMenu
    Left = 280
    object File1: TMenuItem
      Caption = 'File'
      object SetProjectPath1: TMenuItem
        Caption = 'Set Project Path'
        OnClick = SetProjectPath1Click
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object N2: TMenuItem
        Caption = 'Code'
        OnClick = N2Click
      end
    end
  end
  object qryProjectType: TFDQuery
    Connection = dmTemplate.conn
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM  ProjectType'
      'ORDER BY Description')
    Left = 328
    Top = 8
  end
  object dsProjectType: TDataSource
    DataSet = qryProjectType
    Left = 392
    Top = 8
  end
end
