object frmFoldersUpdated: TfrmFoldersUpdated
  Left = 0
  Top = 0
  Caption = 'Update Job New Folder'
  ClientHeight = 80
  ClientWidth = 583
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  TextHeight = 13
  object Label1: TLabel
    Left = 24
    Top = 40
    Width = 40
    Height = 13
    Caption = 'Started:'
  end
  object Label2: TLabel
    Left = 21
    Top = 59
    Width = 43
    Height = 13
    Caption = 'Finished:'
  end
  object lbStarted: TLabel
    Left = 70
    Top = 40
    Width = 48
    Height = 13
    Caption = '00:00:00'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lbFinished: TLabel
    Left = 70
    Top = 59
    Width = 48
    Height = 13
    Caption = '00:00:00'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label3: TLabel
    Left = 416
    Top = 56
    Width = 83
    Height = 13
    Caption = 'Directories Read:'
    Color = clBlack
    ParentColor = False
  end
  object lbCount: TLabel
    Left = 512
    Top = 56
    Width = 6
    Height = 13
    Caption = '0'
  end
  object Edit1: TEdit
    Left = 16
    Top = 12
    Width = 441
    Height = 21
    TabOrder = 0
    Text = '\\pct-fs1\Job Folders\1000\1936 Blueline Associates - Larson'
  end
  object btnGo: TButton
    Left = 471
    Top = 10
    Width = 75
    Height = 25
    Caption = 'Go'
    TabOrder = 1
    OnClick = btnGoClick
  end
  object dxMemData1: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 216
    Top = 8
    object dxMemData1JobNum: TStringField
      FieldName = 'JobNum'
      Size = 10
    end
    object dxMemData1FolderPath: TStringField
      FieldName = 'FolderPath'
      Size = 250
    end
  end
  object DataSource1: TDataSource
    DataSet = dxMemData1
    Left = 288
    Top = 8
  end
  object conMPCS: TADOConnection
    ConnectionString = 
      'Provider=SQLOLEDB.1;Integrated Security=SSPI;Persist Security In' +
      'fo=False;Initial Catalog=mpcs;Data Source=PCT-SQLPROD;'
    LoginPrompt = False
    Provider = 'SQLOLEDB.1'
    Left = 152
    Top = 8
  end
  object cmdInsert: TADOCommand
    CommandText = 
      'DECLARE @JOBNUM VARCHAR(10) = :JobNum'#13#10'DECLARE @FOLDERPATH VARCH' +
      'AR(250) = :FolderPath'#13#10#13#10'BEGIN TRY'#13#10#9'INSERT INTO JobNewFolder VA' +
      'LUES (@JOBNUM, @FOLDERPATH)'#13#10'END TRY'#13#10'BEGIN CATCH'#13#10#9'UPDATE JobNe' +
      'wFolder SET FolderPath = @FOLDERPATH WHERE JobNum = @JOBNUM'#13#10'END' +
      ' CATCH'
    Connection = conMPCS
    Parameters = <
      item
        Name = 'JobNum'
        DataType = ftString
        Size = 10
        Value = Null
      end
      item
        Name = 'FolderPath'
        DataType = ftString
        Size = 250
        Value = Null
      end>
    Left = 344
    Top = 8
  end
end
