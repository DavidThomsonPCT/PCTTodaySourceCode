object frmIgnoreListDEF: TfrmIgnoreListDEF
  Left = 2104
  Top = 53
  Caption = 'FollowUp Purpose Data Entry'
  ClientHeight = 262
  ClientWidth = 580
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = True
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 580
    Height = 41
    Align = alTop
    TabOrder = 1
    DesignSize = (
      580
      41)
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
      Images = dmJobLeads.imgLstButtonGlyphs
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
    object btnRemovefromList: TButton
      Left = 368
      Top = 7
      Width = 104
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Remove from List'
      TabOrder = 1
      OnClick = btnRemovefromListClick
    end
  end
  object pnlReason: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 580
    Height = 221
    Align = alClient
    Buttons = []
    Caption = 'FollowUp Purpose'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 27
      Width = 115
      Height = 13
      Alignment = taRightJustify
      Caption = 'Permit Contractor Name'
    end
    object Requirement: TLabel
      Left = 95
      Top = 51
      Width = 36
      Height = 13
      Alignment = taRightJustify
      Caption = 'Reason'
    end
    object Label2: TLabel
      Left = 81
      Top = 178
      Width = 50
      Height = 13
      Alignment = taRightJustify
      Caption = 'Logged By'
    end
    object Label3: TLabel
      Left = 313
      Top = 178
      Width = 61
      Height = 13
      Alignment = taRightJustify
      Caption = 'Logged Date'
    end
    object edtReason: TcxDBMemo
      Left = 137
      Top = 51
      DataBinding.DataField = 'Reason'
      DataBinding.DataSource = dsIgnoreList
      TabOrder = 0
      Height = 118
      Width = 332
    end
    object edtLoggedBy: TcxDBTextEdit
      Left = 137
      Top = 175
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsIgnoreList
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 121
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 380
      Top = 175
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsIgnoreList
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 89
    end
    object edtPermitContractorName: TcxDBTextEdit
      Left = 137
      Top = 24
      DataBinding.DataField = 'PermitContractorName'
      DataBinding.DataSource = dsIgnoreList
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 332
    end
  end
  object alDB: TActionList
    Images = dmJobLeads.imgLstButtonGlyphs
    OnUpdate = alDBUpdate
    Left = 304
    Top = 136
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 13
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
  object datIgnoreList: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    BeforePost = datIgnoreListBeforePost
    OnNewRecord = datIgnoreListNewRecord
    CommandText = 
      'SELECT * '#13#10'FROM IgnoreList'#13#10'WHERE PermitContractorName = :Permit' +
      'ContractorName'
    Parameters = <
      item
        Name = 'PermitContractorName'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 384
    Top = 112
  end
  object dsIgnoreList: TDataSource
    DataSet = datIgnoreList
    Left = 384
    Top = 160
  end
  object qryPermitContractorList: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    LockType = ltReadOnly
    Parameters = <>
    Left = 48
    Top = 113
  end
  object dsPermitContractorList: TDataSource
    DataSet = qryPermitContractorList
    Left = 48
    Top = 145
  end
end
