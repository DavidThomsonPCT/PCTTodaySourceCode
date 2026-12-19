object frmAlerts: TfrmAlerts
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSizeToolWin
  Caption = 'System Crash Alerts'
  ClientHeight = 179
  ClientWidth = 236
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  TextHeight = 13
  object pnlAlerts: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 236
    Height = 179
    Align = alClient
    Buttons = []
    Caption = 'Send Alert'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object btnCabinetware: TButton
      Left = 48
      Top = 39
      Width = 130
      Height = 25
      Caption = 'Cabinetware Crashed'
      TabOrder = 0
      OnClick = btnCabinetwareClick
    end
    object btnAccelicad: TButton
      Left = 48
      Top = 79
      Width = 130
      Height = 25
      Caption = 'Accelicad Crashed'
      TabOrder = 1
      OnClick = btnAccelicadClick
    end
    object btnCutRite: TButton
      Left = 48
      Top = 119
      Width = 130
      Height = 25
      Caption = 'CutRite Crashed'
      TabOrder = 2
      OnClick = btnCutRiteClick
    end
  end
  object cmdSendTextAlert: TFDCommand
    Connection = dmHelpDeskRequest.conMPCS
    CommandText.Strings = (
      ''
      'DECLARE @SENTBY VARCHAR(50) = :SentBy'
      'DECLARE @ALERTSUBJECT VARCHAR(100) = :AlertSubject'
      'DECLARE @ALERTBODY VARCHAR(200) = :AlertBody'
      ''
      'DECLARE @ALERTLIST varchar(8000)'
      'SELECT @ALERTLIST = '#39#39
      'SELECT @ALERTLIST = '
      #9#9'CASE @ALERTLIST'
      
        #9#9#9'WHEN '#39#39' THEN ISNULL(CASE WHEN CHARINDEX('#39'@'#39',(U.TextNumber + T' +
        '.GateWay)) > 0 THEN U.TextNumber + T.GateWay ELSE NULL END, '#39#39')'
      
        #9#9'ELSE @ALERTLIST + '#39'; '#39' + ISNULL(CASE WHEN CHARINDEX('#39'@'#39',(U.Tex' +
        'tNumber + T.GateWay)) > 0 THEN U.TextNumber + T.GateWay ELSE NUL' +
        'L END, '#39#39')'
      #9'END'
      ''
      'FROM gasBinder.dbo.UserText U'
      
        #9'LEFT OUTER JOIN gasBinder.dbo.TextCarrier T ON T.MobileCarrier ' +
        '= U.MobileCarrier'
      'WHERE U.AlertMe = 1'
      ''
      'DECLARE'#9'@return_value int'
      ''
      'EXEC'#9'@return_value = [dbo].[spSendSQLText]'
      #9#9'@USER = @SENTBY,'
      #9#9'@RECIPIENTS = @ALERTLIST,'
      #9#9'@SUBJECT = @ALERTSUBJECT,'
      #9#9'@BODY = @ALERTBODY'
      ''
      'SELECT'#9#39'Return Value'#39' = @return_value'
      '')
    ParamData = <
      item
        Name = 'SENTBY'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ALERTSUBJECT'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ALERTBODY'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 96
    Top = 64
  end
end
