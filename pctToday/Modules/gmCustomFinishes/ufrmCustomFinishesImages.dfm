object frmCustomFinishesImages: TfrmCustomFinishesImages
  Left = 0
  Top = 0
  Caption = 'Custom Finishes Images'
  ClientHeight = 502
  ClientWidth = 812
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 400
    Top = 41
    Height = 461
    ExplicitLeft = 399
    ExplicitTop = 57
    ExplicitHeight = 421
  end
  object pnlSample: TPanel
    Left = 0
    Top = 41
    Width = 400
    Height = 461
    Align = alLeft
    TabOrder = 0
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 398
      Height = 41
      Align = alTop
      TabOrder = 0
      object btnSample: TButton
        Left = 5
        Top = 6
        Width = 385
        Height = 28
        Caption = 'Get Sample Image'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = btnSampleClick
      end
    end
    object imgSample: TcxImage
      Left = 1
      Top = 42
      Align = alClient
      Properties.GraphicClassName = 'TdxSmartImage'
      Properties.ReadOnly = False
      Properties.OnEditValueChanged = imgSamplePropertiesEditValueChanged
      TabOrder = 1
      Height = 418
      Width = 398
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 812
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 88
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmCustomFinishes.imgList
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
    end
  end
  object pnlSignature: TPanel
    Left = 403
    Top = 41
    Width = 409
    Height = 461
    Align = alClient
    TabOrder = 2
    object Panel3: TPanel
      Left = 1
      Top = 1
      Width = 407
      Height = 41
      Align = alTop
      TabOrder = 0
      object btnSignature: TButton
        Left = 10
        Top = 6
        Width = 389
        Height = 28
        Caption = 'Get Signature Image'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = btnSignatureClick
      end
    end
    object imgSignature: TcxImage
      Left = 1
      Top = 42
      Align = alClient
      Properties.GraphicClassName = 'TdxSmartImage'
      Properties.ReadOnly = False
      Properties.OnEditValueChanged = imgSignaturePropertiesEditValueChanged
      TabOrder = 1
      Height = 418
      Width = 407
    end
  end
  object datSamples: TADODataSet
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT'#13#10#9'CA_ID'#13#10#9',ImageFilename'#13#10#9',LoggedDate'#13#10#9',LoggedBy'#13#10'FROM ' +
      'CC_Samples_Images_Files'#13#10'WHERE CA_ID = :CAID'
    Parameters = <
      item
        Name = 'CAID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 320
    Top = 120
  end
  object dspSamples: TDataSetProvider
    DataSet = datSamples
    Left = 320
    Top = 176
  end
  object cdsSamples: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspSamples'
    OnNewRecord = cdsSamplesNewRecord
    Left = 320
    Top = 232
    object cdsSamplesCA_ID: TIntegerField
      FieldName = 'CA_ID'
    end
    object cdsSamplesImageFilename: TStringField
      FieldName = 'ImageFilename'
      Size = 500
    end
    object cdsSamplesLoggedDate: TDateTimeField
      FieldName = 'LoggedDate'
    end
    object cdsSamplesLoggedBy: TWideStringField
      FieldName = 'LoggedBy'
      Size = 50
    end
  end
  object dsSamples: TDataSource
    DataSet = cdsSamples
    Left = 320
    Top = 288
  end
  object alDB: TActionList
    Images = dmCustomFinishes.imgList
    OnUpdate = alDBUpdate
    Left = 40
    Top = 96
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
  object datSignature: TADODataSet
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT'#13#10#9'CA_ID'#13#10#9',ImageFilename'#13#10#9',LoggedDate'#13#10#9',LoggedBy'#13#10'FROM ' +
      'CC_Signature_Images_Files'#13#10'WHERE CA_ID = :CAID'
    Parameters = <
      item
        Name = 'CAID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 456
    Top = 120
  end
  object dspSignature: TDataSetProvider
    DataSet = datSignature
    Left = 456
    Top = 176
  end
  object cdsSignature: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspSignature'
    OnNewRecord = cdsSignatureNewRecord
    Left = 456
    Top = 232
    object cdsSignatureCA_ID: TIntegerField
      FieldName = 'CA_ID'
    end
    object cdsSignatureImageFilename: TStringField
      FieldName = 'ImageFilename'
      Size = 500
    end
    object cdsSignatureSignature_Image: TGraphicField
      FieldKind = fkInternalCalc
      FieldName = 'Signature_Image'
      ProviderFlags = []
      BlobType = ftGraphic
    end
    object cdsSignatureLoggedDate: TDateTimeField
      FieldName = 'LoggedDate'
    end
    object cdsSignatureLoggedBy: TWideStringField
      FieldName = 'LoggedBy'
      Size = 50
    end
  end
  object dsSignature: TDataSource
    DataSet = cdsSignature
    Left = 456
    Top = 288
  end
  object qryJobDocs: TADODataSet
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT TOP 1 JobDocsServer1, JobDocsServer2'#13#10'FROM gasBinder.dbo.' +
      'gasBinderPrefs'
    Parameters = <>
    Left = 80
    Top = 96
  end
  object Timer1: TTimer
    Interval = 800
    OnTimer = Timer1Timer
    Left = 88
    Top = 313
  end
end
