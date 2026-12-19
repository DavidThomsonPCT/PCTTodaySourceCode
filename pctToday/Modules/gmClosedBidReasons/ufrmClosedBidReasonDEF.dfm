object frmClosedBidReasonDEF: TfrmClosedBidReasonDEF
  Left = 0
  Top = 0
  Caption = 'Lost Bid Reason'
  ClientHeight = 435
  ClientWidth = 856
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 856
    Height = 41
    Align = alTop
    TabOrder = 0
    DesignSize = (
      856
      41)
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 171
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmClosedBidReasons.ButtonImageList
      ParentColor = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object btnPost: TToolButton
        Left = 0
        Top = 0
        Action = acSave
        ParentShowHint = False
        ShowHint = True
      end
      object btnCancel: TToolButton
        Left = 39
        Top = 0
        Action = acCancel
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton3: TToolButton
        Left = 78
        Top = 0
        Width = 7
        Caption = 'ToolButton3'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnPrint: TToolButton
        Left = 85
        Top = 0
        Action = acNew
      end
      object ToolButton1: TToolButton
        Left = 124
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 132
        Top = 0
        Caption = 'Admin'
        ImageIndex = 11
        Style = tbsCheck
        OnClick = btnAdminClick
      end
    end
    object btnCloseReason: TButton
      Left = 712
      Top = 9
      Width = 128
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Close Lost Bid Reason'
      Enabled = False
      TabOrder = 1
      OnClick = btnCloseReasonClick
    end
  end
  object pnlBidReason: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 856
    Height = 394
    Align = alClient
    Buttons = []
    Caption = 'Lost Bid Reason'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label1: TLabel
      Left = 120
      Top = 35
      Width = 47
      Height = 13
      Alignment = taRightJustify
      Caption = 'ReasonID'
    end
    object Label2: TLabel
      Left = 131
      Top = 62
      Width = 36
      Height = 13
      Alignment = taRightJustify
      Caption = 'Reason'
    end
    object Label3: TLabel
      Left = 100
      Top = 89
      Width = 67
      Height = 13
      Alignment = taRightJustify
      Caption = 'Lost Bid Detail'
    end
    object Label4: TLabel
      Left = 27
      Top = 116
      Width = 140
      Height = 13
      Alignment = taRightJustify
      Caption = 'Lost Bid Reason Requirement'
    end
    object Label5: TLabel
      Left = 36
      Top = 187
      Width = 131
      Height = 13
      Alignment = taRightJustify
      Caption = 'Lost Bid Detail Requirement'
    end
    object Label6: TLabel
      Left = 109
      Top = 259
      Width = 58
      Height = 13
      Alignment = taRightJustify
      Caption = 'Awarded To'
    end
    object Label7: TLabel
      Left = 47
      Top = 286
      Width = 120
      Height = 13
      Alignment = taRightJustify
      Caption = 'Lost Bid Detail Comments'
    end
    object cbReasonID: TcxDBLookupComboBox
      Left = 173
      Top = 32
      DataBinding.DataField = 'ReasonID'
      DataBinding.DataSource = dsBidReason
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsEditList
      Properties.KeyFieldNames = 'ReasonID'
      Properties.ListColumns = <
        item
          FieldName = 'ReasonID'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsReasonID
      TabOrder = 0
      Width = 396
    end
    object cbReason: TcxDBLookupComboBox
      Left = 173
      Top = 59
      DataBinding.DataField = 'Reason'
      DataBinding.DataSource = dsBidReason
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsEditList
      Properties.KeyFieldNames = 'Reason'
      Properties.ListColumns = <
        item
          FieldName = 'Reason'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsReason
      TabOrder = 1
      Width = 396
    end
    object edtDetail: TcxDBTextEdit
      Left = 173
      Top = 86
      DataBinding.DataField = 'Detail'
      DataBinding.DataSource = dsBidReason
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 396
    end
    object edtAwardedTo: TcxDBTextEdit
      Left = 173
      Top = 256
      DataBinding.DataField = 'AwardedToAction'
      DataBinding.DataSource = dsBidReason
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      Width = 396
    end
    object mReasonRequirement: TcxDBMemo
      Left = 173
      Top = 113
      DataBinding.DataField = 'ReasonRequirement'
      DataBinding.DataSource = dsBidReason
      TabOrder = 4
      Height = 65
      Width = 396
    end
    object mDetailRequirement: TcxDBMemo
      Left = 173
      Top = 184
      DataBinding.DataField = 'DetailRequirement'
      DataBinding.DataSource = dsBidReason
      TabOrder = 5
      Height = 66
      Width = 396
    end
    object mDetailComments: TcxDBMemo
      Left = 173
      Top = 283
      DataBinding.DataField = 'DetailComments'
      DataBinding.DataSource = dsBidReason
      TabOrder = 6
      Height = 89
      Width = 396
    end
    object GroupBox1: TGroupBox
      Left = 584
      Top = 26
      Width = 253
      Height = 167
      Caption = 'Bid Reason Closed'
      TabOrder = 7
      object Label8: TLabel
        Left = 13
        Top = 20
        Width = 12
        Height = 13
        Alignment = taRightJustify
        Caption = 'By'
      end
      object Label10: TLabel
        Left = 11
        Top = 47
        Width = 45
        Height = 13
        Alignment = taRightJustify
        Caption = 'Comment'
      end
      object Label9: TLabel
        Left = 132
        Top = 20
        Width = 23
        Height = 13
        Alignment = taRightJustify
        Caption = 'Date'
      end
      object edtClosedBy: TcxDBTextEdit
        Left = 31
        Top = 17
        DataBinding.DataField = 'ClosedBy'
        DataBinding.DataSource = dsBidReason
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 86
      end
      object edtClosedDate: TcxDBDateEdit
        Left = 161
        Top = 17
        DataBinding.DataField = 'ClosedDate'
        DataBinding.DataSource = dsBidReason
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 78
      end
      object mClosedComments: TcxDBMemo
        Left = 13
        Top = 63
        DataBinding.DataField = 'ClosedComments'
        DataBinding.DataSource = dsBidReason
        Enabled = False
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Height = 89
        Width = 228
      end
    end
  end
  object ActionList1: TActionList
    Images = dmClosedBidReasons.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 321
    Top = 205
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 7
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 8
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Caption = 'New'
      Hint = 'Add a new Bid Reason'
      ImageIndex = 9
      OnExecute = acNewExecute
    end
  end
  object datBidReason: TADODataSet
    Connection = dmClosedBidReasons.conMPCS
    CursorType = ctStatic
    CommandText = 'SELECT *'#13#10'FROM BidCloseDetail'#13#10'WHERE ID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 416
    Top = 168
  end
  object dsBidReason: TDataSource
    DataSet = datBidReason
    Left = 416
    Top = 240
  end
  object qryReasonID: TADODataSet
    Connection = dmClosedBidReasons.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT DISTINCT ReasonID'#13#10'FROM BidCloseDetail'
    Parameters = <>
    Left = 488
    Top = 262
  end
  object qryReason: TADODataSet
    Connection = dmClosedBidReasons.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT DISTINCT Reason'#13#10'FROM BidCloseDetail'
    Parameters = <>
    Left = 488
    Top = 318
  end
  object dsReasonID: TDataSource
    DataSet = qryReasonID
    Left = 512
    Top = 262
  end
  object dsReason: TDataSource
    DataSet = qryReason
    Left = 517
    Top = 318
  end
end
