inherited frmDailyWorkLoadFaceFrame: TfrmDailyWorkLoadFaceFrame
  Left = 747
  Top = 131
  Caption = 'Face Frame Department: Daily Work Load Schedule'
  ClientHeight = 663
  ClientWidth = 653
  ExplicitLeft = 747
  ExplicitTop = 131
  ExplicitWidth = 663
  ExplicitHeight = 692
  PixelsPerInch = 96
  TextHeight = 13
  inherited JvGradient1: TJvGradient
    Top = 39
    Width = 653
    Height = 605
    StartColor = clWhite
    EndColor = clWhite
    ExplicitTop = 40
    ExplicitWidth = 653
    ExplicitHeight = 592
  end
  object Label1: TLabel [1]
    Left = 201
    Top = 54
    Width = 252
    Height = 25
    Caption = 'Face Frame Department'
    Color = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -21
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
  end
  object Label2: TLabel [2]
    Left = 218
    Top = 85
    Width = 218
    Height = 23
    Caption = 'Daily Work Load Schedule'
    Color = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentColor = False
    ParentFont = False
  end
  object lblDate: TLabel [3]
    Left = 315
    Top = 114
    Width = 94
    Height = 23
    Caption = '01/01/1900'
    Color = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentColor = False
    ParentFont = False
  end
  object Label3: TLabel [4]
    Left = 249
    Top = 114
    Width = 52
    Height = 23
    Caption = 'Date: '
    Color = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentColor = False
    ParentFont = False
  end
  object Label4: TLabel [5]
    Left = 39
    Top = 166
    Width = 72
    Height = 23
    Caption = 'Staffing:'
    Color = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentColor = False
    ParentFont = False
  end
  object Label5: TLabel [6]
    Left = 19
    Top = 198
    Width = 92
    Height = 23
    Caption = 'Shift Time:'
    Color = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentColor = False
    ParentFont = False
  end
  object Label6: TLabel [7]
    Left = 254
    Top = 166
    Width = 95
    Height = 23
    Caption = 'Supervisor:'
    Color = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentColor = False
    ParentFont = False
  end
  object Label7: TLabel [8]
    Left = 252
    Top = 195
    Width = 96
    Height = 26
    Caption = 'Supervisor'#39's time working on product:'
    Color = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentColor = False
    ParentFont = False
    WordWrap = True
  end
  object Label8: TLabel [9]
    Left = 483
    Top = 195
    Width = 47
    Height = 26
    Caption = 'Safety Meetings:'
    Color = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentColor = False
    ParentFont = False
    WordWrap = True
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 644
    Width = 653
    ExplicitTop = 644
    ExplicitWidth = 653
  end
  object ToolBar1: TToolBar [11]
    Left = 0
    Top = 0
    Width = 653
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBackground
    Images = dmMfgQuantities.imgList
    ParentColor = False
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object PCTPrint1: TPCTPrint
      Left = 8
      Top = 0
      Hint = 'Print'
      Caption = 'PCTPrint1'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
    end
    object PCTPrintPreview1: TPCTPrintPreview
      Left = 47
      Top = 0
      Hint = 'Print Preview'
      Caption = 'PCTPrintPreview1'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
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
  object edStaffing: TcxTextEdit [12]
    Left = 117
    Top = 163
    ParentFont = False
    Style.Font.Charset = DEFAULT_CHARSET
    Style.Font.Color = clWindowText
    Style.Font.Height = -19
    Style.Font.Name = 'Tahoma'
    Style.Font.Style = []
    Style.IsFontAssigned = True
    TabOrder = 2
    Width = 100
  end
  object edShiftTime: TcxTextEdit [13]
    Left = 117
    Top = 195
    ParentFont = False
    Style.Font.Charset = DEFAULT_CHARSET
    Style.Font.Color = clWindowText
    Style.Font.Height = -19
    Style.Font.Name = 'Tahoma'
    Style.Font.Style = []
    Style.IsFontAssigned = True
    TabOrder = 3
    Width = 100
  end
  object edSupervisor: TcxTextEdit [14]
    Left = 355
    Top = 163
    ParentFont = False
    Style.Font.Charset = DEFAULT_CHARSET
    Style.Font.Color = clWindowText
    Style.Font.Height = -19
    Style.Font.Name = 'Tahoma'
    Style.Font.Style = []
    Style.IsFontAssigned = True
    TabOrder = 4
    Width = 100
  end
  object edSupervisorTime: TcxTextEdit [15]
    Left = 355
    Top = 195
    ParentFont = False
    Style.Font.Charset = DEFAULT_CHARSET
    Style.Font.Color = clWindowText
    Style.Font.Height = -19
    Style.Font.Name = 'Tahoma'
    Style.Font.Style = []
    Style.IsFontAssigned = True
    TabOrder = 5
    Width = 100
  end
  object edMeetings: TcxTextEdit [16]
    Left = 536
    Top = 195
    ParentFont = False
    Style.Font.Charset = DEFAULT_CHARSET
    Style.Font.Color = clWindowText
    Style.Font.Height = -19
    Style.Font.Name = 'Tahoma'
    Style.Font.Style = []
    Style.IsFontAssigned = True
    TabOrder = 6
    Width = 100
  end
end
