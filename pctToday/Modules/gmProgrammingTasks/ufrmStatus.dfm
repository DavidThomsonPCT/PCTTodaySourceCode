object frmStatus: TfrmStatus
  Left = 0
  Top = 0
  Caption = 'Status'
  ClientHeight = 395
  ClientWidth = 354
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 354
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 128
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmProgrammingTasks.cxImageList32
      TabOrder = 0
      object btnNewStatus: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton1: TToolButton
        Left = 39
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object ToolButton2: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
    end
  end
  object pnlMain: TPanel
    Left = 0
    Top = 41
    Width = 354
    Height = 354
    Align = alClient
    TabOrder = 0
    object grd: TcxGrid
      Left = 1
      Top = 1
      Width = 356
      Height = 353
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 352
      ExplicitHeight = 352
      object tv: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsStatus
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'Description'
            Column = tvDescription
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Status'
        NewItemRow.Visible = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsView.ColumnAutoWidth = True
        OptionsView.Footer = True
        Styles.ContentOdd = dmProgrammingTasks.styOdd
        Styles.Footer = dmProgrammingTasks.styBold
        Styles.Header = dmProgrammingTasks.styBold
        object tvStatusID: TcxGridDBColumn
          DataBinding.FieldName = 'StatusID'
          DataBinding.IsNullValueType = True
          Visible = False
        end
        object tvDescription: TcxGridDBColumn
          Caption = 'Status'
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
      end
      object lv: TcxGridLevel
        GridView = tv
      end
    end
  end
  object datStatus: TFDQuery
    CachedUpdates = True
    Connection = dmProgrammingTasks.conITAssests
    SQL.Strings = (
      'SELECT * FROM Status')
    Left = 120
    Top = 64
  end
  object dsStatus: TDataSource
    DataSet = datStatus
    Left = 120
    Top = 120
  end
  object alDB: TActionList
    Images = dmProgrammingTasks.cxImageList16
    OnUpdate = alDBUpdate
    Left = 200
    Top = 96
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 1
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 2
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 0
      OnExecute = acNewExecute
    end
  end
end
