object frmChangelogTargetGreenFolderDate: TfrmChangelogTargetGreenFolderDate
  Left = 2019
  Top = 263
  Caption = 'Target Green Folder Date'
  ClientHeight = 485
  ClientWidth = 978
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 978
    Height = 41
    ButtonHeight = 41
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Color = clBtnFace
    Images = dmLeads.imgLstNavButtons
    ParentColor = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 0
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 9
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 9
      Top = 0
      Action = acSave
      ParentShowHint = False
      ShowHint = True
    end
    object btnCancel: TToolButton
      Left = 50
      Top = 0
      Action = acCancel
      ParentShowHint = False
      ShowHint = True
    end
    object ToolButton3: TToolButton
      Left = 91
      Top = 0
      Width = 7
      Caption = 'ToolButton3'
      ImageIndex = 2
      Style = tbsSeparator
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 978
    Height = 56
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Job Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label1: TLabel
      Left = 667
      Top = 27
      Width = 52
      Height = 13
      Alignment = taRightJustify
      Caption = 'Contractor'
    end
    object Label2: TLabel
      Left = 35
      Top = 27
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job #'
    end
    object Label3: TLabel
      Left = 195
      Top = 27
      Width = 20
      Height = 13
      Alignment = taRightJustify
      Caption = 'Part'
    end
    object Label4: TLabel
      Left = 312
      Top = 27
      Width = 47
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Name'
    end
    object edtContractor: TcxDBTextEdit
      Left = 725
      Top = 24
      DataBinding.DataField = 'Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 212
    end
    object edtJobNum: TcxDBTextEdit
      Left = 69
      Top = 24
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 76
    end
    object edtPart: TcxDBTextEdit
      Left = 221
      Top = 24
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 60
    end
    object edtJobName: TcxDBTextEdit
      Left = 365
      Top = 24
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 212
    end
  end
  object pnlHistory: TJvCaptionPanel
    Left = 0
    Top = 97
    Width = 978
    Height = 388
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Target Green Folder Date Changelog'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdChangelog: TcxGrid
      Left = 1
      Top = 24
      Width = 970
      Height = 357
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvChangelog: TcxGridDBTableView
        OnKeyDown = tvChangelogKeyDown
        OnCanFocusRecord = tvChangelogCanFocusRecord
        OnEditing = tvChangelogEditing
        OnEditKeyDown = tvChangelogEditKeyDown
        DataController.DataSource = dsChangelog
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvChangelogTargetGreenFolderDate
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvChangelogDaysSincePrevDate
          end>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to Change Target Grren Folder Date'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.IncSearch = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnMoving = False
        OptionsCustomize.ColumnSorting = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsCustomize.ColumnsQuickCustomizationReordering = qcrEnabled
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentEven = styOddRow
        OnColumnHeaderClick = tvChangelogColumnHeaderClick
        OnCustomDrawColumnHeader = tvChangelogCustomDrawColumnHeader
        object tvChangelogID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvChangelogJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvChangelogTargetGreenFolderDate: TcxGridDBColumn
          Caption = 'New Target Green Folder Date'
          DataBinding.FieldName = 'TargetGreenFolderDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowToday = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvChangelogDaysSincePrevDate: TcxGridDBColumn
          Caption = 'Days Moved'
          DataBinding.FieldName = 'DaysSincePrevDate'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvChangelogReason: TcxGridDBColumn
          DataBinding.FieldName = 'Reason'
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 550
        end
        object tvChangelogLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvChangelogLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Properties.ShowToday = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvChangelog: TcxGridLevel
        GridView = tvChangelog
      end
    end
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 292
    Top = 205
    PixelsPerInch = 96
    object styOddRow: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
  end
  object datChangelog: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    BeforePost = datChangelogBeforePost
    AfterPost = datChangelogAfterPost
    OnNewRecord = datChangelogNewRecord
    CommandText = 
      'SELECT ID'#13#10#9',JobID'#13#10#9',TargetGreenFolderDate'#13#10#9',Reason'#13#10#9',LoggedB' +
      'y'#13#10#9',LoggedDate'#13#10#9',DATEDIFF(DAY,'#13#10'        LAG(TargetGreenFolderD' +
      'ate) OVER (PARTITION BY JobID ORDER BY ID),'#13#10'        TargetGreen' +
      'FolderDate'#13#10'    ) AS DaysSincePrevDate'#13#10'FROM ChangeLog_TargetGre' +
      'enFolderDate'#13#10'WHERE JobID = :JobID'#13#10'ORDER BY ID DESC'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 415102
      end>
    Left = 64
    Top = 200
    object datChangelogID: TAutoIncField
      FieldName = 'ID'
      ReadOnly = True
    end
    object datChangelogJobID: TIntegerField
      FieldName = 'JobID'
    end
    object datChangelogTargetGreenFolderDate: TDateTimeField
      FieldName = 'TargetGreenFolderDate'
    end
    object datChangelogReason: TWideStringField
      FieldName = 'Reason'
      Size = 500
    end
    object datChangelogLoggedBy: TWideStringField
      FieldName = 'LoggedBy'
      Size = 50
    end
    object datChangelogLoggedDate: TDateTimeField
      FieldName = 'LoggedDate'
    end
    object datChangelogDaysSincePrevDate: TIntegerField
      FieldName = 'DaysSincePrevDate'
      ReadOnly = True
    end
  end
  object dsChangelog: TDataSource
    DataSet = datChangelog
    Left = 64
    Top = 256
  end
  object qryJobInfo: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT JD.ID'#13#10#9',C.Name AS Contractor'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',' +
      'JD.Job_Name'#13#10'FROM PCJobData JD'#13#10#9'LEFT OUTER JOIN Contractor C ON' +
      ' C.ID = JD.ContractorID'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 680
    Top = 184
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 680
    Top = 232
  end
  object ActionList1: TActionList
    Images = dmLeads.imgLstNavButtons
    OnUpdate = ActionList1Update
    Left = 192
    Top = 240
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 19
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 18
      OnExecute = acCancelExecute
    end
  end
  object updTargetGreenFolderDate: TADOCommand
    CommandText = 
      'UPDATE PCJobData '#13#10#9'SET Target_GrnFldr_Complete_DT = :TargetDate' +
      #13#10'WHERE ID = :JobID'
    Connection = dmLeads.ConnMPCS
    Parameters = <
      item
        Name = 'TargetDate'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = Null
      end
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 192
    Top = 296
  end
end
