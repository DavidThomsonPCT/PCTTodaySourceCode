object frmFindJobDesEng: TfrmFindJobDesEng
  Left = 392
  Top = 253
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Find Job'
  ClientHeight = 612
  ClientWidth = 1146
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
    Top = 571
    Width = 1146
    Height = 41
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    ExplicitTop = 570
    ExplicitWidth = 1142
    DesignSize = (
      1146
      41)
    object btnOk: TButton
      Left = 951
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
      ExplicitLeft = 947
    end
    object btnCancel: TButton
      Left = 1047
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Cancel = True
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 1
      ExplicitLeft = 1043
    end
  end
  object pnlBody: TPanel
    Left = 0
    Top = 41
    Width = 1146
    Height = 530
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 1142
    ExplicitHeight = 529
    object grd: TcxGrid
      Left = 1
      Top = 1
      Width = 1144
      Height = 528
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 1140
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
        Styles.ContentOdd = dmDesEngSched.styOddRow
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
        object tvHasTasks: TcxGridDBColumn
          Caption = 'Has Tasks'
          DataBinding.FieldName = 'HasTasks'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = '1'
            end
            item
              Description = 'No'
              Value = '0'
            end>
          HeaderAlignmentHorz = taCenter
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
    Width = 1146
    Height = 41
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 1142
    object Label2: TLabel
      Left = 36
      Top = 11
      Width = 30
      Height = 16
      Caption = 'Job#'
    end
    object edtJobNumber: TEdit
      Left = 72
      Top = 8
      Width = 185
      Height = 24
      TabOrder = 0
      OnEnter = edtJobNumberEnter
      OnExit = edtJobNumberExit
      OnKeyDown = edtJobNumberKeyDown
    end
  end
  object qryJob: TADODataSet
    Connection = dmDesEngSched.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    AfterOpen = qryJobAfterOpen
    CommandText = 
      'DECLARE @SEARCH VARCHAR(20) =  :SEARCH'#13#10'DECLARE @JOBID INT'#13#10'DECL' +
      'ARE @SQL VARCHAR(MAX)'#13#10'DECLARE @WHERE VARCHAR(MAX)'#13#10#13#10'SET @JOBID' +
      ' = (SELECT CASE WHEN ISNUMERIC(@SEARCH) = 1 THEN @SEARCH ELSE 0 ' +
      'END)'#13#10#13#10'SET @SQL = '#13#10#9#9#39'SELECT DISTINCT'#13#10#9#9#9'PC.ID AS JobID'#13#10#9#9#9',' +
      'CASE WHEN DS.JobID IS NULL THEN 0 ELSE 1 END AS HasTasks'#13#10#9#9#9',PC' +
      '.JobNum'#13#10#9#9#9',PC.Part'#13#10#9#9#9',CASE WHEN LEN(PC.Part) = 0 THEN CAST(P' +
      'C.JobNum AS VARCHAR(10)) ELSE CAST(PC.JobNum AS VARCHAR(10))+'#39#39'-' +
      #39#39'+PC.Part END AS JobNumPart'#13#10#9#9#9',PC.Job_Name'#13#10#9#9#9',PC.Job_Locati' +
      'on'#13#10#9#9#9',PC.Contractor'#13#10#9#9#9',PC.JobFolderLink'#13#10#9#9#9',CS.CabinetJobSt' +
      'age'#13#10#9#9#9',CAST(PC.Description AS VARCHAR(500)) AS Description'#13#10#9#9 +
      #9',PC.Sales_Initial'#13#10#9#9'FROM dbo.PCJobData AS PC '#13#10#9#9#9'INNER JOIN d' +
      'bo.vCabinetStage AS CS ON CS.ID = PC.ID'#13#10#9#9#9'LEFT OUTER JOIN DesE' +
      'ngSchedule DS ON PC.ID = DS.JobID '#39#13#10#13#10'SET @WHERE = '#13#10#9'CASE '#13#10#9#9 +
      'WHEN CHARINDEX('#39'-'#39',@SEARCH) = 0 THEN '#39'WHERE CAST(PC.JobNum AS VA' +
      'RCHAR(10)) = '#39#39#39'+ @SEARCH +'#39#39#39' '#39' '#13#10#9#9'WHEN CHARINDEX('#39'-'#39',@SEARCH)' +
      ' <> 0 THEN '#39'WHERE CASE WHEN LEN(PC.Part) = 0 THEN CAST(PC.JobNum' +
      ' AS VARCHAR(10)) ELSE CAST(PC.JobNum AS VARCHAR(10))+'#39#39'-'#39#39'+PC.Pa' +
      'rt END = '#39#39#39'+ @SEARCH +'#39#39#39' '#39' '#13#10#9'END'#13#10#13#10'SET @SQL = @SQL + @WHERE'#13 +
      #10#13#10'EXEC (@SQL)'#13#10
    Parameters = <
      item
        Name = 'SEARCH'
        DataType = ftString
        Size = 20
        Value = '42728'
      end>
    Left = 216
    Top = 176
  end
  object dsJob: TDataSource
    DataSet = qryJob
    Left = 216
    Top = 232
  end
end
