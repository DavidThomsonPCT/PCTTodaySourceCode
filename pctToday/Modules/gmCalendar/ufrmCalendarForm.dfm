object frmCalendarForm: TfrmCalendarForm
  Left = 2208
  Top = 625
  Caption = 'Calendar Data Entry Form'
  ClientHeight = 219
  ClientWidth = 502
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
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 502
    Height = 180
    Align = alClient
    AutoDrag = False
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
    object lblCalendarDays: TLabel
      Left = 24
      Top = 29
      Width = 24
      Height = 15
      Alignment = taRightJustify
      Caption = 'Date'
    end
    object lblOfficeWorkDays: TLabel
      Left = 240
      Top = 83
      Width = 78
      Height = 15
      Caption = 'Shop Schedule'
    end
    object Label1: TLabel
      Left = 25
      Top = 56
      Width = 88
      Height = 15
      Alignment = taRightJustify
      Caption = 'Mfg Work Hours'
    end
    object Label2: TLabel
      Left = 210
      Top = 110
      Width = 107
      Height = 15
      Caption = 'Workorder Schedule'
    end
    object Label3: TLabel
      Left = 29
      Top = 110
      Width = 84
      Height = 15
      Alignment = taRightJustify
      Caption = 'Shop Staff Level'
    end
    object Label4: TLabel
      Left = 28
      Top = 83
      Width = 85
      Height = 15
      Alignment = taRightJustify
      Caption = 'Daily End Range'
    end
    object Label5: TLabel
      Left = 254
      Top = 56
      Width = 64
      Height = 15
      Caption = 'Order Doors'
    end
    object Label6: TLabel
      Left = 33
      Top = 137
      Width = 80
      Height = 15
      Alignment = taRightJustify
      Caption = 'Daily Workload'
    end
    object Label7: TLabel
      Left = 228
      Top = 137
      Width = 90
      Height = 15
      Caption = 'Emp Work Hours'
    end
    object dbCalendarDays: TcxDBDateEdit
      Left = 54
      Top = 26
      TabStop = False
      DataBinding.DataField = 'CalendarDays'
      DataBinding.DataSource = dmCalendar.dsCalendarForm
      Enabled = False
      TabOrder = 0
      Width = 121
    end
    object edMfgWorkHrs: TcxDBTextEdit
      Left = 119
      Top = 54
      DataBinding.DataField = 'MfgWorkHours'
      DataBinding.DataSource = dmCalendar.dsCalendarForm
      TabOrder = 1
      OnExit = edTotalTeamMembersExit
      Width = 70
    end
    object edEndRange: TcxDBTextEdit
      Left = 119
      Top = 80
      DataBinding.DataField = 'MfgEndRange'
      DataBinding.DataSource = dmCalendar.dsCalendarForm
      TabOrder = 2
      Width = 70
    end
    object edTotalTeamMembers: TcxDBTextEdit
      Left = 119
      Top = 107
      DataBinding.DataField = 'TotalTeamMembers'
      DataBinding.DataSource = dmCalendar.dsCalendarForm
      TabOrder = 3
      OnExit = edTotalTeamMembersExit
      Width = 70
    end
    object edMfgLF: TcxDBTextEdit
      Left = 119
      Top = 134
      DataBinding.DataField = 'MfgLF'
      DataBinding.DataSource = dmCalendar.dsCalendarForm
      TabOrder = 4
      Width = 70
    end
    object dbOrderDoors: TcxDBDateEdit
      Left = 324
      Top = 53
      DataBinding.DataField = 'OrderDoors'
      DataBinding.DataSource = dmCalendar.dsCalendarForm
      TabOrder = 5
      Width = 121
    end
    object cbOfficeWorkDays: TcxDBComboBox
      Left = 324
      Top = 80
      DataBinding.DataField = 'OfficeWorkdays'
      DataBinding.DataSource = dmCalendar.dsCalendarForm
      Properties.Items.Strings = (
        'Holiday'
        'Closure'
        'Weekend'
        'Workday')
      TabOrder = 6
      Width = 121
    end
    object cbWorkorderDays: TcxDBComboBox
      Left = 324
      Top = 107
      DataBinding.DataField = 'WorkorderDays'
      DataBinding.DataSource = dmCalendar.dsCalendarForm
      Properties.Items.Strings = (
        'Holiday'
        'Closure'
        'Weekend'
        'Workday')
      TabOrder = 7
      Width = 121
    end
    object edEmpTaskHours: TcxDBTextEdit
      Left = 324
      Top = 134
      DataBinding.DataField = 'EmpTaskHours'
      DataBinding.DataSource = dmCalendar.dsCalendarForm
      Properties.ReadOnly = True
      Style.Color = clInactiveCaption
      TabOrder = 8
      Width = 50
    end
  end
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 502
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmCalendar.imgList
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
      Caption = 'btnPost'
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object ToolButton4: TToolButton
      Left = 47
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
  end
  object cmdUpdateMfgScheduleEmpTaskHours: TADOCommand
    CommandText = 'EXEC spUpdateMfgScheduleEmpTaskHours'
    Connection = dmCalendar.dbMPCS
    Parameters = <>
    Left = 200
    Top = 3
  end
  object spUpdateMfgScheduleEmpTaskHours: TADOStoredProc
    Connection = dmCalendar.dbMPCS
    ProcedureName = 'spUpdateMfgScheduleEmpTaskHours;1'
    Parameters = <>
    Left = 168
    Top = 4
  end
end
