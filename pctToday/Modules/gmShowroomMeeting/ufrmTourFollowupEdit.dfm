object frmTourFollowupEdit: TfrmTourFollowupEdit
  Left = 0
  Top = 0
  BorderStyle = bsSingle
  Caption = 'Edit Followup'
  ClientHeight = 153
  ClientWidth = 865
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 865
    Height = 44
    Align = alTop
    TabOrder = 0
    object tbTour: TToolBar
      Left = 1
      Top = 1
      Width = 120
      Height = 42
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Color = clBtnFace
      Images = dmShowroomMeeting.imgList
      ParentColor = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object ToolButton2: TToolButton
        Left = 0
        Top = 0
        Width = 10
        Caption = 'tbSeparator1'
        Style = tbsSeparator
      end
      object btnTourSave: TToolButton
        Left = 10
        Top = 0
        Action = acSave
      end
      object btnTourCancel: TToolButton
        Left = 51
        Top = 0
        Action = acCancel
      end
      object ToolButton3: TToolButton
        Left = 92
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 26
        Style = tbsSeparator
      end
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 44
    Width = 865
    Height = 109
    Align = alClient
    TabOrder = 1
    object Label1: TLabel
      Left = 128
      Top = 14
      Width = 42
      Height = 13
      Caption = 'Contact:'
      FocusControl = edtContact
    end
    object Label2: TLabel
      Left = 240
      Top = 14
      Width = 80
      Height = 13
      Caption = 'Meeting Purpose'
    end
    object Label3: TLabel
      Left = 561
      Top = 14
      Width = 63
      Height = 13
      Caption = 'ActionTaken:'
    end
    object Label4: TLabel
      Left = 736
      Top = 14
      Width = 98
      Height = 13
      Caption = 'Next Followup Date:'
      FocusControl = edtNextFollowup
    end
    object Label5: TLabel
      Left = 24
      Top = 14
      Width = 30
      Height = 13
      Caption = 'Team:'
    end
    object edtContact: TcxDBTextEdit
      Left = 128
      Top = 33
      DataBinding.DataField = 'Contact'
      DataBinding.DataSource = dsFollowup
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 85
    end
    object edtNextFollowup: TcxDBDateEdit
      Left = 736
      Top = 33
      DataBinding.DataField = 'NextFollowUp'
      DataBinding.DataSource = dsFollowup
      Properties.Alignment.Horz = taCenter
      Properties.SaveTime = False
      Properties.ShowTime = False
      TabOrder = 1
      Width = 105
    end
    object mComments: TcxDBMemo
      Left = 240
      Top = 33
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsFollowup
      TabOrder = 2
      Height = 54
      Width = 294
    end
    object cbTeam: TcxDBComboBox
      Left = 24
      Top = 33
      DataBinding.DataField = 'FollowUpSource'
      DataBinding.DataSource = dsFollowup
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Cab'
        'App'
        'SS'
        'FL'
        'DS'
        'WC')
      TabOrder = 3
      Width = 81
    end
    object cbActionTaken: TcxDBLookupComboBox
      Left = 561
      Top = 33
      DataBinding.DataField = 'ActionTaken'
      DataBinding.DataSource = dsFollowup
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'ActionTaken'
        end>
      Properties.ListSource = dsActionTaken
      TabOrder = 4
      Width = 145
    end
  end
  object alFollowup: TActionList
    Images = dmShowroomMeeting.imgList
    OnUpdate = alFollowupUpdate
    Left = 503
    Top = 32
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
  end
  object dsFollowup: TDataSource
    DataSet = datFollowUp
    Left = 368
    Top = 88
  end
  object dsActionTaken: TDataSource
    DataSet = qryActionTaken
    Left = 641
    Top = 74
  end
  object datFollowUp: TFDQuery
    Connection = dmShowroomMeeting.conMPCS
    SQL.Strings = (
      'SELECT'
      #9' ID'
      #9',Contractor'
      #9',EntryDate'
      #9',UserName'
      #9',Contact'
      #9',Comments'
      #9',ActionTaken'
      #9',NextFollowUp'
      #9',Priority'
      #9',ContractorID'
      #9',FollowUpSource'
      'FROM  Leads_FollowUP'
      'WHERE ID = :FollowupID'
      'ORDER BY ID DESC')
    Left = 368
    Top = 32
    ParamData = <
      item
        Name = 'FOLLOWUPID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryActionTaken: TFDQuery
    Connection = dmShowroomMeeting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM FollowupActions'
      'ORDER BY ActionTaken')
    Left = 640
    Top = 16
  end
end
