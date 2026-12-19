object frmChangeLogMCFPlansStatus: TfrmChangeLogMCFPlansStatus
  Left = 0
  Top = 0
  Caption = 'Changelog Plan Master Cabinet Files Status'
  ClientHeight = 715
  ClientWidth = 981
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 981
    Height = 144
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
    TabOrder = 0
    object cxLabel1: TcxLabel
      Left = 45
      Top = 24
      Caption = 'Contractor'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 106
    end
    object edtContractor: TcxDBTextEdit
      Left = 112
      Top = 23
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 350
    end
    object cxLabel2: TcxLabel
      Left = 30
      Top = 53
      Caption = 'Project Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 106
    end
    object edtProjectName: TcxDBTextEdit
      Left = 112
      Top = 52
      DataBinding.DataField = 'ProjectName'
      DataBinding.DataSource = dsProjectInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 350
    end
    object cxLabel3: TcxLabel
      Left = 64
      Top = 81
      Caption = 'Version'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 106
    end
    object edtVersion: TcxTextEdit
      Left = 112
      Top = 81
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Text = 'edtVersion'
      Width = 97
    end
    object cxLabel4: TcxLabel
      Left = 79
      Top = 111
      Caption = 'Plan'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 106
    end
    object edtPlan: TcxTextEdit
      Left = 112
      Top = 110
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Text = 'edtPlan'
      Width = 97
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 185
    Width = 981
    Height = 530
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Change Status'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitTop = 162
    ExplicitHeight = 553
    object grdChange: TcxGrid
      Left = 1
      Top = 24
      Width = 973
      Height = 499
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitHeight = 522
      object tvChange: TcxGridDBTableView
        OnKeyDown = tvChangeKeyDown
        OnCanFocusRecord = tvChangeCanFocusRecord
        OnEditing = tvChangeEditing
        OnEditKeyDown = tvChangeEditKeyDown
        DataController.DataSource = dsChangelog
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to Change the Status'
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
        Styles.ContentOdd = dmProjectPlansAmendments.styOddRow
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
        object tvChangePlansMasterCabinetFileID: TcxGridDBColumn
          Caption = 'Plans Master Cabinet File ID'
          DataBinding.FieldName = 'PlansMasterCabinetFileID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvChangePCOStatusID: TcxGridDBColumn
          Caption = 'Overall Status'
          DataBinding.FieldName = 'PCOStatusID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsPCOStatus
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvChangePCOStatusIDStylesGetContentStyle
          Width = 110
        end
        object tvChangeBaseDrawingsStatusID: TcxGridDBColumn
          Caption = 'Base Drawings Status'
          DataBinding.FieldName = 'BaseDrawingsStatusID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsPCOStatus
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvChangeMerchDrawingsStatusID: TcxGridDBColumn
          Caption = 'Merch Drawings Status'
          DataBinding.FieldName = 'MerchDrawingsStatusID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsPCOStatus
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvChangeReverseDrawingsStatusID: TcxGridDBColumn
          Caption = 'Reverse Drawings'
          DataBinding.FieldName = 'ReverseDrawingsStatusID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsPCOStatus
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvChangeNotes: TcxGridDBColumn
          DataBinding.FieldName = 'Notes'
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
        object tvChangeLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvChangeLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 70
        end
      end
      object lvChange: TcxGridLevel
        GridView = tvChange
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 981
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 98
      Height = 39
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmProjectPlansAmendments.ButtonImageList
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
  object qryProjectInfo: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.ProjectName'
      #9',C.Name AS Contractor'
      'FROM ProductProjects P'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      'WHERE P.ID = :ProjectID')
    Left = 368
    Top = 64
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 35
      end>
  end
  object dsProjectInfo: TDataSource
    DataSet = qryProjectInfo
    Left = 400
    Top = 64
  end
  object datChangelog: TFDQuery
    AfterPost = datChangelogAfterPost
    OnNewRecord = datChangelogNewRecord
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ChangeLog_ProjectPlansMasterCabinetFile'
      'WHERE PlansMasterCabinetFileID = :PlansMasterCabinetFileID'
      '  AND Category = :Category')
    Left = 88
    Top = 424
    ParamData = <
      item
        Name = 'PLANSMASTERCABINETFILEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CATEGORY'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsChangelog: TDataSource
    DataSet = datChangelog
    Left = 184
    Top = 424
  end
  object updProjectPlansMasterCabinetFile: TFDCommand
    Connection = dmProjectPlansAmendments.conMPCS
    CommandText.Strings = (
      
        'DECLARE @PLANSMASTERCABINETFILEID INT = :PlansMasterCabinetFileI' +
        'D'
      'DECLARE @CATEGORY VARCHAR(25) = :Category'
      'DECLARE @STATUSID INT = :StatusID'
      ''
      'IF @CATEGORY = '#39'Overall'#39
      'BEGIN'
      'UPDATE ProjectPlansMasterCabinetFile '
      #9'SET PCOStatusID = @STATUSID'
      'WHERE ID = @PLANSMASTERCABINETFILEID'
      'END'
      'ELSE'
      'IF @CATEGORY = '#39'BaseDrawings'#39
      'BEGIN'
      'UPDATE ProjectPlansMasterCabinetFile '
      #9'SET BaseDrawingsStatusID = @STATUSID'
      'WHERE ID = @PLANSMASTERCABINETFILEID'
      'END'
      'ELSE'
      'IF @CATEGORY = '#39'MerchandisingDrawings'#39
      'BEGIN'
      'UPDATE ProjectPlansMasterCabinetFile '
      #9'SET MerchDrawingsStatusID = @STATUSID'
      'WHERE ID = @PLANSMASTERCABINETFILEID'
      'END'
      'ELSE'
      'IF @CATEGORY = '#39'ReverseDrawings'#39
      'BEGIN'
      'UPDATE ProjectPlansMasterCabinetFile '
      #9'SET ReverseDrawingsStatusID = @STATUSID'
      'WHERE ID = @PLANSMASTERCABINETFILEID'
      'END'
      '')
    ParamData = <
      item
        Name = 'PLANSMASTERCABINETFILEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CATEGORY'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'STATUSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 152
    Top = 344
  end
  object alDB: TActionList
    Images = dmProjectPlansAmendments.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 176
    Top = 8
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object qryPCOStatus: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM PCOProjectStatus ')
    Left = 328
    Top = 9
  end
  object dsPCOStatus: TDataSource
    DataSet = qryPCOStatus
    Left = 360
    Top = 9
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 208
    Top = 8
    PixelsPerInch = 96
    object styApproved: TcxStyle
      AssignedValues = [svColor]
      Color = 5296274
    end
    object styRequested: TcxStyle
      AssignedValues = [svColor]
      Color = 49407
    end
    object styComplete: TcxStyle
      AssignedValues = [svColor]
      Color = clYellow
    end
  end
end
