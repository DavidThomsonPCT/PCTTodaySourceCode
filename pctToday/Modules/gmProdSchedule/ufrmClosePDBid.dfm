inherited frmClosePDBid: TfrmClosePDBid
  Left = 926
  Top = 299
  Caption = 'Close Out Bid Record'
  ClientHeight = 227
  ClientWidth = 435
  ExplicitWidth = 453
  ExplicitHeight = 267
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 208
    Width = 435
    ExplicitTop = 208
    ExplicitWidth = 410
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 435
    Height = 39
    ButtonHeight = 41
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    DrawingStyle = dsGradient
    Images = dmProdSchedule.imgList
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
      Caption = 'btnPost'
      Enabled = False
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnCancel'
      Enabled = False
      ImageIndex = 12
      OnClick = btnCancelClick
    end
    object ToolButton4: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 6
      Style = tbsSeparator
    end
  end
  object pnlSalesEng: TJvCaptionPanel [2]
    Left = 0
    Top = 39
    Width = 435
    Height = 169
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
    ExplicitLeft = 2
    ExplicitTop = 41
    ExplicitWidth = 408
    ExplicitHeight = 128
    DesignSize = (
      429
      163)
    object lblBidResult: TLabel
      Left = 25
      Top = 27
      Width = 65
      Height = 13
      Caption = 'Close Reason'
    end
    object lblAwardedTo: TLabel
      Left = 32
      Top = 81
      Width = 58
      Height = 13
      Caption = 'Awarded To'
    end
    object lblResultDate: TLabel
      Left = 258
      Top = 83
      Width = 52
      Height = 13
      Caption = 'Close Date'
    end
    object lblAwardReason: TLabel
      Left = 11
      Top = 108
      Width = 79
      Height = 13
      Alignment = taRightJustify
      Caption = 'Close Comments'
    end
    object cbBidResult: TcxDBComboBox
      Left = 96
      Top = 24
      DataBinding.DataField = 'bidresult'
      DataBinding.DataSource = dmProdSchedule.dsGrid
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
      Width = 100
    end
    object lblCloseDetail: TcxLabel
      Left = 30
      Top = 52
      Caption = 'Close Detail'
    end
    object cbBidCloseDetail: TcxDBLookupComboBox
      Left = 96
      Top = 51
      DataBinding.DataField = 'Close_Detail_ID'
      DataBinding.DataSource = dmProdSchedule.dsGrid
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Detail'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.OnChange = cbBidResultPropertiesChange
      Properties.OnEditValueChanged = cbBidResultPropertiesEditValueChanged
      StyleHot.Color = clWindow
      TabOrder = 2
      OnExit = cbBidCloseDetailExit
      Width = 100
    end
    object cbAwardedTo: TcxDBComboBox
      Left = 96
      Top = 78
      DataBinding.DataField = 'awardedto'
      DataBinding.DataSource = dmProdSchedule.dsGrid
      Properties.DropDownListStyle = lsEditFixedList
      Properties.DropDownSizeable = True
      Properties.OnEditValueChanged = cbBidResultPropertiesEditValueChanged
      Properties.OnPopup = cbAwardedToPropertiesPopup
      TabOrder = 3
      OnEditing = cbAwardedToEditing
      Width = 100
    end
    object edResultDate: TcxDBDateEdit
      Left = 312
      Top = 78
      DataBinding.DataField = 'bidresultdate'
      DataBinding.DataSource = dmProdSchedule.dsGrid
      Enabled = False
      Properties.ShowTime = False
      Properties.OnChange = edResultDatePropertiesChange
      TabOrder = 4
      Width = 100
    end
    object memoAwardReason: TcxDBMemo
      Left = 96
      Top = 105
      Anchors = [akLeft, akTop, akRight]
      DataBinding.DataField = 'awardreason'
      DataBinding.DataSource = dmProdSchedule.dsGrid
      Properties.ScrollBars = ssVertical
      Properties.OnEditValueChanged = cbBidResultPropertiesEditValueChanged
      TabOrder = 5
      Height = 51
      Width = 316
    end
  end
end
