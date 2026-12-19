object frmWorkOrderJobDEF: TfrmWorkOrderJobDEF
  Left = 2104
  Top = 53
  Caption = 'New Work Order Job'
  ClientHeight = 282
  ClientWidth = 644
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 644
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
      Images = dmMfgQuantities.imgList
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
    object btnEstimate: TButton
      Left = 504
      Top = 9
      Width = 89
      Height = 25
      Action = acEstimates
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
    end
  end
  object pnlSampleDoorsGridFD: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 644
    Height = 241
    Align = alClient
    Buttons = []
    Caption = 'Work Order Job'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label94: TLabel
      Tag = 144
      Left = 89
      Top = 29
      Width = 26
      Height = 13
      Alignment = taRightJustify
      Caption = 'WO#'
    end
    object cxLabel1: TcxLabel
      Left = 83
      Top = 54
      Caption = 'Job #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 115
    end
    object cxLabel2: TcxLabel
      Left = 91
      Top = 81
      Caption = 'Part'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 115
    end
    object cxLabel3: TcxLabel
      Left = 64
      Top = 108
      Caption = 'Job Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 115
    end
    object cxLabel7: TcxLabel
      Left = 337
      Top = 54
      Caption = 'Cab. Sales Rep'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 414
    end
    object cxLabel11: TcxLabel
      Left = 358
      Top = 27
      Caption = 'Contractor'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 414
    end
    object edtJobNum: TcxDBTextEdit
      Left = 121
      Top = 53
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 72
    end
    object edtJobName: TcxDBTextEdit
      Left = 121
      Top = 107
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      TabOrder = 8
      Width = 170
    end
    object edtPart: TcxDBTextEdit
      Left = 121
      Top = 80
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 72
    end
    object edtSalesInitial: TcxDBTextEdit
      Left = 420
      Top = 53
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 90
    end
    object edtContractor: TcxDBTextEdit
      Left = 420
      Top = 26
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 170
    end
    object cxLabel4: TcxLabel
      Left = 23
      Top = 135
      Caption = 'Construction Type'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 14
      AnchorX = 115
    end
    object edtConstruction_Type: TcxDBTextEdit
      Left = 121
      Top = 134
      DataBinding.DataField = 'Construction_Type'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 170
    end
    object edtFinalized_Sales_Amount: TcxDBCurrencyEdit
      Left = 121
      Top = 160
      DataBinding.DataField = 'Finalized_Sales_Amount'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 110
    end
    object cxLabel6: TcxLabel
      Left = 30
      Top = 162
      Caption = 'Finalized Amount'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 15
      AnchorX = 115
    end
    object edtMfg_Start: TcxDBDateEdit
      Left = 420
      Top = 80
      DataBinding.DataField = 'Mfg_Start'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ReadOnly = False
      TabOrder = 13
      Width = 90
    end
    object cxLabel9: TcxLabel
      Left = 365
      Top = 81
      Caption = 'Mfg Start'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 16
      AnchorX = 414
    end
    object edtWONumber: TcxDBCurrencyEdit
      Left = 121
      Top = 26
      DataBinding.DataField = 'WONumber'
      DataBinding.DataSource = dsMfgJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 5
      OnExit = edtWONumberExit
      Width = 70
    end
    object lblFinishType: TcxLabel
      Left = 278
      Top = 191
      Caption = 'Finish Type'
      TabOrder = 19
    end
    object edtFinishType: TcxDBTextEdit
      Left = 342
      Top = 189
      BeepOnEnter = False
      DataBinding.DataField = 'Finish_Type'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 20
      Width = 250
    end
    object lblWoodTypeFinal: TcxLabel
      Left = 237
      Top = 162
      AutoSize = False
      Caption = 'Wood Type Final'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 17
      Height = 23
      Width = 99
      AnchorX = 336
    end
    object edtWoodTypeFinal: TcxDBTextEdit
      Left = 342
      Top = 160
      BeepOnEnter = False
      DataBinding.DataField = 'Wood_Type_Final'
      DataBinding.DataSource = dsJobInfo
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 18
      Width = 250
    end
  end
  object alDB: TActionList
    Images = dmMfgQuantities.imgList
    OnUpdate = alDBUpdate
    Left = 168
    Top = 6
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
    object acEstimates: TAction
      Category = 'DBAction'
      Caption = 'Estimates'
      Hint = 'Enter Parts Estimate'
      OnExecute = acEstimatesExecute
    end
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 280
    Top = 8
  end
  object dsCustomTeamLog: TDataSource
    DataSet = datCustomTeamLog
    Left = 280
    Top = 64
  end
  object datJobInfo: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    AfterOpen = datJobInfoAfterOpen
    BeforePost = datJobInfoBeforePost
    AfterPost = datJobInfoAfterPost
    OnNewRecord = datJobInfoNewRecord
    CommandText = 
      ' SELECT '#13#10#9'ID'#13#10#9',JobNum'#13#10#9',Part'#13#10#9',AddOnPart'#13#10#9',Job_Name'#13#10#9',Fini' +
      'sh_Type'#13#10#9',Customer_Expected_Delivery'#13#10#9',Sales_Initial'#13#10#9',Contra' +
      'ctorID  -- 6'#13#10#9',Contractor'#13#10#9',Job_Location'#13#10' '#9',Department'#13#10#9',Con' +
      'struction_Type'#13#10#9',Finalized_Sales'#13#10#9',Finalized_Sales_Amount'#13#10#9',S' +
      'ite_Ready_Date'#13#10#9',Mfg_Start'#13#10#9',Committed_Delivery_Date'#13#10#9',Deposi' +
      't_Received'#13#10#9',Wood_Type_Final'#13#10'FROM PCJobData JD'#13#10'WHERE JD.ID = ' +
      ':JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 224
    Top = 9
  end
  object datCustomTeamLog: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    BeforePost = datCustomTeamLogBeforePost
    OnNewRecord = datCustomTeamLogNewRecord
    CommandText = 
      ' SELECT '#13#10#9'jobnum'#13#10#9',Lead_Provider'#13#10#9',bidtype -- '#39'Samples'#39#13#10#9',Nu' +
      'mber_Of_Units -- 1'#13#10#9',loggedin'#13#10#9',LoggedInBy'#13#10'FROM customteamlog' +
      ' '#13#10'WHERE ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 224
    Top = 65
  end
  object qryGetNextPart: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @PART INT'#13#10#13#10'SET @PART = '#13#10#9'(SELECT TOP 1 Part '#13#10#9' FROM ' +
      'PCJobData '#13#10#9' WHERE JobNum = 888'#13#10#9#9'AND ISNUMERIC(Part) = 1 '#13#10#9' ' +
      'ORDER BY CAST(Part AS INT) DESC)'#13#10#13#10'SELECT ISNULL(@PART,1) AS Pa' +
      'rt'
    Parameters = <>
    Left = 40
    Top = 65
  end
  object datMasterChangeLog: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CommandText = 'SELECT * '#13#10'FROM ChangeLog_Master '#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 30
        Value = Null
      end>
    Left = 448
    Top = 98
  end
  object qryGetDate: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE DATETIME = :MfgStartDate'#13#10#13#10'SELECT TOP 1 CAL.' +
      'CalendarDays'#13#10'FROM'#13#10#9'(SELECT TOP 3 CalendarDays'#13#10#9' FROM Calendar' +
      ' '#13#10#9' WHERE CalendarDays >= @STARTDATE'#13#10#9#9'AND WorkorderDays = '#39'Wo' +
      'rkday'#39#13#10#9'ORDER BY CalendarDays) CAL'#13#10'ORDER BY CAL.CalendarDays D' +
      'ESC'
    Parameters = <
      item
        Name = 'MfgStartDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end>
    Left = 544
    Top = 97
  end
  object cmdJobDates: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @SITEREADYDATE DATETIME = :' +
      'SiteReadyDate'#13#10'DECLARE @COMMITTEDDELIVERYDATE DATETIME = :Commit' +
      'tedDeliveryDate'#13#10#13#10'UPDATE PCJobData'#13#10#9'SET Site_Ready_Date = @SIT' +
      'EREADYDATE'#13#10#9#9',Committed_Delivery_Date = @COMMITTEDDELIVERYDATE'#13 +
      #10'WHERE ID = @JOBID'
    Connection = dmMfgQuantities.dbMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'SiteReadyDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end
      item
        Name = 'CommittedDeliveryDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end>
    Left = 328
    Top = 145
  end
  object qryWOExists: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(ID) AS WOCount'#13#10'FROM WorkOrder'#13#10'WHERE woNUm = :WONu' +
      'mber'
    Parameters = <
      item
        Name = 'WONumber'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 72
    Top = 65
  end
  object datMfgJobInfo: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    BeforePost = datMfgJobInfoBeforePost
    OnNewRecord = datMfgJobInfoNewRecord
    CommandText = 'SELECT *'#13#10'FROM _MfgJobInfo'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 472
    Top = 153
  end
  object dsMfgJobInfo: TDataSource
    DataSet = datMfgJobInfo
    Left = 536
    Top = 153
  end
end
