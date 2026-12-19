object frmNewWorkOrderJob: TfrmNewWorkOrderJob
  Left = 2104
  Top = 53
  Caption = 'New Work Order Job'
  ClientHeight = 243
  ClientWidth = 636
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
    Width = 636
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
  end
  object pnlSampleDoorsGridFD: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 636
    Height = 202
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
    object cxLabel1: TcxLabel
      Left = 83
      Top = 27
      Caption = 'Job #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 115
    end
    object cxLabel2: TcxLabel
      Left = 91
      Top = 54
      Caption = 'Part'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 115
    end
    object cxLabel3: TcxLabel
      Left = 64
      Top = 81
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
      Top = 26
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 72
    end
    object edtJobName: TcxDBTextEdit
      Left = 121
      Top = 80
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      TabOrder = 7
      Width = 170
    end
    object edtPart: TcxDBTextEdit
      Left = 121
      Top = 53
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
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
      TabOrder = 8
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
      TabOrder = 9
      Width = 170
    end
    object cxLabel4: TcxLabel
      Left = 23
      Top = 108
      Caption = 'Construction Type'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 10
      AnchorX = 115
    end
    object edtConstruction_Type: TcxDBTextEdit
      Left = 121
      Top = 107
      DataBinding.DataField = 'Construction_Type'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 170
    end
    object edtFinalized_Sales: TcxDBDateEdit
      Left = 121
      Top = 134
      DataBinding.DataField = 'Finalized_Sales'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 110
    end
    object edtFinalized_Sales_Amount: TcxDBCurrencyEdit
      Left = 121
      Top = 161
      DataBinding.DataField = 'Finalized_Sales_Amount'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 110
    end
    object cxLabel5: TcxLabel
      Left = 44
      Top = 135
      Caption = 'Finalized Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 14
      AnchorX = 115
    end
    object cxLabel6: TcxLabel
      Left = 30
      Top = 162
      Caption = 'Finalized Amount'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 15
      AnchorX = 115
    end
    object edtSite_Ready_Date: TcxDBDateEdit
      Left = 420
      Top = 80
      DataBinding.DataField = 'Site_Ready_Date'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ReadOnly = True
      TabOrder = 16
      OnEnter = edtSite_Ready_DateEnter
      Width = 90
    end
    object edtMfg_Start: TcxDBDateEdit
      Left = 420
      Top = 107
      DataBinding.DataField = 'Mfg_Start'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ReadOnly = True
      TabOrder = 17
      OnEnter = edtSite_Ready_DateEnter
      Width = 90
    end
    object edtCommitted_Delivery_Date: TcxDBDateEdit
      Left = 420
      Top = 134
      DataBinding.DataField = 'Committed_Delivery_Date'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ReadOnly = True
      TabOrder = 18
      OnEnter = edtSite_Ready_DateEnter
      Width = 90
    end
    object cxLabel8: TcxLabel
      Left = 358
      Top = 80
      Caption = 'Site Ready'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 19
      AnchorX = 414
    end
    object cxLabel9: TcxLabel
      Left = 365
      Top = 108
      Caption = 'Mfg Start'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 20
      AnchorX = 414
    end
    object cxLabel10: TcxLabel
      Left = 317
      Top = 135
      Caption = 'Committed Delivery'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 21
      AnchorX = 414
    end
  end
  object alDB: TActionList
    Images = dmMfgQuantities.imgList
    OnUpdate = alDBUpdate
    Left = 176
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
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 280
    Top = 8
  end
  object dsCustomTeamLog: TDataSource
    DataSet = datCustomTeamLog
    Left = 280
    Top = 56
  end
  object datJobInfo: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    BeforePost = datJobInfoBeforePost
    AfterPost = datJobInfoAfterPost
    OnNewRecord = datJobInfoNewRecord
    CommandText = 
      ' SELECT '#13#10#9'ID'#13#10#9',JobNum'#13#10#9',Part'#13#10#9',Job_Name'#13#10#9',Finish_Type'#13#10#9',Cu' +
      'stomer_Expected_Delivery'#13#10#9',Sales_Initial'#13#10#9',ContractorID  -- 6'#13 +
      #10#9',Contractor'#13#10#9',Job_Location'#13#10' '#9',Department'#13#10#9',Construction_Typ' +
      'e'#13#10#9',Finalized_Sales'#13#10#9',Finalized_Sales_Amount'#13#10#9',Site_Ready_Dat' +
      'e'#13#10#9',Mfg_Start'#13#10#9',Committed_Delivery_Date'#13#10#9',Deposit_Received'#13#10'F' +
      'ROM PCJobData JD'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 248
    Top = 17
  end
  object datCustomTeamLog: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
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
    Left = 248
    Top = 57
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
    Left = 312
    Top = 129
  end
end
