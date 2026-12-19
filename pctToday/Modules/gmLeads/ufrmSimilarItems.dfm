object frmSimilarItems: TfrmSimilarItems
  Left = 1366
  Top = 170
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Confirm'
  ClientHeight = 395
  ClientWidth = 327
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object lblSimilarItem: TLabel
    Left = 0
    Top = 0
    Width = 327
    Height = 32
    Align = alTop
    Alignment = taCenter
    Caption = 
      'Similar Items have been found.  Would you like to use one of the' +
      'se? (Double click your selection.)'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    WordWrap = True
    ExplicitWidth = 313
  end
  object grdSimilarItems: TcxGrid
    Left = 0
    Top = 32
    Width = 327
    Height = 322
    Align = alClient
    TabOrder = 0
    LookAndFeel.ScrollbarMode = sbmClassic
    object grdSimilarItemsDBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCellDblClick = grdSimilarItemsDBTableView1CellDblClick
      DataController.DataSource = dmLeads.dsExtraQry
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.GroupByBox = False
      object grdSimilarItemsDBTableView1Name: TcxGridDBColumn
        DataBinding.FieldName = 'Name'
        Options.Editing = False
        Width = 325
      end
    end
    object grdSimilarItemsLevel1: TcxGridLevel
      GridView = grdSimilarItemsDBTableView1
    end
  end
  object pnlButtonPanel: TPanel
    Left = 0
    Top = 354
    Width = 327
    Height = 41
    Align = alBottom
    TabOrder = 1
    object btnNo: TButton
      Left = 96
      Top = 8
      Width = 129
      Height = 25
      Caption = 'No, use what I entered'
      Default = True
      ModalResult = 7
      TabOrder = 0
    end
  end
end
