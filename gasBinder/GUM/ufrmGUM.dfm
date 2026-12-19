object frmGum: TfrmGum
  Left = 876
  Top = 416
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'gasBinder Global Update Manager'
  ClientHeight = 148
  ClientWidth = 303
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Verdana'
  Font.Style = []
  FormStyle = fsStayOnTop
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 13
  object btnOk: TBitBtn
    Left = 206
    Top = 105
    Width = 75
    Height = 25
    Kind = bkOK
    NumGlyphs = 2
    TabOrder = 1
    Visible = False
    OnClick = btnOkClick
  end
  object btnUpdate: TBitBtn
    Left = 206
    Top = 105
    Width = 75
    Height = 25
    Caption = '&Update'
    Kind = bkRetry
    NumGlyphs = 2
    TabOrder = 4
    OnClick = btnUpdateClick
  end
  object RichEdit1: TRichEdit
    Left = 2
    Top = 2
    Width = 293
    Height = 45
    Color = clCream
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -9
    Font.Name = 'Verdana'
    Font.Style = []
    Lines.Strings = (
      'UPDATE NOTICE !!!'
      'There is a new version of your application available.'
      'Just a moment while we update you to the latest version.'
      '')
    ParentFont = False
    TabOrder = 0
  end
  object lblPerformingStep: TcxLabel
    Left = 3
    Top = 54
    AutoSize = False
    Caption = 'Performing Step:'
    Properties.Alignment.Horz = taLeftJustify
    TabOrder = 2
    Height = 17
    Width = 108
  end
  object lblRunningStep: TcxLabel
    Left = 4
    Top = 72
    AutoSize = False
    Caption = 'Loading specification file...'
    Properties.Alignment.Horz = taCenter
    TabOrder = 3
    Height = 17
    Width = 289
    AnchorX = 149
  end
  object StFileOp: TStFileOperation
    ConfirmFiles = False
    Destination = 'c:\pctToday'
    Options = [foNoConfirmation, foNoConfirmMkDir, foNoErrorUI, foSimpleProgress]
    SimpleText = 'Updating...'
    Left = 24
    Top = 98
  end
  object FileSearch: TJvSearchFiles
    DirOption = doExcludeSubDirs
    RootDirectory = 'C:\pctToday'
    DirParams.MinSize = 0
    DirParams.MaxSize = 0
    FileParams.SearchTypes = [stFileMask]
    FileParams.MinSize = 0
    FileParams.MaxSize = 0
    FileParams.FileMasks.Strings = (
      'pcttoday.*')
    Left = 64
    Top = 96
  end
  object JvCreateProcess1: TJvCreateProcess
    Left = 104
    Top = 96
  end
  object qryVersion: TFDQuery
    Connection = dmgasGUM.conGasBinder
    SQL.Strings = (
      'SELECT * '
      'FROM gasGUM'
      'WHERE AppID = :AppID'
      '    AND AppVer = :AppVer'
      'ORDER BY AppVer DESC')
    Left = 152
    Top = 96
    ParamData = <
      item
        Name = 'APPID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'APPVER'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end
