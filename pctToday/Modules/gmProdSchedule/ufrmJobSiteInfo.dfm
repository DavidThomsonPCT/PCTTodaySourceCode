object frmJobSiteInfo: TfrmJobSiteInfo
  Left = 0
  Top = 0
  Caption = 'Job Site Info'
  ClientHeight = 393
  ClientWidth = 388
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 388
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 86
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmProdSchedule.imgList
      ParentColor = False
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
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 388
    Height = 208
    Align = alTop
    Buttons = []
    Caption = 'Release Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object cxLabel6: TcxLabel
      Left = 59
      Top = 25
      Caption = 'Street #'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 103
    end
    object edtStreetNum: TcxDBTextEdit
      Left = 109
      Top = 24
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 92
    end
    object cxLabel40: TcxLabel
      Left = 51
      Top = 54
      Caption = 'St. Name'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 103
    end
    object cxLabel58: TcxLabel
      Left = 23
      Top = 83
      Caption = 'Suite / PO Box'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 103
    end
    object edtStreetName: TcxDBTextEdit
      Left = 109
      Top = 53
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 228
    end
    object cxLabel30: TcxLabel
      Left = 78
      Top = 112
      Caption = 'City'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 103
    end
    object cxLabel49: TcxLabel
      Left = 73
      Top = 141
      Caption = 'State'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 103
    end
    object cxLabel57: TcxLabel
      Left = 82
      Top = 170
      Caption = 'Zip'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 103
    end
    object edtState: TcxDBTextEdit
      Left = 109
      Top = 140
      DataBinding.DataField = 'State'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 48
    end
    object edtSuitePOBox: TcxDBTextEdit
      Left = 109
      Top = 82
      DataBinding.DataField = 'SuitePOBox'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 92
    end
    object edtZip: TcxDBTextEdit
      Left = 109
      Top = 169
      DataBinding.DataField = 'Zip'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 120
    end
    object cbJobLocation: TcxDBLookupComboBox
      Left = 109
      Top = 111
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'City'
      Properties.ListColumns = <
        item
          FieldName = 'City'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsCities
      TabOrder = 11
      Width = 145
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 249
    Width = 388
    Height = 144
    Align = alClient
    Buttons = []
    Caption = 'Last Revision'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitTop = 498
    ExplicitHeight = 146
    object cxLabel2: TcxLabel
      Left = 39
      Top = 101
      Caption = 'Date'
    end
    object cxLabel3: TcxLabel
      Left = 4
      Top = 23
      Caption = 'Comments'
    end
    object cxLabel5: TcxLabel
      Left = 234
      Top = 101
      Caption = 'By'
    end
    object mRevisionComments: TcxDBMemo
      Left = 73
      Top = 22
      DataBinding.DataField = 'AddressRevisionComments'
      DataBinding.DataSource = dsCustomTeamLog
      Properties.OnChange = mRevisionCommentsPropertiesChange
      TabOrder = 3
      Height = 73
      Width = 264
    end
    object edtRevisionDate: TcxDBDateEdit
      Left = 73
      Top = 101
      DataBinding.DataField = 'AddressRevisionDate'
      DataBinding.DataSource = dsCustomTeamLog
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 84
    end
    object edtRevisionBy: TcxDBTextEdit
      Left = 257
      Top = 101
      DataBinding.DataField = 'AddressRevisionBy'
      DataBinding.DataSource = dsCustomTeamLog
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 80
    end
  end
  object ActionList1: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = ActionList1Update
    Left = 192
    Top = 8
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object datCustomTeamLog: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    BeforePost = datCustomTeamLogBeforePost
    OnNewRecord = datCustomTeamLogNewRecord
    CommandText = 'SELECT *'#13#10'FROM customteamlog'#13#10'WHERE jobnum = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 48
    Top = 81
  end
  object dsCustomTeamLog: TDataSource
    DataSet = datCustomTeamLog
    Left = 80
    Top = 81
  end
  object datJobInfo: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    BeforePost = datJobInfoBeforePost
    CommandText = 'SELECT '#13#10#9'ID'#13#10#9',Job_Location'#13#10'FROM PCJobData'#13#10'WHERE ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 32
    Top = 177
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 64
    Top = 177
  end
  object qryCities: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Cities'#13#10'ORDER BY City'#13#10
    Parameters = <>
    Left = 264
    Top = 121
  end
  object dsCities: TDataSource
    DataSet = qryCities
    Left = 264
    Top = 177
  end
end
