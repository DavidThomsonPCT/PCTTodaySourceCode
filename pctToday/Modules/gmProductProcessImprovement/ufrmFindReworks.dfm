object frmFindReworks: TfrmFindReworks
  Left = 392
  Top = 253
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Find Purchase Order'
  ClientHeight = 466
  ClientWidth = 864
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  Scaled = False
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 16
  object pnlButton: TPanel
    Left = 0
    Top = 425
    Width = 864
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
    ExplicitWidth = 1347
    DesignSize = (
      864
      41)
    object btnOk: TButton
      Left = 665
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
      ExplicitLeft = 1148
    end
    object btnCancel: TButton
      Left = 761
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Cancel = True
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 1
      ExplicitLeft = 1244
    end
  end
  object pnlBody: TPanel
    Left = 0
    Top = 41
    Width = 864
    Height = 384
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 1347
    ExplicitHeight = 383
    object grd: TcxGrid
      Left = 1
      Top = 1
      Width = 862
      Height = 382
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 1345
      ExplicitHeight = 381
      object tv: TcxGridDBTableView
        OnDblClick = tvDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvEditing
        DataController.DataSource = dsSearch
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'JobID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'MTO'
          end>
        DataController.Summary.SummaryGroups = <>
        DateTimeHandling.IgnoreTimeForFiltering = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsSelection.InvertSelect = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProductReworks.styOddRow
        object tvJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvProductLineID: TcxGridDBColumn
          Caption = 'Product Line ID'
          DataBinding.FieldName = 'ProductLineID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvProductLine: TcxGridDBColumn
          DataBinding.FieldName = 'ProductLine'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvProductLineStylesGetContentStyle
          Width = 110
        end
        object tvJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 175
        end
        object tvContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 175
        end
        object tvJob_Location: TcxGridDBColumn
          Caption = 'City'
          DataBinding.FieldName = 'Job_Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 175
        end
        object tvPICount: TcxGridDBColumn
          Caption = '# of Process Improvements'
          DataBinding.FieldName = 'PICount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 88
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
    Width = 864
    Height = 41
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 1347
    object Label2: TLabel
      Left = 184
      Top = 11
      Width = 30
      Height = 16
      Caption = 'Job#'
    end
    object edtPONum: TEdit
      Left = 220
      Top = 8
      Width = 185
      Height = 24
      TabOrder = 0
      OnEnter = edtPONumEnter
      OnExit = edtPONumExit
      OnKeyDown = edtPONumKeyDown
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 172
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmProductReworks.ButtonImageList
      TabOrder = 1
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 86
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
      end
      object btnExpandAll: TPCTExpandAll
        Left = 125
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
      end
      object ToolButton2: TToolButton
        Left = 164
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
    end
  end
  object dsSearch: TDataSource
    DataSet = qrySearch
    Left = 224
    Top = 168
  end
  object qrySearch: TFDQuery
    Connection = dmProductReworks.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @SEARCH VARCHAR(20) = :SEARCH'
      'DECLARE @POID INT'
      
        'SET @POID = (SELECT CASE WHEN ISNUMERIC(@SEARCH) = 1 THEN @SEARC' +
        'H ELSE 0 END)'
      'SET @SEARCH = '#39'%'#39'+@SEARCH+'#39'%'#39
      ''
      'SELECT'
      #9'JD.ID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPa' +
        'rt'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Contractor'
      #9',JD.JobFolderLink'
      #9',P.ProductLineID'
      #9',PL.ProductLine'
      
        #9',(SELECT COUNT(ID) FROM ProductReWorks WHERE JobID = JD.ID AND ' +
        'ProductLineID = P.ProductLineID) AS PICount'
      'FROM dbo.PCJobData JD'
      #9'INNER JOIN  '
      #9' ('
      #9#9'SELECT JobID, 2 AS ProductLineID FROM Appliance_Jobs'
      #9#9'UNION ALL'
      #9#9'SELECT JobID, 3 AS ProductLineID FROM CounterTop_Jobs'
      #9#9'UNION ALL'
      #9#9'SELECT JobID, 5 AS ProductLineID FROM Tile_Jobs'
      #9#9'UNION ALL'
      #9#9'SELECT JobID, 6 AS ProductLineID FROM Wood_Jobs'
      #9#9'UNION ALL'
      #9#9'SELECT JobID, 7 AS ProductLineID FROM Carpet_Jobs'
      #9#9'UNION ALL'
      #9#9'SELECT JobID, 8 AS ProductLineID FROM Window_Jobs'
      #9#9'UNION ALL'
      #9#9'SELECT JobID, 9 AS ProductLineID FROM Design_Jobs'
      #9') P ON P.JobID = JD.ID'
      #9'LEFT OUTER JOIN ProductLine PL ON PL.ID = P.ProductLineID'
      
        'WHERE CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(' +
        '10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END LIKE @S' +
        'EARCH OR'#9
      #9'JD.Job_Name LIKE @SEARCH'
      ''
      '')
    Left = 224
    Top = 113
    ParamData = <
      item
        Name = 'SEARCH'
        DataType = ftString
        ParamType = ptInput
        Value = '39614'
      end>
  end
end
