inherited frmCloseQualifying: TfrmCloseQualifying
  Left = 1074
  Top = 339
  Caption = 'Close Out Qualifying Record'
  ClientHeight = 186
  ClientWidth = 408
  ExplicitWidth = 426
  ExplicitHeight = 226
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 167
    Width = 408
    ExplicitTop = 167
    ExplicitWidth = 408
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 408
    Height = 39
    ButtonHeight = 41
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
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
    Width = 408
    Height = 128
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
    ExplicitLeft = -145
    ExplicitTop = 240
    ExplicitWidth = 725
    ExplicitHeight = 104
    DesignSize = (
      402
      122)
    object lblCloseReason: TLabel
      Left = 25
      Top = 24
      Width = 65
      Height = 13
      Caption = 'Close Reason'
    end
    object lblCloseDate: TLabel
      Left = 229
      Top = 24
      Width = 52
      Height = 13
      Caption = 'Close Date'
    end
    object lblCloseComments: TLabel
      Left = 11
      Top = 51
      Width = 79
      Height = 13
      Alignment = taRightJustify
      Caption = 'Close Comments'
    end
    object cbQualifyingCloseReason: TcxDBComboBox
      Left = 96
      Top = 21
      DataBinding.DataField = 'Qualifying_Close_Reason'
      DataBinding.DataSource = dmSalesDEF.dsGrid
      Properties.Items.Strings = (
        'Project Type'
        'Who'#39's Involved'
        'Budget/Finances'
        'Project Commitment')
      Properties.OnEditValueChanged = cbQualifyingCloseReasonPropertiesEditValueChanged
      TabOrder = 0
      Width = 100
    end
    object edQualifyingCloseDate: TcxDBDateEdit
      Left = 287
      Top = 21
      DataBinding.DataField = 'Qualifying_Close_Date'
      DataBinding.DataSource = dmSalesDEF.dsGrid
      Enabled = False
      Properties.ShowTime = False
      Properties.OnEditValueChanged = cbQualifyingCloseReasonPropertiesEditValueChanged
      TabOrder = 1
      Width = 100
    end
    object memQualifyingCloseComments: TcxDBMemo
      Left = 96
      Top = 48
      Anchors = [akLeft, akTop, akRight]
      DataBinding.DataField = 'Qualifying_Close_Comments'
      DataBinding.DataSource = dmSalesDEF.dsGrid
      Properties.ScrollBars = ssVertical
      Properties.OnEditValueChanged = cbQualifyingCloseReasonPropertiesEditValueChanged
      TabOrder = 2
      Height = 65
      Width = 291
    end
  end
end
