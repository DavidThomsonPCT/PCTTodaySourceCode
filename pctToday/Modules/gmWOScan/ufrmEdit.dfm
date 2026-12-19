object frmEdit: TfrmEdit
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Edit'
  ClientHeight = 281
  ClientWidth = 695
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 695
    Height = 57
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'WO Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object Label4: TLabel
      Left = 12
      Top = 26
      Width = 46
      Height = 13
      Caption = 'Bar code:'
    end
    object Label5: TLabel
      Left = 193
      Top = 26
      Width = 30
      Height = 13
      Caption = 'WO#:'
    end
    object Label6: TLabel
      Left = 377
      Top = 27
      Width = 68
      Height = 13
      Caption = 'WO Item Qty:'
    end
    object edtBarCode: TcxTextEdit
      Left = 64
      Top = 23
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Text = 'barcode'
      Width = 73
    end
    object edtWONum: TcxTextEdit
      Left = 229
      Top = 23
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Text = 'WO#'
      Width = 73
    end
    object edtWOItemQty: TcxTextEdit
      Left = 451
      Top = 23
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Text = '10'
      Width = 73
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 57
    Width = 695
    Height = 88
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Manufacturing'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object lblMFGComplete: TLabel
      Left = 12
      Top = 57
      Width = 73
      Height = 13
      Caption = 'MFG Complete:'
    end
    object Label8: TLabel
      Left = 256
      Top = 57
      Width = 49
      Height = 13
      Caption = 'Mfg Notes'
    end
    object edtMfgNotes: TcxTextEdit
      Left = 312
      Top = 54
      TabOrder = 0
      OnKeyDown = edtLocationCodeKeyDown
      Width = 348
    end
    object Button1: TButton
      Left = 441
      Top = 23
      Width = 54
      Height = 21
      Caption = 'Clear'
      TabOrder = 1
      OnClick = Button1Click
    end
    object Button2: TButton
      Left = 519
      Top = 21
      Width = 54
      Height = 25
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 2
      OnClick = btnCancelClick
    end
    object Button3: TButton
      Left = 598
      Top = 21
      Width = 54
      Height = 25
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 3
      OnClick = btnOKClick
    end
    object edtMFGDate: TcxTextEdit
      Left = 91
      Top = 54
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Text = '07/01/2025 15:30 PM'
      Width = 120
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel
    Left = 0
    Top = 145
    Width = 695
    Height = 136
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Complete'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object Label1: TLabel
      Left = 9
      Top = 24
      Width = 44
      Height = 13
      Caption = 'Location:'
    end
    object lblMessage: TLabel
      Left = 9
      Top = 73
      Width = 50
      Height = 13
      Caption = 'Message'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lbCompletedQty: TLabel
      Left = 124
      Top = 24
      Width = 76
      Height = 13
      Alignment = taCenter
      Caption = 'Completed Qty:'
    end
    object lbShippedQty: TLabel
      Left = 206
      Top = 24
      Width = 63
      Height = 13
      Alignment = taCenter
      Caption = 'Shipped Qty:'
    end
    object Label2: TLabel
      Left = 256
      Top = 73
      Width = 50
      Height = 13
      Caption = 'Comments'
    end
    object Label3: TLabel
      Left = 18
      Top = 105
      Width = 67
      Height = 13
      Caption = 'QA Complete:'
    end
    object edtLocationCode: TcxTextEdit
      Left = 9
      Top = 43
      TabOrder = 0
      OnKeyDown = edtLocationCodeKeyDown
      Width = 92
    end
    object edtCompletedQty: TcxCurrencyEdit
      Left = 124
      Top = 43
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      TabOrder = 1
      OnExit = edtCompletedQtyExit
      OnKeyDown = edtCompletedQtyKeyDown
      Width = 76
    end
    object edtShippedQty: TcxCurrencyEdit
      Left = 206
      Top = 43
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      TabOrder = 2
      OnExit = edtShippedQtyExit
      OnKeyDown = edtShippedQtyKeyDown
      Width = 76
    end
    object btnClear: TButton
      Left = 441
      Top = 41
      Width = 54
      Height = 21
      Caption = 'Clear'
      TabOrder = 3
      OnClick = btnClearClick
    end
    object btnCancel: TButton
      Left = 519
      Top = 39
      Width = 54
      Height = 25
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 4
      OnClick = btnCancelClick
    end
    object btnOK: TButton
      Left = 598
      Top = 39
      Width = 54
      Height = 25
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 5
      OnClick = btnOKClick
    end
    object edtComments: TcxTextEdit
      Left = 312
      Top = 70
      TabOrder = 6
      OnKeyDown = edtLocationCodeKeyDown
      Width = 348
    end
    object edtQADate: TcxTextEdit
      Left = 91
      Top = 102
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Text = '07/01/2025 15:30 PM'
      Width = 120
    end
  end
end
