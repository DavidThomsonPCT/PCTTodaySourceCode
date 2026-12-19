object frmPOSplitDEF: TfrmPOSplitDEF
  Left = 0
  Top = 0
  Caption = 'PO Split Data Entry'
  ClientHeight = 709
  ClientWidth = 1059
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
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 1059
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1055
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 131
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Images = dmOperations.ButtonImageList
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 41
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 82
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 14
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 90
        Top = 0
        Caption = 'Admin'
        ImageIndex = 11
        Style = tbsCheck
      end
    end
    object pnlProductLine: TPanel
      Left = 873
      Top = 1
      Width = 185
      Height = 39
      Align = alRight
      Caption = 'Window Covering'
      Color = clBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 1
      ExplicitLeft = 869
    end
    object Button1: TButton
      Left = 168
      Top = 4
      Width = 94
      Height = 34
      Action = acNew
      Images = dmOperations.ButtonImageList
      TabOrder = 2
    end
  end
  object pnlOrignalPO: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1059
    Height = 95
    Align = alTop
    Buttons = []
    Caption = 'Original PO'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 1055
    object cxLabel1: TcxLabel
      Left = 69
      Top = 24
      Caption = 'PO#'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 95
    end
    object cxLabel2: TcxLabel
      Left = 215
      Top = 16
      Caption = 'Original Amount'
      ParentShowHint = False
      ShowHint = True
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 43
      AnchorX = 258
    end
    object edtOrgPONum: TcxDBTextEdit
      Left = 101
      Top = 23
      DataBinding.DataField = 'PO_Num'
      DataBinding.DataSource = dsOriginalPO
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 97
    end
    object edtOriginalAmount: TcxDBCurrencyEdit
      Left = 264
      Top = 23
      DataBinding.DataField = 'OriginalAmount'
      DataBinding.DataSource = dsOriginalPO
      Enabled = False
      ParentShowHint = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0.00;($,0.00)'
      ShowHint = False
      StyleDisabled.TextColor = clWindowText
      StyleDisabled.TextStyle = [fsBold]
      TabOrder = 3
      Width = 121
    end
    object cxLabel8: TcxLabel
      Left = 392
      Top = 24
      Caption = 'Comment'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 441
    end
    object mOrgDescription: TcxDBMemo
      Left = 446
      Top = 23
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsOriginalPO
      Properties.ScrollBars = ssVertical
      TabOrder = 5
      Height = 55
      Width = 260
    end
    object cxLabel9: TcxLabel
      Left = 715
      Top = 24
      Caption = 'Issued Date'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 777
    end
    object edtDateIssued: TcxDBDateEdit
      Left = 783
      Top = 23
      DataBinding.DataField = 'Date_Issued'
      DataBinding.DataSource = dsOriginalPO
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 82
    end
    object cxLabel10: TcxLabel
      Left = 871
      Top = 24
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 887
    end
    object edtIssuedBy: TcxDBTextEdit
      Left = 893
      Top = 23
      DataBinding.DataField = 'Issued_By'
      DataBinding.DataSource = dsOriginalPO
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 82
    end
    object cxLabel24: TcxLabel
      Left = 50
      Top = 51
      Caption = 'PO Type'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 95
    end
    object edtPOType: TcxDBTextEdit
      Left = 101
      Top = 50
      DataBinding.DataField = 'POType'
      DataBinding.DataSource = dsOriginalPO
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 97
    end
    object cxLabel25: TcxLabel
      Left = 236
      Top = 51
      Caption = 'Amount'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 41
      AnchorX = 277
    end
    object edtOrgAmount: TcxDBCurrencyEdit
      Left = 283
      Top = 50
      DataBinding.DataField = 'Amount'
      DataBinding.DataSource = dsOriginalPO
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0.00;($,0.00)'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      OnExit = edtOrgAmountExit
      Width = 95
    end
    object cxLabel44: TcxLabel
      Left = 6
      Top = 24
      Caption = '#'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 18
    end
    object cxDBCurrencyEdit2: TcxDBCurrencyEdit
      Left = 24
      Top = 23
      DataBinding.DataField = 'SplitNumber'
      DataBinding.DataSource = dsOriginalPO
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 31
    end
  end
  object pnlSplit1: TJvCaptionPanel
    Left = 0
    Top = 136
    Width = 1059
    Height = 95
    Align = alTop
    Buttons = []
    Caption = 'Split - 1'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    Visible = False
    ExplicitWidth = 1055
    object edtAmount1: TcxDBCurrencyEdit
      Left = 283
      Top = 23
      DataBinding.DataField = 'Amount'
      DataBinding.DataSource = dsPOSplit1
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      OnExit = edtOrgAmountExit
      Width = 95
    end
    object cxLabel3: TcxLabel
      Left = 68
      Top = 24
      Caption = 'Reason'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 40
      AnchorX = 108
    end
    object cbSplitReasonID1: TcxDBLookupComboBox
      Left = 114
      Top = 23
      DataBinding.DataField = 'SplitReasonID'
      DataBinding.DataSource = dsPOSplit1
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'SplitReason'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSplitReasons
      TabOrder = 2
      Width = 110
    end
    object cxLabel4: TcxLabel
      Left = 236
      Top = 24
      Caption = 'Amount'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 277
    end
    object edtSplitBy: TcxDBTextEdit
      Left = 893
      Top = 23
      DataBinding.DataField = 'SplitBy'
      DataBinding.DataSource = dsPOSplit1
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 82
    end
    object edtSplitDate: TcxDBDateEdit
      Left = 783
      Top = 23
      DataBinding.DataField = 'SplitDate'
      DataBinding.DataSource = dsPOSplit1
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 82
    end
    object cxLabel5: TcxLabel
      Left = 727
      Top = 24
      Caption = 'Split Date'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 777
    end
    object cxLabel6: TcxLabel
      Left = 872
      Top = 24
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 888
    end
    object cxLabel7: TcxLabel
      Left = 392
      Top = 24
      Caption = 'Comment'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 441
    end
    object mDescription1: TcxDBMemo
      Left = 446
      Top = 24
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsPOSplit1
      Properties.ScrollBars = ssVertical
      TabOrder = 9
      Height = 57
      Width = 260
    end
    object cxDBCurrencyEdit1: TcxDBCurrencyEdit
      Left = 24
      Top = 23
      DataBinding.DataField = 'SplitNumber'
      DataBinding.DataSource = dsPOSplit1
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 31
    end
    object cxLabel11: TcxLabel
      Left = 6
      Top = 24
      Caption = '#'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 18
    end
  end
  object pnlSplit2: TJvCaptionPanel
    Left = 0
    Top = 231
    Width = 1059
    Height = 95
    Align = alTop
    Buttons = []
    Caption = 'Split - 2'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    Visible = False
    ExplicitWidth = 1055
    object edtAmount2: TcxDBCurrencyEdit
      Left = 283
      Top = 23
      DataBinding.DataField = 'Amount'
      DataBinding.DataSource = dsPOSplit2
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      OnExit = edtOrgAmountExit
      Width = 95
    end
    object cbSplitReasonID2: TcxDBLookupComboBox
      Left = 114
      Top = 23
      DataBinding.DataField = 'SplitReasonID'
      DataBinding.DataSource = dsPOSplit2
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'SplitReason'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSplitReasons
      TabOrder = 1
      Width = 110
    end
    object cxLabel13: TcxLabel
      Left = 236
      Top = 25
      Caption = 'Amount'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 277
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 893
      Top = 23
      DataBinding.DataField = 'SplitBy'
      DataBinding.DataSource = dsPOSplit2
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 82
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 783
      Top = 23
      DataBinding.DataField = 'SplitDate'
      DataBinding.DataSource = dsPOSplit2
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 82
    end
    object cxLabel14: TcxLabel
      Left = 727
      Top = 24
      Caption = 'Split Date'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 777
    end
    object cxLabel15: TcxLabel
      Left = 871
      Top = 24
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 887
    end
    object cxLabel16: TcxLabel
      Left = 392
      Top = 24
      Caption = 'Comment'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 441
    end
    object mDescription2: TcxDBMemo
      Left = 446
      Top = 24
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsPOSplit2
      Properties.ScrollBars = ssVertical
      TabOrder = 8
      Height = 57
      Width = 260
    end
    object cxDBCurrencyEdit3: TcxDBCurrencyEdit
      Left = 24
      Top = 24
      DataBinding.DataField = 'SplitNumber'
      DataBinding.DataSource = dsPOSplit2
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 31
    end
    object cxLabel17: TcxLabel
      Left = 6
      Top = 25
      Caption = '#'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 18
    end
    object cxLabel18: TcxLabel
      Left = 68
      Top = 24
      Caption = 'Reason'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 40
      AnchorX = 108
    end
  end
  object pnlSplitNew: TJvCaptionPanel
    Left = 0
    Top = 611
    Width = 1059
    Height = 95
    Align = alTop
    Buttons = []
    Caption = 'Split - New'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    Visible = False
    ExplicitWidth = 1055
    object edtAmountNew: TcxDBCurrencyEdit
      Left = 283
      Top = 23
      DataBinding.DataField = 'Amount'
      DataBinding.DataSource = dsPOSplitNew
      Properties.Alignment.Horz = taCenter
      Properties.OnValidate = edtAmountNewPropertiesValidate
      TabOrder = 0
      OnExit = edtOrgAmountExit
      Width = 95
    end
    object cbSplitReasonIDNew: TcxDBLookupComboBox
      Left = 114
      Top = 23
      DataBinding.DataField = 'SplitReasonID'
      DataBinding.DataSource = dsPOSplitNew
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'SplitReason'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSplitReasons
      Properties.OnChange = cbSplitReasonIDNewPropertiesChange
      TabOrder = 1
      Width = 110
    end
    object cxLabel19: TcxLabel
      Left = 236
      Top = 24
      Caption = 'Amount'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 277
    end
    object edtSplitByNew: TcxDBTextEdit
      Left = 893
      Top = 23
      DataBinding.DataField = 'SplitBy'
      DataBinding.DataSource = dsPOSplitNew
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 82
    end
    object edtSplitDateNew: TcxDBDateEdit
      Left = 783
      Top = 23
      DataBinding.DataField = 'SplitDate'
      DataBinding.DataSource = dsPOSplitNew
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 82
    end
    object cxLabel20: TcxLabel
      Left = 727
      Top = 24
      Caption = 'Split Date'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 777
    end
    object cxLabel21: TcxLabel
      Left = 871
      Top = 26
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 887
    end
    object cxLabel22: TcxLabel
      Left = 392
      Top = 25
      Caption = 'Comment'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 441
    end
    object mDescriptionNew: TcxDBMemo
      Left = 446
      Top = 23
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsPOSplitNew
      Properties.ScrollBars = ssVertical
      TabOrder = 8
      Height = 57
      Width = 260
    end
    object cxDBCurrencyEdit5: TcxDBCurrencyEdit
      Left = 24
      Top = 23
      DataBinding.DataField = 'SplitNumber'
      DataBinding.DataSource = dsPOSplitNew
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 31
    end
    object cxLabel23: TcxLabel
      Left = 6
      Top = 25
      Caption = '#'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 18
    end
    object cxLabel43: TcxLabel
      Left = 68
      Top = 24
      Caption = 'Reason'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 40
      AnchorX = 108
    end
  end
  object pnlSplit3: TJvCaptionPanel
    Left = 0
    Top = 326
    Width = 1059
    Height = 95
    Align = alTop
    Buttons = []
    Caption = 'Split - 3'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 5
    Visible = False
    ExplicitWidth = 1055
    object edtAmount3: TcxDBCurrencyEdit
      Left = 283
      Top = 23
      DataBinding.DataField = 'Amount'
      DataBinding.DataSource = dsPOSplit3
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      OnExit = edtOrgAmountExit
      Width = 95
    end
    object cbSplitReasonID3: TcxDBLookupComboBox
      Left = 114
      Top = 23
      DataBinding.DataField = 'SplitReasonID'
      DataBinding.DataSource = dsPOSplit3
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'SplitReason'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSplitReasons
      TabOrder = 1
      Width = 110
    end
    object cxLabel27: TcxLabel
      Left = 236
      Top = 24
      Caption = 'Amount'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 277
    end
    object cxDBTextEdit3: TcxDBTextEdit
      Left = 893
      Top = 23
      DataBinding.DataField = 'SplitBy'
      DataBinding.DataSource = dsPOSplit3
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 82
    end
    object cxDBDateEdit3: TcxDBDateEdit
      Left = 783
      Top = 23
      DataBinding.DataField = 'SplitDate'
      DataBinding.DataSource = dsPOSplit3
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 82
    end
    object cxLabel28: TcxLabel
      Left = 727
      Top = 24
      Caption = 'Split Date'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 777
    end
    object cxLabel29: TcxLabel
      Left = 871
      Top = 26
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 887
    end
    object cxLabel30: TcxLabel
      Left = 392
      Top = 24
      Caption = 'Comment'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 441
    end
    object mDescription3: TcxDBMemo
      Left = 446
      Top = 23
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsPOSplit3
      Properties.ScrollBars = ssVertical
      TabOrder = 8
      Height = 57
      Width = 260
    end
    object cxDBCurrencyEdit7: TcxDBCurrencyEdit
      Left = 24
      Top = 23
      DataBinding.DataField = 'SplitNumber'
      DataBinding.DataSource = dsPOSplit3
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 31
    end
    object cxLabel31: TcxLabel
      Left = 6
      Top = 25
      Caption = '#'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 18
    end
    object cxLabel40: TcxLabel
      Left = 68
      Top = 24
      Caption = 'Reason'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 40
      AnchorX = 108
    end
  end
  object pnlSplit4: TJvCaptionPanel
    Left = 0
    Top = 421
    Width = 1059
    Height = 95
    Align = alTop
    Buttons = []
    Caption = 'Split - 4'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 6
    Visible = False
    ExplicitWidth = 1055
    object edtAmount4: TcxDBCurrencyEdit
      Left = 283
      Top = 23
      DataBinding.DataField = 'Amount'
      DataBinding.DataSource = dsPOSplit4
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      OnExit = edtOrgAmountExit
      Width = 95
    end
    object cbSplitReasonID4: TcxDBLookupComboBox
      Left = 114
      Top = 23
      DataBinding.DataField = 'SplitReasonID'
      DataBinding.DataSource = dsPOSplit4
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'SplitReason'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSplitReasons
      TabOrder = 1
      Width = 110
    end
    object cxLabel33: TcxLabel
      Left = 236
      Top = 24
      Caption = 'Amount'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 277
    end
    object cxDBTextEdit4: TcxDBTextEdit
      Left = 893
      Top = 23
      DataBinding.DataField = 'SplitBy'
      DataBinding.DataSource = dsPOSplit4
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 82
    end
    object cxDBDateEdit4: TcxDBDateEdit
      Left = 783
      Top = 23
      DataBinding.DataField = 'SplitDate'
      DataBinding.DataSource = dsPOSplit4
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 82
    end
    object cxLabel34: TcxLabel
      Left = 727
      Top = 24
      Caption = 'Split Date'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 777
    end
    object cxLabel35: TcxLabel
      Left = 871
      Top = 24
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 887
    end
    object cxLabel36: TcxLabel
      Left = 392
      Top = 24
      Caption = 'Comment'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 441
    end
    object mDescription4: TcxDBMemo
      Left = 446
      Top = 23
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsPOSplit4
      Properties.ScrollBars = ssVertical
      TabOrder = 8
      Height = 57
      Width = 260
    end
    object cxDBCurrencyEdit9: TcxDBCurrencyEdit
      Left = 24
      Top = 24
      DataBinding.DataField = 'SplitNumber'
      DataBinding.DataSource = dsPOSplit4
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 31
    end
    object cxLabel37: TcxLabel
      Left = 6
      Top = 25
      Caption = '#'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 18
    end
    object cxLabel41: TcxLabel
      Left = 68
      Top = 24
      Caption = 'Reason'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 40
      AnchorX = 108
    end
  end
  object pnlSplit5: TJvCaptionPanel
    Left = 0
    Top = 516
    Width = 1059
    Height = 95
    Align = alTop
    Buttons = []
    Caption = 'Split - 5'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 7
    Visible = False
    ExplicitWidth = 1055
    object edtAmount5: TcxDBCurrencyEdit
      Left = 283
      Top = 23
      DataBinding.DataField = 'Amount'
      DataBinding.DataSource = dsPOSplit5
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      OnExit = edtOrgAmountExit
      Width = 95
    end
    object cbSplitReasonID5: TcxDBLookupComboBox
      Left = 114
      Top = 23
      DataBinding.DataField = 'SplitReasonID'
      DataBinding.DataSource = dsPOSplit5
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'SplitReason'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSplitReasons
      TabOrder = 1
      Width = 110
    end
    object cxLabel12: TcxLabel
      Left = 236
      Top = 24
      Caption = 'Amount'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 277
    end
    object cxDBTextEdit5: TcxDBTextEdit
      Left = 893
      Top = 23
      DataBinding.DataField = 'SplitBy'
      DataBinding.DataSource = dsPOSplit5
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 82
    end
    object cxDBDateEdit5: TcxDBDateEdit
      Left = 783
      Top = 23
      DataBinding.DataField = 'SplitDate'
      DataBinding.DataSource = dsPOSplit5
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 82
    end
    object cxLabel26: TcxLabel
      Left = 727
      Top = 24
      Caption = 'Split Date'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 777
    end
    object cxLabel32: TcxLabel
      Left = 871
      Top = 24
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 887
    end
    object cxLabel38: TcxLabel
      Left = 392
      Top = 24
      Caption = 'Comment'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 441
    end
    object mDescription5: TcxDBMemo
      Left = 446
      Top = 23
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsPOSplit5
      Properties.ScrollBars = ssVertical
      TabOrder = 8
      Height = 57
      Width = 260
    end
    object cxDBCurrencyEdit11: TcxDBCurrencyEdit
      Left = 24
      Top = 24
      DataBinding.DataField = 'SplitNumber'
      DataBinding.DataSource = dsPOSplit5
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 31
    end
    object cxLabel39: TcxLabel
      Left = 6
      Top = 25
      Caption = '#'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 18
    end
    object cxLabel42: TcxLabel
      Left = 68
      Top = 24
      Caption = 'Reason'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 40
      AnchorX = 108
    end
  end
  object datPOSplit1: TFDQuery
    BeforePost = datPOSplitNewBeforePost
    Connection = dmOperations.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM _MTO_PurchaseOrders'
      'WHERE PONumMain = :PONum AND SplitNumber = :SplitNumber')
    Left = 512
    Top = 176
    ParamData = <
      item
        Name = 'PONUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 83190
      end
      item
        Name = 'SPLITNUMBER'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object datOriginalPO: TFDQuery
    BeforePost = datPOSplitNewBeforePost
    Connection = dmOperations.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'PO_Num'
      #9',SplitNumber'
      #9',ProductLineID'
      #9',VendorID'
      #9',Amount'
      #9',OriginalAmount'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 THEN '#39'Labor'#39' ELSE '#39'Material'#39 +
        ' END AS POType'
      #9',Description'
      #9',Date_Issued'
      #9',Issued_By'
      #9',InstallPO'
      #9',CompleteDate'
      #9',CompleteBy'
      #9',SentToVendorDate'
      #9',SentToVendorBy'
      #9',AckByVendorDate'
      #9',AckByVendorBy'
      #9',SplitReasonID'
      'FROM _MTO_PurchaseOrders '
      'WHERE PO_NUm = :PONum AND SplitNumber = 1')
    Left = 536
    Top = 80
    ParamData = <
      item
        Name = 'PONUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 84697
      end>
  end
  object alDB: TActionList
    Images = dmOperations.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 424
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
      Caption = 'Add Part'
      ImageIndex = 13
      OnExecute = acNewExecute
    end
  end
  object dsPOSplit1: TDataSource
    DataSet = datPOSplit1
    Left = 544
    Top = 176
  end
  object dsOriginalPO: TDataSource
    DataSet = datOriginalPO
    Left = 568
    Top = 80
  end
  object qrySplitReasons: TFDQuery
    Connection = dmOperations.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM _MTO_Split_Reasons'
      'WHERE MaterialLabor = :MaterialLabor')
    Left = 744
    Top = 88
    ParamData = <
      item
        Name = 'MATERIALLABOR'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsSplitReasons: TDataSource
    DataSet = qrySplitReasons
    Left = 776
    Top = 88
  end
  object qrySplitCount: TFDQuery
    Connection = dmOperations.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @PONUM INT = :PONum'
      'DECLARE @SPLITCOUNT INT = 0'
      ''
      'SELECT @SPLITCOUNT = COUNT(PO_NUM)'
      'FROM _MTO_PurchaseOrders'
      'WHERE ISNULL(PONumMain,PO_Num) = @PONUM'
      ''
      'SELECT @SPLITCOUNT AS SplitCount')
    Left = 568
    Top = 8
    ParamData = <
      item
        Name = 'PONUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 83190
      end>
  end
  object qryNextSplitNumber: TFDQuery
    Connection = dmOperations.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @PONUM INT = :PONum'
      'DECLARE @SPLIT INT = 0'
      ''
      'SELECT TOP 1 @SPLIT = ISNULL(SplitNumber,0)'
      'FROM _MTO_PurchaseOrders'
      'WHERE ISNULL(PONumMain,PO_Num) = @PONUM'
      'ORDER BY SplitNumber DESC'
      ''
      'SET @SPLIT = @SPLIT + 1'
      ''
      'SELECT @SPLIT AS NextSplit')
    Left = 536
    Top = 8
    ParamData = <
      item
        Name = 'PONUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 83190
      end>
  end
  object datPOSplitNew: TFDQuery
    BeforePost = datPOSplitNewBeforePost
    OnNewRecord = datPOSplitNewNewRecord
    Connection = dmOperations.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM _MTO_PurchaseOrders'
      'WHERE PO_Num = :PONum AND SplitNumber = :SplitNumber')
    Left = 520
    Top = 648
    ParamData = <
      item
        Name = 'PONUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SPLITNUMBER'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsPOSplitNew: TDataSource
    DataSet = datPOSplitNew
    Left = 552
    Top = 648
  end
  object datPOSplit2: TFDQuery
    BeforePost = datPOSplitNewBeforePost
    Connection = dmOperations.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM _MTO_PurchaseOrders'
      'WHERE PONumMain = :PONum AND SplitNumber = :SplitNumber')
    Left = 520
    Top = 264
    ParamData = <
      item
        Name = 'PONUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 83190
      end
      item
        Name = 'SPLITNUMBER'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2
      end>
  end
  object dsPOSplit2: TDataSource
    DataSet = datPOSplit2
    Left = 552
    Top = 264
  end
  object datPOSplit3: TFDQuery
    BeforePost = datPOSplitNewBeforePost
    Connection = dmOperations.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM _MTO_PurchaseOrders'
      'WHERE PONumMain = :PONum AND SplitNumber = :SplitNumber')
    Left = 536
    Top = 360
    ParamData = <
      item
        Name = 'PONUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 83190
      end
      item
        Name = 'SPLITNUMBER'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2
      end>
  end
  object dsPOSplit3: TDataSource
    DataSet = datPOSplit3
    Left = 568
    Top = 360
  end
  object datPOSplit4: TFDQuery
    BeforePost = datPOSplitNewBeforePost
    Connection = dmOperations.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM _MTO_PurchaseOrders'
      'WHERE PONumMain = :PONum AND SplitNumber = :SplitNumber')
    Left = 536
    Top = 464
    ParamData = <
      item
        Name = 'PONUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 83190
      end
      item
        Name = 'SPLITNUMBER'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2
      end>
  end
  object dsPOSplit4: TDataSource
    DataSet = datPOSplit4
    Left = 568
    Top = 464
  end
  object datPOSplit5: TFDQuery
    BeforePost = datPOSplitNewBeforePost
    Connection = dmOperations.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM _MTO_PurchaseOrders'
      'WHERE PONumMain = :PONum AND SplitNumber = :SplitNumber')
    Left = 544
    Top = 544
    ParamData = <
      item
        Name = 'PONUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 83190
      end
      item
        Name = 'SPLITNUMBER'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2
      end>
  end
  object dsPOSplit5: TDataSource
    DataSet = datPOSplit5
    Left = 576
    Top = 552
  end
  object updOriginalAmount: TFDCommand
    Connection = dmOperations.conMPCS
    CommandText.Strings = (
      
        'UPDATE _MTO_PurchaseOrders SET OriginalAmount = Amount WHERE PO_' +
        'NUm = :PONUm AND OriginalAmount IS NULL')
    ParamData = <
      item
        Name = 'PONUM'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 288
    Top = 8
  end
end
