object frmJobLeadInfo: TfrmJobLeadInfo
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Lead Info'
  ClientHeight = 236
  ClientWidth = 462
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label3: TLabel
    Left = 29
    Top = 48
    Width = 66
    Height = 13
    Alignment = taRightJustify
    Caption = 'Lead Provider'
  end
  object pnlJobLeadInfo: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 462
    Height = 195
    Align = alClient
    Buttons = []
    Caption = 'Job Lead Information'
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
      Left = 44
      Top = 84
      Width = 71
      Height = 13
      Alignment = taRightJustify
      Caption = 'Lead Category'
    end
    object Label2: TLabel
      Left = 65
      Top = 57
      Width = 50
      Height = 13
      Alignment = taRightJustify
      Caption = 'Lead Type'
    end
    object Label4: TLabel
      Left = 49
      Top = 30
      Width = 66
      Height = 13
      Alignment = taRightJustify
      Caption = 'Lead Provider'
    end
    object Label5: TLabel
      Left = 56
      Top = 111
      Width = 59
      Height = 13
      Alignment = taRightJustify
      Caption = 'Lead Source'
    end
    object Label6: TLabel
      Left = 54
      Top = 138
      Width = 61
      Height = 13
      Alignment = taRightJustify
      Caption = 'Logged in By'
    end
    object Label7: TLabel
      Left = 61
      Top = 164
      Width = 54
      Height = 13
      Alignment = taRightJustify
      Caption = 'Log in Date'
    end
    object edtLeadProvider: TcxDBTextEdit
      Left = 121
      Top = 27
      DataBinding.DataField = 'Lead_Provider'
      DataBinding.DataSource = dsLeads
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 125
    end
    object edtLeadType: TcxDBTextEdit
      Left = 121
      Top = 54
      DataBinding.DataField = 'Lead_Type'
      DataBinding.DataSource = dsLeads
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 125
    end
    object edtLead_Category: TcxDBTextEdit
      Left = 121
      Top = 81
      DataBinding.DataField = 'Lead_Category'
      DataBinding.DataSource = dsLeads
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 125
    end
    object edtLeadSource: TcxDBTextEdit
      Left = 121
      Top = 108
      DataBinding.DataField = 'Lead_Source'
      DataBinding.DataSource = dsLeads
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 300
    end
    object edtLoggedInBy: TcxDBTextEdit
      Left = 121
      Top = 135
      DataBinding.DataField = 'LoggedInBy'
      DataBinding.DataSource = dsLeads
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 125
    end
    object edtLoginDate: TcxDBDateEdit
      Left = 121
      Top = 162
      DataBinding.DataField = 'loggedin'
      DataBinding.DataSource = dsLeads
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.SaveTime = False
      Properties.ShowTime = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 125
    end
  end
  object pnlBottom: TPanel
    Left = 0
    Top = 195
    Width = 462
    Height = 41
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      462
      41)
    object btnClose: TButton
      Left = 190
      Top = 7
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = '&Close'
      TabOrder = 0
      OnClick = btnCloseClick
    end
  end
  object qryLeads: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM vLeadsStuff'#13#10'WHERE JobID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = 3911870000c
      end>
    Left = 16
    Top = 96
  end
  object dsLeads: TDataSource
    DataSet = qryLeads
    Left = 16
    Top = 144
  end
end
