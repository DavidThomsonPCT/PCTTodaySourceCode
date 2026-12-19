object frmProjectDEF: TfrmProjectDEF
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Project Data Entry'
  ClientHeight = 121
  ClientWidth = 582
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlProject: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 582
    Height = 80
    Align = alClient
    Buttons = []
    Caption = 'Project'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object Label1: TLabel
      Left = 18
      Top = 35
      Width = 32
      Height = 13
      Alignment = taRightJustify
      Caption = 'Builder'
    end
    object Label2: TLabel
      Left = 226
      Top = 35
      Width = 64
      Height = 13
      Alignment = taRightJustify
      Caption = 'Project Name'
    end
    object edtProjectName: TcxDBTextEdit
      Left = 296
      Top = 32
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsProductProjects
      TabOrder = 0
      Width = 249
    end
    object cbBuilderID: TcxDBLookupComboBox
      Left = 56
      Top = 32
      DataBinding.DataField = 'BuilderID'
      DataBinding.DataSource = dsProductProjects
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsBuilders
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 145
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 582
    Height = 41
    Align = alTop
    TabOrder = 1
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
      Images = dmProductProjectSchedule.ButtonImageList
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
  object alDB: TActionList
    Images = dmProductProjectSchedule.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 368
    Top = 8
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
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object datProductProjects: TFDQuery
    BeforePost = datProductProjectsBeforePost
    Connection = dmProductProjectSchedule.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM ProductProjects'
      'WHERE ID = :ProjectID')
    Left = 184
    Top = 8
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsProductProjects: TDataSource
    DataSet = datProductProjects
    Left = 216
    Top = 8
  end
  object qryBuilders: TFDQuery
    Connection = dmProductProjectSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9' C.ID'
      #9',C.Name'
      #9',C.OpenClosedID'
      #9',R.Status'
      'FROM Contractor C'
      
        #9'INNER JOIN ContractorOpenClosedReason R ON R.ID = C.OpenClosedI' +
        'D'
      'WHERE C.Customer_Type = '#39'Builder'#39' AND R.Status <> '#39'Closed'#39
      'ORDER BY C.Name')
    Left = 280
    Top = 8
  end
  object dsBuilders: TDataSource
    DataSet = qryBuilders
    Left = 312
    Top = 8
  end
  object qryProjectNameExists: TFDQuery
    Connection = dmProductProjectSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS Count'
      'FROM ProductProjects '
      'WHERE ProjectName = :ProjectName')
    Left = 456
    Top = 8
    ParamData = <
      item
        Name = 'PROJECTNAME'
        DataType = ftString
        ParamType = ptInput
        Value = 'Happy Valley'
      end>
  end
end
