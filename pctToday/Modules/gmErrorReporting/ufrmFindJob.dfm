object frmFindJob: TfrmFindJob
  Left = 392
  Top = 253
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Find Job'
  ClientHeight = 560
  ClientWidth = 1075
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
    Top = 519
    Width = 1075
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
      1075
      41)
    object btnOk: TButton
      Left = 884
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
      Left = 980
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
    Width = 1075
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
    Width = 1075
    Height = 478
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
      Width = 1067
      Height = 447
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
            Column = tvSearchJobNumPart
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
        Styles.ContentOdd = dmErrors.styInFocus
        object tvSearchErrorID: TcxGridDBColumn
          Caption = 'Error#'
          DataBinding.FieldName = 'ErrorID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 58
        end
        object tvSearchJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 67
        end
        object tvSearchJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvSearchPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvSearchWoNum: TcxGridDBColumn
          Caption = 'WO#'
          DataBinding.FieldName = 'Wonum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 59
        end
        object tvSearchJobNumPart: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNumPart'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 81
        end
        object tvSearchDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 140
        end
        object tvSearchContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 175
        end
        object tvSearchJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 175
        end
        object tvSearchJob_Location: TcxGridDBColumn
          Caption = 'Job Location'
          DataBinding.FieldName = 'Job_Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 142
        end
        object tvSearchSales_Initial: TcxGridDBColumn
          Caption = 'Cab. Sales Rep'
          DataBinding.FieldName = 'Sales_Initial'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvSearchJobFolderLink: TcxGridDBColumn
          Caption = 'Job Folder Link'
          DataBinding.FieldName = 'JobFolderLink'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          OnGetDisplayText = tvSearchJobFolderLinkGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
      end
      object lvSearch: TcxGridLevel
        GridView = tvSearch
      end
    end
  end
  object qryJob: TADODataSet
    Connection = dmErrors.dbErrors
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @SEARCH VARCHAR(20) = :SEARCH'#13#10'DECLARE @TYPE VARCHAR(20)' +
      ' = :Type'#13#10'DECLARE @SQL VARCHAR(MAX)'#13#10#13#10'SET @SEARCH = '#39'%'#39'+@SEARCH' +
      '+'#39'%'#39#13#10#13#10'SET @SQL ='#13#10#9#39'SELECT '#13#10#9#9'CE.ErrorID'#13#10#9#9',JD.ID AS JobID'#13#10 +
      #9#9',JD.JobNum'#13#10#9#9',JD.Part'#13#10#9#9',CE.Wonum'#13#10#9#9',CASE WHEN LEN(JD.Part)' +
      ' = 0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum AS ' +
      'VARCHAR(10)) +'#39#39'-'#39#39'+JD.Part END AS JobNumPart'#13#10#9#9',JD.Contractor'#13 +
      #10#9#9',JD.Job_Name'#13#10#9#9',JD.Job_Location'#13#10#9#9',JD.Sales_Initial'#13#10#9#9',JD.' +
      'JobFolderLink'#13#10#9#9',JD.Description'#13#10#9'FROM CompanyErrors CE'#13#10#9#9'INNE' +
      'R JOIN PCJobData AS JD ON CE.pcJobDataID = JD.ID'#13#10#9#9'INNER JOIN c' +
      'ustomteamlog AS CTL ON CE.pcJobDataID = CTL.jobnum'#39'+CHAR(13)'#13#10#13#10 +
      'IF @TYPE = '#39'Job'#39#13#10'BEGIN'#13#10#9'SET @SQL = @SQL +'#13#10#9#9#39'WHERE JD.JobNum ' +
      'LIKE '#39#39#39'+ @SEARCH+'#39#39#39' OR'#13#10#9#9#9'(CASE WHEN LEN(JD.Part) = 0 THEN CA' +
      'ST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))' +
      ' +'#39#39'-'#39#39'+JD.Part END) LIKE '#39#39#39'+ @SEARCH+'#39#39#39#39#13#10'END'#13#10#13#10'IF @TYPE = '#39 +
      'Error'#39#13#10'BEGIN'#13#10#9'SET @SQL = @SQL +'#13#10#9#9#39'WHERE CE.ErrorID LIKE '#39#39#39'+' +
      ' @SEARCH+'#39#39#39#39#13#10'END'#13#10#13#10'IF @TYPE = '#39'WO'#39#13#10'BEGIN'#13#10#9'SET @SQL = @SQL +' +
      #13#10#9#39'WHERE CE.WoNum LIKE '#39#39#39'+ @SEARCH+'#39#39#39#39#13#10'END'#13#10#13#10'IF @TYPE = '#39'Al' +
      'l'#39#13#10'BEGIN'#13#10#9'SET @SQL = @SQL +'#13#10#9#39'WHERE JD.JobNum LIKE '#39#39#39'+ @SEAR' +
      'CH+'#39#39#39' OR '#13#10#9#9'JD.Job_Name LIKE  '#39#39#39'+ @SEARCH+'#39#39#39' OR'#13#10#9#9'JD.Descri' +
      'ption LIKE '#39#39#39'+ @SEARCH+'#39#39#39' OR '#13#10#9#9'CE.ErrorID LIKE  '#39#39#39'+ @SEARCH' +
      '+'#39#39#39' OR'#13#10#9#9'CE.WoNum LIKE '#39#39#39'+ @SEARCH+'#39#39#39' OR'#13#10#9#9'(CASE WHEN LEN(J' +
      'D.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.Job' +
      'Num AS VARCHAR(10)) +'#39#39' - '#39#39'+JD.Part END) LIKE  '#39#39#39'+ @SEARCH+'#39#39#39 +
      #39#13#10'END'#13#10#13#10'EXEC (@SQL)'
    Parameters = <
      item
        Name = 'SEARCH'
        DataType = ftString
        Size = 20
        Value = '19527'
      end
      item
        Name = 'Type'
        DataType = ftString
        Size = 20
        Value = 'Job'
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
