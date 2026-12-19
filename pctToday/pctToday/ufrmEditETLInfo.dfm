object frmEditETLInfo: TfrmEditETLInfo
  Left = 0
  Top = 0
  Caption = 'Edit <> Info'
  ClientHeight = 617
  ClientWidth = 651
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
    Top = 38
    Width = 651
    Height = 442
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = '<> Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object reNotes: TcxDBRichEdit
      Left = 1
      Top = 24
      Align = alClient
      DataBinding.DataField = 'Notes'
      DataBinding.DataSource = dsETLInfo
      TabOrder = 0
      Height = 411
      Width = 643
    end
  end
  object tbPCT: TToolBar
    Left = 0
    Top = 0
    Width = 651
    Height = 38
    AutoSize = True
    ButtonHeight = 38
    ButtonWidth = 39
    DrawingStyle = dsGradient
    Images = dmOptionChoices.ButtonImageList
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
    object btnSave: TToolButton
      Left = 0
      Top = 0
      Action = acSave
    end
    object btnCancel: TToolButton
      Left = 39
      Top = 0
      Action = acCancel
    end
    object Separator1: TToolButton
      Left = 78
      Top = 0
      Width = 8
      Caption = 'Separator1'
      Style = tbsSeparator
    end
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 480
    Width = 651
    Height = 137
    Align = alBottom
    TabOrder = 2
    Properties.ActivePage = tsMFG
    Properties.CustomButtons.Buttons = <>
    ClientRectBottom = 137
    ClientRectRight = 651
    ClientRectTop = 26
    object tsAccounting: TcxTabSheet
      Caption = 'Accounting'
      ImageIndex = 0
      object pnlAccounting: TPanel
        Left = 0
        Top = 0
        Width = 651
        Height = 111
        Align = alClient
        TabOrder = 0
        object cxLabel1: TcxLabel
          Left = 103
          Top = 16
          Caption = 'Accounts Receivable Past Due'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 0
          AnchorX = 265
        end
        object cxLabel2: TcxLabel
          Left = 124
          Top = 45
          Caption = 'Accounts Receivable Total'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 1
          AnchorX = 265
        end
        object cxLabel3: TcxLabel
          Left = 173
          Top = 74
          Caption = 'Payable Amount'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 2
          AnchorX = 265
        end
        object edtReceivableCollected: TcxDBCurrencyEdit
          Left = 271
          Top = 15
          DataBinding.DataField = 'ReceivableCollected'
          DataBinding.DataSource = dsETLInfo
          Properties.Alignment.Horz = taCenter
          TabOrder = 3
          Width = 121
        end
        object edtReceivableTotal: TcxDBCurrencyEdit
          Left = 271
          Top = 44
          DataBinding.DataField = 'ReceivableTotal'
          DataBinding.DataSource = dsETLInfo
          Properties.Alignment.Horz = taCenter
          TabOrder = 4
          Width = 121
        end
        object edtPayableAmount: TcxDBCurrencyEdit
          Left = 271
          Top = 73
          DataBinding.DataField = 'PayableAmount'
          DataBinding.DataSource = dsETLInfo
          Properties.Alignment.Horz = taCenter
          TabOrder = 5
          Width = 121
        end
      end
    end
    object tsMFG: TcxTabSheet
      Caption = 'MFG'
      ImageIndex = 1
      object pnlMFG: TPanel
        Left = 0
        Top = 0
        Width = 651
        Height = 111
        Align = alClient
        TabOrder = 0
        object cxLabel4: TcxLabel
          Left = 173
          Top = 24
          Caption = 'Productivity'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 0
          AnchorX = 241
        end
        object edtProductivity: TcxDBCurrencyEdit
          Left = 247
          Top = 23
          DataBinding.DataField = 'Productivity'
          DataBinding.DataSource = dsETLInfo
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0 %;(,0.0 %)'
          TabOrder = 1
          Width = 121
        end
      end
    end
  end
  object alDB: TActionList
    Images = dmOptionChoices.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 192
    Top = 16
    object acNew: TAction
      Category = 'DBAction'
      Caption = '&New'
      Hint = 'Click to create a Finish Type'
      ShortCut = 16429
    end
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save Changed'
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
  object datETLInfo: TFDQuery
    OnNewRecord = datETLInfoNewRecord
    Connection = dmPctToday.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ETLWeeklyInfo'
      'WHERE [Year] = :Year'
      #9'AND WeekNumber = :WeekNumber'
      #9'AND ETLID = :ETLID')
    Left = 408
    Top = 184
    ParamData = <
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'WEEKNUMBER'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ETLID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsETLInfo: TDataSource
    DataSet = datETLInfo
    Left = 408
    Top = 240
  end
  object qryETL: TFDQuery
    Connection = dmPctToday.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ETLName'
      'WHERE ID = :ETLID')
    Left = 399
    Top = 128
    ParamData = <
      item
        Name = 'ETLID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
