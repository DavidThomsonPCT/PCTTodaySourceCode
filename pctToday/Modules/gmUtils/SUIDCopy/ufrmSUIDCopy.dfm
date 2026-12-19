object fmSUIDCopy: TfmSUIDCopy
  Left = 0
  Top = 0
  Caption = 'SUID Copy'
  ClientHeight = 837
  ClientWidth = 898
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  Position = poMainFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 0
    Top = 401
    Width = 898
    Height = 3
    Cursor = crVSplit
    Align = alTop
    ExplicitTop = 8
    ExplicitWidth = 988
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 898
    Height = 401
    Align = alTop
    Buttons = []
    Caption = 'gasBinderMap From'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    TabOrder = 0
    object Panel1: TPanel
      Left = 1
      Top = 26
      Width = 882
      Height = 61
      Align = alTop
      TabOrder = 0
      object Label1: TLabel
        Left = 16
        Top = 7
        Width = 26
        Height = 13
        Caption = 'User:'
      end
      object Label2: TLabel
        Left = 95
        Top = 7
        Width = 23
        Height = 13
        Caption = 'App:'
      end
      object Label3: TLabel
        Left = 295
        Top = 7
        Width = 28
        Height = 13
        Caption = 'Form:'
      end
      object edtFromUser: TEdit
        Left = 10
        Top = 26
        Width = 73
        Height = 21
        TabOrder = 0
        OnExit = edtFromUserExit
        OnKeyDown = edtFromUserKeyDown
      end
      object edtFromApp: TEdit
        Left = 89
        Top = 26
        Width = 185
        Height = 21
        TabOrder = 1
        OnExit = edtFromAppExit
        OnKeyDown = edtFromAppKeyDown
      end
      object edtFromForm: TEdit
        Left = 295
        Top = 26
        Width = 196
        Height = 21
        TabOrder = 2
        OnExit = edtFromFormExit
        OnKeyDown = edtFromFormKeyDown
      end
    end
    object grdFrom: TcxGrid
      Left = 1
      Top = 87
      Width = 882
      Height = 299
      Align = alClient
      TabOrder = 1
      object tvFrom: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCellClick = tvFromCellClick
        OnEditing = tvFromEditing
        DataController.DataSource = dsFrom
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvFromUserID
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Inserting = False
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmSUID.styOdd
        Styles.Header = dmSUID.styHeader
        object tvFromSiteID: TcxGridDBColumn
          DataBinding.FieldName = 'SiteID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvFromUserID: TcxGridDBColumn
          DataBinding.FieldName = 'UserID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvFromAppID: TcxGridDBColumn
          DataBinding.FieldName = 'AppID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 200
        end
        object tvFromFormID: TcxGridDBColumn
          DataBinding.FieldName = 'FormID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soDescending
          Width = 186
        end
        object tvFromFormVer: TcxGridDBColumn
          Caption = 'Form Version'
          DataBinding.FieldName = 'FormVer'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 2
          SortOrder = soDescending
          Width = 67
        end
        object tvFromUserSUID: TcxGridDBColumn
          Caption = 'User SUID'
          DataBinding.FieldName = 'UserSUID'
          DataBinding.IsNullValueType = True
          Width = 150
        end
        object tvFromLastChangeDt: TcxGridDBColumn
          Caption = 'Last Change Date'
          DataBinding.FieldName = 'LastChangeDt'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 87
        end
        object tvFromLastChangeBy: TcxGridDBColumn
          Caption = 'Last Change By'
          DataBinding.FieldName = 'LastChangeBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
      end
      object lvFrom: TcxGridLevel
        GridView = tvFrom
      end
    end
  end
  object pnlTo: TJvCaptionPanel
    Left = 0
    Top = 404
    Width = 898
    Height = 433
    Align = alClient
    Buttons = []
    Caption = 'gasBinderMap To'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    TabOrder = 1
    object grdTo: TcxGrid
      Left = 1
      Top = 26
      Width = 880
      Height = 392
      Align = alLeft
      TabOrder = 0
      object tvTo: TcxGridDBTableView
        OnDblClick = tvToDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvToEditing
        DataController.DataSource = dsTo
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvToUserID
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsSelection.MultiSelect = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmSUID.styOdd
        Styles.Header = dmSUID.styHeader
        object tvToSiteID: TcxGridDBColumn
          DataBinding.FieldName = 'SiteID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 96
        end
        object tvToUserID: TcxGridDBColumn
          DataBinding.FieldName = 'UserID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 87
        end
        object tvToAppID: TcxGridDBColumn
          DataBinding.FieldName = 'AppID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 194
        end
        object tvToFormID: TcxGridDBColumn
          DataBinding.FieldName = 'FormID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 188
        end
        object tvToFormVer: TcxGridDBColumn
          Caption = 'Form Version'
          DataBinding.FieldName = 'FormVer'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvToUserSUID: TcxGridDBColumn
          Caption = 'User SUID'
          DataBinding.FieldName = 'UserSUID'
          DataBinding.IsNullValueType = True
          Styles.OnGetContentStyle = tvToUserSUIDStylesGetContentStyle
          Width = 150
        end
        object tvToLastChangeDt: TcxGridDBColumn
          Caption = 'Last Change Date'
          DataBinding.FieldName = 'LastChangeDt'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 78
        end
        object tvToLastChangeBy: TcxGridDBColumn
          Caption = 'Last Change By'
          DataBinding.FieldName = 'LastChangeBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
      end
      object lvTo: TcxGridLevel
        GridView = tvTo
      end
    end
  end
  object qryFrom: TFDQuery
    Connection = dmSUID.conGasBinder
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM gasBinderMap ')
    Left = 216
    Top = 160
  end
  object dsFrom: TDataSource
    DataSet = qryFrom
    Left = 216
    Top = 208
  end
  object qryTo: TFDQuery
    Connection = dmSUID.conGasBinder
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM gasBinderMap ')
    Left = 88
    Top = 496
  end
  object dsTo: TDataSource
    DataSet = qryTo
    Left = 88
    Top = 552
  end
  object FDCommand1: TFDCommand
    Connection = dmSUID.conGasBinder
    Left = 544
    Top = 232
  end
  object MainMenu1: TMainMenu
    Left = 112
    Top = 216
    object Data1: TMenuItem
      Caption = 'Data'
      object Refresh1: TMenuItem
        Caption = 'Refresh'
        OnClick = Refresh1Click
      end
    end
  end
end
