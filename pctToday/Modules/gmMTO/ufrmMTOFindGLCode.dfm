object frmMTOFindGLCode: TfrmMTOFindGLCode
  Left = 392
  Top = 253
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Find GL Code'
  ClientHeight = 605
  ClientWidth = 641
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
    Width = 641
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
      641
      41)
    object btnOk: TButton
      Left = 450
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
      Left = 546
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
    Width = 641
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
      Left = 72
      Top = 8
      Width = 185
      Height = 21
      TabOrder = 0
      Text = 'edtSearch'
      OnEnter = edtSearchEnter
      OnExit = edtSearchExit
      OnKeyDown = edtSearchKeyDown
    end
  end
  object grd: TcxGrid
    Left = 0
    Top = 41
    Width = 641
    Height = 523
    Align = alClient
    TabOrder = 2
    object tv: TcxGridDBTableView
      OnDblClick = tvDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsMTOGLCode
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          FieldName = 'Account'
          Column = tvAccount
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsBehavior.IncSearch = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.ColumnAutoWidth = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      Styles.ContentOdd = styOdd
      Styles.Header = styHeader
      object tvAccount: TcxGridDBColumn
        DataBinding.FieldName = 'Account'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Header = styHeader
        Width = 150
      end
      object tvAccountDesc: TcxGridDBColumn
        Caption = 'Account Description'
        DataBinding.FieldName = 'AccountDesc'
        DataBinding.IsNullValueType = True
        Width = 489
      end
    end
    object lv: TcxGridLevel
      GridView = tv
    end
  end
  object dsMTOGLCode: TDataSource
    DataSet = qryMTOGLCode
    Left = 208
    Top = 304
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 152
    Top = 376
    PixelsPerInch = 96
    object styHeader: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
    object styOdd: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
  end
  object qryMTOGLCode: TFDQuery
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
      #9'Account'
      #9',AccountDesc'
      'FROM _MTO_Sage_GLAccount'
      'WHERE '
      #9'Account LIKE @SEARCH OR'
      #9'AccountDesc LIKE @SEARCH OR'
      #9'REPLACE(Account,'#39'-'#39','#39#39') LIKE @SEARCH')
    Left = 208
    Top = 256
    ParamData = <
      item
        Name = 'SEARCH'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end
