object frmNewMeetingorTour: TfrmNewMeetingorTour
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Meeting Type'
  ClientHeight = 181
  ClientWidth = 189
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  TextHeight = 13
  object pnlMessage: TPanel
    Left = 0
    Top = 0
    Width = 189
    Height = 140
    Align = alClient
    TabOrder = 0
    ExplicitHeight = 111
    object GroupBox1: TGroupBox
      Left = 9
      Top = 8
      Width = 174
      Height = 121
      Caption = 'Showroom Meeting?'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      object rbMeeting: TRadioButton
        Left = 32
        Top = 24
        Width = 113
        Height = 17
        Caption = 'Job'
        TabOrder = 0
        OnClick = rbMeetingClick
      end
      object rbTour: TRadioButton
        Left = 32
        Top = 55
        Width = 113
        Height = 17
        Caption = 'Tour'
        TabOrder = 1
        OnClick = rbTourClick
      end
      object rbWalkIn: TRadioButton
        Left = 32
        Top = 87
        Width = 113
        Height = 17
        Caption = 'Walk-In'
        TabOrder = 2
        OnClick = rbWalkInClick
      end
    end
  end
  object pnlButtons: TPanel
    Left = 0
    Top = 140
    Width = 189
    Height = 41
    Align = alBottom
    TabOrder = 1
    ExplicitTop = 111
    DesignSize = (
      189
      41)
    object btnOK: TButton
      Left = 17
      Top = 8
      Width = 60
      Height = 25
      Caption = 'OK'
      TabOrder = 0
      OnClick = btnOKClick
    end
    object btnCancel: TButton
      Left = 109
      Top = 8
      Width = 60
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Cancel'
      TabOrder = 1
      OnClick = btnCancelClick
    end
  end
end
