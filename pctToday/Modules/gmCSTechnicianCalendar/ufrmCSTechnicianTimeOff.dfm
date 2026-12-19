object frmCSTechnicianTimeOff: TfrmCSTechnicianTimeOff
  Left = 2104
  Top = 53
  Caption = 'CS Tech. Time Off'
  ClientHeight = 237
  ClientWidth = 397
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 397
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmCSTechnicianCalendar.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnSave: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
  end
  object pnlTimeOff: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 397
    Height = 196
    Align = alClient
    Buttons = []
    Caption = 'Time Off'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label1: TLabel
      Left = 68
      Top = 32
      Width = 66
      Height = 13
      Caption = 'CS Technician'
    end
    object Label2: TLabel
      Left = 111
      Top = 61
      Width = 23
      Height = 13
      Caption = 'Date'
    end
    object Label4: TLabel
      Left = 66
      Top = 90
      Width = 68
      Height = 13
      Caption = 'Time Off Type'
    end
    object Label5: TLabel
      Left = 85
      Top = 119
      Width = 49
      Height = 13
      Caption = 'Start Time'
      FocusControl = edtTimeOffTime
    end
    object Label3: TLabel
      Left = 62
      Top = 148
      Width = 72
      Height = 13
      Caption = 'Length (Hours)'
    end
    object edtCSTechnician: TcxDBTextEdit
      Left = 140
      Top = 29
      DataBinding.DataField = 'CSTechnician'
      DataBinding.DataSource = dsTimeOff
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 121
    end
    object edtTimeOffDate: TcxDBDateEdit
      Left = 140
      Top = 58
      DataBinding.DataField = 'TimeOffDate'
      DataBinding.DataSource = dsTimeOff
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.SaveTime = False
      Properties.ShowTime = False
      TabOrder = 1
      Width = 121
    end
    object cbTimeOffType: TcxDBComboBox
      Left = 140
      Top = 87
      DataBinding.DataField = 'TimeOffType'
      DataBinding.DataSource = dsTimeOff
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Vacation'
        'PTO'
        'Unpaid')
      TabOrder = 2
      Width = 121
    end
    object edtTimeOffTime: TcxDBTimeEdit
      Left = 140
      Top = 116
      DataBinding.DataField = 'TimeOffDate'
      DataBinding.DataSource = dsTimeOff
      Properties.Alignment.Horz = taCenter
      Properties.TimeFormat = tfHourMin
      TabOrder = 3
      Width = 121
    end
    object edtHoursOff: TcxDBCurrencyEdit
      Left = 140
      Top = 145
      DataBinding.DataField = 'HoursOff'
      DataBinding.DataSource = dsTimeOff
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00;(,0.00)'
      TabOrder = 4
      Width = 121
    end
  end
  object ActionList1: TActionList
    Images = dmCSTechnicianCalendar.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 188
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
  end
  object dsTimeOff: TDataSource
    DataSet = datTimeOff
    Left = 192
    Top = 136
  end
  object datTimeOff: TFDQuery
    Connection = dmCSTechnicianCalendar.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM CSTechiciansTimeOff'
      'WHERE ID = :ID')
    Left = 192
    Top = 97
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
