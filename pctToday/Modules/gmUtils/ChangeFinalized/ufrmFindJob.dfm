object frmFindJob: TfrmFindJob
  Left = 392
  Top = 253
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Find Job'
  ClientHeight = 308
  ClientWidth = 245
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
    Top = 267
    Width = 245
    Height = 41
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    ExplicitTop = 424
    ExplicitWidth = 1506
    DesignSize = (
      245
      41)
    object btnOk: TButton
      Left = 46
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
      ExplicitLeft = 1307
    end
    object btnCancel: TButton
      Left = 142
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Cancel = True
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 1
      ExplicitLeft = 1403
    end
  end
  object pnlBody: TPanel
    Left = 0
    Top = 41
    Width = 245
    Height = 226
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 1506
    ExplicitHeight = 383
    object grd: TcxGrid
      Left = 1
      Top = 1
      Width = 243
      Height = 224
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 1504
      ExplicitHeight = 381
      object tv: TcxGridDBTableView
        OnDblClick = tvDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvEditing
        DataController.DataSource = dsJob
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'JobID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
          end
          item
            Format = '$,0;-$0'
            Kind = skSum
            Position = spFooter
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'MTO'
          end
          item
            Format = '$,0;-$0'
            Kind = skSum
          end>
        DataController.Summary.SummaryGroups = <>
        DateTimeHandling.IgnoreTimeForFiltering = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmChangeFinalized.styOdd
        object tvJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 69
        end
        object tvJobNumPart: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNumPart'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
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
    Width = 245
    Height = 41
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 1506
    object Label2: TLabel
      Left = 12
      Top = 12
      Width = 30
      Height = 16
      Caption = 'Job#'
    end
    object edtMTO: TEdit
      Left = 48
      Top = 9
      Width = 73
      Height = 24
      TabOrder = 0
      OnEnter = edtMTOEnter
      OnExit = edtMTOExit
      OnKeyDown = edtMTOKeyDown
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 8
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmOperations.ButtonImageList
      TabOrder = 1
    end
  end
  object dsJob: TDataSource
    DataSet = qryJob
    Left = 112
    Top = 152
  end
  object qryJob: TFDQuery
    Connection = dmChangeFinalized.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @SEARCH VARCHAR(20) = :SEARCH'
      'DECLARE @JOBID INT'
      
        'SET @JOBID = (SELECT CASE WHEN ISNUMERIC(@SEARCH) = 1 THEN @SEAR' +
        'CH ELSE 0 END)'
      'SET @SEARCH = '#39'%'#39'+@SEARCH+'#39'%'#39
      ''
      'SELECT'
      #9'JD.ID AS JobID'
      #9',JD.JobNum'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPa' +
        'rt'
      'FROM dbo.PCJobData JD'
      
        'WHERE (CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR' +
        '(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END) LIKE ' +
        '@SEARCH '
      
        'ORDER BY CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCH' +
        'AR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END')
    Left = 112
    Top = 113
    ParamData = <
      item
        Name = 'SEARCH'
        DataType = ftString
        ParamType = ptInput
        Value = '6062'
      end>
  end
end
