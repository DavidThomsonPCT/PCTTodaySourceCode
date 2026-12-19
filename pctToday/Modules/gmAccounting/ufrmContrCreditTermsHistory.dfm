object frmContrCreditTermsHistory: TfrmContrCreditTermsHistory
  Left = 407
  Top = 500
  Caption = 'Contractor Credit Terms History'
  ClientHeight = 475
  ClientWidth = 839
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object tlbrButtons: TToolBar
    Left = 0
    Top = 0
    Width = 839
    Height = 42
    BorderWidth = 1
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'tlbrButtons'
    Color = clBtnFace
    Images = dmAccounting.imgList
    ParentColor = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
    object btnPost: TToolButton
      Left = 0
      Top = 0
      Action = acSave
    end
    object btnCancel: TToolButton
      Left = 39
      Top = 0
      Action = acCancel
    end
  end
  object grdTerms: TcxGrid
    Left = 0
    Top = 42
    Width = 839
    Height = 433
    Align = alClient
    TabOrder = 0
    LookAndFeel.ScrollbarMode = sbmClassic
    object tvTerms: TcxGridDBTableView
      OnKeyDown = tvTermsKeyDown
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCanFocusRecord = tvTermsCanFocusRecord
      OnEditing = tvTermsEditing
      OnEditKeyDown = tvTermsEditKeyDown
      DataController.DataSource = dsContrCreditTermsHist
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      NewItemRow.InfoText = 'Click here to assign a new credit term'
      NewItemRow.Visible = True
      OptionsData.Deleting = False
      Styles.ContentOdd = dmAccounting.styOddRow
      OnColumnHeaderClick = tvTermsColumnHeaderClick
      OnCustomDrawColumnHeader = tvTermsCustomDrawColumnHeader
      object tvTermsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvTermslast_edit_date: TcxGridDBColumn
        Caption = 'Date'
        DataBinding.FieldName = 'last_edit_date'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTermslast_edit_user: TcxGridDBColumn
        Caption = 'Entered By'
        DataBinding.FieldName = 'last_edit_user'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 81
      end
      object tvTermsExternalID: TcxGridDBColumn
        DataBinding.FieldName = 'ExternalID'
        DataBinding.IsNullValueType = True
        Visible = False
      end
      object tvTermsBillTerms: TcxGridDBColumn
        Caption = 'Billing Terms'
        DataBinding.FieldName = 'BillTerms'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Credit Hold'
          'Net 30'
          'Net 45'
          'No Terms'
          'Special Terms')
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvTermsComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        DataBinding.IsNullValueType = True
        HeaderAlignmentHorz = taCenter
        Width = 568
      end
    end
    object lvTerms: TcxGridLevel
      GridView = tvTerms
    end
  end
  object datContrCreditTermsHist: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    BeforePost = datContrCreditTermsHistBeforePost
    AfterPost = datContrCreditTermsHistAfterPost
    OnNewRecord = datContrCreditTermsHistNewRecord
    CommandText = 
      'SELECT * '#13#10'FROM ContractorCreditTermsHistory '#13#10'WHERE ExternalID ' +
      '= :ExternalID'#13#10'ORDER BY last_edit_date DESC'#13#10
    Parameters = <
      item
        Name = 'ExternalID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = 60000c
      end>
    Left = 216
    Top = 264
  end
  object dsContrCreditTermsHist: TDataSource
    DataSet = datContrCreditTermsHist
    Left = 216
    Top = 304
  end
  object alDB: TActionList
    Images = dmAccounting.imgList
    OnUpdate = alDBUpdate
    Left = 292
    Top = 20
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
end
