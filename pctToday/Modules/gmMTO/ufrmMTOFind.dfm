object frmMTOFind: TfrmMTOFind
  Left = 392
  Top = 253
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Find MTO'
  ClientHeight = 605
  ClientWidth = 1647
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
    Top = 564
    Width = 1647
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
      1647
      41)
    object btnOk: TButton
      Left = 1456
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
      Left = 1552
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
    Top = 0
    Width = 1647
    Height = 564
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label2: TLabel
      Left = 23
      Top = 11
      Width = 34
      Height = 13
      Caption = 'Search'
    end
    object grd: TcxGrid
      Left = 1
      Top = 40
      Width = 1645
      Height = 523
      Align = alBottom
      TabOrder = 0
      object tv: TcxGridDBTableView
        OnDblClick = tvDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsMTO
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'MTO'
            Column = tvMTO
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.ColumnAutoWidth = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmMTO.styOddRow
        Styles.Header = dmMTO.styBold
        object tvMTO: TcxGridDBColumn
          Caption = 'MTO#'
          DataBinding.FieldName = 'MTO'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 52
        end
        object tvMTOOrder: TcxGridDBColumn
          Caption = 'MTO Order#'
          DataBinding.FieldName = 'MTOOrder'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 62
        end
        object tvPONum: TcxGridDBColumn
          Caption = 'PO#'
          DataBinding.FieldName = 'PONum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 52
        end
        object tvJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvwoNum: TcxGridDBColumn
          Caption = 'WO#'
          DataBinding.FieldName = 'woNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 57
        end
        object tvJobNumPart: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNumPart'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 61
        end
        object tvJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 54
        end
        object tvPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 35
        end
        object tvJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 187
        end
        object tvPartNum: TcxGridDBColumn
          Caption = 'Part#'
          DataBinding.FieldName = 'PartNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 144
        end
        object tvPartDescription: TcxGridDBColumn
          Caption = 'Part Description'
          DataBinding.FieldName = 'PartDescription'
          DataBinding.IsNullValueType = True
          Width = 242
        end
        object tvMTO_Notes: TcxGridDBColumn
          Caption = 'MTO Notes'
          DataBinding.FieldName = 'MTO_Notes'
          DataBinding.IsNullValueType = True
          Width = 286
        end
        object tvOrder_Date: TcxGridDBColumn
          Caption = 'Order Date'
          DataBinding.FieldName = 'Order_Date'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.SaveTime = False
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 97
        end
        object tvExpected_Date: TcxGridDBColumn
          Caption = 'Expected Date'
          DataBinding.FieldName = 'Expected_Date'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.SaveTime = False
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 76
        end
        object tvReceived_Date: TcxGridDBColumn
          Caption = 'Received Date'
          DataBinding.FieldName = 'Received_Date'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.SaveTime = False
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 76
        end
        object tvPartsCancelledDate: TcxGridDBColumn
          Caption = 'Cancelled Date'
          DataBinding.FieldName = 'Parts_CancelledDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvPartsCancelledDateStylesGetContentStyle
          Width = 107
        end
        object tvAcctNotes: TcxGridDBColumn
          Caption = 'Acct Notes'
          DataBinding.FieldName = 'Acct_Notes'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 229
        end
      end
      object lv: TcxGridLevel
        GridView = tv
      end
    end
    object edtMTO: TEdit
      Left = 63
      Top = 8
      Width = 185
      Height = 21
      TabOrder = 1
      OnEnter = edtMTOEnter
      OnExit = edtMTOExit
      OnKeyDown = edtMTOKeyDown
    end
  end
  object dsMTO: TDataSource
    DataSet = qryMTO
    Left = 240
    Top = 200
  end
  object qryMTO: TFDQuery
    Connection = dmMTO.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @SEARCH VARCHAR(20) = :SEARCH'
      'SET @SEARCH = '#39'%'#39'+@SEARCH+'#39'%'#39
      ''
      'SELECT '
      #9' M.ID AS MTO'
      #9',MO.ID AS MTOOrder'
      #9',JD.ID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Job_Name'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10)) + '#39'-'#39' + CAST(JD.Part AS VAR' +
        'CHAR(10)) END AS JobNumPart'
      #9',M.woNum'
      #9',MO.PartDescription '
      #9',MO.PartNum'
      #9',M.MTO_Notes'
      #9',MO.PONum'
      #9',MO.Order_Date'
      #9',MO.Expected_Date'
      #9',MO.Received_Date'
      #9',MO.Parts_CancelledDate'
      #9',MO.Acct_Notes'
      'FROM MTO M'
      #9'LEFT OUTER JOIN MTO_Orders MO ON MO.MTO_ID = M.ID'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part, Mfg_Start, Job_Name FROM P' +
        'CJobData) JD ON JD.ID = M.JobID'
      'WHERE '
      #9'CAST(M.ID AS VARCHAR(10)) LIKE @SEARCH OR'
      #9'CAST(MO.ID AS VARCHAR(10)) LIKE @SEARCH OR'
      #9'CAST(JD.ID AS VARCHAR(10)) LIKE @SEARCH OR'
      #9'CAST(JD.JobNum AS VARCHAR(10)) LIKE @SEARCH OR'
      #9'CAST(MO.PONum AS VARCHAR(10)) LIKE @SEARCH OR'
      #9'CAST(M.woNum AS VARCHAR(10)) LIKE @SEARCH OR'
      #9'MO.PartDescription LIKE @SEARCH OR'
      #9'M.MTO_Notes LIKE @SEARCH OR'
      #9'MO.PartNum LIKE @SEARCH OR'
      
        #9'(CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10)) + '#39'-'#39' + CAST(JD.Part AS VAR' +
        'CHAR(10)) END) LIKE @SEARCH')
    Left = 208
    Top = 200
    ParamData = <
      item
        Name = 'SEARCH'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end
