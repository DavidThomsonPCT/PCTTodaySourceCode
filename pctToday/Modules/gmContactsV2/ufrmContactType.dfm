object frmContactType: TfrmContactType
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsDialog
  Caption = 'Type of Contact'
  ClientHeight = 114
  ClientWidth = 366
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlButtons: TPanel
    Left = 0
    Top = 73
    Width = 366
    Height = 41
    Align = alBottom
    TabOrder = 0
    ExplicitLeft = 128
    ExplicitTop = 72
    ExplicitWidth = 185
    object btnOK: TButton
      Left = 28
      Top = 8
      Width = 75
      Height = 25
      Caption = '&OK'
      ModalResult = 1
      TabOrder = 0
      OnClick = btnOKClick
    end
    object btnCancel: TButton
      Left = 264
      Top = 8
      Width = 75
      Height = 25
      Caption = '&Cancel'
      ModalResult = 2
      TabOrder = 1
      OnClick = btnCancelClick
    end
  end
  object pnlContactType: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 366
    Height = 73
    Align = alClient
    Buttons = []
    Caption = 'Type of Contact'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitLeft = 16
    ExplicitTop = 8
    ExplicitWidth = 457
    ExplicitHeight = 137
    object cbTypes: TcxComboBox
      Left = 163
      Top = 31
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Text = 'cbTypes'
      Width = 158
    end
    object cxLabel1: TcxLabel
      Left = 16
      Top = 32
      Caption = 'Select the Type of Contact'
    end
  end
  object qryTypes: TFDQuery
    Connection = dmContacts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'SELECT '#39'Job Contact'#39' AS ContactType'
      'UNION ALL'
      'SELECT '
      #9' '#39'Contractor Contact'#39
      'FROM PCJobData'
      'WHERE ID = @JOBID AND ContractorID IS NOT NULL'
      'UNION ALL'
      'SELECT '
      #9#39'Architect Contact'#39
      'FROM PCJobData'
      'WHERE ID = @JOBID AND ArchitectID IS NOT NULL'
      'UNION ALL'
      'SELECT '
      #9#39'Designer Contact'#39
      'FROM PCJobData'
      'WHERE ID = @JOBID AND DesignerID IS NOT NULL'
      '')
    Left = 48
    Top = 24
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
