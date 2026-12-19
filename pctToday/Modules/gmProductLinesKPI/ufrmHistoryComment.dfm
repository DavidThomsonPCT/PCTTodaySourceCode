object frmHistoryComment: TfrmHistoryComment
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSizeToolWin
  Caption = 'Comment'
  ClientHeight = 288
  ClientWidth = 463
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
  object pnlComment: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 463
    Height = 247
    Align = alClient
    Buttons = []
    Caption = 'Comment'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitWidth = 455
    ExplicitHeight = 235
    object mComment: TcxDBMemo
      Left = 1
      Top = 24
      Align = alClient
      DataBinding.DataField = 'Comment'
      DataBinding.DataSource = dsHistory
      TabOrder = 0
      ExplicitWidth = 447
      ExplicitHeight = 204
      Height = 216
      Width = 455
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 247
    Width = 463
    Height = 41
    Align = alBottom
    TabOrder = 1
    ExplicitTop = 235
    ExplicitWidth = 455
    object btnOK: TButton
      Left = 192
      Top = 7
      Width = 75
      Height = 25
      Caption = 'OK'
      TabOrder = 0
      OnClick = btnOKClick
    end
  end
  object datHistory: TFDQuery
    BeforePost = datHistoryBeforePost
    OnNewRecord = datHistoryNewRecord
    Connection = dmProductLinesKPi.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT '
      #9'[ID]'
      #9',[Year]'
      #9',[ProductLine]'
      #9',[LoggedDate]'
      #9',[LoggedBy]'
      #9',[Comment]'
      'FROM [ChangeLog_ProductLinesKPI]'
      'WHERE Year = :Year AND ProductLine = :ProductLine')
    Left = 144
    Top = 70
    ParamData = <
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ProductLine'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsHistory: TDataSource
    DataSet = datHistory
    Left = 136
    Top = 110
  end
end
