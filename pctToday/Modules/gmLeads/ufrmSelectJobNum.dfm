inherited frmSelectJobNum: TfrmSelectJobNum
  Left = 430
  Top = 347
  Caption = 'Select Job # or Part'
  ClientHeight = 147
  ClientWidth = 194
  ExplicitWidth = 212
  ExplicitHeight = 188
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 128
    Width = 194
    ExplicitTop = 128
    ExplicitWidth = 194
  end
  object tlbrBtns: TToolBar [1]
    Left = 0
    Top = 0
    Width = 194
    Height = 44
    ButtonHeight = 44
    ButtonWidth = 44
    Caption = 'tlbrBtns'
    Color = clBtnFace
    Images = dmLeads.imgLstNavButtons
    ParentColor = False
    TabOrder = 1
    object btnPost: TToolButton
      Left = 0
      Top = 0
      Hint = 'Post Data to the Database'
      ImageIndex = 19
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 44
      Top = 0
      Hint = 'Cancel Changes'
      ImageIndex = 18
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCancelClick
    end
  end
  object pnlBackground: TPanel [2]
    Left = 0
    Top = 44
    Width = 194
    Height = 84
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 2
    object lblJobNum: TcxLabel
      Left = 20
      Top = 21
      Caption = 'Job #'
    end
    object lblPart: TcxLabel
      Left = 28
      Top = 45
      Caption = 'Part'
    end
    object edJobNum: TcxMaskEdit
      Left = 57
      Top = 20
      Properties.MaskKind = emkRegExpr
      Properties.EditMask = '\d+'
      Properties.MaxLength = 0
      TabOrder = 2
      Width = 121
    end
    object edPart: TcxTextEdit
      Left = 57
      Top = 44
      TabOrder = 3
      Width = 121
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 138
    Top = 12
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 104
    Top = 12
  end
end
