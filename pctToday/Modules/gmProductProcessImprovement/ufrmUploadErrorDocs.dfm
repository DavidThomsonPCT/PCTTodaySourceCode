object frmUploadErrorDocs: TfrmUploadErrorDocs
  Left = 869
  Top = 330
  Caption = 'Upload Error Documents'
  ClientHeight = 462
  ClientWidth = 1082
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 15
  object pnlButtons: TPanel
    Left = 0
    Top = 0
    Width = 1082
    Height = 41
    Align = alTop
    TabOrder = 0
    TabStop = True
    object lblJobNum: TLabel
      Left = 16
      Top = 11
      Width = 68
      Height = 15
      Caption = 'Job Number:'
    end
    object edtJobNum: TEdit
      Left = 88
      Top = 8
      Width = 121
      Height = 23
      TabOrder = 0
    end
    object btnUploadDocs: TBitBtn
      Left = 220
      Top = 6
      Width = 150
      Height = 25
      Hint = 'Upload selected documents'
      Caption = 'Upload Documents'
      Glyph.Data = {
        66010000424D6601000000000000760000002800000014000000140000000100
        040000000000F0000000CE0E0000D80E00001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        7777777700007777777777777777777700007777777777777777777700007777
        777007777777777700007777778B007777777777000077777778B00777777777
        000077777778FB00777777770000777700008FB00000077700007770880000FB
        0088807700007770F78FBBBBB007807700007770F778FB007777807700007770
        F7778FB00777807700007770F7778FBB0077807700007770F77778FBB0078077
        00007770FFFFFF8FBB0F80770000777700000000000007770000777777777777
        7777777700007777777777777777777700007777777777777777777700007777
        77777777777777770000}
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = btnUploadDocsClick
    end
  end
  object gbErrors: TGroupBox
    Left = 0
    Top = 41
    Width = 225
    Height = 421
    Align = alLeft
    Caption = 'Error Images'
    TabOrder = 1
    object lbErrors: TListBox
      Left = 2
      Top = 17
      Width = 221
      Height = 337
      Hint = 'You can drop files here.'
      Align = alClient
      ItemHeight = 15
      MultiSelect = True
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = ListBoxOnClick
    end
    object pnlErrors: TPanel
      Left = 2
      Top = 354
      Width = 221
      Height = 65
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 1
      object btnErrorsAdd: TBitBtn
        Left = 18
        Top = 4
        Width = 75
        Height = 25
        Hint = 'Add files to the above list.'
        Caption = 'Add'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000130B0000130B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          33333333FF33333333FF333993333333300033377F3333333777333993333333
          300033F77FFF3333377739999993333333333777777F3333333F399999933333
          33003777777333333377333993333333330033377F3333333377333993333333
          3333333773333333333F333333333333330033333333F33333773333333C3333
          330033333337FF3333773333333CC333333333FFFFF77FFF3FF33CCCCCCCCCC3
          993337777777777F77F33CCCCCCCCCC3993337777777777377333333333CC333
          333333333337733333FF3333333C333330003333333733333777333333333333
          3000333333333333377733333333333333333333333333333333}
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        OnClick = btnAddFilesClick
      end
      object btnErrorsRemove: TBitBtn
        Left = 18
        Top = 36
        Width = 75
        Height = 25
        Hint = 'Remove files from the above list'
        Caption = 'Delete'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000130B0000130B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          333333333333333333FF33333333333330003333333333333777333333333333
          300033FFFFFF3333377739999993333333333777777F3333333F399999933333
          3300377777733333337733333333333333003333333333333377333333333333
          3333333333333333333F333333333333330033333F33333333773333C3333333
          330033337F3333333377333CC3333333333333F77FFFFFFF3FF33CCCCCCCCCC3
          993337777777777F77F33CCCCCCCCCC399333777777777737733333CC3333333
          333333377F33333333FF3333C333333330003333733333333777333333333333
          3000333333333333377733333333333333333333333333333333}
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        TabOrder = 1
        OnClick = btnRemoveFilesClick
      end
    end
  end
  object gbPreview: TGroupBox
    Left = 225
    Top = 41
    Width = 857
    Height = 421
    Align = alClient
    Caption = 'Preview Selected Image'
    TabOrder = 2
    object imgPreview: TcxImage
      Left = 2
      Top = 17
      Align = alClient
      Properties.FitMode = ifmProportionalStretch
      Properties.GraphicClassName = 'TdxSmartImage'
      TabOrder = 0
      Height = 402
      Width = 853
    end
  end
  object JvOpenDialog1: TJvOpenDialog
    DefaultExt = '*.jpg'
    Filter = 'JPG Files|*.jpg|Adobe Files|*.pdf|All Files|*.*'
    Options = [ofHideReadOnly, ofAllowMultiSelect, ofEnableSizing]
    Height = 447
    Width = 563
    Left = 190
    Top = 319
  end
  object dsJob: TDataSource
    DataSet = qryJob
    Left = 202
    Top = 201
  end
  object qryJobFound: TFDQuery
    Connection = dmProductReworks.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID'
      'FROM PCJobData'
      'WHERE CASE '
      #9'WHEN LEN(Part) = 0 THEN CAST(JobNum AS VARCHAR(10)) '
      #9'ELSE CAST(JobNum AS VARCHAR(10))+'#39'-'#39'+Part '
      #9'END = :JobNumPart')
    Left = 162
    Top = 137
    ParamData = <
      item
        Name = 'JOBNUMPART'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryJob: TFDQuery
    Connection = dmProductReworks.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    Left = 162
    Top = 201
  end
  object updLink: TFDCommand
    Connection = dmProductReworks.conMPCS
    CommandText.Strings = (
      'UPDATE ProductReWorks SET ErrorDocsFolderLink = :Folder'
      'WHERE ID = :ReWorkID')
    ParamData = <
      item
        Name = 'FOLDER'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REWORKID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 258
    Top = 249
  end
end
