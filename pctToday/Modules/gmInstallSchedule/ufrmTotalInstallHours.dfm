object frmTotalInstallHours: TfrmTotalInstallHours
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Install Hours'
  ClientHeight = 114
  ClientWidth = 233
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 233
    Height = 73
    Align = alClient
    Buttons = []
    Caption = 'Install Hours'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    Resizable = False
    TabOrder = 0
    object Label1: TLabel
      Left = 24
      Top = 40
      Width = 60
      Height = 13
      Caption = 'Install Hours'
    end
    object edtInstallHours: TcxDBCurrencyEdit
      Left = 90
      Top = 37
      DataBinding.DataField = 'TotalInstallHours'
      DataBinding.DataSource = dsInstallHours
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00;(,0.00)'
      TabOrder = 0
      Width = 121
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 73
    Width = 233
    Height = 41
    Align = alBottom
    TabOrder = 1
    object btnOK: TButton
      Left = 80
      Top = 6
      Width = 75
      Height = 25
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
      OnClick = btnOKClick
    end
  end
  object datInstallHours: TADODataSet
    Connection = dmInstallSchedule.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT ID, TotalInstallHours'#13#10'FROM PCJobData'#13#10'WHERE ID = :JobID'#13 +
      #10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 81
    Top = 24
  end
  object dsInstallHours: TDataSource
    DataSet = datInstallHours
    Left = 105
    Top = 24
  end
end
