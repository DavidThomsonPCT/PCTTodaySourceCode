object frmPurchaseOrderADJ: TfrmPurchaseOrderADJ
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'frmPurchaseOrderADJ'
  ClientHeight = 238
  ClientWidth = 492
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 492
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 296
      Height = 39
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Images = dmPurchaseOrders.imgList
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton2: TToolButton
        Left = 41
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnCancel: TToolButton
        Left = 49
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 13
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 98
        Top = 0
        Action = acNew
      end
      object btnAdmin: TToolButton
        Left = 139
        Top = 0
        Hint = 'Enter Admin Mode'
        Caption = 'Admin'
        ImageIndex = 19
        ParentShowHint = False
        ShowHint = True
        Style = tbsCheck
      end
    end
  end
  object pnlAdjustment: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 492
    Height = 197
    Align = alClient
    Buttons = []
    Caption = 'Adjustment PO'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    TabOrder = 1
    object Label12: TLabel
      Left = 30
      Top = 33
      Width = 55
      Height = 26
      Alignment = taRightJustify
      Caption = 'Adjustment Reason'
      WordWrap = True
    end
    object Label13: TLabel
      Left = 48
      Top = 150
      Width = 37
      Height = 13
      Caption = 'Amount'
    end
    object Label14: TLabel
      Left = 327
      Top = 36
      Width = 46
      Height = 13
      Caption = 'Adj. Date'
    end
    object Label15: TLabel
      Left = 338
      Top = 63
      Width = 35
      Height = 13
      Caption = 'Adj. By'
    end
    object Label16: TLabel
      Left = 37
      Top = 123
      Width = 48
      Height = 13
      Caption = 'Cost Date'
    end
    object edtAdjAmount: TcxDBCurrencyEdit
      Left = 91
      Top = 147
      DataBinding.DataField = 'Amount'
      DataBinding.DataSource = dsAdjustmentPO
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 85
    end
    object edtAdjDate: TcxDBDateEdit
      Left = 379
      Top = 33
      DataBinding.DataField = 'Date_Issued'
      DataBinding.DataSource = dsAdjustmentPO
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 85
    end
    object edtAdjBy: TcxDBTextEdit
      Left = 379
      Top = 60
      DataBinding.DataField = 'Issued_By'
      DataBinding.DataSource = dsAdjustmentPO
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 85
    end
    object edtAdjReason: TcxDBMemo
      Left = 91
      Top = 33
      DataBinding.DataField = 'AdjustmentReason'
      DataBinding.DataSource = dsAdjustmentPO
      TabOrder = 0
      Height = 81
      Width = 199
    end
    object edtCostDate: TcxDBDateEdit
      Left = 91
      Top = 120
      DataBinding.DataField = 'CostDate'
      DataBinding.DataSource = dsAdjustmentPO
      TabOrder = 1
      Width = 85
    end
  end
  object alDB: TActionList
    Images = dmPurchaseOrders.imgList
    OnUpdate = alDBUpdate
    Left = 248
    Top = 8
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
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New Adjustment'
      ImageIndex = 15
      OnExecute = acNewExecute
    end
  end
  object qryOriginalPO: TADODataSet
    Connection = dmPurchaseOrders.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'PO.PO_Num'#13#10#9',PO.Date_Issued'#13#10#9',PO.JobID'#13#10#9',PO.Issued_B' +
      'y'#13#10#9',PO.Vendor'#13#10#9',PO.VendorID'#13#10#9',PO.POType'#13#10#9',PO.JobNum'#13#10#9',PO.Pa' +
      'rt '#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',COALESCE(PO.Vendor,V.Co' +
      'mpanyName) AS Vendor'#13#10#9',PO.Description'#13#10#9',PO.ProductLine'#13#10#9',PO.I' +
      'nstallPO'#13#10#9',PO.Amount'#13#10#9',PO.ShippedDate'#13#10'FROM _vMTO_PurchaseOrde' +
      'rs PO'#13#10#9'LEFT OUTER JOIN (SELECT ID, JobNum, Part, Job_Name, Job_' +
      'Location FROM PCJobData) JD ON JD.ID = PO.JobID'#13#10#9'LEFT OUTER JOI' +
      'N Vendor V ON V.VendorID = PO.VendorID'#13#10'WHERE PO_Num = :PONum'
    Parameters = <
      item
        Name = 'PONum'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 76920
      end>
    Left = 121
    Top = 110
  end
  object dsOriginalPO: TDataSource
    DataSet = qryOriginalPO
    Left = 185
    Top = 102
  end
  object datAdjustmentPO: TADODataSet
    Connection = dmPurchaseOrders.conMPCS
    CursorType = ctStatic
    AfterPost = datAdjustmentPOAfterPost
    OnNewRecord = datAdjustmentPONewRecord
    CommandText = 'SELECT *'#13#10'FROM _MTO_PurchaseOrders'#13#10'WHERE PO_Num = :PONum'
    Parameters = <
      item
        Name = 'PONum'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 256
    Top = 168
  end
  object dsAdjustmentPO: TDataSource
    DataSet = datAdjustmentPO
    Left = 336
    Top = 168
  end
  object updApproveOriginalPO: TADOCommand
    CommandText = 
      'DECLARE @PONUM INT = :PONum'#13#10'DECLARE @USERID VARCHAR(50) = :User' +
      'ID'#13#10'DECLARE @COSTDATE DATETIME = :CostDate'#13#10#13#10'UPDATE _MTO_Purcha' +
      'seOrders'#13#10#9'SET ApprovedBy = @USERID, ApprovedDate = GETDATE(), C' +
      'ostDate = @COSTDATE'#13#10'WHERE PO_Num = @PONUM'#13#10
    Connection = dmPurchaseOrders.conMPCS
    Parameters = <
      item
        Name = 'PONum'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = 50
        Value = Null
      end
      item
        Name = 'CostDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end>
    Left = 288
    Top = 97
  end
end
