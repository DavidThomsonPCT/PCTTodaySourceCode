object frmTaskScheduleFindJob: TfrmTaskScheduleFindJob
  Left = 392
  Top = 253
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Find Job'
  ClientHeight = 611
  ClientWidth = 1208
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  Scaled = False
  OnClose = FormClose
  TextHeight = 16
  object pnlButton: TPanel
    Left = 0
    Top = 570
    Width = 1208
    Height = 41
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    DesignSize = (
      1208
      41)
    object btnOk: TButton
      Left = 1001
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Ok'
      Default = True
      Enabled = False
      ModalResult = 1
      TabOrder = 0
      OnClick = btnOkClick
      ExplicitLeft = 1005
    end
    object btnCancel: TButton
      Left = 1097
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Cancel = True
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 1
      ExplicitLeft = 1101
    end
  end
  object pnlBody: TPanel
    Left = 0
    Top = 41
    Width = 1208
    Height = 529
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object grd: TcxGrid
      Left = 1
      Top = 1
      Width = 1210
      Height = 528
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 1206
      ExplicitHeight = 527
      object tv: TcxGridDBTableView
        OnDblClick = tvDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvEditing
        DataController.DataSource = dsJob
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'JobID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'MTO'
            Column = tvJobNumPart
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmTaskSchedule.styOddRow
        object tvJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 49
        end
        object tvJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvJobNumPart: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNumPart'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soAscending
          Width = 55
        end
        object tvDescription: TcxGridDBColumn
          Caption = 'Job Description'
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 157
        end
        object tvContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvJob_Location: TcxGridDBColumn
          Caption = 'Job Location'
          DataBinding.FieldName = 'Job_Location'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvCabinetJobStage: TcxGridDBColumn
          Caption = 'Cabinet Stage'
          DataBinding.FieldName = 'CabinetJobStage'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 145
        end
        object tvSales_Initial: TcxGridDBColumn
          Caption = 'Cab. Sales Rep'
          DataBinding.FieldName = 'Sales_Initial'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvOpenTasks: TcxGridDBColumn
          Caption = '# of Open Tasks'
          DataBinding.FieldName = 'OpenTasks'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvClosedTasks: TcxGridDBColumn
          Caption = '# of Closed Tasks'
          DataBinding.FieldName = 'ClosedTasks'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvJobFolderLink: TcxGridDBColumn
          Caption = 'Job Folder Link'
          DataBinding.FieldName = 'JobFolderLink'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          OnGetDisplayText = tvJobFolderLinkGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
      end
      object lv: TcxGridLevel
        GridView = tv
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1208
    Height = 41
    Align = alTop
    TabOrder = 2
    object Label2: TLabel
      Left = 200
      Top = 12
      Width = 30
      Height = 16
      Caption = 'Job#'
    end
    object edtJobNumber: TEdit
      Left = 236
      Top = 9
      Width = 185
      Height = 24
      TabOrder = 0
      OnEnter = edtJobNumberEnter
      OnExit = edtJobNumberExit
      OnKeyDown = edtJobNumberKeyDown
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 188
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clMenuBar
      DrawingStyle = dsGradient
      Images = dmTaskSchedule.ButtonImageList
      ParentColor = False
      TabOrder = 1
      object ToolButton6: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnRefreshGrid: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
      end
      object btnResetGrid: TPCTResetGrid
        Left = 49
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'btnResetGrid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        OnClick = btnResetGridClick
        GridLink = grd
      end
      object ToolButton3: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 98
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
      end
      object btnExpandAll: TPCTExpandAll
        Left = 139
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
      end
      object ToolButton5: TToolButton
        Left = 180
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 0
        Style = tbsSeparator
      end
    end
  end
  object dsJob: TDataSource
    DataSet = qryJob
    Left = 216
    Top = 232
  end
  object qryJob: TFDQuery
    Connection = dmTaskSchedule.conMPCS
    SQL.Strings = (
      'DECLARE @SEARCH VARCHAR(20) = :SEARCH'
      'DECLARE @JOBID INT'
      'DECLARE @SQL VARCHAR(MAX)'
      'DECLARE @WHERE VARCHAR(MAX)'
      ''
      
        'SET @JOBID = (SELECT CASE WHEN ISNUMERIC(@SEARCH) = 1 THEN @SEAR' +
        'CH ELSE 0 END)'
      ''
      'SET @SQL = '
      #9#9#39'SELECT DISTINCT'
      #9#9#9'PC.ID AS JobID'
      #9#9#9',CASE WHEN DS.JobID IS NULL THEN 0 ELSE 1 END AS HasTasks'
      #9#9#9',PC.JobNum'
      #9#9#9',PC.Part'
      
        #9#9#9',CASE WHEN LEN(PC.Part) = 0 THEN CAST(PC.JobNum AS VARCHAR(10' +
        ')) ELSE CAST(PC.JobNum AS VARCHAR(10))+'#39#39'-'#39#39'+PC.Part END AS JobN' +
        'umPart'
      #9#9#9',PC.Job_Name'
      #9#9#9',PC.Job_Location'
      #9#9#9',PC.Contractor'
      #9#9#9',PC.JobFolderLink'
      #9#9#9',CS.CabinetJobStage'
      #9#9#9',CAST(PC.Description AS VARCHAR(500)) AS Description'
      #9#9#9',PC.Sales_Initial'
      #9#9#9',(SELECT COUNT(DISTINCT TaskID) AS OpenTasks '
      #9#9#9'  FROM dbo.DesEngSchedule '
      #9#9#9'  WHERE (DepartmentID IN (2, 11, 12)) '
      #9#9#9#9'AND (Actual_Complete_Date IS NULL) '
      #9#9#9#9'AND JobID = PC.ID) AS OpenTasks'
      #9#9#9',(SELECT COUNT(DISTINCT TaskID) AS OpenTasks '
      #9#9#9'  FROM dbo.DesEngSchedule '
      #9#9#9'  WHERE (DepartmentID IN (2, 11, 12)) '
      #9#9#9#9'AND (Actual_Complete_Date IS NOT NULL) '
      #9#9#9#9'AND JobID = PC.ID) AS ClosedTasks'
      #9#9'FROM dbo.PCJobData AS PC '
      #9#9#9'INNER JOIN dbo.vCabinetStage AS CS ON CS.ID = PC.ID'
      #9#9#9'LEFT OUTER JOIN DesEngSchedule DS ON PC.ID = DS.JobID '#39
      ''
      'SET @WHERE = '
      #9'CASE '
      
        #9#9'WHEN CHARINDEX('#39'-'#39',@SEARCH) = 0 THEN '#39'WHERE CAST(PC.JobNum AS ' +
        'VARCHAR(10)) = '#39#39#39'+ @SEARCH +'#39#39#39' '#39' '
      
        #9#9'WHEN CHARINDEX('#39'-'#39',@SEARCH) <> 0 THEN '#39'WHERE CASE WHEN LEN(PC.' +
        'Part) = 0 THEN CAST(PC.JobNum AS VARCHAR(10)) ELSE CAST(PC.JobNu' +
        'm AS VARCHAR(10))+'#39#39'-'#39#39'+PC.Part END = '#39#39#39'+ @SEARCH +'#39#39#39' '#39' '
      #9'END'
      ''
      'SET @SQL = @SQL + @WHERE'
      ''
      'EXEC (@SQL)'
      '')
    Left = 216
    Top = 185
    ParamData = <
      item
        Name = 'SEARCH'
        DataType = ftString
        ParamType = ptInput
        Value = '42697'
      end>
  end
end
