object frmImportTaxRates: TfrmImportTaxRates
  Left = 2104
  Top = 53
  Caption = 'Import Tax Rates'
  ClientHeight = 810
  ClientWidth = 984
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  TextHeight = 13
  object pnlTaxUploader: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 984
    Height = 810
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Import CSV'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitTop = 41
    ExplicitWidth = 615
    ExplicitHeight = 336
    object cxPageControl1: TcxPageControl
      Left = 1
      Top = 62
      Width = 976
      Height = 741
      Align = alClient
      TabOrder = 0
      Properties.ActivePage = tsImportData
      Properties.CustomButtons.Buttons = <>
      ExplicitLeft = 2
      ExplicitTop = 136
      ExplicitWidth = 589
      ExplicitHeight = 433
      ClientRectBottom = 741
      ClientRectRight = 976
      ClientRectTop = 24
      object tsImportData: TcxTabSheet
        Caption = 'Imported Data'
        ImageIndex = 1
        ExplicitWidth = 589
        ExplicitHeight = 520
        object pnlGrid: TPanel
          Left = 0
          Top = 0
          Width = 976
          Height = 717
          Align = alClient
          TabOrder = 0
          ExplicitWidth = 589
          ExplicitHeight = 520
          object grd: TcxGrid
            Left = 1
            Top = 42
            Width = 974
            Height = 674
            Align = alClient
            TabOrder = 0
            ExplicitLeft = 17
            ExplicitTop = 168
            ExplicitWidth = 587
            ExplicitHeight = 423
            object tv: TcxGridDBTableView
              DataController.DataSource = dsImport
              DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  Column = tvState
                end>
              OptionsCustomize.ColumnsQuickCustomization = True
              OptionsView.CellAutoHeight = True
              OptionsView.Footer = True
              OptionsView.HeaderAutoHeight = True
              Styles.ContentOdd = dmTaxUploader.styOddRow
              object tvState: TcxGridDBColumn
                DataBinding.FieldName = 'State'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                FooterAlignmentHorz = taCenter
                GroupSummaryAlignment = taCenter
                HeaderAlignmentHorz = taCenter
                Width = 45
              end
              object tvZipCode: TcxGridDBColumn
                Caption = 'Zip Code'
                DataBinding.FieldName = 'ZipCode'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                HeaderAlignmentHorz = taCenter
                Width = 55
              end
              object tvTaxRegionName: TcxGridDBColumn
                Caption = 'Tax Region Name'
                DataBinding.FieldName = 'TaxRegionName'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                HeaderAlignmentHorz = taCenter
                Width = 350
              end
              object tvEstimatedCombinedRate: TcxGridDBColumn
                Caption = 'Estimated Combined Rate'
                DataBinding.FieldName = 'EstimatedCombinedRate'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 4
                Properties.DisplayFormat = ',0.0000;(,0.0000)'
                HeaderAlignmentHorz = taCenter
                Width = 65
              end
              object tvStateRate: TcxGridDBColumn
                Caption = 'State Rate'
                DataBinding.FieldName = 'StateRate'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 4
                Properties.DisplayFormat = ',0.0000;(,0.0000)'
                HeaderAlignmentHorz = taCenter
                Width = 65
              end
              object tvEstimatedCountyRate: TcxGridDBColumn
                Caption = 'Estimated County Rate'
                DataBinding.FieldName = 'EstimatedCountyRate'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 4
                Properties.DisplayFormat = ',0.0000;(,0.0000)'
                HeaderAlignmentHorz = taCenter
                Width = 65
              end
              object tvEstimatedCityRate: TcxGridDBColumn
                Caption = 'Estimated City Rate'
                DataBinding.FieldName = 'EstimatedCityRate'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 4
                Properties.DisplayFormat = ',0.0000;(,0.0000)'
                HeaderAlignmentHorz = taCenter
                Width = 65
              end
              object tvEstimatedSpecialRate: TcxGridDBColumn
                Caption = 'Estimated Special Rate'
                DataBinding.FieldName = 'EstimatedSpecialRate'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 4
                Properties.DisplayFormat = ',0.0000;(,0.0000)'
                HeaderAlignmentHorz = taCenter
                Width = 65
              end
              object tvRiskLevel: TcxGridDBColumn
                Caption = 'Risk Level'
                DataBinding.FieldName = 'RiskLevel'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taLeftJustify
                Properties.DecimalPlaces = 0
                Properties.DisplayFormat = '0'
                HeaderAlignmentHorz = taCenter
                Width = 45
              end
              object tvImportedDate: TcxGridDBColumn
                Caption = 'Imported Date'
                DataBinding.FieldName = 'ImportedDate'
                PropertiesClassName = 'TcxDateEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yyyy'
                HeaderAlignmentHorz = taCenter
              end
            end
            object lv: TcxGridLevel
              GridView = tv
            end
          end
          object Panel1: TPanel
            Left = 1
            Top = 1
            Width = 974
            Height = 41
            Align = alTop
            BevelOuter = bvNone
            TabOrder = 1
            ExplicitLeft = 352
            ExplicitTop = 16
            ExplicitWidth = 185
            object lbFileList: TListBox
              Left = 0
              Top = 0
              Width = 449
              Height = 41
              Align = alLeft
              ItemHeight = 13
              Sorted = True
              TabOrder = 0
              ExplicitTop = -15
              ExplicitHeight = 56
            end
            object btnImport: TcxButton
              Left = 792
              Top = 5
              Width = 161
              Height = 25
              Caption = 'Import Sales Tax'
              TabOrder = 1
              OnClick = btnImportClick
            end
            object cxLabel1: TcxLabel
              Left = 455
              Top = 8
              Caption = '<< Drag/Drop Sales Tax File then press Import Sales Tax button'
              TabOrder = 2
            end
          end
        end
      end
    end
    object tbPCT: TToolBar
      Left = 1
      Top = 24
      Width = 976
      Height = 38
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      DrawingStyle = dsGradient
      Images = dmTaxUploader.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 39
        Top = 0
        Action = acCancel
      end
      object Separator1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
    end
  end
  object dsImport: TDataSource
    DataSet = datImport
    Left = 297
    Top = 320
  end
  object datImport: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 225
    Top = 320
  end
  object datSalesTax: TFDQuery
    Connection = dmTaxUploader.conMPCS
    SQL.Strings = (
      'SELECT State'
      #9',ZipCode'
      #9',TaxRegionName'
      #9',EstimatedCombinedRate'
      #9',StateRate'
      #9',EstimatedCountyRate'
      #9',EstimatedCityRate'
      #9',EstimatedSpecialRate'
      #9',RiskLevel'
      #9',ImportedDate'
      'FROM TaxRates'
      'WHERE ZipCode = -1 ')
    Left = 225
    Top = 384
  end
  object alDB: TActionList
    Images = dmTaxUploader.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 248
    Top = 32
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save Changes'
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
  end
end
