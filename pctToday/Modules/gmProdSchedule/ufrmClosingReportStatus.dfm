object frmClosingReportStatus: TfrmClosingReportStatus
  Left = 0
  Top = 0
  Caption = 'Closing Report Status'
  ClientHeight = 274
  ClientWidth = 653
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
    Width = 653
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitLeft = -232
    ExplicitWidth = 856
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmProdSchedule.imgList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnSave: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 653
    Height = 233
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Closing Report Status'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitLeft = 23
    ExplicitTop = 46
    ExplicitWidth = 593
    ExplicitHeight = 339
    object cbStatusID: TcxDBLookupComboBox
      Left = 145
      Top = 23
      DataBinding.DataField = 'StatusID'
      DataBinding.DataSource = dsClosing
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Description'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsStatus
      TabOrder = 0
      Width = 145
    end
    object cxLabel1: TcxLabel
      Left = 22
      Top = 24
      Caption = 'Closing Report Status'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 139
    end
    object cxLabel2: TcxLabel
      Left = 23
      Top = 52
      Caption = 'Closing Report Notes'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 139
    end
    object mNotes: TcxDBMemo
      Left = 145
      Top = 52
      DataBinding.DataField = 'Notes'
      DataBinding.DataSource = dsClosing
      TabOrder = 3
      Height = 141
      Width = 344
    end
    object cxLabel5: TcxLabel
      Left = 30
      Top = 200
      Caption = 'Closing Report Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 139
    end
    object edtClosingReportDate: TcxDBDateEdit
      Left = 145
      Top = 199
      DataBinding.DataField = 'ClosingReportDate'
      DataBinding.DataSource = dsClosing
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 5
      Width = 104
    end
  end
  object alDB: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = alDBUpdate
    Left = 272
    Top = 18
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object datClosing: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    AfterPost = datClosingAfterPost
    OnNewRecord = datClosingNewRecord
    CommandText = 
      'SELECT JobID'#13#10#9',StatusID'#13#10#9',ClosingReportDate'#13#10#9',Notes'#13#10#9',Logged' +
      'By'#13#10#9',LoggedDate'#13#10'FROM ProductionJobClosingReportStatus'#13#10'WHERE J' +
      'obID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 223
    Top = 134
  end
  object dsClosing: TDataSource
    DataSet = datClosing
    Left = 255
    Top = 134
  end
  object qryStatus: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID'#13#10#9',Description'#13#10'FROM ClosingReportStatus'#13#10'ORDER BY Des' +
      'cription'
    Parameters = <>
    Left = 215
    Top = 190
  end
  object dsStatus: TDataSource
    DataSet = qryStatus
    Left = 247
    Top = 190
  end
  object cmdUpdPCProduction: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @STATUSID INT = :StatusID'#13#10 +
      #13#10'UPDATE PCProductionData SET ClosingReportStatusID = @STATUSID'#13 +
      #10'WHERE JobID = @JOBID'
    Connection = dmProdSchedule.dbMPCS
    Parameters = <
      item
        Name = 'JobID'
        Size = -1
        Value = Null
      end
      item
        Name = 'StatusID'
        Size = -1
        Value = Null
      end>
    Left = 376
    Top = 129
  end
end
