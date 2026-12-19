object frmFindFloorJob: TfrmFindFloorJob
  Left = 392
  Top = 253
  BorderIcons = [biSystemMenu]
  Caption = 'Find Job'
  ClientHeight = 498
  ClientWidth = 1099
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
    Top = 457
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
    ExplicitTop = 262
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
    Height = 416
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitHeight = 221
    object grd: TcxGrid
      Left = 1
      Top = 1
      Width = 1097
      Height = 414
      Align = alClient
      TabOrder = 0
      ExplicitHeight = 219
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
        Styles.ContentOdd = dmFloorTracking.styOddRow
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
        object tvFloorID: TcxGridDBColumn
          Caption = 'Floor ID'
          DataBinding.FieldName = 'FloorID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvProductLineID: TcxGridDBColumn
          Caption = 'Product Line ID'
          DataBinding.FieldName = 'ProductLineID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvProductLine: TcxGridDBColumn
          Caption = 'Product Line'
          DataBinding.FieldName = 'ProductLine'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvProductLineStylesGetContentStyle
        end
        object tvJobNumPart: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNumPart'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 123
        end
        object tvJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 116
        end
        object tvJob_Location: TcxGridDBColumn
          Caption = 'Job Location'
          DataBinding.FieldName = 'Job_Location'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 103
        end
        object tvCabinetJobStage: TcxGridDBColumn
          Caption = 'Product Stage'
          DataBinding.FieldName = 'ProductStage'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 120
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
          HeaderAlignmentHorz = taCenter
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
    Connection = dmFloorTracking.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @SEARCH VARCHAR(20) = :SEARCH'#13#10'DECLARE @JOBID INT'#13#10#13#10'SET' +
      ' @JOBID = (SELECT CASE WHEN ISNUMERIC(@SEARCH) = 1 THEN @SEARCH ' +
      'ELSE 0 END)'#13#10'SET @SEARCH = '#39'%'#39'+@SEARCH+'#39'%'#39#13#10#13#10'SELECT'#13#10#9' P.ID AS ' +
      'FloorID'#13#10#9',P.JobID'#13#10#9',P.ProductLine'#13#10#9',P.ProductLineID'#13#10#9',P.Prod' +
      'uctStage'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',CASE WHEN LEN(JD.Part) = 0 T' +
      'HEN CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VARCHA' +
      'R(10))+'#39'-'#39'+JD.Part END AS JobNumPart'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Lo' +
      'cation'#13#10#9',JD.Contractor'#13#10#9',JD.JobFolderLink'#13#10'FROM '#13#10#9'(SELECT P.I' +
      'D, P.JobID, '#39'Counter/Floor'#39' AS ProductLine, 4 AS ProductLineID, ' +
      'S.FloorStage AS ProductStage FROM Floor_Jobs P LEFT OUTER JOIN v' +
      'CFStage S ON S.ID = P.ID'#13#10#9'UNION ALL'#13#10#9'SELECT P.ID, P.JobID, '#39'Ti' +
      'le'#39' AS ProductLine, 5 AS ProductLineID, S.TileStage AS ProductSt' +
      'age FROM Tile_Jobs P INNER JOIN vTileStage S ON S.ID = P.ID'#13#10#9'UN' +
      'ION ALL'#13#10#9'SELECT P.ID, P.JobID, '#39'Wood'#39' AS ProductLine, 6 AS Prod' +
      'uctLineID, S.WoodStage AS ProductStage FROM Wood_Jobs P INNER JO' +
      'IN vWoodStage S ON S.ID = P.ID'#13#10#9'UNION ALL'#13#10#9'SELECT P.ID, P.JobI' +
      'D, '#39'Carpet'#39' AS ProductLine, 7 AS ProductLineID, S.CarpetStage AS' +
      ' ProductStage FROM Carpet_Jobs P INNER JOIN vCarpetStage S ON S.' +
      'ID = P.ID'#13#10#9'UNION ALL'#13#10#9'SELECT P.ID, P.JobID, '#39'Solid Surface'#39' AS' +
      ' ProductLine, 3 AS ProductLineID, S.CounterTopStage AS ProductSt' +
      'age FROM CounterTop_Jobs P INNER JOIN vCounterTopStage S ON S.ID' +
      ' = P.ID'#13#10#9'UNION ALL'#13#10#9'SELECT P.ID, P.ID, '#39'Cabinets'#39' AS ProductLi' +
      'ne, 1 AS ProductLineID, S.CabinetJobStage AS ProductStage FROM P' +
      'CJobData P INNER JOIN vCabinetStage S ON S.ID = P.ID) P'#13#10#9'INNER ' +
      'JOIN dbo.PCJobData JD ON JD.ID = P.JobID'#13#10'WHERE (CASE WHEN LEN(J' +
      'D.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.Job' +
      'Num AS VARCHAR(10))+'#39'-'#39'+JD.Part END)  LIKE @SEARCH '#13#10#9'OR P.JobID' +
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
