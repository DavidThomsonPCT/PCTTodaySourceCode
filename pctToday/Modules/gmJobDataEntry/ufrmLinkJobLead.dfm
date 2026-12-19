inherited frmLinkJobLead: TfrmLinkJobLead
  Left = 1043
  Top = 316
  Caption = 'Job Lead Information'
  ClientHeight = 177
  ClientWidth = 251
  ExplicitWidth = 269
  ExplicitHeight = 217
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 158
    Width = 251
    ExplicitTop = 226
    ExplicitWidth = 251
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 251
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmJobDataEntry.ButtonImageList
    ParentColor = False
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 8
      Top = 0
      Caption = 'btnPost'
      ImageIndex = 0
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnCancel'
      ImageIndex = 1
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
  object JvCaptionPanel1: TJvCaptionPanel [2]
    Left = 0
    Top = 39
    Width = 251
    Height = 119
    Align = alClient
    Buttons = []
    Caption = ''
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 2
    ExplicitTop = 35
    ExplicitWidth = 580
    ExplicitHeight = 185
    object Label6: TLabel
      Left = 62
      Top = 35
      Width = 34
      Height = 13
      Caption = 'Lead #'
    end
    object Label7: TLabel
      Left = 25
      Top = 62
      Width = 71
      Height = 13
      Caption = 'Lead Linked By'
    end
    object Label9: TLabel
      Left = 14
      Top = 84
      Width = 82
      Height = 13
      Caption = 'Lead Linked Date'
    end
    object edLinkedBy: TcxDBTextEdit
      Left = 102
      Top = 59
      DataBinding.DataField = 'Lead_Closed_By'
      DataBinding.DataSource = dmJobDataEntry.dsJobLeadLink
      Enabled = False
      TabOrder = 0
      Width = 100
    end
    object dbLeadLinkDate: TcxDBDateEdit
      Left = 102
      Top = 81
      DataBinding.DataField = 'Lead_Closed_Date'
      DataBinding.DataSource = dmJobDataEntry.dsJobLeadLink
      Enabled = False
      TabOrder = 1
      Width = 100
    end
    object edLeadNum: TcxTextEdit
      Left = 102
      Top = 32
      TabOrder = 2
      Width = 100
    end
  end
end
