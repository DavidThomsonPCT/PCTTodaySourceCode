inherited frmPhoneList: TfrmPhoneList
  Left = 2104
  Top = 53
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'PhoneList'
  ClientHeight = 955
  ClientWidth = 1233
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1251
  ExplicitHeight = 996
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 936
    Width = 1233
    ExplicitTop = 936
    ExplicitWidth = 1233
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1233
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 258
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmPhoneList.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPhoneList1
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPhoneList1
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object ToolButton2: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 3
        Style = tbsSeparator
      end
    end
  end
  object cxPageControl1: TcxPageControl [2]
    Left = 0
    Top = 41
    Width = 1233
    Height = 895
    Align = alClient
    TabOrder = 2
    Properties.ActivePage = tsEmployeeExt
    Properties.CustomButtons.Buttons = <>
    ClientRectBottom = 895
    ClientRectRight = 1233
    ClientRectTop = 24
    object tsEmployeeExt: TcxTabSheet
      Caption = 'Employee Ext'
      ImageIndex = 0
      object pnlRight: TPanel
        Left = 881
        Top = 0
        Width = 352
        Height = 871
        Align = alClient
        TabOrder = 0
        object Panel2: TPanel
          Left = 1
          Top = 1
          Width = 350
          Height = 32
          Align = alTop
          TabOrder = 0
          object cxHyperLinkEdit1: TcxHyperLinkEdit
            Left = 80
            Top = 5
            Properties.Alignment.Horz = taCenter
            Properties.ReadOnly = True
            Properties.UsePrefix = upNever
            TabOrder = 0
            Text = 'www.precisioncabinets.com'
            Width = 161
          end
        end
        object grdAux: TcxGrid
          Left = 1
          Top = 33
          Width = 350
          Height = 416
          Align = alTop
          TabOrder = 1
          object tvAux: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            OnEditing = tvPhoneList1Editing
            DataController.DataSource = dsAux
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.KeyFieldNames = 'ID'
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsBehavior.CellHints = True
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsView.CellAutoHeight = True
            OptionsView.GroupByBox = False
            OptionsView.HeaderAutoHeight = True
            Styles.ContentOdd = dmPhoneList.styOddRow
            Styles.Header = styHeader
            OnCustomDrawColumnHeader = tvPhoneList1CustomDrawColumnHeader
            object tvAuxID: TcxGridDBColumn
              DataBinding.FieldName = 'ID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 45
            end
            object tvAuxDescription: TcxGridDBColumn
              DataBinding.FieldName = 'Description'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 150
            end
            object tvAuxExtension: TcxGridDBColumn
              Caption = 'Ext.'
              DataBinding.FieldName = 'Extension'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 40
            end
            object tvAuxPhone: TcxGridDBColumn
              DataBinding.FieldName = 'Phone'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 95
            end
          end
          object lvAux: TcxGridLevel
            GridView = tvAux
          end
        end
      end
      object pnlLeft: TPanel
        Left = 0
        Top = 0
        Width = 881
        Height = 871
        Align = alLeft
        TabOrder = 1
        object Panel1: TPanel
          Left = 1
          Top = 1
          Width = 879
          Height = 32
          Align = alTop
          TabOrder = 0
          object cxLabel1: TcxLabel
            Left = 37
            Top = 1
            Caption = 'Precision Cabinets'
            ParentFont = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -21
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.TextStyle = [fsBold]
            Style.IsFontAssigned = True
            TabOrder = 0
          end
          object cxLabel2: TcxLabel
            Left = 372
            Top = 5
            Caption = '15 Middlefield Court, Brentwood, CA 94513'
            ParentFont = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -16
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 1
          end
        end
        object grdPhoneList1: TcxGrid
          Left = 1
          Top = 33
          Width = 880
          Height = 837
          Align = alLeft
          TabOrder = 1
          object tvPhoneList1: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            OnEditing = tvPhoneList1Editing
            DataController.DataSource = dsBrentWoodPhoneList
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.KeyFieldNames = 'RowID'
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
              end
              item
                Format = ',0'
                Kind = skSum
              end>
            DataController.Summary.SummaryGroups = <>
            Filtering.ColumnFilteredItemsList = True
            OptionsBehavior.CellHints = True
            OptionsCustomize.ColumnHidingOnGrouping = False
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsSelection.InvertSelect = False
            OptionsView.CellAutoHeight = True
            OptionsView.GroupByBox = False
            OptionsView.HeaderAutoHeight = True
            Styles.ContentOdd = styPhoneOdd
            Styles.Header = styHeader
            OnCustomDrawColumnHeader = tvPhoneList1CustomDrawColumnHeader
            object tvPhoneList1EmployeeID1: TcxGridDBColumn
              Caption = 'Emp.ID'
              DataBinding.FieldName = 'EmployeeID1'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvPhoneList1Extension1: TcxGridDBColumn
              Caption = 'Ext.'
              DataBinding.FieldName = 'Extension1'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmPhoneList.styBold
              Width = 45
            end
            object tvPhoneList1FullName1: TcxGridDBColumn
              Caption = 'Name'
              DataBinding.FieldName = 'FullName1'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 150
            end
            object tvPhoneList1JobTitle1: TcxGridDBColumn
              Caption = 'Title'
              DataBinding.FieldName = 'JobTitle1'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Styles.Content = styJobTitle
              Width = 230
            end
            object tvPhoneList1EmployeeID2: TcxGridDBColumn
              Caption = 'Emp.ID'
              DataBinding.FieldName = 'EmployeeID2'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvPhoneList1Extension2: TcxGridDBColumn
              Caption = 'Ext.'
              DataBinding.FieldName = 'Extension2'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmPhoneList.styBold
              Width = 45
            end
            object tvPhoneList1FullName2: TcxGridDBColumn
              Caption = 'Name'
              DataBinding.FieldName = 'FullName2'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 150
            end
            object tvPhoneList1JobTitle2: TcxGridDBColumn
              Caption = 'Title'
              DataBinding.FieldName = 'JobTitle2'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Styles.Content = styJobTitle
              Width = 230
            end
          end
          object lvPhoneList1: TcxGridLevel
            GridView = tvPhoneList1
          end
        end
      end
    end
    object tsPDSCellPhone: TcxTabSheet
      Caption = 'PCT Cell Phone'
      ImageIndex = 1
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object grdCell1: TcxGrid
        Left = 0
        Top = 0
        Width = 297
        Height = 871
        Align = alLeft
        TabOrder = 0
        object tvCell1: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsCell1
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'EmployeeID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmPhoneList.styOddRow
          Styles.Header = styPhoneOdd
          object tvCell1EmployeeID: TcxGridDBColumn
            Caption = 'Employee ID'
            DataBinding.FieldName = 'EmployeeID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvCell1LocationID: TcxGridDBColumn
            Caption = 'Location ID'
            DataBinding.FieldName = 'LocationID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvCell1FullName: TcxGridDBColumn
            Caption = 'Name'
            DataBinding.FieldName = 'FullName'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 175
          end
          object tvCell1CellPhone: TcxGridDBColumn
            Caption = 'Cell Phone'
            DataBinding.FieldName = 'CellPhone'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 105
          end
          object tvCell1JobTitle: TcxGridDBColumn
            DataBinding.FieldName = 'JobTitle'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 125
          end
        end
        object lvCell1: TcxGridLevel
          GridView = tvCell1
        end
      end
      object grdCell2: TcxGrid
        Left = 297
        Top = 0
        Width = 296
        Height = 871
        Align = alLeft
        TabOrder = 1
        object tvCell2: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsCell2
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmPhoneList.styOddRow
          Styles.Header = styPhoneOdd
          object tvCell2EmployeeID: TcxGridDBColumn
            Caption = 'Employee ID'
            DataBinding.FieldName = 'EmployeeID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvCell2LocationID: TcxGridDBColumn
            Caption = 'Location ID'
            DataBinding.FieldName = 'LocationID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvCell2FullName: TcxGridDBColumn
            Caption = 'Name'
            DataBinding.FieldName = 'FullName'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 175
          end
          object tvCell2CellPhone: TcxGridDBColumn
            Caption = 'Cell Phone'
            DataBinding.FieldName = 'CellPhone'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 105
          end
          object tvCell2JobTitle: TcxGridDBColumn
            Caption = 'Job Title'
            DataBinding.FieldName = 'JobTitle'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 125
          end
        end
        object lvCell2: TcxGridLevel
          GridView = tvCell2
        end
      end
      object grdCell3: TcxGrid
        Left = 593
        Top = 0
        Width = 313
        Height = 871
        Align = alLeft
        TabOrder = 2
        object tvCell3: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsCell3
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmPhoneList.styOddRow
          Styles.Header = styPhoneOdd
          object tvCell3EmployeeID: TcxGridDBColumn
            Caption = 'Employee ID'
            DataBinding.FieldName = 'EmployeeID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvCell3LocationID: TcxGridDBColumn
            Caption = 'Location ID'
            DataBinding.FieldName = 'LocationID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvCell3FullName: TcxGridDBColumn
            Caption = 'Name'
            DataBinding.FieldName = 'FullName'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 150
          end
          object tvCell3CellPhone: TcxGridDBColumn
            Caption = 'Cell Phone'
            DataBinding.FieldName = 'CellPhone'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 105
          end
          object tvCell3JobTitle: TcxGridDBColumn
            Caption = 'Job Title'
            DataBinding.FieldName = 'JobTitle'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 125
          end
        end
        object lvCell3: TcxGridLevel
          GridView = tvCell3
        end
      end
    end
    object tsPDS: TcxTabSheet
      Caption = 'PDS Employee Cell'
      ImageIndex = 2
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object grdPDS: TcxGrid
        Left = 0
        Top = 0
        Width = 593
        Height = 871
        Align = alLeft
        TabOrder = 0
        object tvPDS: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnEditing = tvPhoneList1Editing
          DataController.DataSource = dsPDSPhoneList
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmPhoneList.styOddRow
          Styles.Header = styPhoneOdd
          object tvPDSEmployeeID: TcxGridDBColumn
            Caption = 'Employee ID'
            DataBinding.FieldName = 'EmployeeID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvPDSLocationID: TcxGridDBColumn
            Caption = 'Location ID'
            DataBinding.FieldName = 'LocationID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvPDSFullName: TcxGridDBColumn
            Caption = 'Name'
            DataBinding.FieldName = 'FullName'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 250
          end
          object tvPDSDeskPhone: TcxGridDBColumn
            Caption = 'Direct Line to Desk Phone'
            DataBinding.FieldName = 'DeskPhone'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 125
          end
          object tvPDSExtension: TcxGridDBColumn
            Caption = 'Ext.'
            DataBinding.FieldName = 'Extension'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvPDSCellPhone: TcxGridDBColumn
            Caption = 'Cell Phone'
            DataBinding.FieldName = 'CellPhone'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 125
          end
        end
        object lvPDS: TcxGridLevel
          GridView = tvPDS
        end
      end
      object Button1: TButton
        Left = 720
        Top = 136
        Width = 75
        Height = 25
        Caption = 'Button1'
        TabOrder = 1
      end
    end
    object cxTabSheet1: TcxTabSheet
      Caption = 'Find'
      ImageIndex = 3
      object JvCaptionPanel1: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 1233
        Height = 871
        Align = alClient
        AutoDrag = False
        Buttons = []
        Caption = 'Find Employee Phone Number'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        object cxGrid1: TcxGrid
          Left = 1
          Top = 24
          Width = 1225
          Height = 840
          Align = alClient
          TabOrder = 0
          object cxGrid1DBTableView1: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            FilterBox.Visible = fvAlways
            FindPanel.Behavior = fcbFilter
            FindPanel.DisplayMode = fpdmAlways
            ScrollbarAnnotations.CustomAnnotations = <>
            DataController.DataSource = dsFind
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsCustomize.ColumnsQuickCustomization = True
            Styles.ContentOdd = dmPhoneList.styOddRow
            object cxGrid1DBTableView1EmployeeID: TcxGridDBColumn
              DataBinding.FieldName = 'EmployeeID'
              DataBinding.IsNullValueType = True
              Visible = False
              HeaderAlignmentHorz = taCenter
            end
            object cxGrid1DBTableView1LocationID: TcxGridDBColumn
              DataBinding.FieldName = 'LocationID'
              DataBinding.IsNullValueType = True
              Visible = False
              HeaderAlignmentHorz = taCenter
            end
            object cxGrid1DBTableView1Extension: TcxGridDBColumn
              DataBinding.FieldName = 'Extension'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 95
            end
            object cxGrid1DBTableView1CellPhone: TcxGridDBColumn
              DataBinding.FieldName = 'CellPhone'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 95
            end
            object cxGrid1DBTableView1DeskPhone: TcxGridDBColumn
              DataBinding.FieldName = 'DeskPhone'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 95
            end
            object cxGrid1DBTableView1FullName: TcxGridDBColumn
              DataBinding.FieldName = 'FullName'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 250
            end
            object cxGrid1DBTableView1JobTitle: TcxGridDBColumn
              DataBinding.FieldName = 'JobTitle'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 250
            end
            object cxGrid1DBTableView1Department: TcxGridDBColumn
              DataBinding.FieldName = 'Department'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 250
            end
          end
          object cxGrid1Level1: TcxGridLevel
            GridView = cxGrid1DBTableView1
          end
        end
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 338
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 375
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 302
    Top = 4
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 411
    Top = 4
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 128
    Top = 256
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 448
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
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
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45674.392405185190000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 288
    Top = 161
    PixelsPerInch = 96
    object styJobTitle: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsItalic]
    end
    object styPhoneOdd: TcxStyle
      AssignedValues = [svColor]
      Color = clGradientActiveCaption
    end
    object styHeader: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = 44718
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
    end
  end
  object qryAux: TFDQuery
    Connection = dmPhoneList.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID'
      #9',Description'
      #9',Extension'
      #9',Phone'
      'FROM PhoneListAux'
      'ORDER BY Description')
    Left = 329
    Top = 265
  end
  object dsAux: TDataSource
    DataSet = qryAux
    Left = 361
    Top = 265
  end
  object qryCell1: TFDQuery
    Filtered = True
    Filter = 'DataSet = 1'
    Connection = dmPhoneList.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @RECCOUNT INT'
      'DECLARE @HALF INT'
      ''
      
        'SET @RECCOUNT = (SELECT COUNT(*) FROM PhoneList WHERE LocationID' +
        ' = 2 AND CellPhone IS NOT NULL)'
      'SET @HALF = @RECCOUNT / 3'
      ''
      
        'DECLARE @TABLE TABLE (EmployeeID INT, LocationID INT, CellPhone ' +
        'VARCHAR(20), FullName VARCHAR(150), JobTitle VARCHAR(150))'
      ''
      'INSERT INTO @TABLE'
      'SELECT DISTINCT'
      #9' L.EmployeeID'
      #9',L.LocationID'
      #9',L.CellPhone'
      #9',E.FullName'
      #9',E.JobTitle'
      'FROM PhoneList L'
      #9'INNER JOIN vEmployeeList E ON E.ID = L.EmployeeID'
      'WHERE L.LocationID = 2 AND L.CellPhone IS NOT NULL'
      ''
      'SELECT T.*'
      #9',CASE '
      #9#9'WHEN ROW_NUMBER() OVER(ORDER BY T.FullName) <= @HALF THEN 1 '
      
        #9#9'WHEN ROW_NUMBER() OVER(ORDER BY T.FullName) > @HALF AND ROW_NU' +
        'MBER() OVER(ORDER BY T.FullName) <= (@HALF * 2) THEN 2'
      #9#9'WHEN ROW_NUMBER() OVER(ORDER BY T.FullName) > @HALF * 2 THEN 3'
      #9#9'END AS DataSet'
      'FROM @TABLE T'
      'ORDER BY T.FullName')
    Left = 96
    Top = 384
  end
  object dsCell1: TDataSource
    DataSet = qryCell1
    Left = 96
    Top = 416
  end
  object qryCell2: TFDQuery
    Filtered = True
    Filter = 'DataSet = 2'
    Connection = dmPhoneList.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @RECCOUNT INT'
      'DECLARE @HALF INT'
      ''
      
        'SET @RECCOUNT = (SELECT COUNT(*) FROM PhoneList WHERE LocationID' +
        ' = 2 AND CellPhone IS NOT NULL)'
      'SET @HALF = @RECCOUNT / 3'
      ''
      
        'DECLARE @TABLE TABLE (EmployeeID INT, LocationID INT, CellPhone ' +
        'VARCHAR(20), FullName VARCHAR(150), JobTitle VARCHAR(150))'
      ''
      'INSERT INTO @TABLE'
      'SELECT DISTINCT'
      #9' L.EmployeeID'
      #9',L.LocationID'
      #9',L.CellPhone'
      #9',E.FullName'
      #9',E.JobTitle'
      'FROM PhoneList L'
      #9'INNER JOIN vEmployeeList E ON E.ID = L.EmployeeID'
      'WHERE L.LocationID = 2 AND L.CellPhone IS NOT NULL'
      ''
      'SELECT T.*'
      #9',CASE '
      #9#9'WHEN ROW_NUMBER() OVER(ORDER BY T.FullName) <= @HALF THEN 1 '
      
        #9#9'WHEN ROW_NUMBER() OVER(ORDER BY T.FullName) > @HALF AND ROW_NU' +
        'MBER() OVER(ORDER BY T.FullName) <= (@HALF * 2) THEN 2'
      #9#9'WHEN ROW_NUMBER() OVER(ORDER BY T.FullName) > @HALF * 2 THEN 3'
      #9#9'END AS DataSet'
      'FROM @TABLE T'
      'ORDER BY T.FullName')
    Left = 152
    Top = 384
  end
  object dsCell2: TDataSource
    DataSet = qryCell2
    Left = 152
    Top = 416
  end
  object qryCell3: TFDQuery
    Filtered = True
    Filter = 'DataSet = 3'
    Connection = dmPhoneList.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @RECCOUNT INT'
      'DECLARE @HALF INT'
      ''
      
        'SET @RECCOUNT = (SELECT COUNT(*) FROM PhoneList WHERE LocationID' +
        ' = 2 AND CellPhone IS NOT NULL)'
      'SET @HALF = @RECCOUNT / 3'
      ''
      
        'DECLARE @TABLE TABLE (EmployeeID INT, LocationID INT, CellPhone ' +
        'VARCHAR(20), FullName VARCHAR(150), JobTitle VARCHAR(150))'
      ''
      'INSERT INTO @TABLE'
      'SELECT DISTINCT'
      #9' L.EmployeeID'
      #9',L.LocationID'
      #9',L.CellPhone'
      #9',E.FullName'
      #9',E.JobTitle'
      'FROM PhoneList L'
      #9'INNER JOIN vEmployeeList E ON E.ID = L.EmployeeID'
      'WHERE L.LocationID = 2 AND L.CellPhone IS NOT NULL'
      ''
      'SELECT T.*'
      #9',CASE '
      #9#9'WHEN ROW_NUMBER() OVER(ORDER BY T.FullName) <= @HALF THEN 1 '
      
        #9#9'WHEN ROW_NUMBER() OVER(ORDER BY T.FullName) > @HALF AND ROW_NU' +
        'MBER() OVER(ORDER BY T.FullName) <= (@HALF * 2) THEN 2'
      #9#9'WHEN ROW_NUMBER() OVER(ORDER BY T.FullName) > @HALF * 2 THEN 3'
      #9#9'END AS DataSet'
      'FROM @TABLE T'
      'ORDER BY T.FullName')
    Left = 200
    Top = 384
  end
  object dsCell3: TDataSource
    DataSet = qryCell3
    Left = 200
    Top = 416
  end
  object qryPDSPhoneList: TFDQuery
    Connection = dmPhoneList.conMPCS
    SQL.Strings = (
      'SELECT'
      #9' D.Description AS Department'
      #9',P.EmployeeID'
      #9',P.LocationID'
      #9',P.SpeedDial'
      #9',E.FullName'
      #9',E.JobTitle'
      #9',P.DeskPhone'
      #9',P.Extension'
      #9',P.CellPhone'
      'FROM PhoneList P'
      #9'INNER JOIN vEmployeeList E ON E.ID = P.EmployeeID'
      #9'INNER JOIN PhoneListDepartments D ON D.ID = P.DepartmentID'
      'WHERE P.LocationID = 3 AND E.StatusID  = 1'
      'ORDER BY D.SortOrder, E.FullName')
    Left = 608
    Top = 289
  end
  object dsPDSPhoneList: TDataSource
    DataSet = qryPDSPhoneList
    Left = 608
    Top = 337
  end
  object qryBrentWoodPhoneList: TFDQuery
    Connection = dmPhoneList.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @TABLE TABLE'
      #9'(RowID INT,'
      #9' EmployeeID1 INT,'
      #9' LocationID1 INT,'
      #9' Extension1 VARCHAR(20),'
      #9' FullName1 VARCHAR(150), '
      #9' JobTitle1 VARCHAR(150),'
      #9' EmployeeID2 INT,'
      #9' LocationID2 INT,'
      #9' Extension2 VARCHAR(20),'
      #9' FullName2 VARCHAR(150), '
      #9' JobTitle2 VARCHAR(150))'
      ''
      'DECLARE @TABLEALL TABLE'
      #9'(RowID INT,'
      #9' EmployeeID INT,'
      #9' LocationID INT,'
      #9' Extension VARCHAR(20),'
      #9' FullName VARCHAR(150), '
      #9' JobTitle VARCHAR(150),'
      #9' LeftRight INT)'
      ''
      ''
      'DECLARE @RECCOUNT INT'
      'DECLARE @HALF INT'
      ''
      
        'SET @RECCOUNT = (SELECT COUNT(*) FROM PhoneList P INNER JOIN vEm' +
        'ployeeList E ON E.ID = P.EmployeeID WHERE P.LocationID = 2 AND P' +
        '.Extension IS NOT NULL AND E.StatusID = 1)'
      '--SET @HALF = (@RECCOUNT / 2) + 1'
      
        'SET @HALF = CASE WHEN (@RECCOUNT % 2) = 0 THEN (@RECCOUNT / 2) E' +
        'LSE (@RECCOUNT / 2) + 1 END'
      ''
      
        'INSERT INTO @TABLEALL (RowID, EmployeeID, LocationID, Extension,' +
        ' FullName, JobTitle, LeftRight)'
      'SELECT DISTINCT'
      #9'ROW_NUMBER() OVER(ORDER BY E.FullName)'
      #9',L.EmployeeID'
      #9',L.LocationID'
      #9',L.Extension'
      #9',E.FullName'
      #9',E.JobTitle'
      
        #9',CASE WHEN ROW_NUMBER() OVER(ORDER BY E.FullName) <= @HALF THEN' +
        ' 1 ELSE 2 END AS LeftRight'
      'FROM PhoneList L'
      #9'INNER JOIN vEmployeeList E ON E.ID = L.EmployeeID'
      
        'WHERE L.LocationID = 2 AND L.Extension IS NOT NULL AND E.StatusI' +
        'D = 1'
      'ORDER BY E.FullName'
      ''
      
        'INSERT INTO @TABLE (RowID, EmployeeID1, LocationID1, Extension1,' +
        ' FullName1, JobTitle1)'
      
        'SELECT ROW_NUMBER() OVER(ORDER BY LeftRight) AS RowID, EmployeeI' +
        'D, LocationID, Extension, FullName, JobTitle'
      'FROM @TABLEALL'
      'WHERE LeftRight = 1'
      ''
      'UPDATE @TABLE '
      #9'SET EmployeeID2 = TA.EmployeeID, '
      #9#9'LocationID2 = TA.LocationID,'
      #9#9'Extension2 = TA.Extension,'
      #9#9'FullName2 = TA.FullName,'
      #9#9'JobTitle2 = TA.JobTitle'
      'FROM @TABLE T'
      
        #9'INNER JOIN (SELECT ROW_NUMBER() OVER(ORDER BY LeftRight) AS Row' +
        'ID,EmployeeID, LocationID, Extension, FullName, JobTitle'
      #9#9#9#9'FROM @TABLEALL'
      #9#9#9#9'WHERE LeftRight = 2) TA ON TA.RowID = T.RowID'
      ''
      'SELECT * FROM @TABLE')
    Left = 744
    Top = 600
  end
  object dsBrentWoodPhoneList: TDataSource
    DataSet = qryBrentWoodPhoneList
    Left = 744
    Top = 656
  end
  object qryFind: TFDQuery
    Connection = dmPhoneList.conMPCS
    SQL.Strings = (
      'SELECT DISTINCT'
      #9'L.EmployeeID'
      #9',L.LocationID'
      #9',L.Extension'
      #9',L.CellPhone'
      #9',L.DeskPhone'
      #9',E.FullName'
      #9',E.JobTitle'
      #9',E.Department'
      'FROM PhoneList L'
      #9'INNER JOIN vEmployeeList E ON E.ID = L.EmployeeID'
      'WHERE E.StatusID = 1'
      'ORDER BY L.LocationID, E.Department, E.FullName'
      '')
    Left = 488
    Top = 377
  end
  object dsFind: TDataSource
    DataSet = qryFind
    Left = 488
    Top = 433
  end
  object frxReport1: TfrxReport
    Version = '2023.3.4'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 45747.394514363400000000
    ReportOptions.LastChange = 45747.428375567130000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 752
    Top = 249
    Datasets = <
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
      end>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 215.900000000000000000
      PaperHeight = 279.400000000000000000
      PaperSize = 1
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Fill.ForeColor = clNone
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 49.133890000000000000
        Top = 18.897650000000000000
        Width = 740.409927000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = -0.188975910000000000
          Width = 740.787878830000000000
          Height = 34.015769770000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Fill.BackColor = 9816831
          HAlign = haCenter
          Memo.UTF8W = (
            
              'Precision Design Source (925) 412-3341 4255 Hopyard Rd Suite 150' +
              ' Pleasanton 94588')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Top = 29.897648670000000000
          Width = 192.756028830000000000
          Height = 18.897647860000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Fill.BackColor = clWindow
          HAlign = haCenter
          Memo.UTF8W = (
            'Employee Name')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 355.275820000000000000
          Top = 29.897648670000000000
          Width = 173.858378830000000000
          Height = 18.897647860000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Fill.BackColor = clWindow
          HAlign = haCenter
          Memo.UTF8W = (
            'Direct Line to Desk Phone')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 529.134200000000000000
          Top = 29.897648670000000000
          Width = 64.252008830000000000
          Height = 18.897647860000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Fill.BackColor = clWindow
          HAlign = haCenter
          Memo.UTF8W = (
            'Ext')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 593.386210000000000000
          Top = 29.897648670000000000
          Width = 147.401621180000000000
          Height = 18.897647860000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Fill.BackColor = clWindow
          HAlign = haCenter
          Memo.UTF8W = (
            'Cell Number')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 192.756030000000000000
          Top = 29.897648670000000000
          Width = 162.519788830000000000
          Height = 18.897647860000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Fill.BackColor = clWindow
          HAlign = haCenter
          Memo.UTF8W = (
            'Job Title')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 128.504020000000000000
        Width = 740.409927000000000000
        Condition = 'frxDBDataset1."Department"'
        object frxDBDataset1Department: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Width = 740.787880000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Department'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Fill.BackColor = 9816831
          Memo.UTF8W = (
            '[frxDBDataset1."Department"]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897651230000000000
        Top = 170.078850000000000000
        Width = 740.409927000000000000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        Stretched = True
        object frxDBDataset1FullName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Top = 0.000001230000000005
          Width = 192.756030000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Fill.BackColor = clWindow
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."FullName"]')
          ParentFont = False
        end
        object frxDBDataset1DeskPhone: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 355.275820000000000000
          Top = 0.000001230000000005
          Width = 173.858380000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'DeskPhone'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Fill.BackColor = clWindow
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."DeskPhone"]')
          ParentFont = False
        end
        object frxDBDataset1Extension: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 529.134200000000000000
          Top = 0.000001230000000005
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Extension'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Fill.BackColor = clWindow
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."Extension"]')
          ParentFont = False
        end
        object frxDBDataset1CellPhone: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 593.386210000000000000
          Top = 0.000001230000000005
          Width = 147.401670000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'CellPhone'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Fill.BackColor = clWindow
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."CellPhone"]')
          ParentFont = False
        end
        object frxDBDataset1JobTitle: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 192.756030730000000000
          Top = 0.000001230000000005
          Width = 162.519790000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."JobTitle"]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    FieldAliases.Strings = (
      'Department=Department'
      'EmployeeID=EmployeeID'
      'LocationID=LocationID'
      'SpeedDial=SpeedDial'
      'FullName=FullName'
      'JobTitle=JobTitle'
      'DeskPhone=DeskPhone'
      'Extension=Extension'
      'CellPhone=CellPhone')
    DataSet = qryPDSPhoneList
    BCDToCurrency = False
    DataSetOptions = []
    Left = 752
    Top = 305
  end
  object frxBrentWoodPhoneList: TfrxReport
    Version = '2023.3.4'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 45747.467486967600000000
    ReportOptions.LastChange = 45747.467486967600000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 736
    Top = 457
    Datasets = <
      item
        DataSet = frxDBBrentWoodPhoneList
        DataSetName = 'BrentWoodPhoneList'
      end>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 215.900000000000000000
      PaperHeight = 279.400000000000000000
      PaperSize = 1
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637795275600000
        Top = 86.929190000000000000
        Width = 740.409927000000000000
        DataSet = frxDBBrentWoodPhoneList
        DataSetName = 'BrentWoodPhoneList'
        RowCount = 0
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 0.000000050000000000
          Top = 0.999993390000000000
          Width = 740.787876440000000000
          Height = 18.897644040000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -13
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<Line> mod 2 = 1'
          Highlight.FillType = ftBrush
          Highlight.Fill.BackColor = 15849925
          Highlight.Frame.Typ = []
          ParentFont = False
        end
        object BrentWoodPhoneListExtension1: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Width = 49.133858270000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Extension1'
          DataSet = frxDBBrentWoodPhoneList
          DataSetName = 'BrentWoodPhoneList'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[BrentWoodPhoneList."Extension1"]')
          ParentFont = False
        end
        object BrentWoodPhoneListFullName1: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 48.913420000000000000
          Width = 177.637795280000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'FullName1'
          DataSet = frxDBBrentWoodPhoneList
          DataSetName = 'BrentWoodPhoneList'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            '[BrentWoodPhoneList."FullName1"]')
          ParentFont = False
        end
        object BrentWoodPhoneListJobTitle11: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 227.212740000000000000
          Width = 143.622047240000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'JobTitle1'
          DataSet = frxDBBrentWoodPhoneList
          DataSetName = 'BrentWoodPhoneList'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsItalic]
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[BrentWoodPhoneList."JobTitle1"]')
          ParentFont = False
        end
        object BrentWoodPhoneListExtension2: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 370.157728170000000000
          Width = 49.133858270000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Extension2'
          DataSet = frxDBBrentWoodPhoneList
          DataSetName = 'BrentWoodPhoneList'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[BrentWoodPhoneList."Extension2"]')
          ParentFont = False
        end
        object BrentWoodPhoneListFullName2: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 419.291589950000000000
          Width = 177.637795280000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'FullName2'
          DataSet = frxDBBrentWoodPhoneList
          DataSetName = 'BrentWoodPhoneList'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            '[BrentWoodPhoneList."FullName2"]')
          ParentFont = False
        end
        object BrentWoodPhoneListJobTitle2: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 596.590909950000000000
          Width = 143.622047240000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'JobTitle2'
          DataSet = frxDBBrentWoodPhoneList
          DataSetName = 'BrentWoodPhoneList'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsItalic]
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[BrentWoodPhoneList."JobTitle2"]')
          ParentFont = False
        end
        object Line1: TfrxLineView
          AllowVectorExport = True
          Left = 371.173459380000000000
          Height = 18.897637800000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        Height = 45.897650230000000000
        Top = 18.897650000000000000
        Width = 740.409927000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Top = 27.000000000000000000
          Width = 49.133886440000000000
          Height = 18.897649770000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Ext')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 48.913420000000000000
          Top = 27.000000230000000000
          Width = 177.637795280000000000
          Height = 18.897649770000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Name')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 227.212740000000000000
          Top = 27.000000230000000000
          Width = 143.622047240000000000
          Height = 18.897649770000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Title')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 370.157700000000000000
          Top = 27.000000230000000000
          Width = 49.133886440000000000
          Height = 18.897649770000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Ext')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 419.291589950000000000
          Top = 27.000000460000000000
          Width = 177.637795280000000000
          Height = 18.897649770000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Name')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 596.590909950000000000
          Top = 27.000000460000000000
          Width = 143.622047240000000000
          Height = 18.897649770000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Title')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 60.338589670000000000
          Top = 1.779529340000000000
          Width = 185.196973590000000000
          Height = 18.897649770000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Precision Cabinets')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 277.126160000000000000
          Top = 3.779530000000000000
          Width = 362.834883590000000000
          Height = 18.897649770000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '145 Middlefield Court, Brentwood, CA 94513')
          ParentFont = False
        end
        object Line2: TfrxLineView
          AllowVectorExport = True
          Left = 371.393940000000000000
          Top = 27.456710000000000000
          Height = 18.897637800000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
      end
    end
  end
  object frxDBBrentWoodPhoneList: TfrxDBDataset
    UserName = 'BrentWoodPhoneList'
    CloseDataSource = False
    DataSet = qryBrentWoodPhoneList
    BCDToCurrency = False
    DataSetOptions = []
    Left = 744
    Top = 513
  end
  object frxReport2: TfrxReport
    Version = '2023.3.4'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 45747.394514363400000000
    ReportOptions.LastChange = 45747.428375567100000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 272
    Top = 577
    Datasets = <
      item
        DataSet = frxDBCell
        DataSetName = 'frxDBCell'
      end>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 215.900000000000000000
      PaperHeight = 279.400000000000000000
      PaperSize = 1
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Fill.ForeColor = clNone
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 49.133890000000000000
        Top = 18.897650000000000000
        Width = 740.409927000000000000
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Top = 29.897648670000000000
          Width = 192.756028830000000000
          Height = 18.897647860000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Fill.BackColor = clWindow
          HAlign = haCenter
          Memo.UTF8W = (
            'Employee Name')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 192.535560000000000000
          Top = 30.118118670000000000
          Width = 64.252008830000000000
          Height = 18.897647860000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Fill.BackColor = clWindow
          HAlign = haCenter
          Memo.UTF8W = (
            'SPD')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 257.008040000000000000
          Top = 29.897648670000000000
          Width = 147.401621180000000000
          Height = 18.897647860000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Fill.BackColor = clWindow
          HAlign = haCenter
          Memo.UTF8W = (
            'Cell Number')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 128.504020000000000000
        Width = 740.409927000000000000
        Condition = 'frxDBCell."Department"'
        object frxDBDataset1Department: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Width = 404.409710000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Department'
          DataSet = frxDBCell
          DataSetName = 'frxDBCell'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Fill.BackColor = 15853019
          Memo.UTF8W = (
            '[frxDBCell."Department"]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897651230000000000
        Top = 170.078850000000000000
        Width = 740.409927000000000000
        Columns = 2
        DataSet = frxDBCell
        DataSetName = 'frxDBCell'
        RowCount = 0
        Stretched = True
        object frxDBDataset1FullName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Top = 0.000001230000000005
          Width = 192.756030000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'FullName'
          DataSet = frxDBCell
          DataSetName = 'frxDBCell'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Fill.BackColor = clWindow
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBCell."FullName"]')
          ParentFont = False
        end
        object frxDBDataset1Extension: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 192.756030000000000000
          Top = 0.000001230000000005
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'SpeedDial'
          DataSet = frxDBCell
          DataSetName = 'frxDBCell'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Fill.BackColor = clWindow
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBCell."SpeedDial"]')
          ParentFont = False
        end
        object frxDBDataset1CellPhone: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 257.008040000000000000
          Top = 0.000001230000000005
          Width = 147.401670000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'CellPhone'
          DataSet = frxDBCell
          DataSetName = 'frxDBCell'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Fill.BackColor = clWindow
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBCell."CellPhone"]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBCell: TfrxDBDataset
    UserName = 'frxDBCell'
    CloseDataSource = False
    FieldAliases.Strings = (
      'Department=Department'
      'EmployeeID=EmployeeID'
      'LocationID=LocationID'
      'SpeedDial=SpeedDial'
      'FullName=FullName'
      'JobTitle=JobTitle'
      'DeskPhone=DeskPhone'
      'Extension=Extension'
      'CellPhone=CellPhone')
    DataSet = qryCell
    BCDToCurrency = False
    DataSetOptions = []
    Left = 272
    Top = 641
  end
  object qryCell: TFDQuery
    Connection = dmPhoneList.conMPCS
    SQL.Strings = (
      'SELECT'
      #9' D.Description AS Department'
      #9',P.EmployeeID'
      #9',P.LocationID'
      #9',P.SpeedDial'
      #9',E.FullName'
      #9',E.JobTitle'
      #9',P.DeskPhone'
      #9',P.Extension'
      #9',P.CellPhone'
      'FROM PhoneList P'
      #9'INNER JOIN vEmployeeList E ON E.ID = P.EmployeeID'
      #9'LEFT OUTER JOIN PhoneListDepartments D ON D.ID = P.DepartmentID'
      
        'WHERE P.LocationID = 2 AND E.StatusID  = 1 AND D.Description IS ' +
        'NOT NULL'
      'ORDER BY D.SortOrder, E.FullName')
    Left = 176
    Top = 577
  end
end
