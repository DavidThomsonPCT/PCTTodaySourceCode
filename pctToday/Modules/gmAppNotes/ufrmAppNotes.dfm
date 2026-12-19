inherited frmAppNotes: TfrmAppNotes
  Left = 2104
  Top = 53
  Caption = 'App Notes'
  ClientHeight = 539
  ClientWidth = 823
  Position = poOwnerFormCenter
  ExplicitWidth = 841
  ExplicitHeight = 580
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter [0]
    Left = 201
    Top = 41
    Height = 479
    ExplicitLeft = 248
    ExplicitTop = 240
    ExplicitHeight = 100
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 520
    Width = 823
    ExplicitTop = 522
    ExplicitWidth = 1025
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 823
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 1025
    object Label1: TLabel
      Left = 214
      Top = 3
      Width = 23
      Height = 13
      Alignment = taRightJustify
      Caption = 'App:'
    end
    object Label2: TLabel
      Left = 209
      Top = 22
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Form:'
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 152
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmAppNotes.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnSave: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
    object cxDBLabel1: TcxDBLabel
      Left = 246
      Top = 1
      AutoSize = True
      DataBinding.DataField = 'AppID'
      DataBinding.DataSource = dsAppNotes
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
    end
    object cxDBLabel2: TcxDBLabel
      Left = 246
      Top = 20
      AutoSize = True
      DataBinding.DataField = 'FormID'
      DataBinding.DataSource = dsAppNotes
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel [3]
    Left = 0
    Top = 41
    Width = 201
    Height = 479
    Align = alLeft
    Buttons = []
    Caption = 'App / Form'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitHeight = 481
    object grdAppNotes: TcxGrid
      Left = 1
      Top = 24
      Width = 193
      Height = 448
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 409
      ExplicitHeight = 450
      object tvAppNotes: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsAppNotes
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = dmAppNotes.styOddRow
        object tvAppNotesID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvAppNotesAppID: TcxGridDBColumn
          Caption = 'App'
          DataBinding.FieldName = 'AppID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 159
        end
        object tvAppNotesFormID: TcxGridDBColumn
          Caption = 'Form'
          DataBinding.FieldName = 'FormID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvAppNotesCreatedBy: TcxGridDBColumn
          Caption = 'Created By'
          DataBinding.FieldName = 'CreatedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvAppNotesCreatedDate: TcxGridDBColumn
          Caption = 'Created Date'
          DataBinding.FieldName = 'CreatedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 81
        end
        object tvAppNotesReviewedBy: TcxGridDBColumn
          Caption = 'Reviewed By'
          DataBinding.FieldName = 'ReviewedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvAppNotesReviewedDate: TcxGridDBColumn
          Caption = 'Reviewed Date'
          DataBinding.FieldName = 'ReviewedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
      end
      object lvAppNotes: TcxGridLevel
        GridView = tvAppNotes
      end
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel [4]
    Left = 204
    Top = 41
    Width = 619
    Height = 479
    Align = alClient
    Buttons = []
    Caption = 'Notes'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    ExplicitLeft = 294
    ExplicitTop = 47
    ExplicitWidth = 723
    ExplicitHeight = 481
    object cxDBRichEdit1: TcxDBRichEdit
      Left = 1
      Top = 24
      Align = alClient
      DataBinding.DataField = 'Notes'
      DataBinding.DataSource = dsAppNotes
      Properties.AllowObjects = True
      TabOrder = 0
      ExplicitLeft = 49
      ExplicitWidth = 600
      ExplicitHeight = 361
      Height = 407
      Width = 611
    end
    object Panel1: TPanel
      Left = 1
      Top = 431
      Width = 611
      Height = 41
      Align = alBottom
      TabOrder = 1
      ExplicitLeft = 720
      ExplicitTop = 384
      ExplicitWidth = 185
      object Label3: TLabel
        Left = 5
        Top = 7
        Width = 53
        Height = 26
        Alignment = taCenter
        Caption = 'Link to Documents'
        WordWrap = True
      end
      object cxDBHyperLinkEdit1: TcxDBHyperLinkEdit
        Left = 64
        Top = 10
        DataBinding.DataField = 'LinkToDocs'
        DataBinding.DataSource = dsAppNotes
        Properties.Alignment.Horz = taCenter
        Properties.UsePrefix = upNever
        TabOrder = 0
        Width = 537
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 70
    Top = 352
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 62
    Top = 446
  end
  inherited tmrCheckUpdate: TTimer
    Left = 70
    Top = 244
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 160
    Top = 144
  end
  object alDB: TActionList
    Images = dmAppNotes.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 160
    Top = 344
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object datAppNotes: TADODataSet
    Connection = dmAppNotes.conAssets
    CursorType = ctStatic
    OnNewRecord = datAppNotesNewRecord
    CommandText = 
      'SELECT *'#13#10'FROM AppNotes'#13#10'WHERE AppID = :AppID AND FormID = :Form' +
      'ID'
    Parameters = <
      item
        Name = 'AppID'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = 'test'
      end
      item
        Name = 'FormID'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = 'test'
      end>
    Left = 160
    Top = 208
  end
  object dsAppNotes: TDataSource
    DataSet = datAppNotes
    Left = 160
    Top = 264
  end
end
