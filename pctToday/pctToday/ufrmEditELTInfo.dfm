object frmEditELTInfo: TfrmEditELTInfo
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
    ExplicitTop = 44
    ExplicitWidth = 624
    ExplicitHeight = 373
    object reNotes: TcxDBRichEdit
      Left = 1
      Top = 24
      Align = alClient
      DataBinding.DataField = 'Notes'
      DataBinding.DataSource = dsELTInfo
      TabOrder = 0
      ExplicitWidth = 616
      ExplicitHeight = 339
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
    ExplicitWidth = 624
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
    ExplicitTop = 464
    ExplicitWidth = 624
    ClientRectBottom = 137
    ClientRectRight = 651
    ClientRectTop = 26
    object tsAccounting: TcxTabSheet
      Caption = 'Accounting'
      ImageIndex = 0
      ExplicitWidth = 601
      ExplicitHeight = 151
      object pnlAccounting: TPanel
        Left = 0
        Top = 0
        Width = 651
        Height = 111
        Align = alClient
        TabOrder = 0
        ExplicitLeft = -15
        ExplicitTop = 41
        ExplicitWidth = 616
        ExplicitHeight = 110
        object cxLabel1: TcxLabel
          Left = 99
          Top = 16
          Caption = 'Accounts Receivable Collected'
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
          DataBinding.DataSource = dsELTInfo
          Properties.Alignment.Horz = taCenter
          TabOrder = 3
          Width = 121
        end
        object edtReceivableTotal: TcxDBCurrencyEdit
          Left = 271
          Top = 44
          DataBinding.DataField = 'ReceivableTotal'
          DataBinding.DataSource = dsELTInfo
          Properties.Alignment.Horz = taCenter
          TabOrder = 4
          Width = 121
        end
        object edtPayableAmount: TcxDBCurrencyEdit
          Left = 271
          Top = 73
          DataBinding.DataField = 'PayableAmount'
          DataBinding.DataSource = dsELTInfo
          Properties.Alignment.Horz = taCenter
          TabOrder = 5
          Width = 121
        end
      end
    end
    object tsMFG: TcxTabSheet
      Caption = 'MFG'
      ImageIndex = 1
      ExplicitWidth = 601
      ExplicitHeight = 151
      object pnlMFG: TPanel
        Left = 0
        Top = 0
        Width = 651
        Height = 111
        Align = alClient
        TabOrder = 0
        ExplicitLeft = -15
        ExplicitTop = 41
        ExplicitWidth = 616
        ExplicitHeight = 110
        object cxLabel4: TcxLabel
          Left = 173
          Top = 24
          Caption = 'Productivity'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 0
          AnchorX = 241
        end
        object cxLabel5: TcxLabel
          Left = 148
          Top = 53
          Caption = 'Storage Capacity'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 1
          AnchorX = 241
        end
        object edtProductivity: TcxDBCurrencyEdit
          Left = 247
          Top = 23
          DataBinding.DataField = 'Productivity'
          DataBinding.DataSource = dsELTInfo
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0 %;(,0.0 %)'
          TabOrder = 2
          Width = 121
        end
        object edtStorageCapacity: TcxDBCurrencyEdit
          Left = 247
          Top = 52
          DataBinding.DataField = 'StorageCapacity'
          DataBinding.DataSource = dsELTInfo
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          TabOrder = 3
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
  object datELTInfo: TFDQuery
    OnNewRecord = datELTInfoNewRecord
    Connection = dmPctToday.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ELTWeeklyInfo'
      'WHERE [Year] = :Year'
      #9'AND WeekNumber = :WeekNumber'
      #9'AND ELTID = :ELTID')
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
        Name = 'ELTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsELTInfo: TDataSource
    DataSet = datELTInfo
    Left = 408
    Top = 240
  end
  object qryELT: TFDQuery
    Connection = dmPctToday.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ELTName'
      'WHERE ID = :ELTID')
    Left = 399
    Top = 128
    ParamData = <
      item
        Name = 'ELTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
