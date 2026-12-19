object frmJobPriceScheduleDEF: TfrmJobPriceScheduleDEF
  Left = 0
  Top = 0
  Caption = 'Job Price Schedule'
  ClientHeight = 321
  ClientWidth = 356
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
    Width = 356
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 352
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 160
      Height = 39
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Images = dmJobPriceSchedule.ButtonImageList
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton2: TToolButton
        Left = 41
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnCancel: TToolButton
        Left = 49
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 14
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 98
        Top = 0
        Caption = 'Admin'
        ImageIndex = 11
        Style = tbsCheck
        OnClick = btnAdminClick
      end
    end
  end
  object pnlPRiceschedule: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 356
    Height = 280
    Align = alClient
    Buttons = []
    Caption = 'Price Schedule'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 352
    ExplicitHeight = 279
    object ID: TLabel
      Left = 79
      Top = 32
      Width = 11
      Height = 13
      Caption = 'ID'
    end
    object Label2: TLabel
      Left = 39
      Top = 59
      Width = 51
      Height = 13
      Caption = 'Login Date'
    end
    object Label3: TLabel
      Left = 51
      Top = 86
      Width = 40
      Height = 13
      Caption = 'Login By'
    end
    object Label4: TLabel
      Left = 19
      Top = 106
      Width = 72
      Height = 26
      Alignment = taRightJustify
      Caption = 'Price Schedule Name'
      WordWrap = True
    end
    object Label5: TLabel
      Left = 19
      Top = 140
      Width = 72
      Height = 26
      Alignment = taRightJustify
      Caption = 'Price Schedule Description'
      WordWrap = True
    end
    object Label6: TLabel
      Left = 33
      Top = 211
      Width = 58
      Height = 13
      Caption = 'Closed Date'
    end
    object Label7: TLabel
      Left = 43
      Top = 238
      Width = 47
      Height = 13
      Caption = 'Closed By'
    end
    object edtID: TcxDBTextEdit
      Left = 97
      Top = 29
      DataBinding.DataField = 'ID'
      DataBinding.DataSource = dsPriceSchedule
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 121
    end
    object edtLoggedBy: TcxDBTextEdit
      Left = 97
      Top = 83
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsPriceSchedule
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 121
    end
    object edtName: TcxDBTextEdit
      Left = 97
      Top = 110
      DataBinding.DataField = 'Name'
      DataBinding.DataSource = dsPriceSchedule
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      Width = 121
    end
    object edtClosedDate: TcxDBTextEdit
      Left = 96
      Top = 235
      DataBinding.DataField = 'ClosedDate'
      DataBinding.DataSource = dsPriceSchedule
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      Width = 121
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 97
      Top = 56
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsPriceSchedule
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ShowTime = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 121
    end
    object edtClosedBy: TcxDBDateEdit
      Left = 97
      Top = 208
      DataBinding.DataField = 'ClosedBy'
      DataBinding.DataSource = dsPriceSchedule
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ShowTime = False
      TabOrder = 6
      Width = 121
    end
    object edtDescription: TcxDBMemo
      Left = 97
      Top = 137
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsPriceSchedule
      TabOrder = 4
      Height = 65
      Width = 185
    end
  end
  object alDB: TActionList
    Images = dmJobPriceSchedule.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 272
    Top = 104
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object dsPriceSchedule: TDataSource
    DataSet = datPriceSchedule
    Left = 272
    Top = 208
  end
  object qryAllowPriceSchedule: TFDQuery
    Connection = dmJobPriceSchedule.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ISNULL(AllowPriceSchedule,0) AS AllowPriceSchedule'
      'FROM gasBinder.dbo.Users'
      'WHERE UserID = :UserID')
    Left = 240
    Top = 73
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object datPriceSchedule: TFDQuery
    OnNewRecord = datPriceScheduleNewRecord
    Connection = dmJobPriceSchedule.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM Job_Price_Schedule'
      'WHERE ID = :PriceScheduleID')
    Left = 304
    Top = 169
    ParamData = <
      item
        Name = 'PRICESCHEDULEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
