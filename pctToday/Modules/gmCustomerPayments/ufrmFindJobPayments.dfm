object frmFindJobPayments: TfrmFindJobPayments
  Left = 392
  Top = 253
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'as'
  ClientHeight = 568
  ClientWidth = 1334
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
    Top = 527
    Width = 1334
    Height = 41
    Align = alBottom
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    ExplicitTop = 526
    ExplicitWidth = 1330
    DesignSize = (
      1334
      41)
    object btnOk: TButton
      Left = 1125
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
      ExplicitLeft = 1121
    end
    object btnCancel: TButton
      Left = 1221
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Cancel = True
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 1
      ExplicitLeft = 1217
    end
  end
  object pnlBody: TPanel
    Left = 0
    Top = 0
    Width = 1334
    Height = 41
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 1330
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
    Width = 1334
    Height = 486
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
    ExplicitWidth = 1330
    ExplicitHeight = 485
    object grdSearch: TcxGrid
      Left = 1
      Top = 24
      Width = 1326
      Height = 455
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 1322
      ExplicitHeight = 454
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
        Styles.ContentOdd = dmCustomerPayments.styOddRow
        object tvSearchID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSearchJobNum: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSearchPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvSearchLot_Num: TcxGridDBColumn
          Caption = 'Lot#'
          DataBinding.FieldName = 'Lot_Num'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvSearchBuyer: TcxGridDBColumn
          DataBinding.FieldName = 'Buyer'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvSearchOwner: TcxGridDBColumn
          DataBinding.FieldName = 'Owner'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvSearchJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvSearchContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvSearchStreet_Num: TcxGridDBColumn
          Caption = 'Street#'
          DataBinding.FieldName = 'Street_Num'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 79
        end
        object tvSearchStreet_Name: TcxGridDBColumn
          Caption = 'Street Name'
          DataBinding.FieldName = 'Street_Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvSearchJob_Location: TcxGridDBColumn
          Caption = 'City'
          DataBinding.FieldName = 'Job_Location'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvSearchShipped: TcxGridDBColumn
          Caption = 'Delivery Date'
          DataBinding.FieldName = 'Shipped'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvSearchPlanned_Install_Date: TcxGridDBColumn
          Caption = 'Install Date'
          DataBinding.FieldName = 'Planned_Install_Date'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvSearchHasProductLines: TcxGridDBColumn
          Caption = 'Product Lines'
          DataBinding.FieldName = 'HasProductLines'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object lvSearch: TcxGridLevel
        GridView = tvSearch
      end
    end
  end
  object dsJob: TDataSource
    DataSet = qryJob
    Left = 240
    Top = 152
  end
  object qryJob: TFDQuery
    Connection = dmCustomerPayments.conMPCS
    SQL.Strings = (
      'DECLARE @SEARCH VARCHAR(200) = :Search'
      ''
      'SET @SEARCH = '#39'%'#39'+@SEARCH+'#39'%'#39
      ''
      'SELECT'
      '   PD.ID'
      '  ,PD.JobNum'
      '  ,PD.Part'
      '  ,PD.Lot_Num'
      '  ,PD.Sales_Class'
      '  ,PD.Buyer'
      '  ,PD.Owner'
      '  ,PD.Job_Name'
      '  ,PD.Contractor'
      '  ,CTL.Street_Num'
      '  ,CTL.Street_Name'
      '  ,PD.Job_Location'
      '  ,PD.sales_initial'
      '  ,PD.Shipped'
      '  ,PD.Planned_Install_Date'
      '  ,NULL AS HasProductLines'
      'FROM PCJobData PD'
      '  INNER JOIN customteamlog CTL ON PD.ID = CTL.jobnum'
      'WHERE PD.JobNum LIKE @SEARCH'
      '  OR COALESCE(PD.Sales_Initial,'#39#39') LIKE @SEARCH'
      '  OR COALESCE(PD.Contractor,'#39#39') LIKE @SEARCH'
      '  OR COALESCE(PD.Job_Name,'#39#39') LIKE @SEARCH'
      '  OR COALESCE(PD.Buyer,'#39#39') LIKE @SEARCH'
      '  OR COALESCE(PD.Owner,'#39#39') LIKE @SEARCH'
      '  OR COALESCE(CTL.Street_Num,'#39#39') LIKE @SEARCH'
      '  OR COALESCE(CTL.Street_Name,'#39#39') LIKE @SEARCH'
      '  OR COALESCE(PD.Job_Location,'#39#39') LIKE @SEARCH'
      'ORDER BY PD.JobNum, PD.Part')
    Left = 176
    Top = 153
    ParamData = <
      item
        Name = 'SEARCH'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end
