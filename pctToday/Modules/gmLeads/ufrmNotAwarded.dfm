object frmNotAwarded: TfrmNotAwarded
  Left = 0
  Top = 0
  Caption = 'Not Awarded Reviewed'
  ClientHeight = 210
  ClientWidth = 766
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
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 766
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 649
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmLeads.imgLstNavButtons
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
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
      object ToolButton4: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
    end
  end
  object pnlReview: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 766
    Height = 169
    Align = alClient
    Buttons = []
    Caption = 'Not Awarded Reviewed'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 649
    ExplicitHeight = 173
    DesignSize = (
      760
      163)
    object Label1: TLabel
      Left = 576
      Top = 30
      Width = 50
      Height = 13
      Alignment = taRightJustify
      Anchors = [akTop, akRight]
      Caption = 'Review By'
      FocusControl = edtNotAwardedReviewBy
    end
    object Label2: TLabel
      Left = 565
      Top = 57
      Width = 61
      Height = 13
      Alignment = taRightJustify
      Anchors = [akTop, akRight]
      Caption = 'Review Date'
      FocusControl = edtNotAwardedReviewDate
    end
    object Label3: TLabel
      Left = 28
      Top = 57
      Width = 88
      Height = 13
      Caption = 'Review Comments'
    end
    object Label4: TLabel
      Left = 42
      Top = 30
      Width = 74
      Height = 13
      Caption = 'Review Reason'
    end
    object edtNotAwardedReviewBy: TcxDBTextEdit
      Left = 632
      Top = 27
      Anchors = [akTop, akRight]
      DataBinding.DataField = 'NotAwardedReviewBy'
      DataBinding.DataSource = dsReviewed
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 121
    end
    object edtNotAwardedReviewDate: TcxDBDateEdit
      Left = 632
      Top = 54
      Anchors = [akTop, akRight]
      DataBinding.DataField = 'NotAwardedReviewDate'
      DataBinding.DataSource = dsReviewed
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 121
    end
    object mNotAwardedReviewComments: TcxDBMemo
      Left = 122
      Top = 54
      DataBinding.DataField = 'NotAwardedReviewComments'
      DataBinding.DataSource = dsReviewed
      TabOrder = 1
      Height = 97
      Width = 361
    end
    object cbNotAwardedReviewReasonID: TcxDBLookupComboBox
      Left = 122
      Top = 27
      DataBinding.DataField = 'NotAwardedReviewReasonID'
      DataBinding.DataSource = dsReviewed
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'ReviewReason'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsReviewReason
      TabOrder = 0
      Width = 263
    end
  end
  object alDB: TActionList
    Images = dmLeads.imgLstNavButtons
    OnUpdate = alDBUpdate
    Left = 372
    Top = 4
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 19
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 18
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object datReviewed: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    AfterEdit = datReviewedAfterEdit
    BeforePost = datReviewedBeforePost
    OnNewRecord = datReviewedNewRecord
    CommandText = 
      'SELECT JobNum'#13#10#9',NotAwardedReviewBy'#13#10#9',NotAwardedReviewDate'#13#10#9',N' +
      'otAwardedReviewComments'#13#10',NotAwardedReviewReasonID'#13#10'FROM customt' +
      'eamlog'#13#10'WHERE jobnum =  :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 280
    Top = 88
  end
  object dsReviewed: TDataSource
    DataSet = datReviewed
    Left = 328
    Top = 88
  end
  object qryReviewReason: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM ReviewClosedReason'#13#10'ORDER BY ReviewReason'
    Parameters = <>
    Left = 432
    Top = 113
  end
  object dsReviewReason: TDataSource
    DataSet = qryReviewReason
    Left = 376
    Top = 145
  end
end
