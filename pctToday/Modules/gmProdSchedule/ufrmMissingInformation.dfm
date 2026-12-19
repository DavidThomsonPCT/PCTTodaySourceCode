object frmMissingInformation: TfrmMissingInformation
  Left = 0
  Top = 0
  Caption = 'Missing Information'
  ClientHeight = 256
  ClientWidth = 482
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
    Top = 41
    Width = 482
    Height = 215
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Missing Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitTop = 46
    object edtMissingLoggedDate: TcxDBTextEdit
      Left = 296
      Top = 23
      DataBinding.DataField = 'MissingLoggedBy'
      DataBinding.DataSource = dsProductionData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 121
    end
    object edtMissingCompleteBy: TcxDBTextEdit
      Left = 296
      Top = 172
      DataBinding.DataField = 'MissingCompleteBy'
      DataBinding.DataSource = dsProductionData
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 121
    end
    object mPOARComments: TcxDBMemo
      Left = 84
      Top = 77
      DataBinding.DataField = 'pd_PO_AR_Comments'
      DataBinding.DataSource = dsProductionData
      TabOrder = 2
      Height = 89
      Width = 333
    end
    object edtMissingLoggedBy: TcxDBDateEdit
      Left = 84
      Top = 23
      DataBinding.DataField = 'MissingLoggedDate'
      DataBinding.DataSource = dsProductionData
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 3
      Width = 121
    end
    object edtMissingCompleteDate: TcxDBDateEdit
      Left = 84
      Top = 172
      DataBinding.DataField = 'MissingCompleteDate'
      DataBinding.DataSource = dsProductionData
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnChange = edtMissingCompleteDatePropertiesChange
      TabOrder = 4
      Width = 121
    end
    object cxLabel1: TcxLabel
      Left = 34
      Top = 24
      Caption = 'Logged'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 5
      AnchorX = 78
    end
    object cxLabel2: TcxLabel
      Left = 22
      Top = 173
      Caption = 'Complete'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 78
    end
    object cxLabel3: TcxLabel
      Left = 273
      Top = 24
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 7
      AnchorX = 290
    end
    object cxLabel4: TcxLabel
      Left = 273
      Top = 173
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 8
      AnchorX = 290
    end
    object cxLabel5: TcxLabel
      Left = 15
      Top = 77
      Caption = 'PO AR Comments'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 9
      Width = 63
      AnchorX = 78
    end
    object cxDBCheckBox1: TcxDBCheckBox
      Left = 84
      Top = 52
      BiDiMode = bdRightToLeftNoAlign
      Caption = 'Ignore Selection Hold'
      DataBinding.DataField = 'IgnoreSelectionHold'
      DataBinding.DataSource = dsProductionData
      ParentBiDiMode = False
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 10
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 482
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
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
  object ActionList1: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = ActionList1Update
    Left = 160
    Top = 128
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
  object datProductionData: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    BeforePost = datProductionDataBeforePost
    CommandText = 
      'SELECT PD.JobID'#13#10#9',PD.MissingLoggedBy'#13#10#9',PD.MissingLoggedDate'#13#10#9 +
      ',PD.MissingCompleteBy'#13#10#9',PD.MissingCompleteDate'#13#10#9',PD.IgnoreSele' +
      'ctionHold'#13#10#9',JD.pd_PO_AR_Comments'#13#10'FROM PCProductionData PD'#13#10#9'IN' +
      'NER JOIN PCJoBData JD ON JD.ID = PD.JobID'#13#10'WHERE PD.JobID = :Job' +
      'ID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 280
    Top = 129
  end
  object dsProductionData: TDataSource
    DataSet = datProductionData
    Left = 312
    Top = 129
  end
end
