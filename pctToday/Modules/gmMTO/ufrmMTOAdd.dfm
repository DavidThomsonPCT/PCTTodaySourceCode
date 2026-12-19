object frmMTOAdd: TfrmMTOAdd
  Left = 2244
  Top = 16
  Caption = 'Enter Job# and Part'
  ClientHeight = 95
  ClientWidth = 272
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  TextHeight = 15
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 272
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmMTO.imgList
    TabOrder = 1
    ExplicitWidth = 259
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
      Caption = 'btnPost'
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object ToolButton4: TToolButton
      Left = 47
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 39
    Width = 272
    Height = 56
    Align = alClient
    TabOrder = 0
    ExplicitLeft = 8
    ExplicitTop = 63
    ExplicitWidth = 379
    ExplicitHeight = 152
    object Label1: TLabel
      Left = 13
      Top = 19
      Width = 28
      Height = 15
      Caption = 'Job #'
    end
    object Label2: TLabel
      Left = 131
      Top = 19
      Width = 21
      Height = 15
      Caption = 'Part'
    end
    object edJobnum: TcxTextEdit
      Left = 47
      Top = 16
      Properties.Alignment.Horz = taCenter
      Properties.OnChange = edJobnumPropertiesChange
      TabOrder = 0
      Width = 70
    end
    object cbParts: TcxLookupComboBox
      Left = 158
      Top = 16
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'Part'
      Properties.ListColumns = <
        item
          FieldName = 'Part'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsParts
      TabOrder = 1
      Width = 59
    end
  end
  object datNewMTO: TFDQuery
    Connection = dmMTO.conMPCS
    SQL.Strings = (
      'DECLARE @JOBID INT =  :JobID'
      'DECLARE @USERID VARCHAR(10) = :UserID'
      ''
      
        'INSERT INTO MTO (JobID, MTO_LoggedInDate, MTO_LoggedInBy, MTO_St' +
        'age) '
      'VALUES (@JobID, GETDATE(), @UserID, '#39'1 - MTOs in Progress'#39') '
      ''
      'SELECT @@IDENTITY AS '#39'Identity'#39)
    Left = 88
    Top = 7
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryParts: TFDQuery
    Connection = dmMTO.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID, JobNum, Part '
      'FROM PCJobData '
      'WHERE JobNum = :JobNum'
      'ORDER BY Part')
    Left = 152
    Top = 15
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qrySearch: TFDQuery
    Connection = dmMTO.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    Left = 208
    Top = 8
  end
  object dsParts: TDataSource
    DataSet = qryParts
    Left = 184
    Top = 15
  end
end
