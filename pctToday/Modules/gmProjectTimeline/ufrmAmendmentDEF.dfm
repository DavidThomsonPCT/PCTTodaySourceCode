object frmAmendmentDEF: TfrmAmendmentDEF
  Left = 0
  Top = 0
  Caption = 'Addendum Data Entry'
  ClientHeight = 259
  ClientWidth = 700
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 700
    Height = 218
    Align = alClient
    Buttons = []
    Caption = 'Addendum Entry'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object Label1: TLabel
      Left = 26
      Top = 28
      Width = 128
      Height = 15
      Alignment = taRightJustify
      Caption = 'New Addendum Version'
    end
    object Label2: TLabel
      Left = 123
      Top = 83
      Width = 31
      Height = 15
      Alignment = taRightJustify
      Caption = 'Notes'
    end
    object Label3: TLabel
      Left = 87
      Top = 181
      Width = 67
      Height = 15
      Alignment = taRightJustify
      Caption = 'Logged Date'
    end
    object Label4: TLabel
      Left = 378
      Top = 181
      Width = 56
      Height = 15
      Alignment = taRightJustify
      Caption = 'Logged By'
    end
    object Label5: TLabel
      Left = 362
      Top = 28
      Width = 64
      Height = 15
      Alignment = taRightJustify
      Caption = 'Bid Revision'
    end
    object Label6: TLabel
      Left = 81
      Top = 57
      Width = 73
      Height = 15
      Alignment = taRightJustify
      Caption = 'Release Phase'
    end
    object edtVersion: TcxDBCurrencyEdit
      Left = 160
      Top = 25
      DataBinding.DataField = 'Version'
      DataBinding.DataSource = dsAmendment
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 97
    end
    object mNotes: TcxDBMemo
      Left = 160
      Top = 83
      DataBinding.DataField = 'Notes'
      DataBinding.DataSource = dsAmendment
      TabOrder = 3
      Height = 89
      Width = 369
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 160
      Top = 178
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsAmendment
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 97
    end
    object edtLoggedBy: TcxDBTextEdit
      Left = 440
      Top = 178
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsAmendment
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 89
    end
    object edtBidRevision: TcxDBTextEdit
      Left = 432
      Top = 25
      DataBinding.DataField = 'BidRevision'
      DataBinding.DataSource = dsAmendment
      TabOrder = 1
      Width = 97
    end
    object edtReleasePhase: TcxDBTextEdit
      Left = 160
      Top = 54
      DataBinding.DataField = 'ReleasePhase'
      DataBinding.DataSource = dsAmendment
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 97
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 700
    Height = 41
    Align = alTop
    TabOrder = 1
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
      Images = dmProjectTimeline.ButtonImageList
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
        Action = acSaveAmendment
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancelAmendment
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
  end
  object alAmendment: TActionList
    Images = dmProjectTimeline.ButtonImageList
    OnUpdate = alAmendmentUpdate
    Left = 264
    Top = 8
    object acSaveAmendment: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveAmendmentExecute
    end
    object acCancelAmendment: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelAmendmentExecute
    end
  end
  object datAmendment: TFDQuery
    BeforePost = datAmendmentBeforePost
    AfterPost = datAmendmentAfterPost
    OnNewRecord = datAmendmentNewRecord
    Connection = dmProjectTimeline.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ProjectContractAddendum'
      'WHERE ProjectID = :ProjectID'
      #9'AND ID = :ContractAddendumID')
    Left = 336
    Top = 129
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 22
      end
      item
        Name = 'AMENDMENTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsAmendment: TDataSource
    DataSet = datAmendment
    Left = 390
    Top = 129
  end
  object cmdAdd: TFDCommand
    Connection = dmProjectTimeline.conMPCS
    CommandText.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @AMENDMENTID INT = :AmendmentID'
      ''
      ';WITH periodsales AS ('
      #9'SELECT '
      #9#9'PP.ProjectID'
      #9#9',PP.ID AS PlanID'
      #9#9',PA.ID AS AmendmentID'
      #9#9',PA.Version'
      #9'FROM ProjectPlans PP'
      
        #9#9'LEFT OUTER JOIN ProjectPlansAmendments PPA ON PPA.ProjectID = ' +
        'PP.ProjectID AND PPA.ID = @AMENDMENTID'
      
        #9#9'LEFT OUTER JOIN ProjectContractAddendum PA ON PA.ProjectID = @PROJEC' +
        'TID AND PA.ID = @AMENDMENTID'
      #9'WHERE PP.ProjectID = @PROJECTID'
      #9')'
      ''
      ' MERGE ProjectPlansAmendments su'
      ' USING periodsales sa'
      
        #9'ON su.ProjectID = sa.ProjectID AND su.PlanID = sa.PlanID AND su' +
        '.AmendmentID = sa.AmendmentID AND su.[Version] = sa.[Version]'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      #9'INSERT (ProjectID, PlanID, AmendmentID, [Version])'
      #9'VALUES (sa.ProjectID, sa.PlanID, sa.AmendmentID, sa.[Version]);')
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'AMENDMENTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 577
    Top = 96
  end
  object qryVersionExists: TFDQuery
    Connection = dmProjectTimeline.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(*) AS AmendmentCount'
      'FROM ProjectContractAddendum'
      'WHERE ProjectID = :ProjectID'
      #9'AND [Version] = :Version')
    Left = 576
    Top = 147
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'VERSION'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryNextVersion: TFDQuery
    Connection = dmProjectTimeline.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ISNULL(MAX(Version),-1) AS MaxVersion'
      'FROM ProjectContractAddendum'
      'WHERE ProjectID = :ProjectID')
    Left = 72
    Top = 145
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 27
      end>
  end
end
