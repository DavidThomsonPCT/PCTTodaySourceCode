object frmJobStatus: TfrmJobStatus
  Left = 2104
  Top = 53
  Caption = 'Job Status'
  ClientHeight = 355
  ClientWidth = 561
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = True
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 561
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = dmLeads.imgLstNavButtons
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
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
  end
  object pnlMain: TPanel
    Left = 0
    Top = 39
    Width = 561
    Height = 316
    Align = alClient
    TabOrder = 0
    ExplicitHeight = 466
    object grdJobStatus: TcxGrid
      Left = 1
      Top = 1
      Width = 559
      Height = 314
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitHeight = 464
      object tvJobStatus: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsJobStatus
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Job Status'
        NewItemRow.Visible = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsView.ColumnAutoWidth = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmLeads.styOddRowColor
        Styles.Header = dmLeads.styBold
        object tvJobStatusID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 26
        end
        object tvJobStatusSortOrder: TcxGridDBColumn
          Caption = 'Sort Order'
          DataBinding.FieldName = 'SortOrder'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 55
        end
        object tvJobStatusJobStatus: TcxGridDBColumn
          Caption = 'Job Status'
          DataBinding.FieldName = 'JobStatus'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 123
        end
        object tvJobStatusNotes: TcxGridDBColumn
          Caption = 'Defined'
          DataBinding.FieldName = 'Notes'
          PropertiesClassName = 'TcxTextEditProperties'
          Width = 308
        end
        object tvJobStatusActive: TcxGridDBColumn
          DataBinding.FieldName = 'Active'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = True
            end
            item
              Description = 'No'
              Value = False
            end
            item
            end>
          HeaderAlignmentHorz = taCenter
          Width = 62
        end
      end
      object lvJobStatus: TcxGridLevel
        GridView = tvJobStatus
      end
    end
  end
  object datJobStatus: TADODataSet
    Connection = dmLeads.ConnMPCS
    CursorType = ctStatic
    CommandText = 'SELECT *'#13#10'FROM JobStatus'
    Parameters = <>
    Left = 128
    Top = 88
  end
  object dspJobStatus: TDataSetProvider
    DataSet = datJobStatus
    Left = 160
    Top = 88
  end
  object cdsJobStatus: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspJobStatus'
    OnNewRecord = cdsJobStatusNewRecord
    Left = 192
    Top = 88
  end
  object dsJobStatus: TDataSource
    DataSet = cdsJobStatus
    Left = 224
    Top = 88
  end
  object alDB: TActionList
    Images = dmLeads.imgLstNavButtons
    OnUpdate = alDBUpdate
    Left = 184
    Top = 200
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 19
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 18
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
end
