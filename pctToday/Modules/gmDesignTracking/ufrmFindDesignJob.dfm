object frmFindDesignJob: TfrmFindDesignJob
  Left = 392
  Top = 253
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Find Job'
  ClientHeight = 303
  ClientWidth = 1099
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  Scaled = False
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 16
  object pnlButton: TPanel
    Left = 0
    Top = 262
    Width = 1099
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
      1099
      41)
    object btnOk: TButton
      Left = 908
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
    end
    object btnCancel: TButton
      Left = 1004
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Cancel = True
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 1
    end
  end
  object pnlBody: TPanel
    Left = 0
    Top = 41
    Width = 1099
    Height = 221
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
      Width = 1097
      Height = 219
      Align = alClient
      TabOrder = 0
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
        OptionsView.ColumnAutoWidth = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmDesignTracking.styOddRow
        object tvJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 49
        end
        object tvDesignID: TcxGridDBColumn
          Caption = 'Design ID'
          DataBinding.FieldName = 'DesignID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvJobNumPart: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNumPart'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 123
        end
        object tvJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 116
        end
        object tvJob_Location: TcxGridDBColumn
          Caption = 'Job Location'
          DataBinding.FieldName = 'Job_Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 103
        end
        object tvCabinetJobStage: TcxGridDBColumn
          Caption = 'Cabinet Stage'
          DataBinding.FieldName = 'CabinetJobStage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvDesignStage: TcxGridDBColumn
          Caption = 'Design Stage'
          DataBinding.FieldName = 'DesignStage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 153
        end
        object tvJobFolderLink: TcxGridDBColumn
          Caption = 'Job Folder Link'
          DataBinding.FieldName = 'JobFolderLink'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          Width = 413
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
    Width = 1099
    Height = 41
    Align = alTop
    TabOrder = 2
    object Label2: TLabel
      Left = 36
      Top = 11
      Width = 30
      Height = 16
      Caption = 'Job#'
    end
    object edtMTO: TEdit
      Left = 72
      Top = 8
      Width = 185
      Height = 24
      TabOrder = 0
      OnEnter = edtMTOEnter
      OnExit = edtMTOExit
      OnKeyDown = edtMTOKeyDown
    end
  end
  object qryJob: TADODataSet
    Connection = dmDesignTracking.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @SEARCH VARCHAR(20) = :SEARCH'#13#10'DECLARE @JOBID INT'#13#10#13#10'SET' +
      ' @JOBID = (SELECT CASE WHEN ISNUMERIC(@SEARCH) = 1 THEN @SEARCH ' +
      'ELSE 0 END)'#13#10'SET @SEARCH = '#39'%'#39'+@SEARCH+'#39'%'#39#13#10#13#10'SELECT'#13#10#9' AJ.ID AS' +
      ' DesignID'#13#10#9',AJ.JobID'#13#10#9',PC.JobNum'#13#10#9',PC.Part'#13#10#9',CASE WHEN LEN(P' +
      'C.Part) = 0 THEN CAST(PC.JobNum AS VARCHAR(10)) ELSE CAST(PC.Job' +
      'Num AS VARCHAR(10))+'#39'-'#39'+PC.Part END AS JobNumPart'#13#10#9',PC.Job_Name' +
      #13#10#9',PC.Job_Location'#13#10#9',PC.Contractor'#13#10#9',PC.JobFolderLink'#13#10#9',CS.C' +
      'abinetJobStage'#13#10#9',APS.DesignStage AS DesignStage'#13#10'FROM dbo.Desig' +
      'n_Jobs AS AJ'#13#10#9'INNER JOIN vDesignStage APS ON APS.ID = AJ.ID'#13#10#9'I' +
      'NNER JOIN dbo.PCJobData AS PC ON AJ.JobID = PC.ID'#13#10#9'INNER JOIN d' +
      'bo.vCabinetStage AS CS ON CS.ID = PC.ID'#13#10'WHERE (CASE WHEN LEN(PC' +
      '.Part) = 0 THEN CAST(PC.JobNum AS VARCHAR(10)) ELSE CAST(PC.JobN' +
      'um AS VARCHAR(10))+'#39'-'#39'+PC.Part END)  LIKE @SEARCH '#13#10#9'OR AJ.JobID' +
      ' = @JOBID'
    Parameters = <
      item
        Name = 'SEARCH'
        DataType = ftString
        Size = 20
        Value = '9999'
      end>
    Left = 224
    Top = 104
  end
  object dsJob: TDataSource
    DataSet = qryJob
    Left = 224
    Top = 160
  end
end
