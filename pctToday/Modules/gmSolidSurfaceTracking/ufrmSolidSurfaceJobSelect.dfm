inherited frmSolidSurfaceJobSelect: TfrmSolidSurfaceJobSelect
  Caption = 'Solid Surface Bid Selection'
  ClientHeight = 183
  ClientWidth = 358
  ExplicitWidth = 376
  ExplicitHeight = 224
  PixelsPerInch = 96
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
    Top = 164
    Width = 358
    ExplicitTop = 164
    ExplicitWidth = 358
  end
  object ToolBar1: TToolBar [6]
    Left = 0
    Top = 0
    Width = 358
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmSolidSurfaceTracking.imgList
    TabOrder = 1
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
  inherited mnuSystem: TJvSystemPopup
    Left = 276
  end
  inherited tmrCheckUpdate: TTimer
    Left = 204
  end
  object qryJobInfo: TADOQuery
    Connection = dmSolidSurfaceTracking.conMPCS
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'JobNum'
        Attributes = [paSigned]
        DataType = ftFloat
        NumericScale = 255
        Precision = 15
        Size = 8
        Value = Null
      end
      item
        Name = 'Part'
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 10
        Value = Null
      end>
    SQL.Strings = (
      'Select ID, Jobnum, Part, Contractor, Job_Name, Sales_Initial'
      'FROM pcJobData'
      'WHERE JobNum = :JobNum '
      'AND Part = :Part')
    Left = 113
    Top = 104
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 73
    Top = 104
  end
  object qryPartSearch: TADOQuery
    Connection = dmSolidSurfaceTracking.conMPCS
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'sID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 10000c
      end>
    SQL.Strings = (
      'Select ID, JobNum, Part'
      'FROM pcjobdata'
      'WHERE Jobnum = :JobNum')
    Left = 257
    Top = 104
  end
  object dsPartSearch: TDataSource
    DataSet = qryPartSearch
    Left = 193
    Top = 104
  end
  object alDB: TActionList
    Images = dmSolidSurfaceTracking.imgList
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
  object qrySearch: TADOQuery
    Connection = dmSolidSurfaceTracking.conMPCS
    CursorType = ctStatic
    Parameters = <>
    Left = 73
  end
  object cmdInsCounterTop: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @USERID VARCHAR(50) = :User' +
      'ID '#13#10#13#10'DECLARE @HASCOUNTERTOP BIT'#13#10'DECLARE @ACCOUNTMANAGERID INT' +
      #13#10#13#10'SET @ACCOUNTMANAGERID = '#13#10#9'(SELECT C.AccountManagerID'#13#10#9' FRO' +
      'M PCJobData JD'#13#10#9#9'LEFT OUTER JOIN (SELECT ID, AccountManagerID F' +
      'ROM Contractor) C ON C.ID = JD.ContractorID'#13#10#9' WHERE JD.ID = @JO' +
      'BID)'#13#10#13#10'SET @HASCOUNTERTOP = ISNULL((SELECT 1 FROM CounterTop_Jo' +
      'bs WHERE JobID = @JOBID),0)'#13#10#13#10'IF @HASCOUNTERTOP = 0'#13#10'BEGIN'#13#10#9'IN' +
      'SERT INTO CounterTop_Jobs (JobID, LoggedIn_By, LoggedIn_Date, Ac' +
      'countManagerID)'#13#10#9'VALUES (@JOBID, @USERID, GETDATE(), @ACCOUNTMA' +
      'NAGERID)'#13#10'END'#13#10
    Connection = dmSolidSurfaceTracking.conMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 300
    Top = 99
  end
end
