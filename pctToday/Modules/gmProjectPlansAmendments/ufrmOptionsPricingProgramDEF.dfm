object frmOptionsPricingProgramDEF: TfrmOptionsPricingProgramDEF
  Left = 0
  Top = 0
  Caption = 'Options Pricing Program Data Entry'
  ClientHeight = 242
  ClientWidth = 584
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
    Width = 584
    Height = 41
    Align = alTop
    TabOrder = 0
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
  object pnlArchitectural: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 584
    Height = 201
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Options Pricing Program DEF'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object cxLabel1: TcxLabel
      Left = 42
      Top = 24
      Caption = 'Version'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 84
    end
    object cxLabel2: TcxLabel
      Left = 21
      Top = 53
      Caption = 'Comments'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 84
    end
    object cxLabel3: TcxLabel
      Left = 13
      Top = 164
      Caption = 'Logged Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 84
    end
    object cxLabel4: TcxLabel
      Left = 344
      Top = 164
      Caption = 'Logged By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 404
    end
    object edtLoggedBy: TcxDBTextEdit
      Left = 410
      Top = 163
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsOptionsPricingProgram
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 121
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 90
      Top = 163
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsOptionsPricingProgram
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 121
    end
    object mComments: TcxDBMemo
      Left = 90
      Top = 52
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsOptionsPricingProgram
      TabOrder = 5
      Height = 105
      Width = 441
    end
    object edtVersion: TcxDBCurrencyEdit
      Left = 90
      Top = 23
      DataBinding.DataField = 'Version'
      DataBinding.DataSource = dsOptionsPricingProgram
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 87
    end
  end
  object alDB: TActionList
    Images = dmProjectTimeline.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 208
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
  object datOptionsPricingProgram: TFDQuery
    BeforePost = datOptionsPricingProgramBeforePost
    AfterPost = datOptionsPricingProgramAfterPost
    OnNewRecord = datOptionsPricingProgramNewRecord
    Connection = dmProjectTimeline.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ProjectOptionsPricingProgram'
      'WHERE ID = :OptionsPricingID'
      '')
    Left = 304
    Top = 39
    ParamData = <
      item
        Name = 'OPTIONSPRICINGID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsOptionsPricingProgram: TDataSource
    DataSet = datOptionsPricingProgram
    Left = 304
    Top = 87
  end
  object qryAlreadyExists: TFDQuery
    Connection = dmProjectTimeline.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT([Version]) As VersionCount'
      'FROM ProjectOptionsPricingProgram'
      'WHERE [Version] = :Version'
      #9'AND ProjectID = :ProjectID')
    Left = 96
    Top = 121
    ParamData = <
      item
        Name = 'VERSION'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 31
      end>
  end
  object qryNextVersion: TFDQuery
    Connection = dmOptions.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @NEXTVERSION INT = 0'
      
        'SET @NEXTVERSION = (SELECT MAX([Version]) FROM mpcs.dbo.ProjectO' +
        'ptionsPricingProgram WHERE ProjectID = @PROJECTID)'
      'SELECT ISNULL(@NEXTVERSION+1,0) AS NextVersion')
    Left = 64
    Top = 121
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object insPricing: TFDCommand
    Connection = dmProjectPlansAmendments.conMPCS
    CommandText.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      
        'DECLARE @PROJECTOPTIONSPRICINGPROGRAMID INT = :ProjectOptionsPri' +
        'cingProgramID'
      ''
      ';WITH periodsales AS ('
      #9'SELECT DISTINCT'
      #9#9'O.ProjectID'
      
        #9#9',@PROJECTOPTIONSPRICINGPROGRAMID AS ProjectOptionsPricingProgr' +
        'amID'
      #9#9',PP.ID AS PlanID'
      #9#9',O.ID AS ProjectOptionsID'
      #9#9',0 AS Price'
      #9'FROM CompanyOptions.dbo.ProjectOptions O'
      
        #9#9'INNER JOIN mpcs.dbo.ProjectPlans PP ON PP.ProjectID = O.Projec' +
        'tID AND PP.DiscontinuedDate IS NULL'
      
        #9#9'LEFT OUTER JOIN CompanyOptions.dbo.OptionsProjectPricing PPA O' +
        'N PPA.ProjectID = O.ProjectID '#9
      #9'WHERE O.ProjectID = @PROJECTID)'
      ''
      ' MERGE CompanyOptions.dbo.OptionsProjectPricing su'
      ' USING periodsales sa'
      
        #9'ON su.ProjectID = sa.ProjectID AND su.PlanID = sa.PlanID AND su' +
        '.ProjectOptionsPricingProgramID = sa.ProjectOptionsPricingProgra' +
        'mID AND su.ProjectOptionsID = sa.ProjectOptionsID'
      ' '
      ' ----WHEN MATCHED THEN UPDATE SET  su.Price = sa.Price'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      
        #9'INSERT (ProjectID, ProjectOptionsPricingProgramID, PlanID, Proj' +
        'ectOptionsID, Price)'
      
        #9'VALUES (sa.ProjectID, sa.ProjectOptionsPricingProgramID, sa.Pla' +
        'nID, sa.ProjectOptionsID, NULL);')
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTOPTIONSPRICINGPROGRAMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 424
    Top = 70
  end
  object insProjectPlans: TFDCommand
    Connection = dmProjectPlansAmendments.conMPCS
    CommandText.Strings = (
      'DECLARE @OPTIONSPRICINGID INT = :OptionsPricingID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      ''
      ';WITH periodsales AS ('
      #9'SELECT DISTINCT ProjectID'
      #9#9',ProjectOptionsPricingProgramID'
      #9#9',PlanID'
      #9'FROM [CompanyOptions].[dbo].[OptionsProjectPricing]'
      #9'WHERE ProjectOptionsPricingProgramID = @OPTIONSPRICINGID'
      ')'
      ''
      'MERGE mpcs.dbo.ProjectPlansOptionsPricingProgram  su'
      'USING periodsales sa'
      
        #9'ON su.OptionsPricingID = sa.ProjectOptionsPricingProgramID AND ' +
        'su.ID = sa.PlanID'
      ' '
      'WHEN NOT MATCHED BY TARGET THEN'
      
        #9'INSERT (ProjectID, PlanID, OptionsPricingID, LoggedDate, Logged' +
        'By)'
      
        #9'VALUES (sa.ProjectID, sa.PlanID, sa.ProjectOptionsPricingProgra' +
        'mID, GETDATE(), @USERID);')
    ParamData = <
      item
        Name = 'OPTIONSPRICINGID'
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
    Left = 500
    Top = 70
  end
end
