inherited frmCloseBid: TfrmCloseBid
  Left = 1286
  Top = 176
  Caption = 'Close Out Bid Record'
  ClientHeight = 289
  ClientWidth = 486
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 504
  ExplicitHeight = 330
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 270
    Width = 486
    ExplicitTop = 208
    ExplicitWidth = 410
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 486
    Height = 39
    ButtonHeight = 41
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    DrawingStyle = dsGradient
    Images = dmSalesDEF.imgList
    ParentColor = False
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      ImageIndex = 4
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 8
      Top = 0
      Action = acSave
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Action = acCancel
    end
    object ToolButton4: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 6
      Style = tbsSeparator
    end
    object btnAdmin: TToolButton
      Left = 94
      Top = 0
      Caption = 'btnAdmin'
      Enabled = False
      ImageIndex = 18
      OnClick = btnAdminClick
    end
  end
  object pnlSalesEng: TJvCaptionPanel [2]
    Left = 0
    Top = 39
    Width = 486
    Height = 231
    Align = alClient
    Buttons = []
    Caption = ''
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 410
    ExplicitHeight = 169
    DesignSize = (
      480
      225)
    object lblBidResult: TLabel
      Left = 25
      Top = 22
      Width = 65
      Height = 13
      Caption = 'Close Reason'
    end
    object lblAwardedTo: TLabel
      Left = 32
      Top = 76
      Width = 58
      Height = 13
      Caption = 'Awarded To'
    end
    object lblResultDate: TLabel
      Left = 289
      Top = 22
      Width = 52
      Height = 13
      Caption = 'Close Date'
    end
    object lblAwardReason: TLabel
      Left = 11
      Top = 103
      Width = 79
      Height = 13
      Alignment = taRightJustify
      Caption = 'Close Comments'
    end
    object cbBidResult: TcxDBComboBox
      Left = 96
      Top = 19
      DataBinding.DataField = 'bidresult'
      DataBinding.DataSource = dsClosed
      Properties.Items.Strings = (
        'Cont. Not Awarded'
        'Lost'
        'Never Built'
        'Never Bid'
        'Infill Sales'
        'Production Sales'
        'Transferred')
      Properties.OnChange = cbBidResultPropertiesChange
      Properties.OnEditValueChanged = cbBidResultPropertiesEditValueChanged
      TabOrder = 0
      OnClick = cbBidResultClick
      OnExit = cbBidResultClick
      Width = 177
    end
    object lblCloseDetail: TcxLabel
      Left = 30
      Top = 47
      Caption = 'Close Detail'
    end
    object cbBidCloseDetail: TcxDBLookupComboBox
      Left = 96
      Top = 46
      DataBinding.DataField = 'Close_Detail_ID'
      DataBinding.DataSource = dsClosed
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Detail'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dmSalesDEF.dsBidCloseDetail
      Properties.OnChange = cbBidResultPropertiesChange
      Properties.OnEditValueChanged = cbBidResultPropertiesEditValueChanged
      StyleHot.Color = clWindow
      TabOrder = 3
      OnExit = cbBidCloseDetailExit
      Width = 347
    end
    object cbAwardedTo: TcxDBComboBox
      Left = 96
      Top = 73
      DataBinding.DataField = 'awardedto'
      DataBinding.DataSource = dsClosed
      Properties.DropDownListStyle = lsEditFixedList
      Properties.DropDownSizeable = True
      Properties.OnEditValueChanged = cbBidResultPropertiesEditValueChanged
      Properties.OnPopup = cbAwardedToPropertiesPopup
      TabOrder = 4
      OnEditing = cbAwardedToEditing
      Width = 347
    end
    object edResultDate: TcxDBDateEdit
      Left = 343
      Top = 19
      DataBinding.DataField = 'bidresultdate'
      DataBinding.DataSource = dsClosed
      Enabled = False
      Properties.ShowTime = False
      Properties.OnEditValueChanged = cbBidResultPropertiesEditValueChanged
      TabOrder = 1
      Width = 100
    end
    object memoAwardReason: TcxDBMemo
      Left = 96
      Top = 100
      Anchors = [akLeft, akTop, akRight]
      DataBinding.DataField = 'awardreason'
      DataBinding.DataSource = dsClosed
      Properties.ScrollBars = ssVertical
      Properties.OnEditValueChanged = cbBidResultPropertiesEditValueChanged
      TabOrder = 5
      Height = 109
      Width = 346
    end
  end
  object dsClosed: TDataSource
    DataSet = datClosed
    Left = 40
    Top = 215
  end
  object datClosed: TADODataSet
    Connection = dmSalesDEF.dbMPCS
    BeforePost = datClosedBeforePost
    CommandText = 
      'SELECT '#13#10#9'jobnum'#13#10#9',bidresult'#13#10#9',bidresultdate'#13#10#9',Close_Detail_I' +
      'D'#13#10#9',awardedto'#13#10#9',awardreason'#13#10#9',Lost_Bid_Status'#13#10#9',Lost_Bid_Sta' +
      'ge'#13#10#9',StaticStatus'#13#10#9',StaticStatusDetail'#13#10'FROM customteamlog'#13#10'WH' +
      'ERE jobnum = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 40
    Top = 167
  end
  object qryJobInfo: TADODataSet
    Connection = dmSalesDEF.dbMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT ID, ContractorID'#13#10'FROM PCJobData'#13#10'WHERE ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 168
    Top = 167
  end
  object qryContractor: TADODataSet
    Connection = dmSalesDEF.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'ID'#13#10#9',AcctStatus'#13#10#9',AcctStage'#13#10#9',StatusDetail'#13#10'FROM Co' +
      'ntractor'#13#10'WHERE ID = :ContractorID'#13#10
    Parameters = <
      item
        Name = 'ContractorID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 248
    Top = 167
  end
  object alDB: TActionList
    Images = dmSalesDEF.imgList
    OnUpdate = alDBUpdate
    Left = 164
    Top = 4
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
end
