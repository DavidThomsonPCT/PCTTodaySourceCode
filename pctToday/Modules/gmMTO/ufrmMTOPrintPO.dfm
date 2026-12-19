object frmMTOPrintPO: TfrmMTOPrintPO
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Print PO'#39's'
  ClientHeight = 340
  ClientWidth = 202
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 202
    Height = 299
    Align = alClient
    TabOrder = 0
    object grdPO: TcxGrid
      Left = 1
      Top = 1
      Width = 200
      Height = 297
      Align = alClient
      TabOrder = 0
      object tvPO: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsPOPrint
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.ColumnAutoWidth = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = dmMTO.styOddRow
        Styles.Header = dmMTO.styBold
        object tvPORecId: TcxGridDBColumn
          DataBinding.FieldName = 'RecId'
          Visible = False
        end
        object tvPOPONum: TcxGridDBColumn
          DataBinding.FieldName = 'PONum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 133
        end
        object tvPOPrint: TcxGridDBColumn
          DataBinding.FieldName = 'Print'
          HeaderAlignmentHorz = taCenter
          Width = 73
        end
      end
      object lvPO: TcxGridLevel
        GridView = tvPO
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 299
    Width = 202
    Height = 41
    Align = alBottom
    TabOrder = 1
    object Button1: TButton
      Left = 64
      Top = 6
      Width = 75
      Height = 25
      Caption = 'OK'
      Default = True
      ModalResult = 1
      TabOrder = 0
    end
  end
  object mPOPrint: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 56
    Top = 136
    object mPOPrintPONum: TStringField
      FieldName = 'PONum'
      Size = 10
    end
    object mPOPrintPrint: TBooleanField
      FieldName = 'Print'
    end
  end
  object dsPOPrint: TDataSource
    DataSet = mPOPrint
    Left = 151
    Top = 136
  end
end
