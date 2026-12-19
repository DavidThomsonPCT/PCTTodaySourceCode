object frmSyncfromCV: TfrmSyncfromCV
  Left = 0
  Top = 0
  Caption = 'CV to MTO Items Synchronization Results'
  ClientHeight = 520
  ClientWidth = 940
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 15
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 940
    Height = 57
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object lblInserted: TLabel
      Left = 190
      Top = 20
      Width = 45
      Height = 15
      Caption = 'Inserted:'
    end
    object lblInsertedCount: TLabel
      Left = 252
      Top = 20
      Width = 7
      Height = 15
      Caption = '0'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblUpdated: TLabel
      Left = 352
      Top = 20
      Width = 48
      Height = 15
      Caption = 'Updated:'
    end
    object lblUpdatedCount: TLabel
      Left = 416
      Top = 20
      Width = 7
      Height = 15
      Caption = '0'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object btnRunMerge: TButton
      Left = 12
      Top = 10
      Width = 150
      Height = 35
      Caption = 'Run Merge'
      TabOrder = 0
      OnClick = btnRunMergeClick
    end
  end
  object pcResults: TPageControl
    Left = 0
    Top = 57
    Width = 940
    Height = 463
    ActivePage = tsInserted
    Align = alClient
    TabOrder = 1
    object tsInserted: TTabSheet
      Caption = 'Inserted Records'
      object grdInserted: TDBGrid
        Left = 0
        Top = 0
        Width = 932
        Height = 433
        Align = alClient
        DataSource = dsInserted
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgCancelOnExit]
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = 'Segoe UI'
        TitleFont.Style = []
      end
    end
    object tsUpdated: TTabSheet
      Caption = 'Updated Records'
      ImageIndex = 1
      object grdUpdated: TDBGrid
        Left = 0
        Top = 0
        Width = 932
        Height = 433
        Align = alClient
        DataSource = dsUpdated
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgCancelOnExit]
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = 'Segoe UI'
        TitleFont.Style = []
      end
    end
  end
  object qryMerge: TFDQuery
    SQL.Strings = (
      'EXEC dbo.spSyncCVtoMTOItems')
    Left = 600
    Top = 8
  end
  object mtInserted: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 664
    Top = 8
  end
  object mtUpdated: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 728
    Top = 8
  end
  object dsInserted: TDataSource
    DataSet = mtInserted
    Left = 792
    Top = 8
  end
  object dsUpdated: TDataSource
    DataSet = mtUpdated
    Left = 856
    Top = 8
  end
end
