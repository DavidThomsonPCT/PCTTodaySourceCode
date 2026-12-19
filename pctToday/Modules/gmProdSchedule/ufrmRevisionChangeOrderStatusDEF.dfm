object frmRevisionChangeOrderStatusDEF: TfrmRevisionChangeOrderStatusDEF
  Left = 0
  Top = 0
  Caption = 'Proposal & Change Order Status'
  ClientHeight = 501
  ClientWidth = 619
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
    Width = 619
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
    ExplicitWidth = 446
  end
  object pnlCategories: TJvCaptionPanel
    Left = 0
    Top = 42
    Width = 619
    Height = 459
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Status'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitTop = 23
    ExplicitWidth = 446
    ExplicitHeight = 478
    object grdStatus: TcxGrid
      Left = 1
      Top = 24
      Width = 611
      Height = 428
      Align = alClient
      TabOrder = 0
      ExplicitLeft = -3
      ExplicitWidth = 438
      object tvStatus: TcxGridDBTableView
        OnEditing = tvStatusEditing
        DataController.DataSource = dsStatus
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvStatusDescription
          end>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to add a new Status'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProdSchedule.styOddRow
        OnCustomDrawColumnHeader = tvStatusCustomDrawColumnHeader
        object tvStatusID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvStatusDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 400
        end
        object tvStatusCOR: TcxGridDBColumn
          Caption = 'Revsion / Change Order / Both'
          DataBinding.FieldName = 'COR'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'RV'
            'CO'
            'BO')
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
      end
      object lvStatus: TcxGridLevel
        GridView = tvStatus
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
            ImageIndex = 11
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 12
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 35
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 11
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 11
          end
          item
            Caption = '-'
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 12
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 35
          end>
      end
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 11
          end
          item
            Caption = '-'
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 12
          end
          item
            Caption = '-'
          end
          item
            Action = acNew
            Caption = '&New'
            ImageIndex = 35
          end
          item
            Caption = '-'
          end>
        ActionBar = ActionToolBar1
      end>
    Images = dmProdSchedule.imgList
    OnUpdate = ActionManager1Update
    Left = 304
    Top = 144
    StyleName = 'Platform Default'
    object acNew: TAction
      Caption = 'New'
      ImageIndex = 35
      OnExecute = acNewExecute
    end
    object acSave: TAction
      Caption = 'Save'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object dsStatus: TDataSource
    DataSet = datStatus
    Left = 72
    Top = 208
  end
  object datStatus: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    CursorType = ctStatic
    BeforePost = datStatusBeforePost
    CommandText = 'SELECT *'#13#10'FROM RevisionChangeOrderStatus'#13#10'ORDER BY Description'
    Parameters = <>
    Left = 72
    Top = 154
  end
  object qryAlreadyExists: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(*) AS TypeCount '#13#10'FROM RevisionChangeOrderStatus'#13#10'W' +
      'HERE  Description = :Description'#13#10
    Parameters = <
      item
        Name = 'Description'
        Size = -1
        Value = Null
      end>
    Left = 168
    Top = 162
  end
end
