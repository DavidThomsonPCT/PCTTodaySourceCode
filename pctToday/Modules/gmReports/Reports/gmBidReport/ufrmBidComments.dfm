object frmBidComments: TfrmBidComments
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Comments'
  ClientHeight = 300
  ClientWidth = 635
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
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 635
    Height = 259
    Align = alClient
    TabOrder = 0
    ExplicitLeft = 8
    ExplicitTop = 8
    ExplicitWidth = 619
    ExplicitHeight = 233
    DesignSize = (
      635
      259)
    object Label1: TLabel
      Left = 7
      Top = 8
      Width = 49
      Height = 13
      Caption = 'Comment:'
    end
    object cxDBMemo1: TcxDBMemo
      Left = 7
      Top = 26
      Anchors = [akLeft, akTop, akRight, akBottom]
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsCustomTeamLog
      TabOrder = 0
      Height = 226
      Width = 621
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 259
    Width = 635
    Height = 41
    Align = alBottom
    TabOrder = 1
    ExplicitLeft = 232
    ExplicitTop = 248
    ExplicitWidth = 185
    DesignSize = (
      635
      41)
    object btnSave: TButton
      Left = 16
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akLeft, akBottom]
      Caption = 'Save'
      TabOrder = 0
      OnClick = btnSaveClick
    end
    object btnCancel: TButton
      Left = 544
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Cancel'
      TabOrder = 1
      OnClick = btnCancelClick
    end
  end
  object datCustomTeamLog: TADODataSet
    Connection = dmBidReport.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT JobNum, Comments '#13#10'FROM CustomTeamLog'#13#10'WHERE JobNum = :Jo' +
      'bID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 168
    Top = 96
  end
  object dsCustomTeamLog: TDataSource
    DataSet = datCustomTeamLog
    Left = 280
    Top = 96
  end
end
