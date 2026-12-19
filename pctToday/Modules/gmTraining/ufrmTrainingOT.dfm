inherited frmOvertimeHours: TfrmOvertimeHours
  Left = 1390
  Top = 92
  Caption = 'Overtime Hours Form'
  ClientHeight = 193
  ClientWidth = 302
  ExplicitWidth = 320
  ExplicitHeight = 233
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 174
    Width = 302
    ExplicitTop = 226
    ExplicitWidth = 436
  end
  object JvCaptionPanel1: TJvCaptionPanel [1]
    Left = 0
    Top = 39
    Width = 302
    Height = 135
    Align = alClient
    Buttons = []
    Caption = ''
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 1
    ExplicitWidth = 436
    ExplicitHeight = 187
    object Department: TLabel
      Left = 31
      Top = 35
      Width = 57
      Height = 13
      Caption = 'Department'
    end
    object Date: TLabel
      Left = 31
      Top = 62
      Width = 23
      Height = 13
      Caption = 'Date'
    end
    object OvertimeHours: TLabel
      Left = 31
      Top = 89
      Width = 75
      Height = 13
      Caption = 'Overtime Hours'
    end
    object cbOvertimeDate: TcxDateEdit
      Left = 120
      Top = 59
      TabOrder = 0
      Width = 145
    end
    object ebOvertimeHours: TcxCurrencyEdit
      Left = 120
      Top = 86
      Properties.DisplayFormat = ',0.00;(,0.00)'
      TabOrder = 1
      Width = 55
    end
    object cbDepartment: TcxLookupComboBox
      Left = 120
      Top = 32
      Properties.KeyFieldNames = 'SubDept'
      Properties.ListColumns = <
        item
          FieldName = 'SubDept'
        end>
      Properties.ListSource = dmTrainingMain.dsTrainingOT
      Properties.OnEditValueChanged = cbDepartmentPropertiesEditValueChanged
      TabOrder = 2
      OnEnter = cbDepartmentEnter
      Width = 145
    end
  end
  object ToolBar1: TToolBar [2]
    Left = 0
    Top = 0
    Width = 302
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clGradientInactiveCaption
    Images = dmTrainingMain.imgList
    ParentColor = False
    TabOrder = 2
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
      Enabled = False
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 49
      Top = 0
      Caption = 'btnCancel'
      Enabled = False
      ImageIndex = 12
      OnClick = btnCancelClick
    end
    object ToolButton4: TToolButton
      Left = 90
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
  end
end
