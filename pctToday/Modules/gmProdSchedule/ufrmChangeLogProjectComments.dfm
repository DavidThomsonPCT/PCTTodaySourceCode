object frmChangeLogProjectComments: TfrmChangeLogProjectComments
  Left = 2019
  Top = 263
  Caption = 'Project Comments ChangeLog'
  ClientHeight = 559
  ClientWidth = 720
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
  object grdChange: TcxGrid
    Left = 0
    Top = 125
    Width = 720
    Height = 434
    Align = alClient
    TabOrder = 0
    LookAndFeel.ScrollbarMode = sbmClassic
    ExplicitWidth = 710
    ExplicitHeight = 402
    object tvChange: TcxGridDBTableView
      OnKeyDown = tvChangeKeyDown
      OnCanFocusRecord = tvChangeCanFocusRecord
      OnEditing = tvChangeEditing
      OnEditKeyDown = tvChangeEditKeyDown
      DataController.DataSource = dsChangeLog
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      Filtering.ColumnFilteredItemsList = True
      NewItemRow.Visible = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.IncSearch = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationReordering = qcrEnabled
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsView.CellAutoHeight = True
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Styles.ContentEven = styOddRow
      OnColumnHeaderClick = tvChangeColumnHeaderClick
      OnCustomDrawColumnHeader = tvChangeCustomDrawColumnHeader
      object tvChangeID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvChangeSpecHomeID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvChangeComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxMemoProperties'
        Properties.ScrollBars = ssVertical
        OnGetPropertiesForEdit = tvChangeCommentsGetPropertiesForEdit
        HeaderAlignmentHorz = taCenter
        Width = 525
      end
      object tvChangeLoginDate: TcxGridDBColumn
        Caption = 'Login Date'
        DataBinding.FieldName = 'LoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soDescending
        Width = 85
      end
      object tvChangeLoginBy: TcxGridDBColumn
        Caption = 'Login By'
        DataBinding.FieldName = 'LoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
    end
    object lvChange: TcxGridLevel
      GridView = tvChange
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 720
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 710
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 120
      Height = 39
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmProdSchedule.imgList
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
      object ToolButton2: TToolButton
        Left = 91
        Top = 0
        Width = 7
        Caption = 'ToolButton2'
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 720
    Height = 84
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Project Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 710
    object cxLabel1: TcxLabel
      Left = 27
      Top = 24
      Caption = 'Contractor'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 83
    end
    object cxLabel2: TcxLabel
      Left = 32
      Top = 51
      Caption = 'Job Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 83
    end
    object edtBuilder: TcxDBTextEdit
      Left = 89
      Top = 23
      DataBinding.DataField = 'Builder'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 350
    end
    object edtJobName: TcxDBTextEdit
      Left = 89
      Top = 50
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 350
    end
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 174
    PixelsPerInch = 96
    object styOddRow: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object cxReadOnly: TcxStyle
      AssignedValues = [svColor]
      Color = clBtnFace
    end
  end
  object datChangeLog: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    BeforePost = datChangeLogBeforePost
    AfterPost = datChangeLogAfterPost
    OnNewRecord = datChangeLogNewRecord
    CommandText = 'SELECT * '#13#10'FROM ChangeLog_ProjectComments'#13#10'WHERE JobID = :JobID '
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 168
    Top = 168
  end
  object dsChangeLog: TDataSource
    DataSet = datChangeLog
    Left = 240
    Top = 176
  end
  object alDB: TActionList
    Images = dmProdSchedule.imgList
    OnUpdate = alDBUpdate
    Left = 64
    Top = 192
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
  object updProductionProcess: TADOCommand
    CommandText = 
      'DECLARE @JOBID INT = :JobID'#13#10'DECLARE @COMMENTS VARCHAR(500) = :C' +
      'omments'#13#10#13#10';with periodsales as (SELECT @JOBID AS JobID, @COMMEN' +
      'TS AS ProposalComments)'#13#10#13#10'MERGE Production_Process su'#13#10'USING pe' +
      'riodsales sa ON su.JobID = sa.JobID'#13#10#13#10'WHEN MATCHED THEN UPDATE ' +
      'SET su.ProposalComments = sa.ProposalComments'#13#10#13#10'WHEN NOT MATCHE' +
      'D BY TARGET THEN '#13#10#9'INSERT (JobID,ProposalComments)'#13#10#9'VALUES (@J' +
      'OBID, @COMMENTS);'
    Connection = dmProdSchedule.dbMPCS
    Parameters = <
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'Comments'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 192
    Top = 250
  end
  object qryJobInfo: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT JD.ID'#9#13#10#9',JD.Job_Name'#13#10#9',C.Name AS Builder'#13#10'FROM PCJobDat' +
      'a JD'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'#13#10'W' +
      'HERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 392
    Top = 216
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 424
    Top = 216
  end
  object cxEditRepository1: TcxEditRepository
    Left = 128
    Top = 344
    PixelsPerInch = 96
    object cxEditRepository1BlobItem1: TcxEditRepositoryBlobItem
      Properties.BlobEditKind = bekMemo
      Properties.BlobPaintStyle = bpsText
      Properties.PopupWidth = 525
    end
  end
end
