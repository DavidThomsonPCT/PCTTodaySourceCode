object frmBillingSheetImages: TfrmBillingSheetImages
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Billing Sheet Images'
  ClientHeight = 883
  ClientWidth = 1531
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlButtons: TPanel
    Left = 0
    Top = 842
    Width = 1531
    Height = 41
    Align = alBottom
    TabOrder = 0
    ExplicitWidth = 1235
    DesignSize = (
      1531
      41)
    object btnClose: TButton
      Left = 1444
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Close'
      TabOrder = 0
      OnClick = btnCloseClick
      ExplicitLeft = 1148
    end
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 0
    Width = 1531
    Height = 842
    Align = alClient
    TabOrder = 1
    OnMouseWheel = ScrollBox1MouseWheel
    ExplicitWidth = 1505
    object JvCaptionPanel1: TJvCaptionPanel
      Left = 3
      Top = 3
      Width = 1500
      Height = 831
      AutoDrag = False
      Buttons = []
      Caption = 'Billing Sheets'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
    end
  end
  object qryImages: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM mpcs.dbo.LotBillingSheetImages'
    Parameters = <>
    Left = 96
    Top = 96
  end
  object dsImages: TDataSource
    DataSet = qryImages
    Left = 96
    Top = 144
  end
  object updBuilderBillingsheetVersion: TADOCommand
    CommandText = 
      'UPDATE LotBillingBuilderProcessNotes '#13#10#9'SET BillingSheetVersion ' +
      '= :Version '#13#10'WHERE BuilderID  = :BuilderID'
    Connection = dmAccounting.dbMPCS
    Parameters = <
      item
        Name = 'Version'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'BuilderID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 208
    Top = 104
  end
end
