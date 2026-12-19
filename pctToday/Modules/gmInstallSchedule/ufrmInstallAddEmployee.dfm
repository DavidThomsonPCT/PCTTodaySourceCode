inherited frmAddEmployee: TfrmAddEmployee
  Left = 1084
  Top = 398
  Caption = 'Add Employee'
  ClientHeight = 196
  ClientWidth = 277
  ExplicitWidth = 295
  ExplicitHeight = 237
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 177
    Width = 277
    ExplicitTop = 177
    ExplicitWidth = 277
  end
  object JvCaptionPanel1: TJvCaptionPanel [1]
    Left = 0
    Top = 39
    Width = 277
    Height = 138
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
    Resizable = False
    TabOrder = 1
    object Label1: TLabel
      Left = 22
      Top = 36
      Width = 76
      Height = 13
      Caption = 'Employee Name'
    end
    object lblNum: TLabel
      Left = 70
      Top = 63
      Width = 28
      Height = 13
      Caption = 'Job #'
    end
    object Label2: TLabel
      Left = 78
      Top = 90
      Width = 20
      Height = 13
      Caption = 'Part'
    end
    object cbAddEmployee: TcxLookupComboBox
      Left = 104
      Top = 33
      Properties.DropDownListStyle = lsEditList
      Properties.KeyFieldNames = 'EmployeeName'
      Properties.ListColumns = <
        item
          FieldName = 'EmployeeName'
        end>
      Properties.ListSource = frmInstallSchedule.dsAddEmp
      Properties.OnEditValueChanged = cbAddEmployeePropertiesEditValueChanged
      TabOrder = 0
      Width = 145
    end
    object edNumber: TcxTextEdit
      Left = 104
      Top = 60
      Properties.OnEditValueChanged = cbAddEmployeePropertiesEditValueChanged
      TabOrder = 1
      OnKeyDown = edNumberKeyDown
      Width = 89
    end
    object edPart: TcxTextEdit
      Left = 104
      Top = 87
      Properties.OnEditValueChanged = cbAddEmployeePropertiesEditValueChanged
      TabOrder = 2
      OnKeyDown = edNumberKeyDown
      Width = 89
    end
  end
  object ToolBar1: TToolBar [2]
    Left = 0
    Top = 0
    Width = 277
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 41
    Caption = 'ToolBar1'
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
    object ToolButton4: TToolButton
      Left = 49
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
  end
end
