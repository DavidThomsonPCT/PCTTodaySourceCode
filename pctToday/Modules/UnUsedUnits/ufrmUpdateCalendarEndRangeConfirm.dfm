object frmCalendarEndRangeForm: TfrmCalendarEndRangeForm
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsDialog
  Caption = 'Calendar End Range Confirmation'
  ClientHeight = 169
  ClientWidth = 247
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object panel1: TPanel
    Left = 0
    Top = 35
    Width = 247
    Height = 93
    Align = alClient
    TabOrder = 0
    object grd: TcxGrid
      Left = 1
      Top = 1
      Width = 245
      Height = 91
      Align = alClient
      TabOrder = 0
      object tv: TcxGridDBTableView
        NavigatorButtons.ConfirmDelete = False
        DataController.DataSource = dsUpdateEndRanges
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnGrouping = False
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnMoving = False
        OptionsCustomize.ColumnSorting = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsSelection.CellSelect = False
        OptionsView.ColumnAutoWidth = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        object tvCalendarDays: TcxGridDBColumn
          Caption = 'Calendar Days'
          DataBinding.FieldName = 'CalendarDays'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 106
        end
        object tvOldEndRange: TcxGridDBColumn
          Caption = 'Old End Range'
          DataBinding.FieldName = 'OldEndRange'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 69
        end
        object tvNewEndRange: TcxGridDBColumn
          Caption = 'New End Range'
          DataBinding.FieldName = 'NewEndRange'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
      end
      object lv: TcxGridLevel
        GridView = tv
      end
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 128
    Width = 247
    Height = 41
    Align = alBottom
    TabOrder = 1
    object btnYes: TButton
      Left = 20
      Top = 8
      Width = 60
      Height = 25
      Caption = 'Yes'
      ModalResult = 6
      TabOrder = 0
    end
    object btnNo: TButton
      Left = 162
      Top = 8
      Width = 60
      Height = 25
      Caption = 'No'
      Default = True
      ModalResult = 7
      TabOrder = 1
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 0
    Width = 247
    Height = 35
    Align = alTop
    TabOrder = 2
    object Label1: TLabel
      Left = 10
      Top = 10
      Width = 217
      Height = 13
      Caption = 'These End Rages will be Updated.  Continue?'
    end
  end
  object dsUpdateEndRanges: TDataSource
    Left = 72
    Top = 72
  end
end
