object frmMTOItems: TfrmMTOItems
  Left = 0
  Top = 0
  Caption = 'MTO Items'
  ClientHeight = 771
  ClientWidth = 1774
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  WindowState = wsMaximized
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1774
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 601
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmMTO.imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnResetGrid: TPCTResetGrid
        Left = 8
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdMTO
      end
      object ToolButton5: TToolButton
        Left = 47
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnPost: TToolButton
        Left = 55
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 94
        Top = 0
        Action = acCancel
      end
      object ToolButton3: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        Enabled = False
        ImageIndex = 1
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 141
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 180
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton7: TToolButton
        Left = 219
        Top = 0
        Width = 8
        Caption = 'ToolButton7'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnExporttoExcel: TToolButton
        Left = 227
        Top = 0
        Hint = 'Export to Excel'
        Caption = 'Export to Excel'
        ImageIndex = 20
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExporttoExcelClick
      end
      object ToolButton2: TToolButton
        Left = 266
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        Enabled = False
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnEmail: TToolButton
        Left = 274
        Top = 0
        Hint = 'Send to Manager for Approval'
        Caption = 'btnEmail'
        Enabled = False
        ImageIndex = 16
        ParentShowHint = False
        ShowHint = True
        OnClick = btnEmailClick
      end
      object ToolButton4: TToolButton
        Left = 313
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        Enabled = False
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnPrintBarCodes: TToolButton
        Left = 321
        Top = 0
        Caption = 'Print BarCode'
        ImageIndex = 19
        OnClick = btnPrintBarCodesClick
      end
      object ToolButton6: TToolButton
        Left = 360
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 20
        Style = tbsSeparator
      end
      object btnMTOPOPrint: TToolButton
        Left = 368
        Top = 0
        Caption = 'Print PO'
        ImageIndex = 21
        OnClick = btnMTOPOPrintClick
      end
      object ToolButton11: TToolButton
        Left = 407
        Top = 0
        Width = 8
        Caption = 'ToolButton11'
        ImageIndex = 15
        Style = tbsSeparator
      end
      object btnImport: TToolButton
        Left = 415
        Top = 0
        Hint = 'Import from Glass Door Calculator'
        Caption = 'Import'
        ImageIndex = 22
        OnClick = btnImportClick
      end
      object ToolButton9: TToolButton
        Left = 454
        Top = 0
        Width = 8
        Caption = 'ToolButton9'
        ImageIndex = 23
        Style = tbsSeparator
      end
      object btnCopyMTO: TToolButton
        Left = 462
        Top = 0
        Hint = 'Copy this MTO to a New MTO'
        Caption = 'Copy MTO to New MTO'
        ImageIndex = 23
        ParentShowHint = False
        ShowHint = True
        Visible = False
        OnClick = btnCopyMTOClick
      end
      object ToolButton10: TToolButton
        Left = 501
        Top = 0
        Width = 8
        Caption = 'ToolButton10'
        ImageIndex = 24
        Style = tbsSeparator
        Visible = False
      end
      object btnAdmin: TToolButton
        Left = 509
        Top = 0
        Hint = 'Admin'
        Caption = 'Admin'
        ImageIndex = 24
        ParentShowHint = False
        ShowHint = True
        Style = tbsCheck
        OnClick = btnAdminClick
      end
      object ToolButton12: TToolButton
        Left = 548
        Top = 0
        Width = 8
        Caption = 'ToolButton12'
        ImageIndex = 16
        Style = tbsSeparator
      end
      object btnDeleteOrderItem: TToolButton
        Left = 556
        Top = 0
        Hint = 'Delete Order Item'
        Caption = 'Delete Order Item'
        Enabled = False
        ImageIndex = 14
        ParentShowHint = False
        ShowHint = True
        Style = tbsCheck
        OnClick = btnDeleteOrderItemClick
      end
    end
    object btnAssignPONumber: TButton
      Left = 632
      Top = 8
      Width = 75
      Height = 25
      Hint = 'Assign PO#'#39's to Order Items.'
      Caption = 'Assign PO #'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = btnAssignPONumberClick
    end
  end
  object pnlMTOItemsInfo: TJvCaptionPanel
    Left = 0
    Top = 244
    Width = 1774
    Height = 527
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Item Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdMTO: TcxGrid
      AlignWithMargins = True
      Left = 4
      Top = 27
      Width = 1760
      Height = 490
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      LookAndFeel.Kind = lfUltraFlat
      LookAndFeel.NativeStyle = False
      LookAndFeel.ScrollbarMode = sbmClassic
      RootLevelOptions.DetailTabsPosition = dtpTop
      object tvItems: TcxGridDBTableView
        PopupMenu = pmItemInfo
        OnKeyDown = tvItemsKeyDown
        Navigator.Buttons.First.Visible = True
        Navigator.Buttons.PriorPage.Visible = True
        Navigator.Buttons.Prior.Visible = True
        Navigator.Buttons.Next.Visible = True
        Navigator.Buttons.NextPage.Visible = True
        Navigator.Buttons.Last.Visible = True
        Navigator.Buttons.Insert.Visible = True
        Navigator.Buttons.Append.Visible = False
        Navigator.Buttons.Delete.Visible = True
        Navigator.Buttons.Edit.Visible = True
        Navigator.Buttons.Post.Visible = True
        Navigator.Buttons.Cancel.Visible = True
        Navigator.Buttons.Refresh.Visible = True
        Navigator.Buttons.SaveBookmark.Visible = True
        Navigator.Buttons.GotoBookmark.Visible = True
        Navigator.Buttons.Filter.Visible = True
        OnCanFocusRecord = tvItemsCanFocusRecord
        OnEditing = tvItemsEditing
        DataController.DataSource = dsItems
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvItemsPartDescription
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvItemsQty
          end
          item
            Format = ',0;-,0'
            Kind = skSum
            Column = tvItemsPreOrderedQty
          end>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to add a new order'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.ShowEditButtons = gsebAlways
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmMTO.styOddRow
        OnColumnHeaderClick = tvItemsColumnHeaderClick
        OnCustomDrawColumnHeader = tvItemsCustomDrawColumnHeader
        object tvItemsDelete: TcxGridDBColumn
          Caption = 'Delete'
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Default = True
              ImageIndex = 1
              Kind = bkGlyph
            end>
          Properties.Images = dmMTO.cxImageList1
          Properties.ViewStyle = vsButtonsAutoWidth
          Properties.OnButtonClick = tvItemsDeletePropertiesButtonClick
          HeaderAlignmentHorz = taCenter
          Options.Filtering = False
          Options.Sorting = False
          Width = 50
        end
        object tvItemsOrder_LoggedInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'Order_LoggedInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvItemsOrder_LoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'Order_LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvItemsID: TcxGridDBColumn
          Caption = 'Order ID'
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvItemsMTO_ID: TcxGridDBColumn
          DataBinding.FieldName = 'MTO_ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvItemsPartNum: TcxGridDBColumn
          Caption = 'Part #'
          DataBinding.FieldName = 'PartNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.OnValidate = tvItemsPartNumPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvItemsQty: TcxGridDBColumn
          DataBinding.FieldName = 'Qty'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 35
        end
        object tvItemsUOM: TcxGridDBColumn
          Caption = 'UoM'
          DataBinding.FieldName = 'UOM'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvItemsPartDescription: TcxGridDBColumn
          Caption = 'Item Description'
          DataBinding.FieldName = 'PartDescription'
          PropertiesClassName = 'TcxMemoProperties'
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 244
        end
        object tvItemsRoom_Cabinets: TcxGridDBColumn
          Caption = 'Room/Cab. #'
          DataBinding.FieldName = 'Room_Cabinets'
          HeaderAlignmentHorz = taCenter
          Width = 88
        end
        object tvItemsMaterial: TcxGridDBColumn
          DataBinding.FieldName = 'Material'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 108
        end
        object tvItemsMaterialClassID: TcxGridDBColumn
          Caption = 'Mat. Class'
          DataBinding.FieldName = 'MaterialClassID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsMaterialClass
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvItemsManuf: TcxGridDBColumn
          Caption = 'Manufacturer'
          DataBinding.FieldName = 'Manuf'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 108
        end
        object tvItemsLink: TcxGridDBColumn
          DataBinding.FieldName = 'Link'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.UsePrefix = upNever
          Properties.Prefix = ''
          OnGetDisplayText = tvItemsLinkGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 130
        end
        object tvItemsSpecPage: TcxGridDBColumn
          Caption = 'Link to Spec Page'
          DataBinding.FieldName = 'SpecPage'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.Prefix = ''
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 137
        end
        object tvItemsNotes: TcxGridDBColumn
          Caption = 'Special Instructions'
          DataBinding.FieldName = 'Notes'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvItemsKnobsPulls: TcxGridDBColumn
          Caption = 'Knobs & Pulls'
          DataBinding.FieldName = 'KnobsPulls'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object tvItemsReadyToPreOrderDate: TcxGridDBColumn
          Caption = 'Ready To PreOrder Date'
          DataBinding.FieldName = 'ReadyToPreOrderDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.OnValidate = tvItemsReadyToPreOrderDatePropertiesValidate
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvItemsReadyToPreOrderBy: TcxGridDBColumn
          Caption = 'Ready To PreOrder By'
          DataBinding.FieldName = 'ReadyToPreOrderBy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvItemsReadyToOrderDate: TcxGridDBColumn
          Caption = 'Ready To Order Date'
          DataBinding.FieldName = 'ReadyToOrderDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.SaveTime = False
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvItemsReadyToOrderBy: TcxGridDBColumn
          Caption = 'Ready To Order By'
          DataBinding.FieldName = 'ReadyToOrderBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvItemsSpecial: TcxGridDBColumn
          Caption = 'Special Order'
          DataBinding.FieldName = 'Special'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTO.styMoney
          Width = 40
        end
        object tvItemsDist: TcxGridDBColumn
          Caption = 'Distributor'
          DataBinding.FieldName = 'Dist'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'VendorName'
          Properties.ListColumns = <
            item
              FieldName = 'VendorName'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsVendors
          Properties.OnNewLookupDisplayText = tvItemsDistPropertiesNewLookupDisplayText
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTO.styMoney
          Width = 144
        end
        object tvItemsDepartment: TcxGridDBColumn
          DataBinding.FieldName = 'Department'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTO.styMoney
          Width = 100
        end
        object tvItemsDistStock: TcxGridDBColumn
          Caption = 'Dist Stock Item'
          DataBinding.FieldName = 'DistStock'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTO.styMoney
          Width = 38
        end
        object tvItemsOrder_Date: TcxGridDBColumn
          Caption = 'Ordered Date'
          DataBinding.FieldName = 'Order_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ShowTime = False
          Properties.OnValidate = tvItemsOrder_DatePropertiesValidate
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTO.styMoney
          Width = 75
        end
        object tvItemsExpected_Date: TcxGridDBColumn
          Caption = 'Expected Date'
          DataBinding.FieldName = 'Expected_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTO.styMoney
          Width = 75
        end
        object tvItemsPONum: TcxGridDBColumn
          Caption = 'PO #'
          DataBinding.FieldName = 'PONum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTO.styMoney
          Width = 70
        end
        object tvItemsPOPrice: TcxGridDBColumn
          Caption = 'PO Price'
          DataBinding.FieldName = 'POPrice'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTO.styMoney
          VisibleForCustomization = False
          Width = 62
        end
        object tvItemsGLAccount: TcxGridDBColumn
          Caption = 'GL Account'
          DataBinding.FieldName = 'GLAccount'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ClearKey = 46
          Properties.KeyFieldNames = 'Account'
          Properties.ListColumns = <
            item
              FieldName = 'Account'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsGLCodes
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTO.styMoney
          Width = 129
        end
        object tvItemsPONotes: TcxGridDBColumn
          Caption = 'PO/Receiver Notes'
          DataBinding.FieldName = 'PONotes'
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTO.styMoney
          Width = 135
        end
        object tvItemsAttentionNotes: TcxGridDBColumn
          Caption = 'Attn'
          DataBinding.FieldName = 'AttentionNotes'
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTO.styMoney
          Width = 135
        end
        object tvItemsAcct_Notes: TcxGridDBColumn
          Caption = 'Purchasing Notes'
          DataBinding.FieldName = 'Acct_Notes'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTO.styMoney
          Width = 100
        end
        object tvItemsInStock: TcxGridDBColumn
          Tag = 1
          Caption = 'In Stock'
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Buttons = <
            item
              Caption = 'In Stock'
              Kind = bkText
            end>
          Properties.ViewStyle = vsButtonsAutoWidth
          Properties.OnButtonClick = tvItemsInStockPropertiesButtonClick
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTO.styMoney
          Width = 52
        end
        object tvItemsReceived_Date: TcxGridDBColumn
          Caption = 'Received Date'
          DataBinding.FieldName = 'Received_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTO.styMoney
          Width = 75
        end
        object tvItemsPreOrderedBy: TcxGridDBColumn
          Caption = 'Pre Ordered By'
          DataBinding.FieldName = 'PreOrderedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvItemsPreOrderedQty: TcxGridDBColumn
          Caption = 'Pre Ordered Qty'
          DataBinding.FieldName = 'PreOrderedQty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0;-,0'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvItemsPreOrderedDate: TcxGridDBColumn
          Caption = 'Pre Order Date'
          DataBinding.FieldName = 'PreOrderedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.SaveTime = False
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvItemsEarliestAvailableDate: TcxGridDBColumn
          Caption = 'Earliest Available Date'
          DataBinding.FieldName = 'EarliestAvailableDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.SaveTime = False
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvItemsOrder_By: TcxGridDBColumn
          Caption = 'Ordered By'
          DataBinding.FieldName = 'Order_By'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvItemsReceived_By: TcxGridDBColumn
          Caption = 'Received By'
          DataBinding.FieldName = 'Received_By'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvItemsParts_CancelledDate: TcxGridDBColumn
          Caption = 'Parts Cancelled Date'
          DataBinding.FieldName = 'Parts_CancelledDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvItemsItemSourceID: TcxGridDBColumn
          Caption = 'Pre Order Item'
          DataBinding.FieldName = 'ItemSourceID'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'N'
            'Y')
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvItemsVendorReceiptDate: TcxGridDBColumn
          DataBinding.FieldName = 'VendorReceiptDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
        end
        object tvItemsVendorReceiptBy: TcxGridDBColumn
          DataBinding.FieldName = 'VendorReceiptBy'
          Visible = False
        end
        object tvItemsConfirmReceiptDate: TcxGridDBColumn
          DataBinding.FieldName = 'ConfirmReceiptDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
        end
        object tvItemsConfirmReceiptBy: TcxGridDBColumn
          DataBinding.FieldName = 'ConfirmReceiptBy'
          Visible = False
        end
        object tvItemsLeadDays: TcxGridDBColumn
          DataBinding.FieldName = 'LeadDays'
          Visible = False
        end
        object tvItemsArrivalDate: TcxGridDBColumn
          DataBinding.FieldName = 'ArrivalDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
        end
        object tvItemsPOLeadTime: TcxGridDBColumn
          Caption = 'PO Lead Time'
          DataBinding.FieldName = 'POLeadTime'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTO.styMoney
          VisibleForCustomization = False
          Width = 52
        end
        object tvItemsSalesTax: TcxGridDBColumn
          Caption = 'Sales Tax'
          DataBinding.FieldName = 'SalesTax'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvItemsTaxable: TcxGridDBColumn
          DataBinding.FieldName = 'Taxable'
          Width = 55
        end
      end
      object tvPreItems: TcxGridDBTableView
        PopupMenu = pmPreItemInfo
        OnKeyDown = tvPreItemsKeyDown
        Navigator.Buttons.First.Visible = True
        Navigator.Buttons.PriorPage.Visible = True
        Navigator.Buttons.Prior.Visible = True
        Navigator.Buttons.Next.Visible = True
        Navigator.Buttons.NextPage.Visible = True
        Navigator.Buttons.Last.Visible = True
        Navigator.Buttons.Insert.Visible = True
        Navigator.Buttons.Append.Visible = False
        Navigator.Buttons.Delete.Visible = True
        Navigator.Buttons.Edit.Visible = True
        Navigator.Buttons.Post.Visible = True
        Navigator.Buttons.Cancel.Visible = True
        Navigator.Buttons.Refresh.Visible = True
        Navigator.Buttons.SaveBookmark.Visible = True
        Navigator.Buttons.GotoBookmark.Visible = True
        Navigator.Buttons.Filter.Visible = True
        OnCanFocusRecord = tvItemsCanFocusRecord
        DataController.DataSource = dsPreItems
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvPreItemsPartDescription
          end
          item
            Format = ',0'
            Kind = skSum
          end
          item
            Format = ',0;-,0'
            Kind = skSum
            Column = tvPreItemsPreOrderedQty
          end>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to add a new order'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.IncSearch = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.ShowEditButtons = gsebAlways
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmMTO.styOddRow
        OnColumnHeaderClick = tvItemsColumnHeaderClick
        OnCustomDrawColumnHeader = tvItemsCustomDrawColumnHeader
        object tvPreItemsDelete: TcxGridDBColumn
          Caption = 'Delete'
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Caption = 'Delete'
              Default = True
              ImageIndex = 1
              Kind = bkGlyph
            end>
          Properties.Images = dmMTO.cxImageList1
          Properties.ViewStyle = vsButtonsAutoWidth
          Properties.OnButtonClick = tvPreItemsDeletePropertiesButtonClick
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvPreItemsOrder_LoggedInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'Order_LoggedInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPreItemsOrder_LoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'Order_LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPreItemsID: TcxGridDBColumn
          Caption = 'Order ID'
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvPreItemsMTO_ID: TcxGridDBColumn
          DataBinding.FieldName = 'MTO_ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvPreItemsPartNum: TcxGridDBColumn
          Caption = 'Part #'
          DataBinding.FieldName = 'PartNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.OnValidate = tvPreItemsPartNumPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvPreItemsPreOrderedQty: TcxGridDBColumn
          Caption = 'Pre Ordered Qty'
          DataBinding.FieldName = 'PreOrderedQty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0;-,0'
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvPreItemsQty: TcxGridDBColumn
          DataBinding.FieldName = 'Qty'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvPreItemsUOM: TcxGridDBColumn
          Caption = 'UoM'
          DataBinding.FieldName = 'UOM'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvPreItemsPartDescription: TcxGridDBColumn
          Caption = 'Item Description'
          DataBinding.FieldName = 'PartDescription'
          PropertiesClassName = 'TcxMemoProperties'
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 244
        end
        object tvPreItemsRoom_Cabinets: TcxGridDBColumn
          Caption = 'Room/Cab. #'
          DataBinding.FieldName = 'Room_Cabinets'
          HeaderAlignmentHorz = taCenter
          Width = 88
        end
        object tvPreItemsMaterial: TcxGridDBColumn
          DataBinding.FieldName = 'Material'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 108
        end
        object tvPreItemsMaterialClassID: TcxGridDBColumn
          Caption = 'Mat. Class'
          DataBinding.FieldName = 'MaterialClassID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsMaterialClass
          HeaderAlignmentHorz = taCenter
        end
        object tvPreItemsManuf: TcxGridDBColumn
          Caption = 'Manufacturer'
          DataBinding.FieldName = 'Manuf'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 108
        end
        object tvPreItemsLink: TcxGridDBColumn
          DataBinding.FieldName = 'Link'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.SingleClick = True
          Properties.Prefix = ''
          HeaderAlignmentHorz = taCenter
          Width = 130
        end
        object tvPreItemsSpecPage: TcxGridDBColumn
          Caption = 'Link to Spec Page'
          DataBinding.FieldName = 'SpecPage'
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.Prefix = ''
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 137
        end
        object tvPreItemsNotes: TcxGridDBColumn
          Caption = 'Special Instructions'
          DataBinding.FieldName = 'Notes'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvPreItemsKnobsPulls: TcxGridDBColumn
          Caption = 'Knobs & Pulls'
          DataBinding.FieldName = 'KnobsPulls'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object tvPreItemsReadyToPreOrderDate: TcxGridDBColumn
          Caption = 'Ready To PreOrder Date'
          DataBinding.FieldName = 'ReadyToPreOrderDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.OnValidate = tvPreItemsReadyToPreOrderDatePropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPreItemsReadyToPreOrderBy: TcxGridDBColumn
          Caption = 'Ready To PreOrder By'
          DataBinding.FieldName = 'ReadyToPreOrderBy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPreItemsReadyToOrderDate: TcxGridDBColumn
          Caption = 'Ready To Order Date'
          DataBinding.FieldName = 'ReadyToOrderDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.SaveTime = False
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPreItemsReadyToOrderBy: TcxGridDBColumn
          Caption = 'Ready To Order By'
          DataBinding.FieldName = 'ReadyToOrderBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPreItemsSpecial: TcxGridDBColumn
          Caption = 'Special Order'
          DataBinding.FieldName = 'Special'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTO.styMoney
          Width = 40
        end
        object tvPreItemsDist: TcxGridDBColumn
          Caption = 'Distributor'
          DataBinding.FieldName = 'Dist'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'VendorName'
          Properties.ListColumns = <
            item
              FieldName = 'VendorName'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsVendors
          Properties.OnNewLookupDisplayText = tvPreItemsDistPropertiesNewLookupDisplayText
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTO.styMoney
          Width = 144
        end
        object tvPreItemsDepartment: TcxGridDBColumn
          DataBinding.FieldName = 'Department'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTO.styMoney
          Width = 100
        end
        object tvPreItemsDistStock: TcxGridDBColumn
          Caption = 'Dist Stock Item'
          DataBinding.FieldName = 'DistStock'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTO.styMoney
          Width = 38
        end
        object tvPreItemsOrder_Date: TcxGridDBColumn
          Caption = 'Ordered Date'
          DataBinding.FieldName = 'Order_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ShowTime = False
          Properties.OnValidate = tvPreItemsOrder_DatePropertiesValidate
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTO.styMoney
          Width = 75
        end
        object tvPreItemsExpected_Date: TcxGridDBColumn
          Caption = 'Expected Date'
          DataBinding.FieldName = 'Expected_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTO.styMoney
          Width = 75
        end
        object tvPreItemsPONum: TcxGridDBColumn
          Caption = 'PO #'
          DataBinding.FieldName = 'PONum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTO.styMoney
          Width = 70
        end
        object tvPreItemsPOPrice: TcxGridDBColumn
          Caption = 'PO Price'
          DataBinding.FieldName = 'POPrice'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTO.styMoney
          VisibleForCustomization = False
          Width = 62
        end
        object tvPreItemsGLAccount: TcxGridDBColumn
          Caption = 'GL Account'
          DataBinding.FieldName = 'GLAccount'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.KeyFieldNames = 'Account'
          Properties.ListColumns = <
            item
              FieldName = 'Account'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsGLCodes
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTO.styMoney
          Width = 129
        end
        object tvPreItemsPONotes: TcxGridDBColumn
          Caption = 'PO/Receiver Notes'
          DataBinding.FieldName = 'PONotes'
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTO.styMoney
          Width = 135
        end
        object tvPreItemsAttentionNotes: TcxGridDBColumn
          Caption = 'Attn'
          DataBinding.FieldName = 'AttentionNotes'
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTO.styMoney
          Width = 135
        end
        object tvPreItemsAcct_Notes: TcxGridDBColumn
          Caption = 'Purchasing Notes'
          DataBinding.FieldName = 'Acct_Notes'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTO.styMoney
          Width = 100
        end
        object tvPreItemsInStock: TcxGridDBColumn
          Tag = 1
          Caption = 'In Stock'
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Buttons = <
            item
              Caption = 'In Stock'
              Kind = bkText
            end>
          Properties.ViewStyle = vsButtonsAutoWidth
          Properties.OnButtonClick = tvPreItemsInStockPropertiesButtonClick
          HeaderAlignmentHorz = taCenter
          Width = 52
        end
        object tvPreItemsReceived_Date: TcxGridDBColumn
          Caption = 'Received Date'
          DataBinding.FieldName = 'Received_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTO.styMoney
          Width = 55
        end
        object tvPreItemsPreOrderedBy: TcxGridDBColumn
          Caption = 'Pre Ordered By'
          DataBinding.FieldName = 'PreOrderedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPreItemsPreOrderedDate: TcxGridDBColumn
          Caption = 'Pre Order Date'
          DataBinding.FieldName = 'PreOrderedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.SaveTime = False
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTO.styMoney
          Width = 55
        end
        object tvPreItemsEarliestAvailableDate: TcxGridDBColumn
          Caption = 'Earliest Available Date'
          DataBinding.FieldName = 'EarliestAvailableDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.SaveTime = False
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPreItemsOrder_By: TcxGridDBColumn
          Caption = 'Ordered By'
          DataBinding.FieldName = 'Order_By'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPreItemsReceived_By: TcxGridDBColumn
          Caption = 'Received By'
          DataBinding.FieldName = 'Received_By'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPreItemsParts_CancelledDate: TcxGridDBColumn
          Caption = 'Parts Cancelled Date'
          DataBinding.FieldName = 'Parts_CancelledDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPreItemsItemSourceID: TcxGridDBColumn
          Caption = 'Pre Order Item'
          DataBinding.FieldName = 'ItemSourceID'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'N'
            'Y')
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPreItemsVendorReceiptDate: TcxGridDBColumn
          DataBinding.FieldName = 'VendorReceiptDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
        end
        object tvPreItemsVendorReceiptBy: TcxGridDBColumn
          DataBinding.FieldName = 'VendorReceiptBy'
          Visible = False
        end
        object tvPreItemsConfirmReceiptDate: TcxGridDBColumn
          DataBinding.FieldName = 'ConfirmReceiptDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
        end
        object tvPreItemsConfirmReceiptBy: TcxGridDBColumn
          DataBinding.FieldName = 'ConfirmReceiptBy'
          Visible = False
        end
        object tvPreItemsLeadDays: TcxGridDBColumn
          DataBinding.FieldName = 'LeadDays'
          Visible = False
        end
        object tvPreItemsArrivalDate: TcxGridDBColumn
          DataBinding.FieldName = 'ArrivalDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
        end
        object tvPreItemsPOLeadTime: TcxGridDBColumn
          Caption = 'PO Lead Time'
          DataBinding.FieldName = 'POLeadTime'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTO.styMoney
          VisibleForCustomization = False
          Width = 52
        end
        object tvPreItemsSalesTax: TcxGridDBColumn
          Caption = 'Sales Tax'
          DataBinding.FieldName = 'SalesTax'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPreItemsTaxable: TcxGridDBColumn
          DataBinding.FieldName = 'Taxable'
          HeaderAlignmentHorz = taCenter
        end
      end
      object lvItems: TcxGridLevel
        Caption = 'Orders'
        GridView = tvItems
      end
      object lvPreItems: TcxGridLevel
        Caption = 'Pre-Orders'
        GridView = tvPreItems
      end
    end
  end
  object pnlHeader: TPanel
    Left = 0
    Top = 41
    Width = 1774
    Height = 203
    Align = alTop
    TabOrder = 2
    object pnlMTOInfo: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 1772
      Height = 201
      Align = alClient
      AutoDrag = False
      Buttons = []
      Caption = 'MTO Information'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object Label17: TLabel
        Left = 44
        Top = 25
        Width = 35
        Height = 15
        Alignment = taRightJustify
        Caption = 'MTO #'
        Color = clBtnFace
        ParentColor = False
      end
      object Label18: TLabel
        Left = 51
        Top = 53
        Width = 28
        Height = 15
        Alignment = taRightJustify
        Caption = 'Job #'
      end
      object Label20: TLabel
        Left = 22
        Top = 82
        Width = 57
        Height = 15
        Alignment = taRightJustify
        Caption = 'Contractor'
      end
      object Label21: TLabel
        Left = 26
        Top = 111
        Width = 53
        Height = 15
        Alignment = taRightJustify
        Caption = 'Job Name'
      end
      object Label22: TLabel
        Left = 16
        Top = 140
        Width = 63
        Height = 15
        Alignment = taRightJustify
        Caption = 'Department'
      end
      object Label23: TLabel
        Left = 6
        Top = 169
        Width = 73
        Height = 15
        Alignment = taRightJustify
        Caption = 'Mgr Approval'
      end
      object Label1: TLabel
        Left = 218
        Top = 53
        Width = 21
        Height = 15
        Alignment = taRightJustify
        Caption = 'Part'
      end
      object Label11: TLabel
        Left = 300
        Top = 25
        Width = 106
        Height = 15
        Alignment = taRightJustify
        Caption = 'Committed Delivery'
      end
      object Label10: TLabel
        Left = 522
        Top = 25
        Width = 49
        Height = 15
        Caption = 'Mfg Start'
      end
      object Label24: TLabel
        Left = 315
        Top = 52
        Width = 91
        Height = 43
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Order Requestor Notes'
        WordWrap = True
      end
      object Label25: TLabel
        Left = 563
        Top = 169
        Width = 30
        Height = 15
        Caption = 'WO #'
      end
      object Label13: TLabel
        Left = 752
        Top = 25
        Width = 80
        Height = 15
        Caption = 'Logged In Date'
      end
      object Label7: TLabel
        Left = 690
        Top = 54
        Width = 142
        Height = 15
        Caption = 'Order Entry Complete Date'
      end
      object Label2: TLabel
        Left = 748
        Top = 83
        Width = 84
        Height = 15
        Caption = 'Orders Checked'
      end
      object Label14: TLabel
        Left = 762
        Top = 111
        Width = 70
        Height = 15
        Caption = 'Order Started'
      end
      object Label3: TLabel
        Left = 742
        Top = 140
        Width = 90
        Height = 15
        Caption = 'All Orders Placed'
      end
      object Label5: TLabel
        Left = 730
        Top = 169
        Width = 102
        Height = 15
        Caption = 'All Orders Received'
      end
      object Label12: TLabel
        Left = 1014
        Top = 25
        Width = 69
        Height = 15
        Caption = 'Logged In By'
      end
      object Label9: TLabel
        Left = 952
        Top = 53
        Width = 131
        Height = 15
        Caption = 'Order Entry Complete By'
      end
      object Label4: TLabel
        Left = 983
        Top = 82
        Width = 100
        Height = 15
        Caption = 'Orders Checked By'
      end
      object Label15: TLabel
        Left = 997
        Top = 111
        Width = 86
        Height = 15
        Caption = 'Order Started By'
      end
      object Label6: TLabel
        Left = 999
        Top = 140
        Width = 84
        Height = 15
        Caption = 'Order Placed By'
        Visible = False
      end
      object Label8: TLabel
        Left = 987
        Top = 169
        Width = 96
        Height = 15
        Caption = 'Order Received By'
        Visible = False
      end
      object Label16: TLabel
        Left = 1218
        Top = 25
        Width = 128
        Height = 15
        Alignment = taRightJustify
        Caption = 'Documentation/Photos:'
        WordWrap = True
      end
      object lblRelatedDocs: TLabel
        Left = 1213
        Top = 138
        Width = 68
        Height = 15
        Caption = 'Related Docs'
      end
      object Label19: TLabel
        Left = 1212
        Top = 169
        Width = 69
        Height = 15
        Caption = 'Cancel Order'
      end
      object lbAttention: TLabel
        Left = 1409
        Top = 123
        Width = 53
        Height = 15
        Caption = 'Attention:'
        Visible = False
      end
      object lbWOComment: TLabel
        Left = 1428
        Top = 148
        Width = 34
        Height = 15
        Caption = 'Notes:'
        Visible = False
      end
      object lbPreOrderStatus: TLabel
        Left = 1587
        Top = 174
        Width = 102
        Height = 15
        Caption = 'Ready To Pre-Order'
      end
      object edtMTO: TcxDBTextEdit
        Left = 85
        Top = 23
        DataBinding.DataField = 'ID'
        DataBinding.DataSource = dsMTO
        Enabled = False
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.LookAndFeel.Kind = lfUltraFlat
        Style.LookAndFeel.NativeStyle = False
        Style.IsFontAssigned = True
        StyleDisabled.LookAndFeel.Kind = lfUltraFlat
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleDisabled.TextColor = clBlack
        StyleFocused.LookAndFeel.Kind = lfUltraFlat
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.Kind = lfUltraFlat
        StyleHot.LookAndFeel.NativeStyle = False
        StyleReadOnly.LookAndFeel.Kind = lfUltraFlat
        StyleReadOnly.LookAndFeel.NativeStyle = False
        TabOrder = 0
        Width = 69
      end
      object edtJobNum: TcxDBTextEdit
        Left = 84
        Top = 50
        DataBinding.DataField = 'JobNum'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clBlack
        TabOrder = 1
        Width = 70
      end
      object edtPart: TcxDBTextEdit
        Left = 245
        Top = 50
        DataBinding.DataField = 'Part'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clBlack
        TabOrder = 2
        Width = 40
      end
      object edtContractor: TcxDBTextEdit
        Left = 85
        Top = 79
        DataBinding.DataField = 'Contractor'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clBlack
        TabOrder = 3
        Width = 200
      end
      object edtJobName: TcxDBTextEdit
        Left = 85
        Top = 108
        DataBinding.DataField = 'Job_Name'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clBlack
        TabOrder = 4
        Width = 200
      end
      object edtDepartment: TcxDBTextEdit
        Left = 85
        Top = 137
        DataBinding.DataField = 'Dept'
        DataBinding.DataSource = dsMTO
        Properties.Alignment.Horz = taCenter
        TabOrder = 5
        Width = 200
      end
      object cbManager: TcxDBLookupComboBox
        Left = 85
        Top = 166
        DataBinding.DataField = 'ApproveMgr'
        DataBinding.DataSource = dsMTO
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'FullName'
        Properties.ListColumns = <
          item
            FieldName = 'FullName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsApprovalList
        TabOrder = 6
        OnEnter = cbManagerEnter
        OnExit = cbManagerExit
        Width = 200
      end
      object edtMfgStart: TcxDBDateEdit
        Left = 577
        Top = 22
        DataBinding.DataField = 'Mfg_Start'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clBlack
        TabOrder = 7
        Width = 95
      end
      object mMTONotes: TcxDBMemo
        Left = 412
        Top = 50
        DataBinding.DataField = 'MTO_Notes'
        DataBinding.DataSource = dsMTO
        Properties.ScrollBars = ssVertical
        TabOrder = 8
        Height = 93
        Width = 262
      end
      object cbNo: TcxDBCheckBox
        Left = 365
        Top = 147
        Caption = 'No Materials to Order'
        DataBinding.DataField = 'No_Orders'
        DataBinding.DataSource = dsMTO
        Properties.NullStyle = nssUnchecked
        Properties.OnChange = cbNoPropertiesChange
        Style.TransparentBorder = False
        TabOrder = 9
      end
      object cbKnobsPulls: TcxDBCheckBox
        Left = 365
        Top = 170
        Caption = 'Knobs && Pulls Included'
        DataBinding.DataField = 'KPOrder'
        DataBinding.DataSource = dsMTO
        Enabled = False
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 10
      end
      object edWoNum: TcxDBTextEdit
        Left = 602
        Top = 166
        DataBinding.DataField = 'wonum'
        DataBinding.DataSource = dsMTO
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clBlack
        TabOrder = 11
        Width = 70
      end
      object edtLoggedInDate: TcxDBDateEdit
        Left = 838
        Top = 22
        DataBinding.DataField = 'MTO_LoggedInDate'
        DataBinding.DataSource = dsMTO
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ShowTime = False
        StyleDisabled.TextColor = clBlack
        TabOrder = 12
        Width = 95
      end
      object edtCompleteDate: TcxDBDateEdit
        Left = 838
        Top = 51
        DataBinding.DataField = 'MTO_Complete_Date'
        DataBinding.DataSource = dsMTO
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnCloseUp = edtCompleteDatePropertiesCloseUp
        Properties.OnEditValueChanged = edtCompleteDatePropertiesEditValueChanged
        StyleDisabled.TextColor = clBlack
        TabOrder = 13
        OnExit = edtCompleteDatePropertiesCloseUp
        Width = 95
      end
      object edtCheckedDate: TcxDBDateEdit
        Left = 838
        Top = 79
        DataBinding.DataField = 'MTO_Checked_Date'
        DataBinding.DataSource = dsMTO
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnCloseUp = edtCheckedDatePropertiesCloseUp
        Properties.OnEditValueChanged = edtCheckedDatePropertiesEditValueChanged
        StyleDisabled.TextColor = clBlack
        TabOrder = 14
        OnExit = edtCheckedDatePropertiesCloseUp
        Width = 95
      end
      object edtStartedDate: TcxDBDateEdit
        Left = 838
        Top = 108
        DataBinding.DataField = 'MTO_Started_Date'
        DataBinding.DataSource = dsMTO
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.OnCloseUp = edtStartedDatePropertiesCloseUp
        StyleDisabled.TextColor = clBlack
        TabOrder = 15
        OnExit = edtStartedDatePropertiesCloseUp
        Width = 95
      end
      object edtOrderDate: TcxDBDateEdit
        Left = 838
        Top = 137
        DataBinding.DataField = 'MTO_Ordered_Date'
        DataBinding.DataSource = dsMTO
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clBlack
        TabOrder = 16
        Width = 95
      end
      object edtReceivedDate: TcxDBDateEdit
        Left = 838
        Top = 166
        DataBinding.DataField = 'MTO_Received_Date'
        DataBinding.DataSource = dsMTO
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clBlack
        TabOrder = 17
        Width = 95
      end
      object edtCommDel: TcxDBDateEdit
        Left = 412
        Top = 22
        DataBinding.DataField = 'Committed_Delivery_Date'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clBlack
        TabOrder = 18
        Width = 95
      end
      object edtLoggedInBy: TcxDBTextEdit
        Left = 1089
        Top = 23
        DataBinding.DataField = 'MTO_LoggedInBy'
        DataBinding.DataSource = dsMTO
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clBlack
        TabOrder = 19
        Width = 100
      end
      object edtCompleteBy: TcxDBTextEdit
        Left = 1089
        Top = 51
        DataBinding.DataField = 'MTO_Complete_By'
        DataBinding.DataSource = dsMTO
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clBlack
        TabOrder = 20
        Width = 100
      end
      object edtCheckedBy: TcxDBTextEdit
        Left = 1089
        Top = 80
        DataBinding.DataField = 'MTO_Checked_By'
        DataBinding.DataSource = dsMTO
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clBlack
        TabOrder = 21
        Width = 100
      end
      object edtStartedBy: TcxDBTextEdit
        Left = 1089
        Top = 108
        DataBinding.DataField = 'MTO_Started_By'
        DataBinding.DataSource = dsMTO
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clBlack
        TabOrder = 22
        Width = 100
      end
      object edtOrderBy: TcxDBTextEdit
        Left = 1089
        Top = 137
        DataBinding.DataField = 'MTO_Ordered_By'
        DataBinding.DataSource = dsMTO
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clBlack
        TabOrder = 23
        Visible = False
        Width = 100
      end
      object edtReceivedBy: TcxDBTextEdit
        Left = 1089
        Top = 166
        DataBinding.DataField = 'MTO_Received_By'
        DataBinding.DataSource = dsMTO
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clBlack
        TabOrder = 24
        Visible = False
        Width = 100
      end
      object lbFileList: TListBox
        Left = 1227
        Top = 44
        Width = 160
        Height = 58
        ItemHeight = 15
        TabOrder = 25
      end
      object btnMTOadd: TBitBtn
        Left = 1227
        Top = 109
        Width = 75
        Height = 20
        Hint = 'Add files to the above list.'
        Caption = 'Add'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000130B0000130B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          33333333FF33333333FF333993333333300033377F3333333777333993333333
          300033F77FFF3333377739999993333333333777777F3333333F399999933333
          33003777777333333377333993333333330033377F3333333377333993333333
          3333333773333333333F333333333333330033333333F33333773333333C3333
          330033333337FF3333773333333CC333333333FFFFF77FFF3FF33CCCCCCCCCC3
          993337777777777F77F33CCCCCCCCCC3993337777777777377333333333CC333
          333333333337733333FF3333333C333330003333333733333777333333333333
          3000333333333333377733333333333333333333333333333333}
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        TabOrder = 26
        OnClick = btnMTOaddClick
      end
      object btnMTOremove: TBitBtn
        Left = 1312
        Top = 109
        Width = 75
        Height = 20
        Hint = 'Remove files from the above list'
        Caption = 'Delete'
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000130B0000130B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          333333333333333333FF33333333333330003333333333333777333333333333
          300033FFFFFF3333377739999993333333333777777F3333333F399999933333
          3300377777733333337733333333333333003333333333333377333333333333
          3333333333333333333F333333333333330033333F33333333773333C3333333
          330033337F3333333377333CC3333333333333F77FFFFFFF3FF33CCCCCCCCCC3
          993337777777777F77F33CCCCCCCCCC399333777777777737733333CC3333333
          333333377F33333333FF3333C333333330003333733333333777333333333333
          3000333333333333377733333333333333333333333333333333}
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        TabOrder = 27
        OnClick = btnMTOremoveClick
      end
      object edtRelatedDocs: TcxDBHyperLinkEdit
        Left = 1287
        Top = 135
        DataBinding.DataField = 'LinkToMTO'
        DataBinding.DataSource = dsMTO
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.Prefix = ''
        TabOrder = 28
        Width = 100
      end
      object edtCancelled: TcxDBDateEdit
        Left = 1287
        Top = 166
        DataBinding.DataField = 'MTO_Cancelled_Date'
        DataBinding.DataSource = dsMTO
        Properties.DateButtons = [btnClear, btnToday]
        Properties.OnEditValueChanged = edtCancelledPropertiesEditValueChanged
        StyleDisabled.TextColor = clBlack
        TabOrder = 29
        Width = 100
      end
      object btnSpecialMaterials: TButton
        Left = 1516
        Top = 21
        Width = 143
        Height = 25
        Caption = 'Special Materials'
        TabOrder = 30
        WordWrap = True
        OnClick = btnSpecialMaterialsClick
      end
      object btnSpecialHardware: TButton
        Left = 1516
        Top = 52
        Width = 143
        Height = 26
        Caption = 'Special Hardware'
        TabOrder = 31
        WordWrap = True
        OnClick = btnSpecialHardwareClick
      end
      object edtAttention: TcxDBTextEdit
        Left = 1468
        Top = 120
        DataBinding.DataField = 'Attention'
        DataBinding.DataSource = dsMTO
        Properties.Alignment.Horz = taCenter
        TabOrder = 32
        Visible = False
        Width = 257
      end
      object edtWOComment: TcxDBTextEdit
        Left = 1468
        Top = 145
        DataBinding.DataField = 'WOComment'
        DataBinding.DataSource = dsMTO
        Properties.Alignment.Horz = taCenter
        TabOrder = 33
        Visible = False
        Width = 257
      end
      object cxDBCheckBox1: TcxDBCheckBox
        Left = 1424
        Top = 173
        Caption = 'Has Pre-Order Materials - '
        DataBinding.DataField = 'HasPreOrderMaterials'
        DataBinding.DataSource = dsMTO
        Properties.NullStyle = nssUnchecked
        Properties.ReadOnly = True
        Style.TransparentBorder = False
        TabOrder = 34
      end
      object btnOrderMaterials: TButton
        Left = 1516
        Top = 84
        Width = 143
        Height = 26
        Caption = 'Order Materials'
        TabOrder = 35
        WordWrap = True
        OnClick = btnOrderMaterialsClick
      end
    end
  end
  object ActionList1: TActionList
    Images = dmMTO.imgList
    OnUpdate = ActionList1Update
    Left = 528
    Top = 120
    object acSave: TAction
      Caption = 'Save Changes'
      Hint = 'Save Changes'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel Changes'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object datMTO: TFDQuery
    AfterOpen = datMTOAfterOpen
    BeforePost = datMTOBeforePost
    Connection = dmMTO.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM MTO'
      'WHERE ID = :MTOID')
    Left = 304
    Top = 120
    ParamData = <
      item
        Name = 'MTOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsMTO: TDataSource
    DataSet = datMTO
    Left = 304
    Top = 176
  end
  object qryApprovalList: TFDQuery
    Connection = dmMTO.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT FullName '
      'FROM gasBinder.dbo.Users '
      'WHERE ApproveMTO = 1')
    Left = 56
    Top = 608
  end
  object dsApprovalList: TDataSource
    DataSet = qryApprovalList
    Left = 88
    Top = 608
  end
  object qryApprovalListActive: TFDQuery
    Connection = dmMTO.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT FullName'
      'FROM gasBinder.dbo.Users '
      'WHERE ApproveMTO = 1 AND Status = '#39'ENABLED'#39' ')
    Left = 120
    Top = 608
  end
  object qryMTOApprovals: TFDQuery
    Connection = dmMTO.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      
        'SELECT UserID, ApproveMTO, AllowMTO, AllowMTOAdmin, AllowMTODele' +
        'te '
      'FROM gasBinder.dbo.Users '
      'WHERE UserID = :UserID')
    Left = 448
    Top = 120
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = 'DavidT'
      end>
  end
  object JvOpenDialog1: TJvOpenDialog
    Filter = 'All Files|*.*'
    Options = [ofHideReadOnly, ofAllowMultiSelect, ofEnableSizing]
    Height = 447
    Width = 563
    Left = 814
    Top = 2
  end
  object datItems: TFDQuery
    BeforePost = datItemsBeforePost
    AfterPost = datItemsAfterPost
    OnNewRecord = datItemsNewRecord
    Connection = dmMTO.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM MTO_Orders'
      'WHERE MTO_ID = :MTOID'
      '')
    Left = 376
    Top = 340
    ParamData = <
      item
        Name = 'MTOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsItems: TDataSource
    DataSet = datItems
    Left = 424
    Top = 340
  end
  object datPreItems: TFDQuery
    BeforePost = datItemsBeforePost
    AfterPost = datItemsAfterPost
    OnNewRecord = datPreItemsNewRecord
    Connection = dmMTO.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM MTO_Orders'
      
        'WHERE MTO_ID = :MTOID AND ItemSourceID = '#39'Y'#39' AND Order_Date IS N' +
        'ULL'
      '')
    Left = 376
    Top = 396
    ParamData = <
      item
        Name = 'MTOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsPreItems: TDataSource
    DataSet = datPreItems
    Left = 424
    Top = 396
  end
  object pmItemInfo: TPopupMenu
    Left = 96
    Top = 411
    object POGLAccountandFreight1: TMenuItem
      Caption = 'PO GL Account and Freight'
      OnClick = POGLAccountandFreight1Click
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object Taxable1: TMenuItem
      Caption = 'Taxable / Non Taxable'
      OnClick = Taxable1Click
    end
  end
  object pmPreItemInfo: TPopupMenu
    Left = 96
    Top = 467
    object POGLAccountandFreight2: TMenuItem
      Caption = 'PO GL Account and Freight'
      OnClick = POGLAccountandFreight2Click
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object MenuItem3: TMenuItem
      Caption = 'Taxable / Non Taxable'
      OnClick = MenuItem3Click
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link3
    PreviewOptions.WindowState = wsMaximized
    Version = 0
    Left = 1008
    Top = 410
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = pnlHeader
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45741.302922442130000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
    object dxComponentPrinter1Link2: TdxGridReportLink
      Active = True
      Component = grdMTO
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45741.302922500000000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
    object dxComponentPrinter1Link3: TdxCompositionReportLink
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date Printed][Time Printed]')
      PrinterPage.PageFooter.Font.Charset = DEFAULT_CHARSET
      PrinterPage.PageFooter.Font.Color = clBlack
      PrinterPage.PageFooter.Font.Height = -11
      PrinterPage.PageFooter.Font.Name = 'Tahoma'
      PrinterPage.PageFooter.Font.Style = [fsBold]
      PrinterPage.PageFooter.LeftTitle.Strings = (
        '')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45555.442449872690000000
      ReportDocument.IsCaptionAssigned = True
      ShrinkToPageWidth = True
      Items = <
        item
          ReportLink = dxComponentPrinter1Link1
          BuiltInCompositionItem = True
        end
        item
          ReportLink = dxComponentPrinter1Link2
          BuiltInCompositionItem = True
        end>
      StartEachItemFromNewPage = False
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object datNewMTO: TFDQuery
    Connection = dmMTO.conMPCS
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      'DECLARE @WONUM VARCHAR(50) = :WONUM'
      'DECLARE @ID INT '
      ''
      
        'INSERT INTO MTO (JobID, WONUM, MTO_LoggedInDate, MTO_LoggedInBy)' +
        ' '
      #9'VALUES (@JOBID, @WONUM, GETDATE(), @USERID)'
      ''
      'SET @ID = @@IDENTITY'
      ''
      'SELECT @ID AS MTOID')
    Left = 232
    Top = 430
    ParamData = <
      item
        Name = 'JOBID'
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
        Name = 'WONUM'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryMTOIDJobID: TFDQuery
    Connection = dmMTO.conMPCS
    SQL.Strings = (
      'SELECT ID '
      'FROM MTO '
      'WHERE JobID = :JobID')
    Left = 232
    Top = 486
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryOptionsPricing: TFDQuery
    Connection = dmMTO.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT TOP 1 OPID, Dist_Cost, Dist_LeadTime'
      'FROM OptionsPricing '
      'WHERE VendorPartNum =:PartNum')
    Left = 368
    Top = 462
    ParamData = <
      item
        Name = 'PARTNUM'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object cmdAddVendor: TFDCommand
    Connection = dmMTO.conMPCS
    CommandText.Strings = (
      'INSERT INTO _MTO_Vendor (Name) VALUES (:VendorName)')
    ParamData = <
      item
        Name = 'VENDORNAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 320
    Top = 550
  end
  object qryVendors: TFDQuery
    Connection = dmMTO.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT Name AS VendorName'
      'FROM dbo._MTO_Vendor'
      'ORDER BY Name')
    Left = 760
    Top = 430
  end
  object dsVendors: TDataSource
    DataSet = qryVendors
    Left = 760
    Top = 462
  end
  object updMTOMfgStart: TFDCommand
    Connection = dmMTO.conMPCS
    CommandText.Strings = (
      'DECLARE @MTOID INT = :MTOID'
      'DECLARE @JOBID INT'
      ''
      'SET @JOBID = (SELECT M.JobID FROM MTO M WHERE M.ID = @MTOID)'
      ''
      'UPDATE MTO SET Mfg_Start = JD.Mfg_Start'
      'FROM MTO M'
      '   INNER JOIN PCJobData JD ON JD.ID = M.JobID'
      'WHERE M.JobID = @JOBID')
    ParamData = <
      item
        Name = 'MTOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 576
    Top = 646
  end
  object qryGLCodes: TFDQuery
    Connection = dmMTO.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT Account, AccountDesc '
      'FROM _MTO_Sage_GLAccount ')
    Left = 792
    Top = 430
  end
  object dsGLCodes: TDataSource
    DataSet = qryGLCodes
    Left = 792
    Top = 462
  end
  object updWorkOrder: TFDCommand
    Connection = dmMTO.conMPCS
    CommandText.Strings = (
      'DECLARE @MTOID INT = :MTOID'
      'DECLARE @EXPECTEDDATE DATETIME'
      'DECLARE @CHECKDATE DATETIME'
      'DECLARE @WONUM VARCHAR(10)'
      'DECLARE @NOORDERS BIT'
      ''
      'SET @EXPECTEDDATE ='
      #9'(SELECT TOP(1) Expected_Date '
      #9'FROM MTO_Orders '
      #9'WHERE MTO_ID = @MTOID AND Parts_CancelledDate IS NULL '
      #9'ORDER BY Expected_Date DESC )'
      ''
      'SELECT '
      #9' @WONUM = WONum '
      #9',@NOORDERS = No_Orders'
      #9',@CHECKDATE = MTO_Checked_Date'
      'FROM MTO WHERE ID = @MTOID'
      ''
      'IF LEN(@WONUM) > 0'
      'BEGIN'
      #9'UPDATE Workorder '
      #9#9'SET MTO_Checked_Date = @CHECKDATE'
      #9#9',MTO_Expected_Date = @EXPECTEDDATE '
      #9'WHERE wonum = @WONUM'
      ''
      #9'IF @NOORDERS = 1'
      #9'BEGIN'
      
        #9#9'UPDATE Workorder SET MTO_Expected_Date = '#39'1/1/1900'#39' WHERE WoNu' +
        'm = @WONUM'
      #9'END'
      'END')
    ParamData = <
      item
        Name = 'MTOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 576
    Top = 534
  end
  object spUpdateMTODatesandStage: TFDStoredProc
    Connection = dmMTO.conMPCS
    StoredProcName = 'mpcs.dbo.spUpdateMTODatesandStage'
    Left = 576
    Top = 478
    ParamData = <
      item
        Position = 1
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        ParamType = ptResult
      end>
  end
  object updPCJobDataChecked: TFDCommand
    Connection = dmMTO.conMPCS
    CommandText.Strings = (
      'DECLARE @MTOID INT = :MTOID'
      'DECLARE @JOBID INT'
      'DECLARE @CHECKEDDATE DATETIME'
      ''
      'SET @JOBID = (SELECT M.JobID FROM MTO M WHERE M.ID = @MTOID)'
      
        'SET @CHECKEDDATE = (SELECT MTO_Checked_Date FROM MTO M WHERE M.I' +
        'D = @MTOID)'
      ''
      
        'UPDATE PCJobData SET MTO_Checked_Date = @CHECKEDDATE WHERE ID = ' +
        '@JOBID'
      '')
    ParamData = <
      item
        Name = 'MTOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 576
    Top = 590
  end
  object updMTOLink: TFDCommand
    Connection = dmMTO.conMPCS
    CommandText.Strings = (
      'DECLARE @MTOID INT = :MTOID'
      
        'DECLARE @PATH VARCHAR(250) = '#39'\\<AppServer>\Document Management ' +
        'Share2\MTO'#39
      'DECLARE @APPSERVER VARCHAR(250)'
      ''
      
        'SET @APPSERVER = (SELECT TOP 1 AppServer FROM gasBinder.dbo.gasB' +
        'inderPrefs)'
      ''
      'UPDATE MTO '
      
        #9'SET LinkToMTO = REPLACE(@PATH, '#39'<AppServer>'#39',@APPSERVER)+'#39'\'#39'+CA' +
        'ST(@MTOID AS VARCHAR(10)) '
      'WHERE ID = @MTOID'
      '')
    ParamData = <
      item
        Name = 'MTOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 776
    Top = 582
  end
  object updMTOGLAccount: TFDCommand
    Connection = dmMTO.conMPCS
    CommandText.Strings = (
      'DECLARE @MTOID INT = :MTOID'
      'DECLARE @GLACCOUNT VARCHAR(250)'
      ''
      ''
      
        'SELECT @GLACCOUNT = (LEFT((SELECT ISNULL(GLAccount,'#39#39')+'#39', '#39' FROM' +
        ' MTO_Orders TC WHERE TC.MTO_ID = M.ID AND LEN(ISNULL(TC.GLAccoun' +
        't,'#39#39')) <> 0 GROUP BY ISNULL(GLAccount,'#39#39') FOR XML PATH('#39#39')),LEN(' +
        '(SELECT ISNULL(GLAccount,'#39#39')+'#39', '#39' FROM MTO_Orders TC WHERE TC.MT' +
        'O_ID = M.ID AND LEN(ISNULL(TC.GLAccount,'#39#39')) <> 0 GROUP BY ISNUL' +
        'L(GLAccount,'#39#39') FOR XML PATH('#39#39'))) - 1))'
      'FROM MTO M'
      #9'INNER JOIN  '
      #9'(SELECT '
      #9#9'M.ID'
      
        #9#9',LEFT((SELECT ISNULL(GLAccount,'#39#39')+'#39', '#39' FROM MTO_Orders TC WHE' +
        'RE TC.MTO_ID = M.ID AND LEN(ISNULL(TC.GLAccount,'#39#39')) <> 0 GROUP ' +
        'BY ISNULL(GLAccount,'#39#39') FOR XML PATH('#39#39')),'
      
        #9#9#9'LEN((SELECT ISNULL(GLAccount,'#39#39')+'#39', '#39' FROM MTO_Orders TC WHER' +
        'E TC.MTO_ID = M.ID AND LEN(ISNULL(TC.GLAccount,'#39#39')) <> 0 GROUP B' +
        'Y ISNULL(GLAccount,'#39#39') FOR XML PATH('#39#39'))) - 1)'#9'AS GLAccounts'
      #9'FROM MTO M'
      
        #9#9'INNER JOIN MTO_Orders D ON D.MTO_ID = M.ID AND LEN(ISNULL(D.GL' +
        'Account,'#39#39')) > 0'
      #9'WHERE M.ID = @MTOID'
      #9'GROUP BY M.ID) GL ON GL.ID = M.ID'
      ''
      'UPDATE MTO SET GLAccount = @GLACCOUNT WHERE ID = @MTOID')
    ParamData = <
      item
        Name = 'MTOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 776
    Top = 638
  end
  object SaveDialog1: TSaveDialog
    Left = 954
    Top = 410
  end
  object spSendSQLEmail: TFDStoredProc
    Connection = dmMTO.conMPCS
    StoredProcName = 'mpcs.dbo.spSendSQLEmail'
    Left = 576
    Top = 436
    ParamData = <
      item
        Position = 1
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        ParamType = ptResult
      end
      item
        Position = 2
        Name = '@USER'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 3
        Name = '@RECIPIENTS'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 4
        Name = '@SUBJECT'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 5
        Name = '@HTMLBODY'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 6
        Name = '@ATTACHMENT'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end>
  end
  object qryEmailRecipients: TFDQuery
    Connection = dmMTO.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT FullName, Email '
      'FROM gasBinder.dbo.Users'
      'WHERE FullName = :FullName')
    Left = 96
    Top = 532
    ParamData = <
      item
        Name = 'FULLNAME'
        DataType = ftString
        ParamType = ptInput
        Value = 'David Thomson'
      end>
  end
  object insAssignPONumber: TFDCommand
    Connection = dmMTO.conMPCS
    CommandText.Strings = (
      'DECLARE @USERID VARCHAR(50) = :UserID'
      'DECLARE @MTOID INT = :MTOID'
      ''
      'DECLARE @MTO TABLE ('
      #9'ID INT, '
      #9'MTO_ID INT, '
      #9'Dist VARCHAR(50),'
      #9'PONum INT,'
      #9'Department VARCHAR(50),'
      #9'JobID INT)'
      ''
      'INSERT INTO @MTO'
      'SELECT '
      #9'O.ID'
      #9',O.MTO_ID'
      #9',O.Dist'
      #9',O.PONum'
      #9',O.Department'
      #9',M.JobID'
      'FROM MTO_Orders O'
      #9'INNER JOIN MTO M ON M.ID = O.MTO_ID'
      'WHERE MTO_ID = @MTOID'
      #9'AND LEN(ISNULL(Dist,'#39#39')) > 0'
      #9'AND LEN(ISNULL(PONum,'#39#39')) = 0'
      ''
      'IF CURSOR_STATUS('#39'global'#39','#39'cursorTable'#39')>=-1'
      'BEGIN'
      #9'DEALLOCATE cursorTable'
      'END'
      ' '
      'DECLARE @DIST VARCHAR(50)'
      'DECLARE @JOBID INT'
      ' '
      'DECLARE cursorTable CURSOR FOR'
      'SELECT DISTINCT Dist, JobID FROM @MTO'
      ' '
      'OPEN cursorTable'
      ' '
      '-- Perform the first fetch.'
      'FETCH NEXT FROM cursorTable INTO @DIST, @JOBID'
      ' '
      
        '-- Check @@FETCH_STATUS to see if there are any more rows to fet' +
        'ch.'
      'WHILE @@FETCH_STATUS = 0'
      'BEGIN'
      '   -- This is executed as long as the previous fetch succeeds.'
      '   -- Do stuff'
      
        #9'INSERT INTO _MTO_PurchaseOrders (Vendor, JobID, Description) VA' +
        'LUES (@DIST, @JOBID, '#39'MTO: '#39'+CAST(@MTOID AS VARCHAR(10)))'#9
      #9'UPDATE @MTO SET PONum = @@IDENTITY WHERE Dist = @DIST'
      ' '
      #9'FETCH NEXT FROM cursorTable INTO @DIST, @JOBID'
      'END'
      ' '
      'CLOSE cursorTable;'
      'DEALLOCATE cursorTable;'
      ' '
      'SELECT * FROM @MTO ORDER BY PONum'
      ''
      'UPDATE _MTO_PurchaseOrders SET '
      #9'Date_Issued = GETDATE(),'
      #9'Issued_By = @USERID,'
      #9'POType = '#39'MTO'#39','
      #9'Department = M.Department,'
      #9'Vendor = M.Dist,'
      #9'ProductLine = '#39'Cabinet'#39
      'FROM _MTO_PurchaseOrders PO'
      #9'INNER JOIN @MTO M ON M.PONum = PO.PO_Num'
      ''
      'UPDATE MTO_Orders'
      #9'SET PONum = CAST(M.PONum AS VARCHAR(50))'
      'FROM MTO_Orders O'
      #9'INNER JOIN @MTO M ON M.ID = O.ID'
      '')
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MTOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 720
    Top = 4
  end
  object qryPreOrderStatus: TFDQuery
    Connection = dmMTO.conMPCS
    SQL.Strings = (
      'SELECT '
      #9' MTO_ID'
      
        #9',SUM(CASE WHEN ITEMSourceID = '#39'Y'#39' THEN 1 ELSE 0 END) AS PreOrde' +
        'rItems'
      
        #9',SUM(CASE WHEN ItemSourceID = '#39'Y'#39' AND ReadyToPreOrderDate IS NO' +
        'T NULL THEN 1 ELSE 0 END) AS PreOrderItemsReady'
      #9',COUNT(*) AS TotalItems'
      #9',CASE '
      
        #9#9'WHEN (SUM(CASE WHEN ITEMSourceID = '#39'Y'#39' THEN 1 ELSE 0 END) = 0)' +
        ' THEN '#39'No Pre-Order Items Identified'#39
      
        #9#9'WHEN (SUM(CASE WHEN ITEMSourceID = '#39'Y'#39' THEN 1 ELSE 0 END) = SU' +
        'M(CASE WHEN ItemSourceID = '#39'Y'#39' AND ReadyToPreOrderDate IS NOT NU' +
        'LL THEN 1 ELSE 0 END)) THEN '#39'Complete Ready To Pre-Order'#39
      
        #9#9'WHEN (SUM(CASE WHEN ItemSourceID = '#39'Y'#39' AND ReadyToPreOrderDate' +
        ' IS NOT NULL THEN 1 ELSE 0 END) = 0) THEN '#39'Items Identified, Not' +
        ' Ready To Order'#39
      
        #9#9'WHEN (SUM(CASE WHEN ITEMSourceID = '#39'Y'#39' THEN 1 ELSE 0 END) <> S' +
        'UM(CASE WHEN ItemSourceID = '#39'Y'#39' AND ReadyToPreOrderDate IS NOT N' +
        'ULL THEN 1 ELSE 0 END)) THEN '#39'Partially Ready To Pre-Order'#39
      #9' END AS PreOrderStatus'
      'FROM MTO M '
      #9'LEFT OUTER JOIN MTO_Orders MO ON M.ID = MO.MTO_ID'
      'WHERE M.ID = :MTOID'
      'GROUP BY '
      #9'MTO_ID')
    Left = 168
    Top = 388
    ParamData = <
      item
        Name = 'MTOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryJobInfo: TFDQuery
    Connection = dmMTO.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT JD.JobNum'
      #9',JD.Part'
      #9',JD.Contractor'
      #9',JD.Job_Name'
      #9',JD.Committed_Delivery_Date'
      #9',JD.Mfg_Start'
      #9',JD.Two_Week_Call'
      #9',JD.One_Week_Call'
      #9',JD.Two_Day_Call'
      #9',JD.HasPreOrderMaterials'
      'FROM dbo.PCJobData JD '
      'WHERE JD.ID = :JobID')
    Left = 1008
    Top = 588
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 1008
    Top = 636
  end
  object qryMaterialClass: TFDQuery
    Connection = dmMTO.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM MTO_Material_Class'
      'ORDER BY Description')
    Left = 224
    Top = 628
  end
  object dsMaterialClass: TDataSource
    DataSet = qryMaterialClass
    Left = 256
    Top = 628
  end
  object updEdgeBandingAllocated: TFDCommand
    Connection = dmMTO.conMPCS
    CommandText.Strings = (
      'DECLARE @MTOID INT = :MTOID'
      ''
      ';WITH ToAllocate AS '
      #9'(SELECT M.JobID, MO.ID AS ItemID, SUM(MO.Qty) AS Qty'
      #9'FROM MTO_Orders MO'
      #9#9'INNER JOIN MTO M ON M.ID = MO.MTO_ID'
      
        #9#9'INNER JOIN (SELECT ID, JobNum FROM PCJobData) JD ON JD.ID = M.' +
        'JobID'
      #9'WHERE MTO_ID = @MTOID'
      #9#9'AND JD.JobNum <> 1'
      #9#9'AND MO.MaterialClassID = 1'
      #9'GROUP BY M.JobID, MO.ID'
      #9'HAVING ISNULL(SUM(Qty),0) <> 0)'
      ''
      ' MERGE EdgeBandingAllocation ea'
      
        ' USING ToAllocate ta ON ta.JobID = ea.JobID AND ta.ItemID = ea.I' +
        'temID'
      ' WHEN MATCHED THEN UPDATE SET ea.Qty = ta.Qty'
      
        ' WHEN NOT MATCHED BY TARGET THEN INSERT (JobID, ItemID, Qty) VAL' +
        'UES (ta.JobID, ta.ItemID, ta.Qty);'
      '')
    ParamData = <
      item
        Name = 'MTOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 424
    Top = 628
  end
  object qryEmailBody: TFDQuery
    Connection = dmMTO.conMPCS
    SQL.Strings = (
      'SELECT PartDescription'
      'FROM MTO_Orders'
      'WHERE MTO_ID = :MTOID')
    Left = 928
    Top = 508
    ParamData = <
      item
        Name = 'MTOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 33596
      end>
  end
end
