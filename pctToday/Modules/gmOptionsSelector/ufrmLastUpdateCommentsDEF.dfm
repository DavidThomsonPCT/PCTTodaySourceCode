object frmLastUpdateCommentsDEF: TfrmLastUpdateCommentsDEF
  Left = 0
  Top = 0
  Caption = 'Last Update Comments'
  ClientHeight = 310
  ClientWidth = 495
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 495
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 86
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmOptionsSelector.ButtonImageList
      TabOrder = 0
      object btnNewVersion: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton1: TToolButton
        Left = 39
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
        Style = tbsCheck
      end
    end
  end
  object mComments: TcxDBMemo
    Left = 0
    Top = 41
    Align = alClient
    DataBinding.DataField = 'LastUpdateComments'
    DataBinding.DataSource = dsComments
    TabOrder = 1
    Height = 269
    Width = 495
  end
  object ActionList1: TActionList
    Images = dmOptionsSelector.ButtonImageList
    Left = 160
    Top = 72
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'acCancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
  end
  object datComments: TFDQuery
    BeforePost = datCommentsBeforePost
    Connection = dmOptionsSelector.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM CompanyOptions.dbo.LotSelectionVersions'
      'WHERE JobID = :JobID')
    Left = 248
    Top = 72
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsComments: TDataSource
    DataSet = datComments
    OnUpdateData = dsCommentsUpdateData
    Left = 248
    Top = 128
  end
end
