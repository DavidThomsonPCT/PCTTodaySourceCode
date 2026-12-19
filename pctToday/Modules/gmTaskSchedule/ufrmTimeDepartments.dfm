object frmTimeDepartments: TfrmTimeDepartments
  Left = 0
  Top = 0
  Caption = 'Departments'
  ClientHeight = 374
  ClientWidth = 303
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 303
    Height = 42
    ActionManager = ActionManager1
    Caption = 'ActionToolBar1'
    Color = clMenuBar
    ColorMap.DisabledFontColor = 7171437
    ColorMap.HighlightColor = clWhite
    ColorMap.BtnSelectedFont = clBlack
    ColorMap.UnusedColor = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    Spacing = 0
  end
  object pnlDepartments: TJvCaptionPanel
    Left = 0
    Top = 42
    Width = 303
    Height = 332
    Align = alClient
    Buttons = []
    Caption = 'Departments'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdDepartments: TcxGrid
      Left = 1
      Top = 24
      Width = 295
      Height = 301
      Align = alClient
      TabOrder = 0
      object tvDepartments: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsDepartments
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvDepartmentsDescription
          end>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to add a new Department'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = dmTimeTracking.styOdd
        object tvDepartmentsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvDepartmentsDescription: TcxGridDBColumn
          Caption = 'Department'
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
      end
      object lvDepartments: TcxGridLevel
        GridView = tvDepartments
      end
    end
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Caption = '-'
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Caption = '-'
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 2
          end>
        ActionBar = ActionToolBar1
      end>
    Images = dmTimeTracking.ImageList1
    OnUpdate = ActionManager1Update
    Left = 184
    Top = 88
    StyleName = 'Platform Default'
    object acNew: TAction
      Caption = 'New'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
    object acSave: TAction
      Caption = 'Save'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
  end
  object datDepartments: TFDQuery
    Connection = dmTimeTracking.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM TimeDepartments')
    Left = 48
    Top = 120
  end
  object dsDepartments: TDataSource
    DataSet = datDepartments
    Left = 80
    Top = 120
  end
end
