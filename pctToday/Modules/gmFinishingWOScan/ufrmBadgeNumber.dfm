object frmBadgeNumber: TfrmBadgeNumber
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Login'
  ClientHeight = 99
  ClientWidth = 228
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poDesigned
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 228
    Height = 80
    Align = alClient
    TabOrder = 0
    object Label1: TLabel
      Left = 37
      Top = 17
      Width = 43
      Height = 13
      Caption = 'Login as:'
    end
    object btnCancel: TButton
      Left = 27
      Top = 44
      Width = 55
      Height = 25
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 0
      OnClick = btnCancelClick
    end
    object btnLogin: TButton
      Left = 146
      Top = 44
      Width = 55
      Height = 25
      Caption = 'Login'
      ModalResult = 1
      TabOrder = 1
      OnClick = btnLoginClick
    end
    object edtBadgeNumber: TEdit
      Left = 88
      Top = 14
      Width = 89
      Height = 21
      TabOrder = 2
      OnKeyDown = edtBadgeNumberKeyDown
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 80
    Width = 228
    Height = 19
    Panels = <
      item
        Width = 150
      end
      item
        Width = 50
      end>
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 5000
    OnTimer = Timer1Timer
    Left = 152
  end
  object qryEmployee: TFDQuery
    Connection = dmFinishingWOScan.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT EmployeeBadgeNum, FullName'
      'FROM Training_Employees '
      'WHERE TermDate IS NULL '
      'AND EmployeeBadgeNum = :BadgeNumber')
    Left = 96
    Top = 8
    ParamData = <
      item
        Name = 'BADGENUMBER'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
