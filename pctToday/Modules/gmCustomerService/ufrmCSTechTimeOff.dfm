object frmCSTechTimeOff: TfrmCSTechTimeOff
  Left = 0
  Top = 0
  Caption = 'CS Tech. Time Off'
  ClientHeight = 261
  ClientWidth = 412
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 412
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 304
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 235
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmWorkorder.imgList
      ParentColor = False
      TabOrder = 0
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
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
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
  end
  object pnlTimeOff: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 412
    Height = 220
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
    ExplicitWidth = 304
    ExplicitHeight = 219
    object Label1: TLabel
      Left = 61
      Top = 32
      Width = 73
      Height = 15
      Caption = 'CS Technician'
    end
    object Label2: TLabel
      Left = 110
      Top = 61
      Width = 24
      Height = 15
      Caption = 'Date'
    end
    object Label4: TLabel
      Left = 61
      Top = 90
      Width = 73
      Height = 15
      Caption = 'Time Off Type'
    end
    object Label5: TLabel
      Left = 81
      Top = 119
      Width = 53
      Height = 15
      Caption = 'Start Time'
      FocusControl = edtTimeOffTime
    end
    object Label3: TLabel
      Left = 54
      Top = 148
      Width = 80
      Height = 15
      Caption = 'Length (Hours)'
    end
    object edtCSTechnician: TcxDBTextEdit
      Left = 140
      Top = 29
      DataBinding.DataField = 'CSTechnician'
      DataBinding.DataSource = dsTimeOff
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
    Images = dmWorkorder.imgList
    OnUpdate = ActionList1Update
    Left = 172
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 15
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 14
      OnExecute = acCancelExecute
    end
  end
  object datTimeOff: TADODataSet
    Connection = dmWorkorder.dbMPCS
    CursorType = ctStatic
    CommandText = 'SELECT *'#13#10'FROM CSTechiciansTimeOff'#13#10'WHERE ID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 192
    Top = 104
    object datTimeOffID: TAutoIncField
      FieldName = 'ID'
      ReadOnly = True
    end
    object datTimeOffCSTechnician: TStringField
      FieldName = 'CSTechnician'
      Size = 50
    end
    object datTimeOffTimeOffDate: TDateTimeField
      FieldName = 'TimeOffDate'
    end
    object datTimeOffHoursOff: TFloatField
      FieldName = 'HoursOff'
    end
    object datTimeOffTimeOffType: TStringField
      FieldName = 'TimeOffType'
      Size = 50
    end
  end
  object dsTimeOff: TDataSource
    DataSet = datTimeOff
    Left = 192
    Top = 136
  end
end
