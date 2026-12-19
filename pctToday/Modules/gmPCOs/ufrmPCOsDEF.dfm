object frmPCOsDEF: TfrmPCOsDEF
  Left = 2104
  Top = 53
  BorderStyle = bsSingle
  Caption = 'PCO DEF'
  ClientHeight = 863
  ClientWidth = 1184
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1184
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmPCOs.ButtonImageList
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
    object cxLabel1: TcxLabel
      Left = 417
      Top = 11
      Caption = 'PCO Folder Link'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 496
    end
    object edtFolderLink: TcxDBHyperLinkEdit
      Left = 502
      Top = 10
      DataBinding.DataField = 'FolderLink'
      DataBinding.DataSource = dsPCO
      Properties.Alignment.Horz = taCenter
      Properties.UsePrefix = upNever
      TabOrder = 2
      Width = 438
    end
  end
  object pnlPCOs: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1184
    Height = 233
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'PCO'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    DesignSize = (
      1178
      227)
    object cxLabel2: TcxLabel
      Left = 13
      Top = 24
      Caption = 'Project Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 81
    end
    object cxLabel3: TcxLabel
      Left = 399
      Top = 24
      Caption = 'Builder'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 435
    end
    object cxLabel5: TcxLabel
      Left = 45
      Top = 51
      Caption = 'PCO #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 81
    end
    object cxLabel7: TcxLabel
      Left = 400
      Top = 50
      Caption = 'Requested Complete Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 530
    end
    object cxLabel8: TcxLabel
      Left = 24
      Top = 78
      Caption = 'Description'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 81
    end
    object edtBuilder: TcxDBTextEdit
      Left = 441
      Top = 23
      DataBinding.DataField = 'Builder'
      DataBinding.DataSource = dsProject
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 195
    end
    object edtRequestCompleteDate: TcxDBDateEdit
      Left = 536
      Top = 50
      DataBinding.DataField = 'RequestCompleteDate'
      DataBinding.DataSource = dsPCO
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 6
      Width = 100
    end
    object edtPCONumber: TcxDBCurrencyEdit
      Left = 87
      Top = 50
      DataBinding.DataField = 'PCONumber'
      DataBinding.DataSource = dsPCO
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 95
    end
    object mDescription: TcxDBMemo
      Left = 87
      Top = 77
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsPCO
      TabOrder = 8
      Height = 118
      Width = 549
    end
    object cbProjectID: TcxDBLookupComboBox
      Left = 87
      Top = 23
      DataBinding.DataField = 'ProjectID'
      DataBinding.DataSource = dsPCO
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'ProjectName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsProjects
      Properties.OnChange = cbProjectIDPropertiesChange
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 195
    end
    object btnLots: TButton
      Left = 1029
      Top = 90
      Width = 128
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'View Lots'
      TabOrder = 10
      OnClick = btnLotsClick
    end
    object btnProjectSetup: TButton
      Left = 1029
      Top = 134
      Width = 128
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Project Setup'
      TabOrder = 11
      OnClick = btnProjectSetupClick
    end
    object cxLabel9: TcxLabel
      Left = 12
      Top = 205
      Caption = 'Lots Affected'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 12
      AnchorX = 81
    end
    object edtLotsAffected: TcxDBTextEdit
      Left = 87
      Top = 201
      DataBinding.DataField = 'LotsAffected'
      DataBinding.DataSource = dsPCO
      Properties.Alignment.Horz = taCenter
      TabOrder = 13
      Width = 549
    end
    object btnLotsAffected: TButton
      Left = 1029
      Top = 178
      Width = 128
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Lots Affected'
      TabOrder = 14
      OnClick = btnLotsAffectedClick
    end
    object btnProjectFolderLink: TButton
      Left = 1029
      Top = 47
      Width = 128
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Project Folder Link'
      TabOrder = 15
      OnClick = btnProjectFolderLinkClick
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 274
    Width = 1184
    Height = 589
    Align = alClient
    TabOrder = 2
    object pnlCategories: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 1182
      Height = 587
      Align = alClient
      AutoDrag = False
      Buttons = []
      Caption = 'Stakeholder Category Status'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object grdCategories: TcxGrid
        Left = 1
        Top = 96
        Width = 1174
        Height = 73
        Align = alTop
        TabOrder = 0
        object btvCategories: TcxGridDBBandedTableView
          PopupMenu = pmReassign
          OnCellClick = btvCategoriesCellClick
          OnEditing = btvCategoriesEditing
          DataController.DataSource = dsCategories
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'PCOID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          NewItemRow.InfoText = 'Click here to add Version / Revision'
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsCustomize.BandsQuickCustomization = True
          OptionsSelection.InvertSelect = False
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmPCOs.styOddRow
          Bands = <
            item
              Width = 280
            end
            item
              Caption = 'Front End Setup'
            end
            item
              Caption = 'Back End Setup'
            end>
          object btvCategoriesProjectID: TcxGridDBBandedColumn
            Caption = 'Project ID'
            DataBinding.FieldName = 'ProjectID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 0
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object btvCategoriesPCOID: TcxGridDBBandedColumn
            Caption = 'PCO ID'
            DataBinding.FieldName = 'PCOID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 0
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object btvCategoriesStage: TcxGridDBBandedColumn
            DataBinding.FieldName = 'Stage'
            PropertiesClassName = 'TcxComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DropDownListStyle = lsFixedList
            Properties.Items.Strings = (
              '1 - Front End Project Setup'
              '2 - Back End Project Setup'
              '3 - Front End Project Changeorder'
              '4 - Back End Project Changeorder'
              '5 - PCO Complete')
            HeaderAlignmentHorz = taCenter
            Width = 200
            Position.BandIndex = 0
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object btvCategoriesPCONumber: TcxGridDBBandedColumn
            Caption = 'PCO #'
            DataBinding.FieldName = 'PCONumber'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 79
            Position.BandIndex = 0
            Position.ColIndex = 3
            Position.RowIndex = 0
          end
          object btvCategoriesContractAddendumID: TcxGridDBBandedColumn
            Caption = 'Contract Addendum ID'
            DataBinding.FieldName = 'ContractAddendumID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 1
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object btvCategoriesContractAddendumVersion: TcxGridDBBandedColumn
            Caption = 'Contract Addendum Version'
            DataBinding.FieldName = 'ContractAddendumVersion'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 1
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object btvCategoriesContractAddendumStatus: TcxGridDBBandedColumn
            Caption = 'Contract Addendum Status'
            DataBinding.FieldName = 'ContractAddendumStatus'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 1
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object btvCategoriesContractAddendumVersionStatus: TcxGridDBBandedColumn
            Caption = 'Base House Contract'
            DataBinding.FieldName = 'ContractAddendumVersionStatus'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvCategoriesContractAddendumVersionStatusStylesGetContentStyle
            Width = 95
            Position.BandIndex = 1
            Position.ColIndex = 4
            Position.RowIndex = 0
          end
          object btvCategoriesOptionsPricingID: TcxGridDBBandedColumn
            Caption = 'Options Pricing ID'
            DataBinding.FieldName = 'OptionsPricingID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 1
            Position.ColIndex = 5
            Position.RowIndex = 0
          end
          object btvCategoriesOptionsPricingVersion: TcxGridDBBandedColumn
            Caption = 'Options Pricing Version'
            DataBinding.FieldName = 'OptionsPricingVersion'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 1
            Position.ColIndex = 6
            Position.RowIndex = 0
          end
          object btvCategoriesOptionsPricingStatus: TcxGridDBBandedColumn
            Caption = 'Options Pricing Status'
            DataBinding.FieldName = 'OptionsPricingStatus'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 1
            Position.ColIndex = 7
            Position.RowIndex = 0
          end
          object btvCategoriesOptionsPricingVersionStatus: TcxGridDBBandedColumn
            Caption = 'Options Pricing'
            DataBinding.FieldName = 'OptionsPricingVersionStatus'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvCategoriesContractAddendumVersionStatusStylesGetContentStyle
            Width = 95
            Position.BandIndex = 1
            Position.ColIndex = 8
            Position.RowIndex = 0
          end
          object btvCategoriesApprovedDrawingsID: TcxGridDBBandedColumn
            Caption = 'Approved Drawings ID'
            DataBinding.FieldName = 'ApprovedDrawingsID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 1
            Position.ColIndex = 9
            Position.RowIndex = 0
          end
          object btvCategoriesApprovedDrawingsVersion: TcxGridDBBandedColumn
            Caption = 'Approved Drawings Version'
            DataBinding.FieldName = 'ApprovedDrawingsVersion'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 1
            Position.ColIndex = 10
            Position.RowIndex = 0
          end
          object btvCategoriesApprovedDrawingsStatus: TcxGridDBBandedColumn
            Caption = 'Approved Drawings Status'
            DataBinding.FieldName = 'ApprovedDrawingsStatus'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 1
            Position.ColIndex = 11
            Position.RowIndex = 0
          end
          object btvCategoriesApprovedDrawingsVersionStatus: TcxGridDBBandedColumn
            Caption = 'Base House Drawings'
            DataBinding.FieldName = 'ApprovedDrawingsVersionStatus'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvCategoriesContractAddendumVersionStatusStylesGetContentStyle
            Width = 95
            Position.BandIndex = 1
            Position.ColIndex = 3
            Position.RowIndex = 0
          end
          object btvCategoriesMerchandisingDrawingsID: TcxGridDBBandedColumn
            Caption = 'Merchandising Drawings ID'
            DataBinding.FieldName = 'MerchandisingDrawingsID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 1
            Position.ColIndex = 12
            Position.RowIndex = 0
          end
          object btvCategoriesMerchandisingDrawingsVersion: TcxGridDBBandedColumn
            DataBinding.FieldName = 'MerchandisingDrawingsVersion'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 1
            Position.ColIndex = 13
            Position.RowIndex = 0
          end
          object btvCategoriesMerchandisingDrawingsStatus: TcxGridDBBandedColumn
            Caption = 'Merchandising Drawings Status'
            DataBinding.FieldName = 'MerchandisingDrawingsStatus'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 1
            Position.ColIndex = 14
            Position.RowIndex = 0
          end
          object btvCategoriesMerchandisingDrawingsVersionStatus: TcxGridDBBandedColumn
            Caption = 'Merchandising Drawings'
            DataBinding.FieldName = 'MerchandisingDrawingsVersionStatus'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvCategoriesContractAddendumVersionStatusStylesGetContentStyle
            Width = 95
            Position.BandIndex = 1
            Position.ColIndex = 15
            Position.RowIndex = 0
          end
          object btvCategoriesAPCSpecificationsID: TcxGridDBBandedColumn
            Caption = 'APC Specifications ID'
            DataBinding.FieldName = 'APCSpecificationsID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 1
            Position.ColIndex = 16
            Position.RowIndex = 0
          end
          object btvCategoriesAPCSpecificationsVersion: TcxGridDBBandedColumn
            Caption = 'APC Specifications Version'
            DataBinding.FieldName = 'APCSpecificationsVersion'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 1
            Position.ColIndex = 17
            Position.RowIndex = 0
          end
          object btvCategoriesAPCSpecificationsStatus: TcxGridDBBandedColumn
            Caption = 'APC Specifications Status'
            DataBinding.FieldName = 'APCSpecificationsStatus'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 1
            Position.ColIndex = 18
            Position.RowIndex = 0
          end
          object btvCategoriesAPCSpecificationsVersionStatus: TcxGridDBBandedColumn
            Caption = 'APC Specifications'
            DataBinding.FieldName = 'APCSpecificationsVersionStatus'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvCategoriesContractAddendumVersionStatusStylesGetContentStyle
            Width = 95
            Position.BandIndex = 1
            Position.ColIndex = 20
            Position.RowIndex = 0
          end
          object btvCategoriesBuyerOptionsProgramID: TcxGridDBBandedColumn
            Caption = 'Buyer Options Program ID'
            DataBinding.FieldName = 'BuyerOptionsProgramID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 2
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object btvCategoriesBuyerOptionsProgramVersion: TcxGridDBBandedColumn
            Caption = 'Buyer Options Program Version'
            DataBinding.FieldName = 'BuyerOptionsProgramVersion'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 2
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object btvCategoriesBuyerOptionsStatus: TcxGridDBBandedColumn
            Caption = 'Buyer Options Status'
            DataBinding.FieldName = 'BuyerOptionsStatus'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 2
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object btvCategoriesBuyerOptionsVersionStatus: TcxGridDBBandedColumn
            Caption = 'Buyer Options Catalog'
            DataBinding.FieldName = 'BuyerOptionsVersionStatus'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvCategoriesContractAddendumVersionStatusStylesGetContentStyle
            Width = 95
            Position.BandIndex = 1
            Position.ColIndex = 19
            Position.RowIndex = 0
          end
          object btvCategoriesMasterCabinetFileID: TcxGridDBBandedColumn
            Caption = 'Master Cabinet File ID'
            DataBinding.FieldName = 'MasterCabinetFileID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 2
            Position.ColIndex = 3
            Position.RowIndex = 0
          end
          object btvCategoriesMasterCabinetFileVersion: TcxGridDBBandedColumn
            Caption = 'Master Cabinet File Version'
            DataBinding.FieldName = 'MasterCabinetFileVersion'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 2
            Position.ColIndex = 4
            Position.RowIndex = 0
          end
          object btvCategoriesMasterCabinetFileStatus: TcxGridDBBandedColumn
            Caption = 'Master Cabinet File Status'
            DataBinding.FieldName = 'MasterCabinetFileStatus'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 2
            Position.ColIndex = 5
            Position.RowIndex = 0
          end
          object btvCategoriesMasterCabinetFileVersionStatus: TcxGridDBBandedColumn
            Caption = 'Master Cabinet File'
            DataBinding.FieldName = 'MasterCabinetFileVersionStatus'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvCategoriesContractAddendumVersionStatusStylesGetContentStyle
            Width = 95
            Position.BandIndex = 2
            Position.ColIndex = 7
            Position.RowIndex = 0
          end
          object btvCategoriesMasterContractID: TcxGridDBBandedColumn
            Caption = 'Master Contract ID'
            DataBinding.FieldName = 'MasterContractID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 2
            Position.ColIndex = 8
            Position.RowIndex = 0
          end
          object btvCategoriesMasterContractVersion: TcxGridDBBandedColumn
            Caption = 'Master Contract Version'
            DataBinding.FieldName = 'MasterContractVersion'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 2
            Position.ColIndex = 9
            Position.RowIndex = 0
          end
          object btvCategoriesMasterContractStatus: TcxGridDBBandedColumn
            Caption = 'Master Contract Status'
            DataBinding.FieldName = 'MasterContractStatus'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 2
            Position.ColIndex = 10
            Position.RowIndex = 0
          end
          object btvCategoriesMasterContractVersionStatus: TcxGridDBBandedColumn
            Caption = 'Master Contract'
            DataBinding.FieldName = 'MasterContractVersionStatus'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvCategoriesContractAddendumVersionStatusStylesGetContentStyle
            Width = 95
            Position.BandIndex = 2
            Position.ColIndex = 6
            Position.RowIndex = 0
          end
          object btvCategoriesFieldMeasureBooksID: TcxGridDBBandedColumn
            Caption = 'Field Measure Books ID'
            DataBinding.FieldName = 'FieldMeasureBooksID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 2
            Position.ColIndex = 11
            Position.RowIndex = 0
          end
          object btvCategoriesFieldMeasureBooksVersion: TcxGridDBBandedColumn
            Caption = 'Field Measure Books Version'
            DataBinding.FieldName = 'FieldMeasureBooksVersion'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 2
            Position.ColIndex = 12
            Position.RowIndex = 0
          end
          object btvCategoriesFieldMeasureBooksStatus: TcxGridDBBandedColumn
            Caption = 'Field Measure Books Status'
            DataBinding.FieldName = 'FieldMeasureBooksStatus'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 2
            Position.ColIndex = 13
            Position.RowIndex = 0
          end
          object btvCategoriesFieldMeasureBooksVersionStatus: TcxGridDBBandedColumn
            Caption = 'Field Measure Books'
            DataBinding.FieldName = 'FieldMeasureBooksVersionStatus'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvCategoriesContractAddendumVersionStatusStylesGetContentStyle
            Width = 95
            Position.BandIndex = 2
            Position.ColIndex = 14
            Position.RowIndex = 0
          end
        end
        object lvCategories: TcxGridLevel
          GridView = btvCategories
        end
      end
      object JvCaptionPanel1: TJvCaptionPanel
        Left = 1
        Top = 169
        Width = 1174
        Height = 411
        Align = alClient
        AutoDrag = False
        Buttons = []
        Caption = 'Plan Status'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 1
        object grdStatus: TcxGrid
          Left = 1
          Top = 24
          Width = 1166
          Height = 380
          Align = alClient
          TabOrder = 0
          object tvStatus: TcxGridDBTableView
            PopupMenu = pmRooms
            OnCellClick = tvStatusCellClick
            OnCellDblClick = tvStatusCellDblClick
            OnEditing = tvStatusEditing
            DataController.DataSource = dsStatus
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.KeyFieldNames = 'RowID'
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                Column = tvStatusPlan
              end>
            Filtering.ColumnFilteredItemsList = True
            OptionsBehavior.CellHints = True
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsSelection.HideFocusRectOnExit = False
            OptionsSelection.InvertSelect = False
            OptionsView.CellAutoHeight = True
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.HeaderAutoHeight = True
            Styles.ContentOdd = dmPCOs.styOddRow
            object tvStatusRowID: TcxGridDBColumn
              DataBinding.FieldName = 'RowID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              VisibleForCustomization = False
              Width = 55
            end
            object tvStatusPCOID: TcxGridDBColumn
              DataBinding.FieldName = 'PCOID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvStatusProjectID: TcxGridDBColumn
              DataBinding.FieldName = 'ProjectID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvStatusPlanID: TcxGridDBColumn
              DataBinding.FieldName = 'PlanID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvStatusProjectName: TcxGridDBColumn
              Caption = 'Project Name'
              DataBinding.FieldName = 'ProjectName'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 110
            end
            object tvStatusPCONumber: TcxGridDBColumn
              Caption = 'PCO #'
              DataBinding.FieldName = 'PCONumber'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvStatusPCOStatus: TcxGridDBColumn
              Caption = 'Plan Overall Status'
              DataBinding.FieldName = 'PCOStatus'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Styles.OnGetContentStyle = tvStatusPCOStatusStylesGetContentStyle
              Width = 195
            end
            object tvStatusPlan: TcxGridDBColumn
              DataBinding.FieldName = 'Plan'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              SortIndex = 0
              SortOrder = soAscending
              Width = 80
            end
            object tvStatusPCOStatusID: TcxGridDBColumn
              Caption = 'PCO Status ID'
              DataBinding.FieldName = 'PCOStatusID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvStatusApprovedDrawings: TcxGridDBColumn
              Caption = 'Base House Drawings'
              DataBinding.FieldName = 'ApprovedDrawings'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Styles.OnGetContentStyle = tvStatusPCOStatusStylesGetContentStyle
              Width = 95
            end
            object tvStatusContractAddendum: TcxGridDBColumn
              Caption = 'Base House Contract'
              DataBinding.FieldName = 'ContractAddendum'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Styles.OnGetContentStyle = tvStatusPCOStatusStylesGetContentStyle
              Width = 96
            end
            object tvStatusOptionsPricing: TcxGridDBColumn
              Caption = 'Options Pricing'
              DataBinding.FieldName = 'OptionsPricing'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Styles.OnGetContentStyle = tvStatusPCOStatusStylesGetContentStyle
              Width = 95
            end
            object tvStatusMerchandisingDrawings: TcxGridDBColumn
              Caption = 'Merchandising Drawings'
              DataBinding.FieldName = 'MerchandisingDrawings'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Styles.OnGetContentStyle = tvStatusPCOStatusStylesGetContentStyle
              Width = 97
            end
            object tvStatusBuyerOptions: TcxGridDBColumn
              Caption = 'Buyer Options Catalog'
              DataBinding.FieldName = 'BuyerOptions'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Styles.OnGetContentStyle = tvStatusPCOStatusStylesGetContentStyle
              Width = 96
            end
            object tvStatusAPCSpecifications: TcxGridDBColumn
              Caption = 'APC Specifications'
              DataBinding.FieldName = 'APCSpecifications'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Styles.OnGetContentStyle = tvStatusPCOStatusStylesGetContentStyle
              Width = 94
            end
            object tvStatusMasterContract: TcxGridDBColumn
              Caption = 'Master Contract'
              DataBinding.FieldName = 'MasterContract'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Styles.OnGetContentStyle = tvStatusPCOStatusStylesGetContentStyle
              Width = 95
            end
            object tvStatusMasterCabinetFiles: TcxGridDBColumn
              Caption = 'Master Cabinet File'
              DataBinding.FieldName = 'MasterCabinetFiles'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Styles.OnGetContentStyle = tvStatusPCOStatusStylesGetContentStyle
              Width = 95
            end
            object tvStatusFieldMeasureBooks: TcxGridDBColumn
              Caption = 'Field Measure Books'
              DataBinding.FieldName = 'FieldMeasureBooks'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Styles.OnGetContentStyle = tvStatusPCOStatusStylesGetContentStyle
              Width = 98
            end
            object tvStatusContractAddendumID: TcxGridDBColumn
              Caption = 'Base House Contract ID'
              DataBinding.FieldName = 'ContractAddendumID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvStatusPlanContractAddendumID: TcxGridDBColumn
              Caption = 'Plan Base House Contract ID'
              DataBinding.FieldName = 'PlanContractAddendumID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvStatusCancelledDate: TcxGridDBColumn
              Caption = 'Cancelled Date'
              DataBinding.FieldName = 'CancelledDate'
              PropertiesClassName = 'TcxDateEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yy'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 70
            end
            object tvStatusApprovedDrawingsID: TcxGridDBColumn
              Caption = 'Approved Drawings ID'
              DataBinding.FieldName = 'ApprovedDrawingsID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvStatusPlanApprovedDrawingsID: TcxGridDBColumn
              Caption = 'Plan Approved Drawings ID'
              DataBinding.FieldName = 'PlanApprovedDrawingsID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvStatusMerchandisingDrawingsID: TcxGridDBColumn
              Caption = 'Merchandising Drawings ID'
              DataBinding.FieldName = 'MerchandisingDrawingsID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvStatusPlanMerchandisingDrawingsID: TcxGridDBColumn
              Caption = 'Plan Merchandising Drawings ID'
              DataBinding.FieldName = 'PlanMerchandisingDrawingsID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvStatusAPCSpecificationsID: TcxGridDBColumn
              Caption = 'APC Specifications ID'
              DataBinding.FieldName = 'APCSpecificationsID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvStatusPlanAPCSpecificationsID: TcxGridDBColumn
              Caption = 'Plan APC Specifications ID'
              DataBinding.FieldName = 'PlanAPCSpecificationsID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvStatusOptionsPricingID: TcxGridDBColumn
              Caption = 'Options Pricing ID'
              DataBinding.FieldName = 'OptionsPricingID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvStatusPlanOptionsPricingID: TcxGridDBColumn
              Caption = 'Plan Options Pricing ID'
              DataBinding.FieldName = 'PlanOptionsPricingID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvStatusBuyerOptionsProgramID: TcxGridDBColumn
              Caption = 'Buyer Options Catalog ID'
              DataBinding.FieldName = 'BuyerOptionsProgramID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvStatusPlanBuyerOptionsProgramID: TcxGridDBColumn
              Caption = 'Plan Buyer Options Catalog ID'
              DataBinding.FieldName = 'PlanBuyerOptionsProgramID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvStatusMasterCabinetFileID: TcxGridDBColumn
              Caption = 'Master Cabinet File ID'
              DataBinding.FieldName = 'MasterCabinetFileID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvStatusPlanMasterCabinetFileID: TcxGridDBColumn
              Caption = 'Plan Master Cabinet File ID'
              DataBinding.FieldName = 'PlanMasterCabinetFileID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvStatusMasterContractID: TcxGridDBColumn
              Caption = 'Master Contract ID'
              DataBinding.FieldName = 'MasterContractID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvStatusPlanMasterContractID: TcxGridDBColumn
              Caption = 'Plan Master Contract ID'
              DataBinding.FieldName = 'PlanMasterContractID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvStatusFieldMeasureBooksID: TcxGridDBColumn
              Caption = 'Field Measure Books ID'
              DataBinding.FieldName = 'FieldMeasureBooksID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvStatusPlanFieldMeasureBooksID: TcxGridDBColumn
              Caption = 'Plan Field Measure Books ID'
              DataBinding.FieldName = 'PlanFieldMeasureBooksID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
          end
          object lvStatus: TcxGridLevel
            GridView = tvStatus
          end
        end
      end
      object grdVersions: TcxGrid
        Left = 1
        Top = 24
        Width = 1174
        Height = 72
        Align = alTop
        TabOrder = 2
        object btvVersions: TcxGridDBBandedTableView
          OnEditing = btvVersionsEditing
          DataController.DataSource = dsVersions
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsCustomize.BandsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Inserting = False
          OptionsSelection.InvertSelect = False
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmPCOs.styOddRow
          Bands = <
            item
              Caption = 'Versions'
              Width = 280
            end
            item
              Caption = 'Front End Setup'
              Width = 571
            end
            item
              Caption = 'Back End Setup'
            end>
          object btvVersionsProjectID: TcxGridDBBandedColumn
            DataBinding.FieldName = 'ProjectID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 0
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object btvVersionsPCOID: TcxGridDBBandedColumn
            DataBinding.FieldName = 'PCOID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 65
            Position.BandIndex = 0
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object btvVersionsStage: TcxGridDBBandedColumn
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 207
            Position.BandIndex = 0
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object btvVersionsPCONumber: TcxGridDBBandedColumn
            Caption = 'PCO #'
            DataBinding.FieldName = 'PCONumber'
            HeaderAlignmentHorz = taCenter
            Width = 83
            Position.BandIndex = 0
            Position.ColIndex = 3
            Position.RowIndex = 0
          end
          object btvVersionsContractAddendumVersionStatus: TcxGridDBBandedColumn
            Caption = 'Base House Contract'
            DataBinding.FieldName = 'ContractAddendumVersionStatus'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvVersionsContractAddendumVersionStatusStylesGetContentStyle
            Width = 95
            Position.BandIndex = 1
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object btvVersionsOptionsPricingVersionStatus: TcxGridDBBandedColumn
            Caption = 'Options Pricing'
            DataBinding.FieldName = 'OptionsPricingVersionStatus'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvVersionsContractAddendumVersionStatusStylesGetContentStyle
            Width = 95
            Position.BandIndex = 1
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object btvVersionsApprovedDrawingsVersionStatus: TcxGridDBBandedColumn
            Caption = 'Base House Drawings'
            DataBinding.FieldName = 'ApprovedDrawingsVersionStatus'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvVersionsContractAddendumVersionStatusStylesGetContentStyle
            Width = 95
            Position.BandIndex = 1
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object btvVersionsMerchandisingDrawingsVersionStatus: TcxGridDBBandedColumn
            Caption = 'Merchandising Drawings'
            DataBinding.FieldName = 'MerchandisingDrawingsVersionStatus'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvVersionsContractAddendumVersionStatusStylesGetContentStyle
            Width = 95
            Position.BandIndex = 1
            Position.ColIndex = 3
            Position.RowIndex = 0
          end
          object btvVersionsAPCSpecificationsVersionStatus: TcxGridDBBandedColumn
            Caption = 'APC Specifications'
            DataBinding.FieldName = 'APCSpecificationsVersionStatus'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvVersionsContractAddendumVersionStatusStylesGetContentStyle
            Width = 95
            Position.BandIndex = 1
            Position.ColIndex = 5
            Position.RowIndex = 0
          end
          object btvVersionsBuyerOptionsVersionStatus: TcxGridDBBandedColumn
            Caption = 'Buyer Options Catalog'
            DataBinding.FieldName = 'BuyerOptionsVersionStatus'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvVersionsContractAddendumVersionStatusStylesGetContentStyle
            Width = 95
            Position.BandIndex = 1
            Position.ColIndex = 4
            Position.RowIndex = 0
          end
          object btvVersionsMasterCabinetFileVersionStatus: TcxGridDBBandedColumn
            Caption = 'Master Cabinet File'
            DataBinding.FieldName = 'MasterCabinetFileVersionStatus'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvVersionsContractAddendumVersionStatusStylesGetContentStyle
            Width = 95
            Position.BandIndex = 2
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object btvVersionsMasterContractVersionStatus: TcxGridDBBandedColumn
            Caption = 'Master Contract'
            DataBinding.FieldName = 'MasterContractVersionStatus'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvVersionsContractAddendumVersionStatusStylesGetContentStyle
            Width = 95
            Position.BandIndex = 2
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object btvVersionsFieldMeasureBooksVersionStatus: TcxGridDBBandedColumn
            Caption = 'Field Measure Books'
            DataBinding.FieldName = 'FieldMeasureBooksVersionStatus'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = btvVersionsContractAddendumVersionStatusStylesGetContentStyle
            Width = 95
            Position.BandIndex = 2
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
        end
        object lvVersions: TcxGridLevel
          GridView = btvVersions
        end
      end
    end
  end
  object alDB: TActionList
    Images = dmPCOs.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 200
    Top = 8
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
  object dsPCO: TDataSource
    DataSet = datPCO
    Left = 600
    Top = 209
  end
  object datPCO: TFDQuery
    AfterOpen = datPCOAfterOpen
    BeforePost = datPCOBeforePost
    AfterPost = datPCOAfterPost
    OnNewRecord = datPCONewRecord
    Connection = dmPCOs.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM PCOs'
      'WHERE ID = :PCOID')
    Left = 568
    Top = 209
    ParamData = <
      item
        Name = 'PCOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryProject: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT PP.ID'
      #9',PP.ProjectName'
      #9',C.Name AS Builder'
      #9',PP.ProjectFolderLink'
      'FROM ProductProjects PP '
      #9'LEFT OUTER JOIN Contractor C ON C.ID = PP.BuilderID'
      'WHERE PP.ID = :ProjectID')
    Left = 424
    Top = 225
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsProject: TDataSource
    DataSet = qryProject
    Left = 456
    Top = 225
  end
  object updProjectCategories: TFDCommand
    Connection = dmPCOs.conMPCS
    CommandText.Strings = (
      'DECLARE @PCOID INT = :PCOID'
      ''
      'IF CURSOR_STATUS('#39'global'#39','#39'cursorTable'#39')>=-1'
      'BEGIN'
      #9'DEALLOCATE cursorTable'
      'END'
      ''
      'DECLARE @CATEGORYID VARCHAR(8)'
      ''
      'DECLARE cursorTable CURSOR FOR'
      'SELECT ID FROM PCOCategories'
      ''
      'OPEN cursorTable'
      ''
      '-- Perform the first fetch.'
      'FETCH NEXT FROM cursorTable INTO @CATEGORYID'
      ''
      
        '-- Check @@FETCH_STATUS to see if there are any more rows to fet' +
        'ch.'
      'WHILE @@FETCH_STATUS = 0'
      'BEGIN'
      #9'-- This is executed as long as the previous fetch succeeds.'
      #9'-- Do stuff'
      ''
      #9'BEGIN TRY'
      
        #9#9'INSERT INTO PCOProjectCategories (PCOID, PCOCategoryID, Active' +
        ') VALUES (@PCOID,@CATEGORYID,1) '
      #9'END TRY'
      #9'BEGIN CATCH'
      
        #9#9'--'#9'UPDATE JobNewFolder SET FolderPath = @FOLDERPATH WHERE JobN' +
        'um = @JOBNUM'
      #9'END CATCH'
      ''
      #9'FETCH NEXT FROM cursorTable INTO @CATEGORYID'
      'END'
      ''
      'CLOSE cursorTable;'
      'DEALLOCATE cursorTable;'
      '')
    ParamData = <
      item
        Name = 'PCOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 352
    Top = 137
  end
  object qryNextPCONumber: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(ID) AS NextPCONumber '
      'FROM PCOs '
      'WHERE ProjectID = :ProjectID')
    Left = 250
    Top = 191
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryProjects: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT PP.ID'
      #9',PP.ProjectName'
      'FROM ProductProjects PP'
      'ORDER BY ProjectName '
      '')
    Left = 120
    Top = 249
  end
  object dsProjects: TDataSource
    DataSet = qryProjects
    Left = 152
    Top = 249
  end
  object JvCreateProcess1: TJvCreateProcess
    Left = 368
    Top = 8
  end
  object qryHasSelections: TFDQuery
    Connection = dmPCOs.conMPCS
    SQL.Strings = (
      'SELECT COUNT(*) AS SelectedCount'
      'FROM CompanyOptions.dbo.LotOptions'
      'WHERE JobID = :JobID')
    Left = 504
    Top = 161
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datStatus: TFDQuery
    CachedUpdates = True
    Connection = dmPCOs.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'ROW_NUMBER() OVER(ORDER BY (SELECT 100)) AS RowID'
      #9',PCO.ID AS PCOID'
      #9',PCO.PCONumber'
      #9',PCO.ProjectID'
      #9',P.ProjectName'
      #9',PP.ID AS PlanID'
      #9',PP.[Plan]'
      #9',S.PCOStatusID'
      #9',SD.Description AS PCOStatus'
      #9',CA.ContractAddendumID'
      #9',CA.PlanContractAddendumID'
      #9',CA.PCOStatus AS ContractAddendum'
      #9',CA.CancelledDate'
      #9',AD.ApprovedDrawingsID'
      #9',AD.PlanApprovedDrawingsID'
      #9',AD.PCOStatus AS ApprovedDrawings'
      #9',APC.APCSpecificationsID'
      #9',APC.PlanAPCSpecificationsID'
      #9',APC.PCOStatus AS APCSpecifications'
      #9',OP.OptionsPricingID'
      #9',OP.PlanOptionsPricingID'
      #9',OP.PCOStatus AS OptionsPricing'
      #9',BO.BuyerOptionsProgramID'
      #9',BO.PlanBuyerOptionsProgramID'
      #9',BO.PCOStatus AS BuyerOptions'
      #9',MC.MasterCabinetFileID'
      #9',MC.PlanMasterCabinetFileID'
      #9',MC.PCOStatus AS MasterCabinetFiles'
      #9',CT.MasterContractID'
      #9',CT.PlanMasterContractID'
      #9',CT.PCOStatus AS MasterContract'
      #9',FM.FieldMeasureBooksID'
      #9',FM.PlanFieldMeasureBooksID'
      #9',FM.PCOStatus AS FieldMeasureBooks'
      #9',MR.MerchandisingDrawingsID'
      #9',MR.PlanMerchandisingDrawingsID'
      #9',MR.PCOStatus AS MerchandisingDrawings'
      'FROM PCOProjectStakeHolders SH '
      
        #9'INNER JOIN PCOs PCO ON PCO.ID = SH.PCOID AND PCO.ProjectID = SH' +
        '.ProjectID'
      #9'INNER JOIN ProductProjects P ON P.ID = PCO.ProjectID'
      #9'LEFT OUTER JOIN ProjectPlans PP ON PP.ProjectID = PCO.ProjectID'
      
        #9'LEFT OUTER JOIN ProjectPlanOverallStatus S ON S.ProjectID = SH.' +
        'ProjectID AND S.PCOID = SH.PCOID AND S.PlanID = PP.ID'
      #9'LEFT OUTER JOIN PCOProjectStatus SD ON SD.ID = S.PCOStatusID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID AS PlanContractAddendumID, P.Contr' +
        'actAddendumID, P.PlanID, P.PCOStatusID, P.ProjectID, S.Descripti' +
        'on AS PCOStatus, CancelledDate FROM ProjectPlansContractAddendum' +
        ' P LEFT OUTER JOIN PCOProjectStatus S ON S.ID = P.PCOStatusID) C' +
        'A ON CA.ContractAddendumID = SH.ContractAddendumID AND CA.Projec' +
        'tID = PCO.ProjectID AND CA.PlanID = PP.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID AS PlanApprovedDrawingsID, P.Appro' +
        'vedDrawingsID, P.PlanID, P.PCOStatusID, P.ProjectID, S.Descripti' +
        'on AS PCOStatus FROM ProjectPlansApprovedDrawings P LEFT OUTER J' +
        'OIN PCOProjectStatus S ON S.ID = P.PCOStatusID) AD ON AD.Approve' +
        'dDrawingsID = SH.ApprovedDrawingsID AND AD.ProjectID = PCO.Proje' +
        'ctID AND AD.PlanID = PP.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID AS PlanAPCSpecificationsID,P.APCSp' +
        'ecificationsID, P.PlanID, P.PCOStatusID, P.ProjectID, S.Descript' +
        'ion AS PCOStatus FROM ProjectPlansAPCSpecifications P LEFT OUTER' +
        ' JOIN PCOProjectStatus S ON S.ID = P.PCOStatusID) APC ON APC.APC' +
        'SpecificationsID = SH.APCSpecificationsID AND APC.ProjectID = PC' +
        'O.ProjectID AND APC.PlanID = PP.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID AS PlanOptionsPricingID, P.Options' +
        'PricingID, P.PlanID, P.PCOStatusID, P.ProjectID, S.Description A' +
        'S PCOStatus FROM ProjectPlansOptionsPricingProgram P LEFT OUTER ' +
        'JOIN PCOProjectStatus S ON S.ID = P.PCOStatusID) OP ON OP.Option' +
        'sPricingID = SH.OptionsPricingID AND OP.ProjectID = PCO.ProjectI' +
        'D AND OP.PlanID = PP.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID AS PlanBuyerOptionsProgramID, P.Bu' +
        'yerOptionsProgramID, P.PlanID, P.PCOStatusID, P.ProjectID, S.Des' +
        'cription AS PCOStatus FROM ProjectPlansBuyerOptionsProgram P LEF' +
        'T OUTER JOIN PCOProjectStatus S ON S.ID = P.PCOStatusID) BO ON B' +
        'O.BuyerOptionsProgramID = SH.BuyerOptionsProgramID AND BO.Projec' +
        'tID = PCO.ProjectID AND BO.PlanID = PP.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID AS PlanMasterCabinetFileID, P.Mast' +
        'erCabinetFileID, P.PlanID, P.PCOStatusID, P.ProjectID, S.Descrip' +
        'tion AS PCOStatus FROM ProjectPlansMasterCabinetFile P LEFT OUTE' +
        'R JOIN PCOProjectStatus S ON S.ID = P.PCOStatusID) MC ON MC.Mast' +
        'erCabinetFileID = SH.MasterCabinetFileID AND MC.ProjectID = PCO.' +
        'ProjectID AND MC.PlanID = PP.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID AS PlanMasterContractID, P.MasterC' +
        'ontractID, P.PlanID, P.PCOStatusID, P.ProjectID, S.Description A' +
        'S PCOStatus FROM ProjectPlansMasterContract P LEFT OUTER JOIN PC' +
        'OProjectStatus S ON S.ID = P.PCOStatusID) CT ON CT.MasterContrac' +
        'tID = SH.MasterContractID AND CT.ProjectID = PCO.ProjectID AND C' +
        'T.PlanID = PP.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID AS PlanFieldMeasureBooksID,P.Field' +
        'MeasureBooksID, P.PlanID, P.PCOStatusID, P.ProjectID, S.Descript' +
        'ion AS PCOStatus FROM ProjectPlansFieldMeasureBooks P LEFT OUTER' +
        ' JOIN PCOProjectStatus S ON S.ID = P.PCOStatusID) FM ON FM.Field' +
        'MeasureBooksID = SH.FieldMeasureBooksID AND FM.ProjectID = PCO.P' +
        'rojectID AND FM.PlanID = PP.ID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID AS PlanMerchandisingDrawingsID, P.' +
        'MerchandisingDrawingsID, P.PlanID, P.PCOStatusID, P.ProjectID, S' +
        '.Description AS PCOStatus FROM ProjectPlansMerchandisingDrawings' +
        ' P LEFT OUTER JOIN PCOProjectStatus S ON S.ID = P.PCOStatusID) M' +
        'R ON MR.MerchandisingDrawingsID = SH.MerchandisingDrawingsID AND' +
        ' MR.ProjectID = PCO.ProjectID AND MR.PlanID = PP.ID'
      'WHERE PCO.ID = :PCOID'
      #9'AND PCO.ProjectID = :ProjectID'
      '')
    Left = 152
    Top = 592
    ParamData = <
      item
        Name = 'PCOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsStatus: TDataSource
    DataSet = datStatus
    Left = 152
    Top = 648
  end
  object qryPCOStatus: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM PCOProjectStatus')
    Left = 904
    Top = 144
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 840
    Top = 88
    PixelsPerInch = 96
    object styPCOStatus: TcxStyle
    end
  end
  object datCategories: TFDQuery
    AfterOpen = datCategoriesAfterOpen
    AfterPost = datCategoriesAfterPost
    OnCalcFields = datCategoriesCalcFields
    CachedUpdates = True
    Connection = dmPCOs.conMPCS
    SQL.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @PCOID INT = :PCOID'
      ''
      'SELECT '
      #9'SH.ProjectID'
      #9',SH.PCOID'
      #9',PCO.PCONumber'
      #9',SH.ContractAddendumID'
      #9',SH.ContractAddendum AS ContractAddendumVersion'
      #9',PCA.ContractAddendumStatus'
      
        #9',SH.ContractAddendum +'#39' - '#39'+ ISNULL(PCA.ContractAddendumStatus,' +
        #39#39') AS ContractAddendumVersionStatus'
      #9',SH.OptionsPricingID'
      #9',SH.OptionsPricing AS OptionsPricingVersion'
      #9',POP.OptionsPricingStatus'
      
        #9',SH.OptionsPricing +'#39' - '#39'+ ISNULL(POP.OptionsPricingStatus,'#39#39') ' +
        'AS OptionsPricingVersionStatus'
      #9',SH.ApprovedDrawingsID'
      #9',SH.ApprovedDrawings AS ApprovedDrawingsVersion'
      #9',PAD.ApprovedDrawingsStatus'
      
        #9',SH.ApprovedDrawings +'#39' - '#39'+ ISNULL(PAD.ApprovedDrawingsStatus,' +
        #39#39') AS ApprovedDrawingsVersionStatus'
      #9',SH.MerchandisingDrawingsID'
      #9',SH.MerchandisingDrawings AS MerchandisingDrawingsVersion'
      #9',PMD.MerchandisingDrawingsStatus'
      
        #9',SH.MerchandisingDrawings +'#39' - '#39'+ ISNULL(PMD.MerchandisingDrawi' +
        'ngsStatus,'#39#39') AS MerchandisingDrawingsVersionStatus'
      #9',SH.APCSpecificationsID'
      #9',SH.APCSpecifications AS APCSpecificationsVersion'
      #9',PAP.APCSpecificationsStatus'
      
        #9',SH.APCSpecifications +'#39' - '#39'+ ISNULL(PAP.APCSpecificationsStatu' +
        's,'#39#39') AS APCSpecificationsVersionStatus'
      #9',SH.BuyerOptionsProgramID'
      #9',SH.BuyerOptionsProgram AS BuyerOptionsProgramVersion'
      #9',PBO.BuyerOptionsStatus'
      
        #9',SH.BuyerOptionsProgram +'#39' - '#39'+ ISNULL(PBO.BuyerOptionsStatus,'#39 +
        #39') AS BuyerOptionsVersionStatus'
      #9',SH.MasterCabinetFileID'
      #9',SH.MasterCabinetFile AS MasterCabinetFileVersion'
      #9',PMF.MasterCabinetFileStatus'
      
        #9',SH.MasterCabinetFile +'#39' - '#39'+ ISNULL(PMF.MasterCabinetFileStatu' +
        's,'#39#39') AS MasterCabinetFileVersionStatus'
      #9',SH.MasterContractID'
      #9',SH.MasterContract AS MasterContractVersion'
      #9',PMC.MasterContractStatus'
      
        #9',SH.MasterContract +'#39' - '#39'+ ISNULL(PMC.MasterContractStatus,'#39#39') ' +
        'AS MasterContractVersionStatus'
      #9',SH.FieldMeasureBooksID'
      #9',SH.FieldMeasureBooks AS FieldMeasureBooksVersion'
      #9',PFM.FieldMeasureBooksStatus'
      
        #9',SH.FieldMeasureBooks +'#39' - '#39'+ ISNULL(PFM.FieldMeasureBooksStatu' +
        's,'#39#39') AS FieldMeasureBooksVersionStatus'
      #9',PCO.Stage'#9
      'FROM PCOProjectStakeHolders SH'
      #9'INNER JOIN PCOs PCO ON PCO.ID = SH.PCOID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID, S.Description AS ContractAddendum' +
        'Status FROM ProjectContractAddendum P LEFT OUTER JOIN PCOProject' +
        'Status S ON P.PCOStatusID = S.ID) PCA ON PCA.ID = SH.ContractAdd' +
        'endumID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID, S.Description AS OptionsPricingSt' +
        'atus FROM ProjectOptionsPricingProgram P LEFT OUTER JOIN PCOProj' +
        'ectStatus S ON P.PCOStatusID = S.ID) POP ON POP.ID = SH.OptionsP' +
        'ricingID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID, S.Description AS ApprovedDrawings' +
        'Status FROM ProjectApprovedDrawings P LEFT OUTER JOIN PCOProject' +
        'Status S ON P.PCOStatusID = S.ID) PAD ON PAD.ID = SH.ApprovedDra' +
        'wingsID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID, S.Description AS MerchandisingDra' +
        'wingsStatus FROM ProjectMerchandisingDrawings P LEFT OUTER JOIN ' +
        'PCOProjectStatus S ON P.PCOStatusID = S.ID) PMD ON PMD.ID = SH.M' +
        'erchandisingDrawingsID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID, S.Description AS APCSpecification' +
        'sStatus FROM ProjectAPCSpecifications P LEFT OUTER JOIN PCOProje' +
        'ctStatus S ON P.PCOStatusID = S.ID) PAP ON PAP.ID = SH.APCSpecif' +
        'icationsID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID, S.Description AS BuyerOptionsStat' +
        'us FROM ProjectBuyerOptionsProgram P LEFT OUTER JOIN PCOProjectS' +
        'tatus S ON P.PCOStatusID = S.ID) PBO ON PBO.ID = SH.BuyerOptions' +
        'ProgramID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID, S.Description AS MasterCabinetFil' +
        'eStatus FROM ProjectMasterCabinetFile P LEFT OUTER JOIN PCOProje' +
        'ctStatus S ON P.PCOStatusID = S.ID) PMF ON PMF.ID = SH.MasterCab' +
        'inetFileID'
      
        #9'LEFT OUTER JOIN (SELECT P.ID, S.Description AS MasterContractSt' +
        'atus FROM ProjectMasterContract P LEFT OUTER JOIN PCOProjectStat' +
        'us S ON P.PCOStatusID = S.ID) PMC ON PMC.ID = SH.MasterContractI' +
        'D'
      
        #9'LEFT OUTER JOIN (SELECT P.ID, S.Description AS FieldMeasureBook' +
        'sStatus FROM ProjectFieldMeasureBooks P LEFT OUTER JOIN PCOProje' +
        'ctStatus S ON P.PCOStatusID = S.ID) PFM ON PFM.ID = SH.FieldMeas' +
        'ureBooksID'
      
        #9'LEFT OUTER JOIN (SELECT ID, JobNum, Part, ProjectID, PCProjectT' +
        'ypeID FROM PCJobData WHERE PCProjectTypeID = 1) JD ON JD.Project' +
        'ID = SH.ProjectID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = SH.ProjectID'
      'WHERE SH.ProjectID = @PROJECTID'
      #9'AND SH.PCOID = @PCOID')
    Left = 301
    Top = 538
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 403
      end
      item
        Name = 'PCOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 79
      end>
  end
  object dsCategories: TDataSource
    DataSet = datCategories
    Left = 301
    Top = 586
  end
  object qryVersions: TFDQuery
    Connection = dmPCOs.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    UpdateOptions.UpdateTableName = 'mpcs.dbo.PCOVersionStatus'
    SQL.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @PCOID INT = :PCOID'
      'SELECT *'
      'FROM '
      '(SELECT SH.ProjectID'
      #9',SH.PCOID'
      
        #9',CASE WHEN P.PCONumber <> 0 AND ISNULL(ContractAddendum,-1) <> ' +
        'ISNULL(LAG(ContractAddendum) OVER (ORDER BY SH.ProjectID, SH.PCO' +
        'ID),-1) THEN '#39'Yes'#39' ELSE '#39'No'#39' END AS ContractAddendumVersionStatu' +
        's'
      
        #9',CASE WHEN P.PCONumber <> 0 AND ISNULL(OptionsPricing,-1) <> IS' +
        'NULL(LAG(OptionsPricing) OVER (ORDER BY SH.ProjectID, SH.PCOID),' +
        '-1) THEN '#39'Yes'#39' ELSE '#39'No'#39' END AS OptionsPricingVersionStatus '
      
        #9',CASE WHEN P.PCONumber <> 0 AND ISNULL(ApprovedDrawings,-1) <> ' +
        'ISNULL(LAG(ApprovedDrawings) OVER (ORDER BY SH.ProjectID, SH.PCO' +
        'ID),-1) THEN '#39'Yes'#39' ELSE '#39'No'#39' END AS ApprovedDrawingsVersionStatu' +
        's '
      
        #9',CASE WHEN P.PCONumber <> 0 AND ISNULL(MerchandisingDrawings,-1' +
        ') <> ISNULL(LAG(MerchandisingDrawings) OVER (ORDER BY SH.Project' +
        'ID, SH.PCOID),-1) THEN '#39'Yes'#39' ELSE '#39'No'#39' END AS MerchandisingDrawi' +
        'ngsVersionStatus '
      
        #9',CASE WHEN P.PCONumber <> 0 AND ISNULL(APCSpecifications,-1) <>' +
        ' ISNULL(LAG(APCSpecifications) OVER (ORDER BY SH.ProjectID, SH.P' +
        'COID),-1) THEN '#39'Yes'#39' ELSE '#39'No'#39' END AS APCSpecificationsVersionSt' +
        'atus'
      
        #9',CASE WHEN P.PCONumber <> 0 AND ISNULL(BuyerOptionsProgram,-1) ' +
        '<> ISNULL(LAG(BuyerOptionsProgram) OVER (ORDER BY SH.ProjectID, ' +
        'SH.PCOID),-1) THEN '#39'Yes'#39' ELSE '#39'No'#39' END AS BuyerOptionsVersionSta' +
        'tus '
      
        #9',CASE WHEN P.PCONumber <> 0 AND ISNULL(MasterCabinetFile,-1) <>' +
        ' ISNULL(LAG(MasterCabinetFile) OVER (ORDER BY SH.ProjectID, SH.P' +
        'COID),-1) THEN '#39'Yes'#39' ELSE '#39'No'#39' END AS MasterCabinetFileVersionSt' +
        'atus '
      
        #9',CASE WHEN P.PCONumber <> 0 AND ISNULL(MasterContract,-1) <> IS' +
        'NULL(LAG(MasterContract) OVER (ORDER BY SH.ProjectID, SH.PCOID),' +
        '-1) THEN '#39'Yes'#39' ELSE '#39'No'#39' END AS MasterContractVersionStatus '
      
        #9',CASE WHEN P.PCONumber <> 0 AND ISNULL(FieldMeasureBooks,-1) <>' +
        ' ISNULL(LAG(FieldMeasureBooks) OVER (ORDER BY SH.ProjectID, SH.P' +
        'COID),-1) THEN '#39'Yes'#39' ELSE '#39'No'#39' END AS FieldMeasureBooksVersionSt' +
        'atus '
      'FROM PCOProjectStakeHolders SH'
      #9'INNER JOIN PCOS P ON P.ID = SH.PCOID'
      'WHERE SH.ProjectID = @PROJECTID) S'
      'WHERE PCOID = @PCOID '#9
      '')
    Left = 565
    Top = 546
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 403
      end
      item
        Name = 'PCOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 107
      end>
  end
  object dsVersions: TDataSource
    DataSet = qryVersions
    Left = 597
    Top = 546
  end
  object insStakeHolder: TFDCommand
    Connection = dmPCOs.conMPCS
    CommandText.Strings = (
      ''
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @PCOID INT = :PCOID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      ''
      'DECLARE @PREVIOUSPCOID INT'
      ''
      'DECLARE @CONTRACTADDEMDUMYN VARCHAR(3) = :ContractAddendumYN'
      #9#9',@CONTRACTADDEMDUMID INT'
      #9#9',@CONTRACTADDEMDUM VARCHAR(20)'
      #9#9',@CONTRACTADDEMDUMNOTES VARCHAR(500)'
      ''
      'DECLARE @OPTIONSPRICINGYN VARCHAR(3) = :OptionsPricingYN'
      #9#9',@OPTIONSPRICINGID INT'
      #9#9',@OPTIONSPRICING VARCHAR(20)'
      #9#9',@OPTIONSPRICINGNOTES VARCHAR(500)'
      ''
      'DECLARE @APPROVEDDRAWINGSYN VARCHAR(3) = :ApprovedDrawingsYN'
      #9#9',@APPROVEDDRAWINGSID INT'
      #9#9',@APPROVEDDRAWINGS VARCHAR(20)'
      #9#9',@APPROVEDDRAWINGSNOTES VARCHAR(500)'
      ''
      
        'DECLARE @MERCHANDISINGDRAWINGSYN VARCHAR(3) = :MerchandisingDraw' +
        'ingsYN'
      #9#9',@MERCHANDISINGDRAWINGSID INT'
      #9#9',@MERCHANDISINGDRAWINGS VARCHAR(20)'
      #9#9',@MERCHANDISINGDRAWINGSNOTES VARCHAR(500)'
      ''
      'DECLARE @APCSPECIFICATIONSYN VARCHAR(3) = :APCspecificationsYN'
      #9#9',@APCSPECIFICATIONSID INT'
      #9#9',@APCSPECIFICATIONS VARCHAR(20)'
      #9#9',@APCSPECIFICATIONSNOTES VARCHAR(500)'
      ''
      'DECLARE @BUYEROPTIONSYN VARCHAR(3) = :BuyerOptionsProgramYN'
      #9#9',@BUYEROPTIONSID INT'
      #9#9',@BUYEROPTIONS VARCHAR(20)'
      #9#9',@BUYEROPTIONSNOTES VARCHAR(500)'
      ''
      'DECLARE @MASTERCABINETFILEYN VARCHAR(3) = :MasterCabinetFileYN'
      #9#9',@MASTERCABINETFILEID INT'
      #9#9',@MASTERCABINETFILE VARCHAR(20)'
      #9#9',@MASTERCABINETFILENOTES VARCHAR(500)'
      ''
      'DECLARE @MASTERCONTRACTYN VARCHAR(3) = :MasterContractYN'
      #9#9',@MASTERCONTRACTID INT'
      #9#9',@MASTERCONTRACT VARCHAR(20)'
      #9#9',@MASTERCONTRACTNOTES VARCHAR(500)'
      ''
      'DECLARE @FIELDMEASUREBOOKSYN VARCHAR(3) = :FieldMeasureBooksYN'
      #9#9',@FIELDMEASUREBOOKSID INT'
      #9#9',@FIELDMEASUREBOOKS VARCHAR(20)'
      #9#9',@FIELDMEASUREBOOKSNOTES VARCHAR(500)'
      ''
      'IF @CONTRACTADDEMDUMYN = '#39'Yes'#39
      'BEGIN'
      ''
      
        #9'SET @CONTRACTADDEMDUM = CAST((SELECT (ISNULL(MAX([Addendum]),-1' +
        ')+1) AS MaxAddendum FROM ProjectContractAddendum WHERE ProjectID' +
        ' = @PROJECTID) AS VARCHAR(20))'
      ''
      
        #9'INSERT INTO ProjectContractAddendum (ProjectID, LoggedBy, Logge' +
        'dDate, [Addendum]) '
      #9'VALUES (@PROJECTID, @USERID, GETDATE(), @CONTRACTADDEMDUM)'
      ''
      #9'SET @CONTRACTADDEMDUMID = @@IDENTITY'
      ''
      #9'DECLARE @LASTCONTRACTADDEMDUMID INT '
      
        #9'SELECT @LASTCONTRACTADDEMDUMID = MAX(ContractAddendumID) FROM P' +
        'rojectPlansContractAddendum WHERE ProjectID = @PROJECTID'
      ''
      #9';WITH plans AS ('
      #9#9'SELECT '
      #9#9#9'PPA.ProjectID'
      #9#9#9',PPA.PlanID'
      #9#9#9',@CONTRACTADDEMDUMID AS ContractAddendumID'
      #9#9#9',@CONTRACTADDEMDUM AS Addendum'
      #9#9#9',PPA.OCIPAmount'
      #9#9'FROM ProjectPlansContractAddendum PPA'
      
        #9#9#9'LEFT OUTER JOIN ProjectContractAddendum PA ON PA.ProjectID = ' +
        'PPA.ProjectID AND PA.ID = PPA.ContractAddendumID'
      #9#9#9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PPA.PlanID'
      
        #9#9'WHERE PPA.ProjectID = @PROJECTID AND PPA.ContractAddendumID = ' +
        '@LASTCONTRACTADDEMDUMID  AND PP.DiscontinuedDate IS NULL'
      #9#9')'
      ''
      #9' MERGE ProjectPlansContractAddendum su'
      #9' USING plans sa'
      
        #9#9'ON su.ProjectID = sa.ProjectID AND su.PlanID = sa.PlanID AND s' +
        'u.ContractAddendumID = sa.ContractAddendumID'
      ''
      #9' WHEN NOT MATCHED BY TARGET THEN'
      
        #9#9'INSERT (ProjectID, PlanID, Addendum, ContractAddendumID, OCIPA' +
        'mount, LoggedBy, LoggedDate)'
      
        #9#9'VALUES (sa.ProjectID, sa.PlanID, sa.Addendum, sa.ContractAdden' +
        'dumID, OCIPAmount, @USERID, GETDATE());'
      #9'SET @CONTRACTADDEMDUMNOTES = '#39'New PCO / New Addendum'#39
      'END'
      'ELSE'
      'BEGIN'
      #9';WITH PrevSH AS '
      #9#9'(SELECT SH.ProjectID'
      #9#9#9',LAG(PCOID, 1) OVER (ORDER BY PCOID) AS PreviousPCOID'
      
        #9#9#9',LAG(ContractAddendum, 1) OVER (ORDER BY PCOID) AS PreviousCo' +
        'ntractAddendum'
      
        #9#9#9',LAG(ContractAddendumID, 1) OVER (ORDER BY PCOID) AS Previous' +
        'ContractAddendumID'
      #9#9'FROM PCOProjectStakeHolders SH'
      #9#9'WHERE SH.ProjectID = @PROJECTID)'
      ''
      #9'SELECT @PREVIOUSPCOID = PreviousPCOID'
      #9#9',@CONTRACTADDEMDUM = PreviousContractAddendum'
      #9#9',@CONTRACTADDEMDUMID = PreviousContractAddendumID'
      #9'FROM PrevSH'
      #9'WHERE PreviousPCOID IS NOT NULL;'#9
      ''
      #9'SET @CONTRACTADDEMDUMNOTES = '#39'New PCO/No Version Change'#39' '
      'END'
      ''
      'IF @OPTIONSPRICINGYN = '#39'Yes'#39
      'BEGIN'
      
        #9'SET @OPTIONSPRICING = CAST((SELECT (ISNULL(MAX([Version]),-1)+1' +
        ') AS MaxAddendum FROM ProjectOptionsPricingProgram WHERE Project' +
        'ID = @PROJECTID) AS VARCHAR(20))'
      ''
      
        #9'INSERT INTO ProjectOptionsPricingProgram (ProjectID, LoggedBy, ' +
        'LoggedDate, [Version]) '
      #9'VALUES (@PROJECTID, @USERID, GETDATE(), @OPTIONSPRICING)'
      ''
      #9'SET @OPTIONSPRICINGID = @@IDENTITY'
      ''
      #9'DECLARE @LASTOPTIONSPRICINGID INT'
      
        #9'SELECT @LASTOPTIONSPRICINGID = MAX(OptionsPricingID) FROM Proje' +
        'ctPlansOptionsPricingProgram WHERE ProjectID = @PROJECTID'
      ''
      #9';WITH plans AS ('
      #9#9'SELECT '
      #9#9#9'PPA.ProjectID'
      #9#9#9',PPA.PlanID'
      #9#9#9',@OPTIONSPRICINGID AS OptionsPricingID'
      #9#9'FROM ProjectPlansOptionsPricingProgram PPA'
      
        #9#9#9'LEFT OUTER JOIN ProjectOptionsPricingProgram PA ON PA.Project' +
        'ID = PPA.ProjectID AND PA.ID = PPA.OptionsPricingID'
      #9#9#9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PPA.PlanID'
      
        #9#9'WHERE PPA.ProjectID = @PROJECTID AND PPA.OptionsPricingID = @L' +
        'ASTOPTIONSPRICINGID AND PP.DiscontinuedDate IS NULL'
      #9#9')'
      ''
      #9' MERGE ProjectPlansOptionsPricingProgram su'
      #9' USING plans sa'
      
        #9#9'ON su.ProjectID = sa.ProjectID AND su.PlanID = sa.PlanID AND s' +
        'u.OptionsPricingID = sa.OptionsPricingID'
      ''
      #9' WHEN NOT MATCHED BY TARGET THEN'
      
        #9#9'INSERT (ProjectID, PlanID, OptionsPricingID, LoggedBy, LoggedD' +
        'ate)'
      
        #9#9'VALUES (sa.ProjectID, sa.PlanID, sa.OptionsPricingID, @USERID,' +
        ' GETDATE());'
      ''
      #9'SET @OPTIONSPRICINGNOTES = '#39'New PCO / New Version'#39
      'END'
      'ELSE'
      'BEGIN'
      #9';WITH PrevSH AS '
      #9#9'(SELECT SH.ProjectID'
      #9#9#9',LAG(PCOID, 1) OVER (ORDER BY PCOID) AS PreviousPCOID'
      
        #9#9#9',LAG(OptionsPricing, 1) OVER (ORDER BY PCOID) AS PreviousOpti' +
        'onsPricing'
      
        #9#9#9',LAG(OptionsPricingID, 1) OVER (ORDER BY PCOID) AS PreviousOp' +
        'tionsPricingID'
      #9#9'FROM PCOProjectStakeHolders SH'
      #9#9'WHERE SH.ProjectID = @PROJECTID)'
      ''
      #9'SELECT @PREVIOUSPCOID = PreviousPCOID'
      #9#9',@OPTIONSPRICING = PreviousOptionsPricing'
      #9#9',@OPTIONSPRICINGID = PreviousOptionsPricingID'
      #9'FROM PrevSH'
      #9'WHERE PreviousPCOID IS NOT NULL;'#9
      ''
      #9'SET @OPTIONSPRICINGNOTES = '#39'New PCO/No Version Change'#39' '
      'END'
      ''
      'IF @APPROVEDDRAWINGSYN = '#39'Yes'#39
      'BEGIN'
      ''
      
        #9'SET @APPROVEDDRAWINGS = CAST((SELECT (ISNULL(MAX([Version]),-1)' +
        '+1) AS MaxVersion FROM ProjectApprovedDrawings WHERE ProjectID =' +
        ' @PROJECTID) AS VARCHAR(20))'
      ''
      
        #9'INSERT INTO ProjectApprovedDrawings (ProjectID, LoggedBy, Logge' +
        'dDate, [Version]) '
      #9'VALUES (@PROJECTID, @USERID, GETDATE(), @APPROVEDDRAWINGS)'
      ''
      #9'SET @APPROVEDDRAWINGSID = @@IDENTITY'
      ''
      #9'DECLARE @LASTAPPROVEDDRAWINGSID INT'
      
        #9'SELECT @LASTAPPROVEDDRAWINGSID = MAX(ApprovedDrawingsID) FROM P' +
        'rojectPlansApprovedDrawings WHERE ProjectID = @PROJECTID'
      ''
      #9';WITH plans AS ('
      #9#9'SELECT '
      #9#9#9'PPA.ProjectID'
      #9#9#9',PPA.PlanID'
      #9#9#9',@APPROVEDDRAWINGSID AS ApprovedDrawingsID'
      #9#9#9',@APPROVEDDRAWINGS AS [Version]'
      #9#9'FROM ProjectPlansApprovedDrawings PPA'
      
        #9#9#9'LEFT OUTER JOIN ProjectApprovedDrawings PA ON PA.ProjectID = ' +
        'PPA.ProjectID AND PA.ID = PPA.ApprovedDrawingsID'
      #9#9#9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PPA.PlanID'
      
        #9#9'WHERE PPA.ProjectID = @PROJECTID AND PPA.ApprovedDrawingsID = ' +
        '@LASTAPPROVEDDRAWINGSID  AND PP.DiscontinuedDate IS NULL'
      #9#9')'
      ''
      #9' MERGE ProjectPlansApprovedDrawings su'
      #9' USING plans sa'
      
        #9#9'ON su.ProjectID = sa.ProjectID AND su.PlanID = sa.PlanID AND s' +
        'u.ApprovedDrawingsID = sa.ApprovedDrawingsID'
      ''
      #9' WHEN NOT MATCHED BY TARGET THEN'
      
        #9#9'INSERT (ProjectID, PlanID, ApprovedDrawingsID, LoggedBy, Logge' +
        'dDate)'
      
        #9#9'VALUES (sa.ProjectID, sa.PlanID, sa.ApprovedDrawingsID, @USERI' +
        'D, GETDATE());'
      ''
      #9'SET @APPROVEDDRAWINGSNOTES = '#39'New PCO / New Version'#39
      'END'
      'ELSE'
      'BEGIN'
      #9';WITH PrevSH AS '
      #9#9'(SELECT SH.ProjectID'
      #9#9#9',LAG(PCOID, 1) OVER (ORDER BY PCOID) AS PreviousPCOID'
      
        #9#9#9',LAG(ApprovedDrawings, 1) OVER (ORDER BY PCOID) AS PreviousAp' +
        'provedDrawings'
      
        #9#9#9',LAG(ApprovedDrawingsID, 1) OVER (ORDER BY PCOID) AS Previous' +
        'ApprovedDrawingsID'
      #9#9'FROM PCOProjectStakeHolders SH'
      #9#9'WHERE SH.ProjectID = @PROJECTID)'
      ''
      #9'SELECT @PREVIOUSPCOID = PreviousPCOID'
      #9#9',@APPROVEDDRAWINGS = PreviousApprovedDrawings'
      #9#9',@APPROVEDDRAWINGSID = PreviousApprovedDrawingsID'
      #9'FROM PrevSH'
      #9'WHERE PreviousPCOID IS NOT NULL;'#9
      ''
      #9'SET @APPROVEDDRAWINGSNOTES = '#39'New PCO/No Version Change'#39' '
      'END'
      ''
      'IF @MERCHANDISINGDRAWINGSYN = '#39'Yes'#39
      'BEGIN'
      
        #9'SET @MERCHANDISINGDRAWINGS = CAST((SELECT (ISNULL(MAX([Version]' +
        '),-1)+1) AS MaxVersion FROM ProjectMerchandisingDrawings WHERE P' +
        'rojectID = @PROJECTID) AS VARCHAR(20))'
      ''
      
        #9'INSERT INTO ProjectMerchandisingDrawings (ProjectID, LoggedBy, ' +
        'LoggedDate, [Version]) '
      #9'VALUES (@PROJECTID, @USERID, GETDATE(), @MERCHANDISINGDRAWINGS)'
      ''
      #9'SET @MERCHANDISINGDRAWINGSID = @@IDENTITY'
      ''
      #9'DECLARE @LASTMERCHANDISINGDRAWINGSID INT '
      
        #9'SELECT @LASTMERCHANDISINGDRAWINGSID = MAX(MerchandisingDrawings' +
        'ID) FROM ProjectPlansMerchandisingDrawings WHERE ProjectID = @PR' +
        'OJECTID'
      ''
      #9';WITH plans AS ('
      #9#9'SELECT '
      #9#9#9'PPA.ProjectID'
      #9#9#9',PPA.PlanID'
      #9#9#9',@MERCHANDISINGDRAWINGSID AS MerchandisingDrawingsID'
      #9#9#9',@MERCHANDISINGDRAWINGS AS [Version]'
      #9#9'FROM ProjectPlansMerchandisingDrawings PPA'
      
        #9#9#9'LEFT OUTER JOIN ProjectMerchandisingDrawings PA ON PA.Project' +
        'ID = PPA.ProjectID AND PA.ID = PPA.MerchandisingDrawingsID'
      #9#9#9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PPA.PlanID'
      
        #9#9'WHERE PPA.ProjectID = @PROJECTID AND PPA.MerchandisingDrawings' +
        'ID = @LASTMERCHANDISINGDRAWINGSID  AND PP.DiscontinuedDate IS NU' +
        'LL'
      #9#9')'
      ''
      #9' MERGE ProjectPlansMerchandisingDrawings su'
      #9' USING plans sa'
      
        #9#9'ON su.ProjectID = sa.ProjectID AND su.PlanID = sa.PlanID AND s' +
        'u.MerchandisingDrawingsID = sa.MerchandisingDrawingsID'
      ''
      #9' WHEN NOT MATCHED BY TARGET THEN'
      
        #9#9'INSERT (ProjectID, PlanID, MerchandisingDrawingsID, LoggedBy, ' +
        'LoggedDate)'
      
        #9#9'VALUES (sa.ProjectID, sa.PlanID, sa.MerchandisingDrawingsID, @' +
        'USERID, GETDATE());'
      ''
      #9'SET @MERCHANDISINGDRAWINGSNOTES = '#39'New PCO/New Version Change'#39' '
      'END'
      'ELSE'
      'BEGIN'
      #9';WITH PrevSH AS '
      #9#9'(SELECT SH.ProjectID'
      #9#9#9',LAG(PCOID, 1) OVER (ORDER BY PCOID) AS PreviousPCOID'
      
        #9#9#9',LAG(MerchandisingDrawings, 1) OVER (ORDER BY PCOID) AS Previ' +
        'ousMerchandisingDrawings'
      
        #9#9#9',LAG(MerchandisingDrawingsID, 1) OVER (ORDER BY PCOID) AS Pre' +
        'viousMerchandisingDrawingsID'
      #9#9'FROM PCOProjectStakeHolders SH'
      #9#9'WHERE SH.ProjectID = @PROJECTID)'
      ''
      #9'SELECT @PREVIOUSPCOID = PreviousPCOID'
      #9#9',@MERCHANDISINGDRAWINGS = PreviousMerchandisingDrawings'
      #9#9',@MERCHANDISINGDRAWINGSID = PreviousMerchandisingDrawingsID'
      #9'FROM PrevSH'
      #9'WHERE PreviousPCOID IS NOT NULL;'#9
      ''
      #9'SET @MERCHANDISINGDRAWINGSNOTES = '#39'New PCO/No Version Change'#39' '
      'END'
      ''
      'IF @APCSPECIFICATIONSYN = '#39'Yes'#39
      'BEGIN'
      ''
      
        #9'SET @APCSPECIFICATIONS = CAST((SELECT (ISNULL(MAX([Revision]),-' +
        '1)+1) AS MaxVersion FROM ProjectAPCSpecifications WHERE ProjectI' +
        'D = @PROJECTID) AS VARCHAR(20))'
      ''
      
        #9'INSERT INTO ProjectAPCSpecifications (ProjectID, LoggedBy, Logg' +
        'edDate, [Revision]) '
      #9'VALUES (@PROJECTID, @USERID, GETDATE(), @APCSPECIFICATIONS)'
      ''
      #9'SET @APCSPECIFICATIONSID = @@IDENTITY'
      ''
      #9'DECLARE @LASTAPCSPECIFICATIONSID INT'
      
        #9'SELECT @LASTAPCSPECIFICATIONSID = MAX(APCSpecificationsID) FROM' +
        ' ProjectPlansAPCSpecifications WHERE ProjectID = @PROJECTID'
      ''
      #9';WITH plans AS ('
      #9#9'SELECT '
      #9#9#9'PPA.ProjectID'
      #9#9#9',PPA.PlanID'
      #9#9#9',@APCSPECIFICATIONSID AS APCSpecificationsID'
      #9#9'FROM ProjectPlansAPCSpecifications PPA'
      
        #9#9#9'LEFT OUTER JOIN ProjectAPCSpecifications PA ON PA.ProjectID =' +
        ' PPA.ProjectID AND PA.ID = PPA.APCSpecificationsID'
      #9#9#9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PPA.PlanID'
      
        #9#9'WHERE PPA.ProjectID = @PROJECTID AND PPA.APCSpecificationsID =' +
        ' @LASTAPCSPECIFICATIONSID  AND PP.DiscontinuedDate IS NULL'
      #9#9')'
      ''
      #9' MERGE ProjectPlansAPCSpecifications su'
      #9' USING plans sa'
      
        #9#9'ON su.ProjectID = sa.ProjectID AND su.PlanID = sa.PlanID AND s' +
        'u.APCSpecificationsID = sa.APCSpecificationsID'
      ''
      #9' WHEN NOT MATCHED BY TARGET THEN'
      
        #9#9'INSERT (ProjectID, PlanID, APCSpecificationsID, LoggedBy, Logg' +
        'edDate)'
      
        #9#9'VALUES (sa.ProjectID, sa.PlanID, sa.APCSpecificationsID, @USER' +
        'ID, GETDATE());'
      ''
      #9'SET @APCSPECIFICATIONSNOTES = '#39'New PCO/New Version'#39' '
      'END'
      'ELSE'
      'BEGIN'
      #9';WITH PrevSH AS '
      #9#9'(SELECT SH.ProjectID'
      #9#9#9',LAG(PCOID, 1) OVER (ORDER BY PCOID) AS PreviousPCOID'
      
        #9#9#9',LAG(APCSpecifications, 1) OVER (ORDER BY PCOID) AS APCSpecif' +
        'ications'
      
        #9#9#9',LAG(APCSpecificationsID, 1) OVER (ORDER BY PCOID) AS APCSpec' +
        'ificationsID'
      #9#9'FROM PCOProjectStakeHolders SH'
      #9#9'WHERE SH.ProjectID = @PROJECTID)'
      ''
      #9'SELECT @PREVIOUSPCOID = PreviousPCOID'
      #9#9',@APCSPECIFICATIONS = APCSpecifications'
      #9#9',@APCSPECIFICATIONSID = APCSpecificationsID'
      #9'FROM PrevSH'
      #9'WHERE PreviousPCOID IS NOT NULL;'#9
      ''
      #9'SET @APCSPECIFICATIONSNOTES = '#39'New PCO/No Version Change'#39' '
      'END'
      ''
      'IF @BUYEROPTIONSYN = '#39'Yes'#39
      'BEGIN'
      
        #9'SET @BUYEROPTIONS = CAST((SELECT (ISNULL(MAX([Revision]),-1)+1)' +
        ' AS MaxVersion FROM ProjectBuyerOptionsProgram WHERE ProjectID =' +
        ' @PROJECTID) AS VARCHAR(20))'
      ''
      
        #9'INSERT INTO ProjectBuyerOptionsProgram (ProjectID, LoggedBy, Lo' +
        'ggedDate, [Revision]) '
      #9'VALUES (@PROJECTID, @USERID, GETDATE(), @BUYEROPTIONS)'
      ''
      #9'SET @BUYEROPTIONSID = @@IDENTITY'
      ''
      #9'DECLARE @LASTBUYEROPTIONSID INT'
      
        #9'SELECT @LASTBUYEROPTIONSID = MAX(BuyerOptionsProgramID) FROM Pr' +
        'ojectPlansBuyerOptionsProgram WHERE ProjectID = @PROJECTID'
      ''
      #9';WITH plans AS ('
      #9#9'SELECT '
      #9#9#9'PPA.ProjectID'
      #9#9#9',PPA.PlanID'
      #9#9#9',@BUYEROPTIONSID AS BuyerOptionsProgramID'
      #9#9'FROM ProjectPlansBuyerOptionsProgram PPA'
      
        #9#9#9'LEFT OUTER JOIN ProjectBuyerOptionsProgram PA ON PA.ProjectID' +
        ' = PPA.ProjectID AND PA.ID = PPA.BuyerOptionsProgramID'
      #9#9#9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PPA.PlanID'
      
        #9#9'WHERE PPA.ProjectID = @PROJECTID AND PPA.BuyerOptionsProgramID' +
        ' = @LASTBUYEROPTIONSID  AND PP.DiscontinuedDate IS NULL'
      #9#9')'
      ''
      #9' MERGE ProjectPlansBuyerOptionsProgram su'
      #9' USING plans sa'
      
        #9#9'ON su.ProjectID = sa.ProjectID AND su.PlanID = sa.PlanID AND s' +
        'u.BuyerOptionsProgramID = sa.BuyerOptionsProgramID'
      ''
      #9' WHEN NOT MATCHED BY TARGET THEN'
      
        #9#9'INSERT (ProjectID, PlanID, BuyerOptionsProgramID, LoggedBy, Lo' +
        'ggedDate)'
      
        #9#9'VALUES (sa.ProjectID, sa.PlanID, sa.BuyerOptionsProgramID, @US' +
        'ERID, GETDATE());'
      ''
      #9'SET @APCSPECIFICATIONSNOTES = '#39'New PCO/New Revision Change'#39' '
      'END'
      'ELSE'
      'BEGIN'
      #9';WITH PrevSH AS '
      #9#9'(SELECT SH.ProjectID'
      #9#9#9',LAG(PCOID, 1) OVER (ORDER BY PCOID) AS PreviousPCOID'
      
        #9#9#9',LAG(BuyerOptionsProgram, 1) OVER (ORDER BY PCOID) AS BuyerOp' +
        'tionsProgram'
      
        #9#9#9',LAG(BuyerOptionsProgramID, 1) OVER (ORDER BY PCOID) AS Buyer' +
        'OptionsProgramID'
      #9#9'FROM PCOProjectStakeHolders SH'
      #9#9'WHERE SH.ProjectID = @PROJECTID)'
      ''
      #9'SELECT @PREVIOUSPCOID = PreviousPCOID'
      #9#9',@BUYEROPTIONS = BuyerOptionsProgram'
      #9#9',@BUYEROPTIONSID = BuyerOptionsProgramID'
      #9'FROM PrevSH'
      #9'WHERE PreviousPCOID IS NOT NULL;'#9
      ''
      #9'SET @BUYEROPTIONSNOTES = '#39'New PCO/No Version Change'#39' '
      'END'
      ''
      'IF @MASTERCABINETFILEYN = '#39'Yes'#39
      'BEGIN'
      
        #9'SET @MASTERCABINETFILE = CAST((SELECT (ISNULL(MAX([Version]),-1' +
        ')+1) AS MaxVersion FROM ProjectMasterCabinetFile WHERE ProjectID' +
        ' = @PROJECTID) AS VARCHAR(20))'
      ''
      
        #9'INSERT INTO ProjectMasterCabinetFile (ProjectID, LoggedBy, Logg' +
        'edDate, [Version]) '
      #9'VALUES (@PROJECTID, @USERID, GETDATE(), @MASTERCABINETFILE)'
      ''
      #9'SET @MASTERCABINETFILEID = @@IDENTITY'
      ''
      #9'DECLARE @LASTMASTERCABINETFILEID INT'
      
        #9'SELECT @LASTMASTERCABINETFILEID = MAX(MasterCabinetFileID) FROM' +
        ' ProjectPlansMasterCabinetFile WHERE ProjectID = @PROJECTID'
      ''
      #9';WITH plans AS ('
      #9#9'SELECT '
      #9#9#9'PPA.ProjectID'
      #9#9#9',PPA.PlanID'
      #9#9#9',@MASTERCABINETFILEID AS MasterCabinetFileID'
      #9#9'FROM ProjectPlansMasterCabinetFile PPA'
      
        #9#9#9'LEFT OUTER JOIN ProjectMasterCabinetFile PA ON PA.ProjectID =' +
        ' PPA.ProjectID AND PA.ID = PPA.MasterCabinetFileID'
      #9#9#9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PPA.PlanID'
      
        #9#9'WHERE PPA.ProjectID = @PROJECTID AND PPA.MasterCabinetFileID =' +
        ' @LASTMASTERCABINETFILEID  AND PP.DiscontinuedDate IS NULL'
      #9#9')'
      ''
      #9' MERGE ProjectPlansMasterCabinetFile su'
      #9' USING plans sa'
      
        #9#9'ON su.ProjectID = sa.ProjectID AND su.PlanID = sa.PlanID AND s' +
        'u.MasterCabinetFileID = sa.MasterCabinetFileID'
      ''
      #9' WHEN NOT MATCHED BY TARGET THEN'
      
        #9#9'INSERT (ProjectID, PlanID, MasterCabinetFileID, LoggedBy, Logg' +
        'edDate)'
      
        #9#9'VALUES (sa.ProjectID, sa.PlanID, sa.MasterCabinetFileID, @USER' +
        'ID, GETDATE());'
      ''
      #9'SET @MASTERCABINETFILENOTES= '#39'New PCO/New Version'#39' '
      'END'
      'ELSE'
      'BEGIN'
      #9';WITH PrevSH AS '
      #9#9'(SELECT SH.ProjectID'
      #9#9#9',LAG(PCOID, 1) OVER (ORDER BY PCOID) AS PreviousPCOID'
      
        #9#9#9',LAG(MasterContract, 1) OVER (ORDER BY PCOID) AS MasterCabine' +
        'tFile'
      
        #9#9#9',LAG(MasterContractID, 1) OVER (ORDER BY PCOID) AS MasterCabi' +
        'netFileID'
      #9#9'FROM PCOProjectStakeHolders SH'
      #9#9'WHERE SH.ProjectID = @PROJECTID)'
      ''
      #9'SELECT @PREVIOUSPCOID = PreviousPCOID'
      #9#9',@MASTERCABINETFILE = MasterCabinetFile'
      #9#9',@MASTERCABINETFILEID = MasterCabinetFileID'
      #9'FROM PrevSH'
      #9'WHERE PreviousPCOID IS NOT NULL;'#9
      ''
      #9'SET @MASTERCABINETFILENOTES = '#39'New PCO/No Version Change'#39' '
      'END'
      ''
      'IF @MASTERCONTRACTYN = '#39'Yes'#39
      'BEGIN'
      
        #9'SET @MASTERCONTRACT = CAST((SELECT (ISNULL(MAX([Revision]),-1)+' +
        '1) AS MaxVersion FROM ProjectMasterContract WHERE ProjectID = @P' +
        'ROJECTID) AS VARCHAR(20))'
      ''
      
        #9'INSERT INTO ProjectMasterContract (ProjectID, LoggedBy, LoggedD' +
        'ate, [Revision]) '
      #9'VALUES (@PROJECTID, @USERID, GETDATE(), @MASTERCONTRACT)'
      ''
      #9'SET @MASTERCONTRACTID = @@IDENTITY'
      ''
      #9'DECLARE @LASTMASTERCONTRACTID INT'
      
        #9'SELECT @LASTMASTERCONTRACTID = MAX(MasterContractID) FROM Proje' +
        'ctPlansMasterContract WHERE ProjectID = @PROJECTID'
      ''
      #9';WITH plans AS ('
      #9#9'SELECT '
      #9#9#9'PPA.ProjectID'
      #9#9#9',PPA.PlanID'
      #9#9#9',@MASTERCONTRACTID AS MasterContractID'
      #9#9'FROM ProjectPlansMasterContract PPA'
      
        #9#9#9'LEFT OUTER JOIN ProjectMasterContract PA ON PA.ProjectID = PP' +
        'A.ProjectID AND PA.ID = PPA.MasterContractID'
      #9#9#9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PPA.PlanID'
      
        #9#9'WHERE PPA.ProjectID = @PROJECTID AND PPA.MasterContractID = @L' +
        'ASTMASTERCONTRACTID  AND PP.DiscontinuedDate IS NULL'
      #9#9')'
      ''
      #9' MERGE ProjectPlansMasterContract su'
      #9' USING plans sa'
      
        #9#9'ON su.ProjectID = sa.ProjectID AND su.PlanID = sa.PlanID AND s' +
        'u.MasterContractID = sa.MasterContractID'
      ''
      #9' WHEN NOT MATCHED BY TARGET THEN'
      
        #9#9'INSERT (ProjectID, PlanID, MasterContractID, LoggedBy, LoggedD' +
        'ate)'
      
        #9#9'VALUES (sa.ProjectID, sa.PlanID, sa.MasterContractID, @USERID,' +
        ' GETDATE());'
      ''
      #9'SET @APCSPECIFICATIONSNOTES = '#39'New PCO/New Revision Change'#39' '
      'END'
      'ELSE'
      'BEGIN'
      #9';WITH PrevSH AS '
      #9#9'(SELECT SH.ProjectID'
      #9#9#9',LAG(PCOID, 1) OVER (ORDER BY PCOID) AS PreviousPCOID'
      
        #9#9#9',LAG(MasterContract, 1) OVER (ORDER BY PCOID) AS MasterContra' +
        'ct'
      
        #9#9#9',LAG(MasterContractID, 1) OVER (ORDER BY PCOID) AS MasterCont' +
        'ractID'
      #9#9'FROM PCOProjectStakeHolders SH'
      #9#9'WHERE SH.ProjectID = @PROJECTID)'
      ''
      #9'SELECT @PREVIOUSPCOID = PreviousPCOID'
      #9#9',@MASTERCONTRACT = MasterContract'
      #9#9',@MASTERCONTRACTID = MasterContractID'
      #9'FROM PrevSH'
      #9'WHERE PreviousPCOID IS NOT NULL;'#9
      ''
      #9'SET @MASTERCONTRACTNOTES = '#39'New PCO/No Version Change'#39' '
      'END'
      ''
      'IF @FIELDMEASUREBOOKSYN = '#39'Yes'#39
      'BEGIN'
      ''
      
        #9'SET @FIELDMEASUREBOOKS = CAST((SELECT (ISNULL(MAX([Revision]),-' +
        '1)+1) AS MaxVersion FROM ProjectFieldMeasureBooks WHERE ProjectI' +
        'D = @PROJECTID) AS VARCHAR(20))'
      ''
      
        #9'SELECT CAST((SELECT (ISNULL(MAX([Revision]),-1)+1) AS MaxVersio' +
        'n FROM ProjectFieldMeasureBooks WHERE ProjectID = 403) AS VARCHA' +
        'R(20))'
      ''
      
        #9'INSERT INTO ProjectFieldMeasureBooks (ProjectID, LoggedBy, Logg' +
        'edDate, [Revision]) '
      #9'VALUES (@PROJECTID, @USERID, GETDATE(), @FIELDMEASUREBOOKS)'
      ''
      #9'SET @FIELDMEASUREBOOKSID = @@IDENTITY'
      ''
      #9'DECLARE @LASTFIELDMEASUREBOOKSID INT'
      
        #9'SELECT @LASTFIELDMEASUREBOOKSID = MAX(FieldMeasureBooksID) FROM' +
        ' ProjectPlansFieldMeasureBooks WHERE ProjectID = @PROJECTID'
      ''
      #9';WITH plans AS ('
      #9#9'SELECT '
      #9#9#9'PPA.ProjectID'
      #9#9#9',PPA.PlanID'
      #9#9#9',@FIELDMEASUREBOOKSID AS FieldMeasureBooksID'
      #9#9'FROM ProjectPlansFieldMeasureBooks PPA'
      
        #9#9#9'LEFT OUTER JOIN ProjectFieldMeasureBooks PA ON PA.ProjectID =' +
        ' PPA.ProjectID AND PA.ID = PPA.FieldMeasureBooksID'
      #9#9#9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PPA.PlanID'
      
        #9#9'WHERE PPA.ProjectID = @PROJECTID AND PPA.FieldMeasureBooksID =' +
        ' @LASTFIELDMEASUREBOOKSID  AND PP.DiscontinuedDate IS NULL'
      #9#9')'
      ''
      #9' MERGE ProjectPlansFieldMeasureBooks su'
      #9' USING plans sa'
      
        #9#9'ON su.ProjectID = sa.ProjectID AND su.PlanID = sa.PlanID AND s' +
        'u.FieldMeasureBooksID = sa.FieldMeasureBooksID'
      ''
      #9' WHEN NOT MATCHED BY TARGET THEN'
      
        #9#9'INSERT (ProjectID, PlanID, FieldMeasureBooksID, LoggedBy, Logg' +
        'edDate)'
      
        #9#9'VALUES (sa.ProjectID, sa.PlanID, sa.FieldMeasureBooksID, @USER' +
        'ID, GETDATE());'
      ''
      #9'SET @FIELDMEASUREBOOKSNOTES = '#39'New PCO/New Revision Change'#39' '
      'END'
      'ELSE'
      'BEGIN'
      #9';WITH PrevSH AS '
      #9#9'(SELECT SH.ProjectID'
      #9#9#9',LAG(PCOID, 1) OVER (ORDER BY PCOID) AS PreviousPCOID'
      
        #9#9#9',LAG(FieldMeasureBooks, 1) OVER (ORDER BY PCOID) AS FieldMeas' +
        'ureBooks'
      
        #9#9#9',LAG(FieldMeasureBooksID, 1) OVER (ORDER BY PCOID) AS FieldMe' +
        'asureBooksID'
      #9#9'FROM PCOProjectStakeHolders SH'
      #9#9'WHERE SH.ProjectID = @PROJECTID)'
      ''
      #9'SELECT @PREVIOUSPCOID = PreviousPCOID'
      #9#9',@FIELDMEASUREBOOKS = FieldMeasureBooks'
      #9#9',@FIELDMEASUREBOOKSID = FieldMeasureBooksID'
      #9'FROM PrevSH'
      #9'WHERE PreviousPCOID IS NOT NULL;'#9
      ''
      #9'SET @FIELDMEASUREBOOKSNOTES = '#39'New PCO/No Version Change'#39' '
      'END'
      ''
      'BEGIN TRY'
      #9'INSERT INTO PCOProjectStakeHolders (ProjectID, PCOID'
      #9#9',[ContractAddendum]'
      #9#9',[ContractAddendumID]'
      #9#9',[ContractAddendumNotes]'
      #9#9',OptionsPricing'
      #9#9',OptionsPricingID'
      #9#9',OptionsPricingNotes'
      #9#9',[ApprovedDrawings]'
      #9#9',[ApprovedDrawingsID]'
      #9#9',[ApprovedDrawingsNotes]'
      #9#9',[MerchandisingDrawings]'
      #9#9',[MerchandisingDrawingsID]'
      #9#9',[MerchandisingDrawingsNotes]'
      #9#9',[APCSpecifications]'
      #9#9',[APCSpecificationsID]'
      #9#9',[APCSpecificationsNotes]'
      #9#9',[BuyerOptionsProgram]'
      #9#9',[BuyerOptionsProgramID]'
      #9#9',[BuyerOptionsProgramNotes]'
      #9#9',[MasterContract]'
      #9#9',[MasterContractID]'
      #9#9',[MasterContractNotes]'
      #9#9',[MasterCabinetFile]'
      #9#9',[MasterCabinetFileID]'
      #9#9',[MasterCabinetFileNotes]'
      #9#9',[FieldMeasureBooks]'
      #9#9',[FieldMeasureBooksID]'
      #9#9',[FieldMeasureBooksNotes]'
      #9#9') '
      ''
      #9'VALUES (@PROJECTID, @PCOID'
      #9#9',@CONTRACTADDEMDUM'
      #9#9',@CONTRACTADDEMDUMID'
      #9#9',@CONTRACTADDEMDUMNOTES'
      #9#9',@OPTIONSPRICING'
      #9#9',@OPTIONSPRICINGID'
      #9#9',@OPTIONSPRICINGNOTES'
      #9#9',@APPROVEDDRAWINGS'
      #9#9',@APPROVEDDRAWINGSID'
      #9#9',@APPROVEDDRAWINGSNOTES'
      #9#9',@MERCHANDISINGDRAWINGS'
      #9#9',@MERCHANDISINGDRAWINGSID'
      #9#9',@MERCHANDISINGDRAWINGSNOTES'
      #9#9',@APCSPECIFICATIONS'
      #9#9',@APCSPECIFICATIONSID'
      #9#9',@APCSPECIFICATIONSNOTES'
      #9#9',@BUYEROPTIONS'
      #9#9',@BUYEROPTIONSID'
      #9#9',@BUYEROPTIONSNOTES'
      #9#9',@MASTERCABINETFILE'
      #9#9',@MASTERCABINETFILEID'
      #9#9',@MASTERCABINETFILENOTES'
      #9#9',@MASTERCONTRACT'
      #9#9',@MASTERCONTRACTID'
      #9#9',@MASTERCONTRACTNOTES'
      #9#9',@FIELDMEASUREBOOKS'
      #9#9',@FIELDMEASUREBOOKSID'
      #9#9',@FIELDMEASUREBOOKSNOTES'
      ') '
      'END TRY'
      'BEGIN CATCH'
      '        UPDATE PCOProjectStakeHolders'
      #9#9'SET'
      #9#9#9' [ContractAddendum] = @CONTRACTADDEMDUM'
      #9#9#9',[ContractAddendumID] = @CONTRACTADDEMDUMID'
      #9#9#9',[ContractAddendumNotes] = @CONTRACTADDEMDUMNOTES'
      #9#9#9',[OptionsPricing] = @OPTIONSPRICING'
      #9#9#9',[OptionsPricingID] = @OPTIONSPRICINGID'
      #9#9#9',[OptionsPricingNotes] = @OPTIONSPRICINGNOTES'
      #9#9#9',[ApprovedDrawings] = @APPROVEDDRAWINGS'
      #9#9#9',[ApprovedDrawingsID] = @APPROVEDDRAWINGSID'
      #9#9#9',[ApprovedDrawingsNotes] = @APPROVEDDRAWINGSNOTES '
      #9#9#9',[MerchandisingDrawings] = @MERCHANDISINGDRAWINGS'
      #9#9#9',[MerchandisingDrawingsID] = @MERCHANDISINGDRAWINGSID'
      #9#9#9',[MerchandisingDrawingsNotes] = @MERCHANDISINGDRAWINGSNOTES'
      #9#9#9',[APCSpecifications] = @APCSPECIFICATIONS'
      #9#9#9',[APCSpecificationsID] = @APCSPECIFICATIONSID'
      #9#9#9',[APCSpecificationsNotes] = @APCSPECIFICATIONSNOTES'
      #9#9#9',[BuyerOptionsProgram] = @BUYEROPTIONS'
      #9#9#9',[BuyerOptionsProgramID] = @BUYEROPTIONSID'
      #9#9#9',[BuyerOptionsProgramNotes] = @BUYEROPTIONSNOTES '
      #9#9#9',[MasterContract] = @MASTERCONTRACT'
      #9#9#9',[MasterContractID] = @MASTERCONTRACTID'
      #9#9#9',[MasterContractNotes] = @MASTERCONTRACTNOTES'
      #9#9#9',[MasterCabinetFile] = @MASTERCABINETFILE'
      #9#9#9',[MasterCabinetFileID] = @MASTERCABINETFILEID'
      #9#9#9',[MasterCabinetFileNotes] = @MASTERCABINETFILENOTES'
      #9#9#9',[FieldMeasureBooks] = @FIELDMEASUREBOOKS'
      #9#9#9',[FieldMeasureBooksID] = @FIELDMEASUREBOOKSID'
      #9#9#9',[FieldMeasureBooksNotes] = @FIELDMEASUREBOOKSNOTES'
      #9#9'WHERE ProjectID = @PROJECTID '
      #9#9#9'AND PCOID = @PCOID'
      'END CATCH')
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PCOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CONTRACTADDENDUMYN'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OPTIONSPRICINGYN'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'APPROVEDDRAWINGSYN'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MERCHANDISINGDRAWINGSYN'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'APCSPECIFICATIONSYN'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BUYEROPTIONSPROGRAMYN'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MASTERCABINETFILEYN'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MASTERCONTRACTYN'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FIELDMEASUREBOOKSYN'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 752
    Top = 201
  end
  object pmRooms: TPopupMenu
    Left = 897
    Top = 202
    object Rooms1: TMenuItem
      Caption = 'Rooms'
      OnClick = Rooms1Click
    end
  end
  object qryCategoryVersions: TFDQuery
    Filtered = True
    Connection = dmPCOs.conMPCS
    SQL.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      ''
      'SELECT ID'
      #9',Addendum AS [Version]'
      #9',FORMAT(1,'#39'00'#39') +'#39'-'#39'+ FORMAT(ID ,'#39'000000'#39') AS VersionID'
      #9',1 AS CategoryID'
      'FROM ProjectContractAddendum  '
      'WHERE ProjectID = @PROJECTID'
      'UNION ALL'
      'SELECT ID'
      #9',[Version] AS [Version]'
      #9',FORMAT(2,'#39'00'#39') +'#39'-'#39'+ FORMAT(ID ,'#39'000000'#39') AS VersionID'
      #9',2 AS CategoryID'
      'FROM ProjectOptionsPricingProgram '
      'WHERE ProjectID = @PROJECTID'
      'UNION ALL'
      'SELECT ID'
      #9',[Version] AS [Version]'
      #9',FORMAT(3,'#39'00'#39') +'#39'-'#39'+ FORMAT(ID ,'#39'000000'#39') AS VersionID'
      #9',3 AS CategoryID'
      'FROM ProjectApprovedDrawings'
      'WHERE ProjectID = @PROJECTID'
      'UNION ALL'
      'SELECT ID'
      #9',[Version] AS [Version]'
      #9',FORMAT(4,'#39'00'#39') +'#39'-'#39'+ FORMAT(ID ,'#39'000000'#39') AS VersionID'
      #9',4 AS CategoryID'
      'FROM ProjectMerchandisingDrawings'
      'WHERE ProjectID = @PROJECTID'
      'UNION ALL'
      'SELECT ID'
      #9',Revision AS [Version]'
      #9',FORMAT(5,'#39'00'#39') +'#39'-'#39'+ FORMAT(ID ,'#39'000000'#39') AS VersionID'
      #9',5 AS CategoryID'
      'FROM ProjectAPCSpecifications'
      'WHERE ProjectID = @PROJECTID'
      'UNION ALL'
      'SELECT ID'
      #9',Revision AS [Version]'
      #9',FORMAT(6,'#39'00'#39') +'#39'-'#39'+ FORMAT(ID ,'#39'000000'#39') AS VersionID'
      #9',6 AS CategoryID'
      'FROM ProjectBuyerOptionsProgram'
      'WHERE ProjectID = @PROJECTID'
      'UNION ALL'
      'SELECT ID'
      #9',[Version] AS [Version]'
      #9',FORMAT(7,'#39'00'#39') +'#39'-'#39'+ FORMAT(ID ,'#39'000000'#39') AS VersionID'
      #9',7 AS CategoryID'
      'FROM ProjectMasterCabinetFile'
      'WHERE ProjectID = @PROJECTID'
      'UNION ALL'
      'SELECT ID'
      #9',Revision AS [Version]'
      #9',FORMAT(8,'#39'00'#39') +'#39'-'#39'+ FORMAT(ID ,'#39'000000'#39') AS VersionID'
      #9',8 AS CategoryID'
      'FROM ProjectMasterContract'
      'WHERE ProjectID = @PROJECTID'
      'UNION ALL'
      'SELECT ID'
      #9',Revision AS [Version]'
      #9',FORMAT(9,'#39'00'#39') +'#39'-'#39'+ FORMAT(ID ,'#39'000000'#39') AS VersionID'
      #9',9 AS CategoryID'
      'FROM ProjectFieldMeasureBooks'
      'WHERE ProjectID = @PROJECTID'
      'ORDER BY ID')
    Left = 733
    Top = 122
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 339
      end>
  end
  object dsCategoryVersions: TDataSource
    DataSet = qryCategoryVersions
    Left = 765
    Top = 122
  end
  object stylesCateories: TcxStyleRepository
    Left = 928
    Top = 89
    PixelsPerInch = 96
    object styApproved: TcxStyle
      AssignedValues = [svColor]
      Color = 5296274
    end
    object styRequested: TcxStyle
      AssignedValues = [svColor]
      Color = 49407
    end
    object styComplete: TcxStyle
      AssignedValues = [svColor]
      Color = clYellow
    end
    object styBold: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
    end
  end
  object pmReassign: TPopupMenu
    Left = 738
    Top = 556
    object Reassign1: TMenuItem
      Caption = 'Reassign'
      OnClick = Reassign1Click
    end
  end
  object cmdVersionStatus: TFDCommand
    Connection = dmPCOs.conMPCS
    CommandText.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @PCOID INT = :PCOID'
      ''
      ';WITH periodsales AS ('
      #9'SELECT @PROJECTID AS ProjectID'
      #9#9',@PCOID AS PCOID'
      #9#9',NULL AS ContractAddendumVersionStatus'
      #9#9',NULL AS OptionsPricingVersionStatus'
      #9#9',NULL AS ApprovedDrawingsVersionStatus'
      #9#9',NULL AS MerchandisingDrawingsVersionStatus'
      #9#9',NULL AS APCSpecificationsVersionStatus'
      #9#9',NULL AS BuyerOptionsVersionStatus'
      #9#9',NULL AS MasterCabinetFileVersionStatus'
      #9#9',NULL AS MasterContractVersionStatus'
      #9#9',NULL AS FieldMeasureBooksVersionStatus'
      #9')'
      ' MERGE PCOVersionStatus su'
      ' USING periodsales sa'
      #9'ON su.ProjectID = sa.ProjectID AND su.PCOID = sa.PCOID'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      
        #9'INSERT (ProjectID, PCOID, ContractAddendumVersionStatus, Option' +
        'sPricingVersionStatus'
      
        #9#9'   ,ApprovedDrawingsVersionStatus, MerchandisingDrawingsVersio' +
        'nStatus, APCSpecificationsVersionStatus'
      
        #9#9'   ,BuyerOptionsVersionStatus, MasterCabinetFileVersionStatus,' +
        ' MasterContractVersionStatus, FieldMeasureBooksVersionStatus)'
      
        #9'VALUES (sa.ProjectID, sa.PCOID, sa.ContractAddendumVersionStatu' +
        's, sa.OptionsPricingVersionStatus'
      
        #9#9'   ,sa.ApprovedDrawingsVersionStatus, sa.MerchandisingDrawings' +
        'VersionStatus, sa.APCSpecificationsVersionStatus'
      
        #9#9'   ,sa.BuyerOptionsVersionStatus, sa.MasterCabinetFileVersionS' +
        'tatus, sa.MasterContractVersionStatus, sa.FieldMeasureBooksVersi' +
        'onStatus)'
      ';')
    ParamData = <
      item
        Name = 'PROJECTID'
        ParamType = ptInput
      end
      item
        Name = 'PCOID'
        ParamType = ptInput
      end>
    Left = 82
    Top = 540
  end
  object cmdNewStakeHolder: TFDCommand
    Connection = dmPCOs.conMPCS
    CommandText.Strings = (
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @PCOID INT = :PCOID'
      'BEGIN TRY'
      
        '        INSERT INTO PCOProjectStakeHolders (ProjectID, PCOID) VA' +
        'LUES (@PROJECTID, @PCOID)'
      'END TRY'
      'BEGIN CATCH'
      '        -- Already Exists'
      'END CATCH')
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PCOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 128
    Top = 145
  end
end
