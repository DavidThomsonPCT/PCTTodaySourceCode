object frmFindContractJob: TfrmFindContractJob
  Left = 392
  Top = 253
  BorderIcons = [biSystemMenu]
  Caption = 'Find Job'
  ClientHeight = 568
  ClientWidth = 886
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
    Top = 527
    Width = 886
    Height = 41
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    ExplicitWidth = 880
    DesignSize = (
      886
      41)
    object btnOk: TButton
      Left = 590
      Top = 6
      Width = 176
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Create New Contract Change'
      Default = True
      Enabled = False
      ModalResult = 1
      TabOrder = 0
      OnClick = btnOkClick
      ExplicitLeft = 584
    end
    object btnCancel: TButton
      Left = 787
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Cancel = True
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 1
      ExplicitLeft = 781
    end
  end
  object pnlBody: TPanel
    Left = 0
    Top = 41
    Width = 886
    Height = 486
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 880
    object grd: TcxGrid
      Left = 1
      Top = 1
      Width = 884
      Height = 484
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 878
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
            Column = tvJobNum
          end
          item
            Format = '$,0;-$0'
            Kind = skSum
            Position = spFooter
            Column = tvStageAmount
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'MTO'
            Column = tvJobNum
          end
          item
            Format = '$,0;-$0'
            Kind = skSum
            Column = tvStageAmount
          end>
        DataController.Summary.SummaryGroups = <>
        DateTimeHandling.IgnoreTimeForFiltering = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmCabinetContractChanges.styOddRow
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
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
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
          VisibleForCustomization = False
          Width = 64
        end
        object tvContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 175
        end
        object tvSalesRep: TcxGridDBColumn
          Caption = 'Product Sales Rep'
          DataBinding.FieldName = 'SalesRep'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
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
        object tvStage: TcxGridDBColumn
          DataBinding.FieldName = 'CabinetJobStage'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 119
        end
        object tvStageDate: TcxGridDBColumn
          Caption = 'Stage Date'
          DataBinding.FieldName = 'CabinetJobStageDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvStageAmount: TcxGridDBColumn
          Caption = 'Stage Amount'
          DataBinding.FieldName = 'CabinetJobStageAmount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 80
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
          Visible = False
          Width = 413
        end
        object tvApprovedSales: TcxGridDBColumn
          Caption = 'Sales Date'
          DataBinding.FieldName = 'Approved_Sales'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvFinalizedSales: TcxGridDBColumn
          Caption = 'Finalized Date'
          DataBinding.FieldName = 'Finalized_Sales'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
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
    Width = 886
    Height = 41
    Align = alTop
    TabOrder = 2
    ExplicitWidth = 880
    object Label2: TLabel
      Left = 364
      Top = 12
      Width = 30
      Height = 16
      Caption = 'Job#'
    end
    object edtJobNumber: TEdit
      Left = 400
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
      Width = 172
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmCabinetContractChanges.ButtonImageList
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
  object dsJob: TDataSource
    DataSet = qryJob
    Left = 224
    Top = 168
  end
  object qryJob: TFDQuery
    Connection = dmCabinetContractChanges.conMPCS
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
      #9' JD.ID AS JobID'
      #9',CS.CabinetJobStage'
      #9',CS.CabinetJobStageAmount'
      #9',CS.CabinetJobStageDate'
      #9',JD.Sales_Initial'
      #9',JD.JobNum'
      #9',JD.CalcPart AS Part'
      
        #9',CASE WHEN LEN(JD.CalcPart) = 0 THEN CAST(JD.JobNum AS VARCHAR(' +
        '10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.CalcPart END AS ' +
        'JobNumPart'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.Contractor'
      #9',JD.JobFolderLink'
      #9',JD.Approved_Sales'
      #9',JD.Finalized_Sales'
      'FROM PCJobData JD'
      #9'INNER JOIN dbo.vCabinetStagewithIdx AS CS ON CS.ID = JD.ID'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      'WHERE JD.Part NOT LIKE '#39'%R%'#39' AND '
      
        #9'(CASE WHEN LEN(JD.CalcPart) = 0 THEN CAST(JD.JobNum AS VARCHAR(' +
        '10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.CalcPart END)  L' +
        'IKE @SEARCH '
      
        'ORDER BY CASE WHEN LEN(JD.CalcPart) = 0 THEN CAST(JD.JobNum AS V' +
        'ARCHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.CalcPart ' +
        'END')
    Left = 224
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
