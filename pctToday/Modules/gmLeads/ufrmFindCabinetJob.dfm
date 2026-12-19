object frmFindCabinetJob: TfrmFindCabinetJob
  Left = 392
  Top = 253
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Find Job'
  ClientHeight = 611
  ClientWidth = 1069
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
    Width = 1069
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
      1069
      41)
    object btnOk: TButton
      Left = 870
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
      Left = 966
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
    Width = 1069
    Height = 41
    Align = alTop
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
    object edtSearch: TEdit
      Left = 63
      Top = 8
      Width = 185
      Height = 21
      TabOrder = 0
      OnEnter = edtSearchEnter
      OnExit = edtSearchExit
      OnKeyDown = edtSearchKeyDown
    end
  end
  object pnlSearchResults: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1069
    Height = 529
    Align = alClient
    Buttons = []
    Caption = 'Search Results'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdSearch: TcxGrid
      Left = 1
      Top = 24
      Width = 1061
      Height = 498
      Align = alClient
      TabOrder = 0
      object tvSearch: TcxGridDBTableView
        OnDblClick = tvSearchDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvSearchEditing
        DataController.DataSource = dsJob
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmLeads.styOddRowColor
        object tvSearchJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 67
        end
        object tvSearchJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSearchPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvSearchDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 175
        end
        object tvSearchContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 175
        end
        object tvSearchJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 175
        end
        object tvSearchJob_Location: TcxGridDBColumn
          Caption = 'Job Location'
          DataBinding.FieldName = 'Job_Location'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 175
        end
        object tvSearchSales_Initial: TcxGridDBColumn
          Caption = 'Cab. Sales Rep'
          DataBinding.FieldName = 'Sales_Initial'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvSearchJobFolderLink: TcxGridDBColumn
          Caption = 'Job Folder Link'
          DataBinding.FieldName = 'JobFolderLink'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          OnGetDisplayText = tvSearchJobFolderLinkGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
      end
      object lvSearch: TcxGridLevel
        GridView = tvSearch
      end
    end
  end
  object qryJob: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @SEARCH VARCHAR(20) = :SEARCH'#13#10'DECLARE @JOBID INT'#13#10'DECLA' +
      'RE @SQL VARCHAR(MAX)'#13#10'DECLARE @WHERE VARCHAR(MAX)'#13#10#13#10#13#10'SET @SQL ' +
      '= '#13#10#9#9#39'SELECT '#13#10#9#9#9'JD.ID AS JobID'#13#10#9#9#9',JD.JobNum'#13#10#9#9#9',JD.Part'#13#10#9 +
      #9#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10)' +
      ') ELSE CAST(JD.JobNum AS VARCHAR(10)) +'#39#39'-'#39#39'+JD.Part END AS JobN' +
      'umPart'#13#10#9#9#9',JD.Contractor'#13#10#9#9#9',JD.Job_Name'#13#10#9#9#9',JD.Job_Location'#13 +
      #10#9#9#9',JD.Sales_Initial'#13#10#9#9#9',JD.JobFolderLink'#13#10#9#9#9',JD.Description'#13 +
      #10#9#9'FROM PCJobData JD '#39#13#10#13#10'SET @WHERE = '#13#10#9'CASE '#13#10#9#9'WHEN CHARINDE' +
      'X('#39'-'#39',@SEARCH) = 0 THEN '#39'WHERE CAST(JD.JobNum AS VARCHAR(10)) = ' +
      #39#39#39'+ @SEARCH +'#39#39#39' '#39' '#13#10#9#9'WHEN CHARINDEX('#39'-'#39',@SEARCH) <> 0 THEN '#39'W' +
      'HERE CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(1' +
      '0)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39#39'-'#39#39'+JD.Part END = '#39#39#39'+' +
      ' @SEARCH +'#39#39#39' '#39' '#13#10#9'END'#13#10#13#10'SET @SQL = @SQL + @WHERE'#13#10#13#10'EXEC (@SQL' +
      ')'
    Parameters = <
      item
        Name = 'SEARCH'
        DataType = ftString
        Size = 20
        Value = '99998'
      end>
    Left = 208
    Top = 144
  end
  object dsJob: TDataSource
    DataSet = qryJob
    Left = 256
    Top = 144
  end
end
