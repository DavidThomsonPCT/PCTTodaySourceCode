inherited frmApplianceJobSelect: TfrmApplianceJobSelect
  Caption = 'Appliance Job Selection'
  ClientHeight = 185
  ClientWidth = 374
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 392
  ExplicitHeight = 226
  TextHeight = 13
  object Label1: TLabel [0]
    Left = 46
    Top = 67
    Width = 28
    Height = 13
    Caption = 'Job #'
  end
  object Label2: TLabel [1]
    Left = 150
    Top = 67
    Width = 20
    Height = 13
    Caption = 'Part'
  end
  object Label3: TLabel [2]
    Left = 252
    Top = 67
    Width = 54
    Height = 13
    Caption = 'Sales Initial'
  end
  object Label4: TLabel [3]
    Left = 20
    Top = 100
    Width = 52
    Height = 13
    Caption = 'Contractor'
  end
  object Label5: TLabel [4]
    Left = 27
    Top = 134
    Width = 47
    Height = 13
    Caption = 'Job Name'
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 166
    Width = 374
    ExplicitTop = 173
    ExplicitWidth = 358
  end
  object ToolBar1: TToolBar [6]
    Left = 0
    Top = 0
    Width = 374
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmApplianceTracking.imgList
    TabOrder = 1
    ExplicitWidth = 358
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
      ImageIndex = 12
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
  object edJobNum: TcxTextEdit [7]
    Left = 80
    Top = 64
    Properties.Alignment.Horz = taCenter
    Properties.ValidateOnEnter = True
    Properties.OnEditValueChanged = edJobNumPropertiesEditValueChanged
    TabOrder = 2
    OnEnter = edJobNumEnter
    Width = 57
  end
  object cbPart: TcxComboBox [8]
    Left = 179
    Top = 64
    Properties.Alignment.Horz = taCenter
    Properties.ImmediatePost = True
    Properties.OnValidate = cbPartPropertiesValidate
    TabOrder = 3
    Text = 'cbPart'
    Width = 55
  end
  object edSales_Initial: TcxDBTextEdit [9]
    Left = 313
    Top = 64
    DataBinding.DataField = 'Sales_Initial'
    DataBinding.DataSource = dsJobInfo
    Enabled = False
    Properties.Alignment.Horz = taCenter
    TabOrder = 4
    Width = 29
  end
  object edContractor: TcxDBTextEdit [10]
    Left = 80
    Top = 97
    DataBinding.DataField = 'Contractor'
    DataBinding.DataSource = dsJobInfo
    Enabled = False
    Properties.Alignment.Horz = taCenter
    TabOrder = 5
    Width = 154
  end
  object edJobName: TcxDBTextEdit [11]
    Left = 80
    Top = 131
    DataBinding.DataField = 'Job_Name'
    DataBinding.DataSource = dsJobInfo
    Enabled = False
    Properties.Alignment.Horz = taCenter
    TabOrder = 6
    Width = 154
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 76
    Top = 0
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 113
    Top = 128
  end
  object dsPartSearch: TDataSource
    DataSet = qryPartSearch
    Left = 145
    Top = 128
  end
  object alDB: TActionList
    OnUpdate = alDBUpdate
    Left = 132
    Top = 4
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
    end
  end
  object qrySearch: TFDQuery
    Connection = dmApplianceTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    Left = 200
    Top = 96
  end
  object qryPartSearch: TFDQuery
    Connection = dmApplianceTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'Select ID, JobNum, Part'
      'FROM pcjobdata'
      'WHERE Jobnum = :JobNum'
      '')
    Left = 144
    Top = 96
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryJobInfo: TFDQuery
    Connection = dmApplianceTracking.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'Select ID, Jobnum, Part, Contractor, Job_Name, Sales_Initial'
      'FROM pcJobData'
      'WHERE JobNum = :JobNum '
      'AND Part = :Part'
      '')
    Left = 112
    Top = 96
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PART'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object updProductLineBids: TFDCommand
    Connection = dmApplianceTracking.conMPCS
    Left = 192
    Top = 8
  end
  object cmdInsAppliance: TFDCommand
    Connection = dmApplianceTracking.conMPCS
    CommandText.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @USERID VARCHAR(50) = :UserID '
      ''
      'DECLARE @HASAPPLIANCE BIT'
      'DECLARE @ACCOUNTMANAGERID INT'
      ''
      'SET @ACCOUNTMANAGERID = '
      #9'(SELECT C.AccountManagerID'
      #9' FROM PCJobData JD'
      
        #9#9'LEFT OUTER JOIN (SELECT ID, AccountManagerID FROM Contractor) ' +
        'C ON C.ID = JD.ContractorID'
      #9' WHERE JD.ID = @JOBID)'
      ''
      
        'SET @HASAPPLIANCE = ISNULL((SELECT 1 FROM Appliance_Jobs WHERE J' +
        'obID = @JOBID),0)'
      ''
      'IF @HASAPPLIANCE = 0'
      'BEGIN'
      
        #9'INSERT INTO Appliance_Jobs (JobID, LoggedIn_By, LoggedIn_Date, ' +
        'AccountManagerID)'
      #9'VALUES (@JOBID, @USERID, GETDATE(), @ACCOUNTMANAGERID)'
      'END')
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
    Left = 296
    Top = 8
  end
end
