object frmHistoryForm: TfrmHistoryForm
  Left = 0
  Top = 0
  Caption = 'Processing History'
  ClientHeight = 791
  ClientWidth = 941
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object btnClose: TButton
    Left = 0
    Top = 756
    Width = 941
    Height = 35
    Align = alBottom
    Caption = 'Close'
    TabOrder = 0
    OnClick = btnCloseClick
  end
  object grdHistory: TcxGrid
    Left = 0
    Top = 0
    Width = 941
    Height = 756
    Align = alClient
    TabOrder = 1
    object tvHistory: TcxGridDBTableView
      OnEditing = tvHistoryEditing
      DataController.DataSource = dsHistory
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvHistoryID
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvHistoryID
        end>
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = styOdd
      OnCustomDrawColumnHeader = tvHistoryCustomDrawColumnHeader
      object tvHistoryID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvHistoryProcessID: TcxGridDBColumn
        DataBinding.FieldName = 'ProcessID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
      end
      object tvHistoryDateMoved: TcxGridDBColumn
        Caption = 'Date Moved'
        DataBinding.FieldName = 'DateMoved'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Width = 147
      end
      object tvHistoryFilePath: TcxGridDBColumn
        Caption = 'File Path'
        DataBinding.FieldName = 'FilePath'
        HeaderAlignmentHorz = taCenter
        Width = 503
      end
      object tvHistoryPageCount: TcxGridDBColumn
        Caption = 'Page Count'
        DataBinding.FieldName = 'PageCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
      end
      object tvHistoryFileSize: TcxGridDBColumn
        Caption = 'File Size'
        DataBinding.FieldName = 'FileSize'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
      end
    end
    object lvHistory: TcxGridLevel
      GridView = tvHistory
    end
  end
  object dsHistory: TDataSource
    DataSet = qryHistory
    Left = 192
    Top = 104
  end
  object qryHistory: TFDQuery
    Connection = FDConnection1
    SQL.Strings = (
      'SELECT'
      '    ID,'
      '    ProcessID,'
      '    DateMoved,'
      '    FilePath,'
      '    PageCount,'
      '    FileSize'
      'FROM ServiceLog'
      'ORDER BY DateMoved DESC')
    Left = 152
    Top = 104
  end
  object FDConnection1: TFDConnection
    Params.Strings = (
      'Database=DocManagement'
      'ODBCAdvanced=TrustServerCertificate=yes'
      'Server=PCT-SQLTEST'
      'OSAuthent=Yes'
      'DriverID=MSSQL')
    LoginPrompt = False
    Left = 80
    Top = 104
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 176
    Top = 168
    PixelsPerInch = 96
    object styOdd: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
  end
end
