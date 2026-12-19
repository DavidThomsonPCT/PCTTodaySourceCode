inherited frmMTOChangeLogHistory: TfrmMTOChangeLogHistory
  Caption = 'Change Log History'
  ClientHeight = 475
  ClientWidth = 461
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 479
  ExplicitHeight = 516
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 456
    Width = 461
    ExplicitTop = 456
    ExplicitWidth = 461
  end
  object Panel1: TPanel [1]
    Left = 0
    Top = 0
    Width = 461
    Height = 67
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    object Label1: TLabel
      Left = 10
      Top = 12
      Width = 34
      Height = 13
      Caption = 'MTO#:'
    end
    object Label2: TLabel
      Left = 102
      Top = 12
      Width = 35
      Height = 13
      Caption = 'Job ID:'
    end
    object Label3: TLabel
      Left = 242
      Top = 12
      Width = 32
      Height = 13
      Caption = 'Job #:'
    end
    object Label4: TLabel
      Left = 10
      Top = 39
      Width = 95
      Height = 13
      Caption = 'MTO Ordered Date:'
    end
    object Label5: TLabel
      Left = 346
      Top = 12
      Width = 24
      Height = 13
      Caption = 'Part:'
    end
    object Label6: TLabel
      Left = 242
      Top = 39
      Width = 75
      Height = 13
      Caption = 'Mfg Start Date:'
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 50
      Top = 9
      DataBinding.DataField = 'ID'
      DataBinding.DataSource = dsChangeLogHistory
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      StyleDisabled.TextStyle = [fsBold]
      TabOrder = 0
      Width = 44
    end
    object cxDBTextEdit2: TcxDBTextEdit
      Left = 143
      Top = 9
      DataBinding.DataField = 'JobID'
      DataBinding.DataSource = dsChangeLogHistory
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      StyleDisabled.TextStyle = [fsBold]
      TabOrder = 1
      Width = 50
    end
    object cxDBTextEdit3: TcxDBTextEdit
      Left = 280
      Top = 9
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsChangeLogHistory
      Enabled = False
      StyleDisabled.TextColor = clWindowText
      StyleDisabled.TextStyle = [fsBold]
      TabOrder = 2
      Width = 55
    end
    object cxDBTextEdit4: TcxDBTextEdit
      Left = 376
      Top = 9
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsChangeLogHistory
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      StyleDisabled.TextStyle = [fsBold]
      TabOrder = 3
      Width = 26
    end
    object cxDBTextEdit5: TcxDBTextEdit
      Left = 117
      Top = 36
      DataBinding.DataField = 'MTO_Ordered_Date'
      DataBinding.DataSource = dsChangeLogHistory
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      StyleDisabled.TextStyle = [fsBold]
      TabOrder = 4
      Width = 76
    end
    object cxDBTextEdit6: TcxDBTextEdit
      Left = 323
      Top = 36
      DataBinding.DataField = 'Current_Mfg_Start'
      DataBinding.DataSource = dsChangeLogHistory
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      StyleDisabled.TextStyle = [fsBold]
      TabOrder = 5
      Width = 79
    end
  end
  object Panel2: TPanel [2]
    Left = 0
    Top = 67
    Width = 461
    Height = 389
    Align = alClient
    ParentBackground = False
    TabOrder = 2
    object grdHistory: TcxGrid
      Left = 1
      Top = 1
      Width = 459
      Height = 387
      Align = alClient
      TabOrder = 0
      object tvHistory: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsChangeLogHistory
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsView.ColumnAutoWidth = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmMTO.styOddRow
        Styles.Header = dmMTO.styBold
        object tvHistoryChanged_Mfg_Start: TcxGridDBColumn
          Caption = 'Changed Mfg Start'
          DataBinding.FieldName = 'Changed_Mfg_Start'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SaveTime = False
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvHistoryLogInDate: TcxGridDBColumn
          Caption = 'Changed Date'
          DataBinding.FieldName = 'LogInDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SaveTime = False
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 95
        end
        object tvHistoryLoggedInBy: TcxGridDBColumn
          Caption = 'Changed By'
          DataBinding.FieldName = 'LoggedInBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 124
        end
        object tvHistoryWhenChanged: TcxGridDBColumn
          Caption = 'When Changed'
          DataBinding.FieldName = 'WhenChanged'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
      end
      object lvHistory: TcxGridLevel
        GridView = tvHistory
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 116
    Top = 66
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 148
    Top = 66
  end
  inherited tmrCheckUpdate: TTimer
    Left = 84
    Top = 66
  end
  object dsChangeLogHistory: TDataSource
    DataSet = qryChangeLogHistory
    Left = 104
    Top = 264
  end
  object qryChangeLogHistory: TFDQuery
    Connection = dmMTO.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9' M.ID'
      #9',M.JobID'
      #9',JD.JobNum, JD.Part'
      #9',M.MTO_Ordered_Date'
      #9',JD.Mfg_Start AS Current_Mfg_Start'
      #9',CM.MfgStart AS Changed_Mfg_Start'
      #9',CM.LogInDate'
      #9',CM.LoggedInBy'
      #9',CASE '
      #9#9'WHEN CM.LogInDate < M.MTO_Ordered_Date THEN '#39'Before'#39
      #9#9'WHEN CM.LogInDate > M.MTO_Ordered_Date THEN '#39'After'#39
      #9#9'WHEN CM.LogInDate = M.MTO_Ordered_Date THEN '#39'Day Of'#39
      #9'END WhenChanged'
      'FROM MTO M'
      #9'INNER JOIN PCJobData JD ON JD.ID = M.JobID'
      
        #9'INNER JOIN ChangeLog_Master CM ON CM.JobID = M.JobID -- AND CM.' +
        'LogInDate <= MO.Order_Date'
      'WHERE M.ID = :MTOID'
      'ORDER BY M.ID, CM.LogInDate DESC')
    Left = 104
    Top = 219
    ParamData = <
      item
        Name = 'MTOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
