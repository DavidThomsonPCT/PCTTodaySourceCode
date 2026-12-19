object frmPartsTasksBridge: TfrmPartsTasksBridge
  Left = 2104
  Top = 53
  Caption = 'Parts - Tasks Bridge'
  ClientHeight = 801
  ClientWidth = 1809
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object pnlMain: TPanel
    Left = 0
    Top = 41
    Width = 1809
    Height = 760
    Align = alClient
    TabOrder = 0
    object pcPartstasks: TcxPageControl
      Left = 1
      Top = 1
      Width = 1807
      Height = 758
      Align = alClient
      TabOrder = 0
      Properties.ActivePage = tsMaintenance
      Properties.CustomButtons.Buttons = <>
      OnChange = pcPartstasksChange
      ClientRectBottom = 758
      ClientRectRight = 1807
      ClientRectTop = 24
      object tsMaintenance: TcxTabSheet
        Caption = 'Maintenance'
        ImageIndex = 0
        object pnlMaintenance: TPanel
          Left = 0
          Top = 0
          Width = 1807
          Height = 734
          Align = alClient
          ParentBackground = False
          TabOrder = 0
          object splLeft: TSplitter
            Left = 633
            Top = 1
            Height = 732
            ExplicitLeft = 616
            ExplicitTop = 328
            ExplicitHeight = 100
          end
          object splRight: TSplitter
            Left = 1061
            Top = 1
            Height = 732
            Align = alRight
            ExplicitLeft = 896
            ExplicitTop = 584
            ExplicitHeight = 100
          end
          object pnlParts: TPanel
            Left = 1
            Top = 1
            Width = 632
            Height = 732
            Align = alLeft
            Caption = 'pnlParts'
            TabOrder = 0
            object pnlPartsSearch: TPanel
              Left = 1
              Top = 1
              Width = 630
              Height = 41
              Align = alTop
              TabOrder = 0
              object Label1: TLabel
                Left = 24
                Top = 14
                Width = 60
                Height = 13
                Caption = 'Part Search:'
              end
              object btnClearPartSearch: TSpeedButton
                Left = 242
                Top = 10
                Width = 23
                Height = 22
                Glyph.Data = {
                  36030000424D3603000000000000360000002800000010000000100000000100
                  1800000000000003000000000000000000000000000000000000FFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFF404040606060808080808080808080606060404040FFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF20202020206020209F0000BF00
                  00BF0000BF20209F404080808080606060202020FFFFFFFFFFFFFFFFFFFFFFFF
                  00002020209F0000FF0000FF0000FF0000FF0000FF0000FF0000FF20209F6060
                  80808080202020FFFFFFFFFFFF0000200000DF0000FF0000FF0000FF0000FF00
                  00FF0000FF0000FF0000FF0000FF0000DF606080606060FFFFFFFFFFFF00007F
                  0000FF0000FF3F3FFF0000FF0000FF0000FF0000FF0000FF3F3FFF0000FF0000
                  FF20209F8080804040400000400000FF0000FF3F3FFFFFFFFFBFBFFF0000FF00
                  00FF0000FFBFBFFFFFFFFF3F3FFF0000FF0000FF40408060606000007F0000FF
                  0000FF0000FFBFBFFFFFFFFFBFBFFF0000FFBFBFFFFFFFFFBFBFFF0000FF0000
                  FF0000FF20209F8080800000BF0000FF0000FF0000FF0000FFBFBFFFFFFFFFFF
                  FFFFFFFFFFBFBFFF0000FF0000FF0000FF0000FF0000BF8080800000BF0000FF
                  0000FF0000FF0000FF0000FFFFFFFFFFFFFFFFFFFF0000FF0000FF0000FF0000
                  FF0000FF0000BF8080800000BF0000FF0000FF0000FF0000FFBFBFFFFFFFFFFF
                  FFFFFFFFFFBFBFFF0000FF0000FF0000FF0000FF0000BF60606000007F0000FF
                  0000FF0000FFBFBFFFFFFFFFBFBFFF0000FFBFBFFFFFFFFFBFBFFF0000FF0000
                  FF0000FF20209F4040400000400000FF0000FF3F3FFFFFFFFFBFBFFF0000FF00
                  00FF0000FFBFBFFFFFFFFF3F3FFF0000FF0000FF202060FFFFFFFFFFFF00007F
                  0000FF0000FF3F3FFF0000FF0000FF0000FF0000FF0000FF3F3FFF0000FF0000
                  FF20209F202020FFFFFFFFFFFF0000200000DF0000FF0000FF0000FF0000FF00
                  00FF0000FF0000FF0000FF0000FF0000DF000020FFFFFFFFFFFFFFFFFFFFFFFF
                  00002000007F0000FF0000FF0000FF0000FF0000FF0000FF0000FF00007F0000
                  20FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00004000007F0000BF00
                  00BF0000BF00007F000040FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
                OnClick = btnClearPartSearchClick
              end
              object edtPartSearch: TEdit
                Left = 90
                Top = 11
                Width = 153
                Height = 21
                TabOrder = 0
                OnChange = edtPartSearchChange
              end
            end
            object grdParts: TcxGrid
              Left = 1
              Top = 42
              Width = 630
              Height = 689
              Align = alClient
              TabOrder = 1
              LookAndFeel.ScrollbarMode = sbmClassic
              object tvParts: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.DataSource = dsParts
                DataController.Filter.Options = [fcoCaseInsensitive]
                DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    Column = tvPartsPart
                  end
                  item
                    Format = ',0'
                    Kind = skSum
                    Column = tvPartsTasks
                  end>
                DataController.Summary.SummaryGroups = <>
                Filtering.ColumnFilteredItemsList = True
                OptionsBehavior.CellHints = True
                OptionsCustomize.ColumnsQuickCustomization = True
                OptionsData.Deleting = False
                OptionsData.Inserting = False
                OptionsView.Footer = True
                OptionsView.HeaderAutoHeight = True
                Styles.ContentOdd = dmPartsTasksBridge.styOddRow
                Styles.OnGetContentStyle = tvPartsStylesGetContentStyle
                Styles.Header = dmPartsTasksBridge.cxBold
                OnCustomDrawColumnHeader = tvPartsCustomDrawColumnHeader
                object tvPartsConstructionTypeID: TcxGridDBColumn
                  Caption = 'Construction Type ID'
                  DataBinding.FieldName = 'ConstructionTypeID'
                  DataBinding.IsNullValueType = True
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                  Options.Editing = False
                end
                object tvPartsConstructionType: TcxGridDBColumn
                  Caption = 'Construction Type'
                  DataBinding.FieldName = 'ConstructionType'
                  DataBinding.IsNullValueType = True
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  HeaderAlignmentHorz = taCenter
                  Options.Editing = False
                  Width = 94
                end
                object tvPartsPartTypeID: TcxGridDBColumn
                  Caption = 'Part Type ID'
                  DataBinding.FieldName = 'PartTypeID'
                  DataBinding.IsNullValueType = True
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                  Options.Editing = False
                end
                object tvPartsPartType: TcxGridDBColumn
                  Caption = 'Category'
                  DataBinding.FieldName = 'PartType'
                  DataBinding.IsNullValueType = True
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  HeaderAlignmentHorz = taCenter
                  Options.Editing = False
                  Width = 91
                end
                object tvPartsPartID: TcxGridDBColumn
                  Caption = 'Part ID'
                  DataBinding.FieldName = 'PartID'
                  DataBinding.IsNullValueType = True
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                  Options.Editing = False
                end
                object tvPartsPart: TcxGridDBColumn
                  DataBinding.FieldName = 'Part'
                  DataBinding.IsNullValueType = True
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  FooterAlignmentHorz = taCenter
                  HeaderAlignmentHorz = taCenter
                  Options.Editing = False
                  Width = 180
                end
                object tvPartsFinishTypeID: TcxGridDBColumn
                  Caption = 'Finish Type ID'
                  DataBinding.FieldName = 'FinishTypeID'
                  DataBinding.IsNullValueType = True
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                end
                object tvPartsFinishType: TcxGridDBColumn
                  Caption = 'Finish'
                  DataBinding.FieldName = 'FinishType'
                  DataBinding.IsNullValueType = True
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  HeaderAlignmentHorz = taCenter
                  Width = 91
                end
                object tvPartsTasks: TcxGridDBColumn
                  Caption = 'Tasks Count'
                  DataBinding.FieldName = 'Tasks'
                  DataBinding.IsNullValueType = True
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  FooterAlignmentHorz = taCenter
                  HeaderAlignmentHorz = taCenter
                  Options.Editing = False
                  Width = 63
                end
                object tvPartsSelect: TcxGridDBColumn
                  Caption = 'Select Part to Assign'
                  DataBinding.IsNullValueType = True
                  PropertiesClassName = 'TcxButtonEditProperties'
                  Properties.Buttons = <
                    item
                      Caption = 'Select'
                      Default = True
                      Kind = bkText
                    end>
                  Properties.ViewStyle = vsButtonsAutoWidth
                  Properties.OnButtonClick = tvPartsSelectPropertiesButtonClick
                  HeaderAlignmentHorz = taCenter
                  Options.ShowEditButtons = isebAlways
                  Width = 76
                end
                object tvPartsActive: TcxGridDBColumn
                  DataBinding.FieldName = 'Active'
                  DataBinding.IsNullValueType = True
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                end
              end
              object lvParts: TcxGridLevel
                GridView = tvParts
              end
            end
          end
          object pnlPartsTasks: TPanel
            Left = 636
            Top = 1
            Width = 425
            Height = 732
            Align = alClient
            TabOrder = 1
            object Splitter1: TSplitter
              Left = 1
              Top = 345
              Width = 423
              Height = 3
              Cursor = crVSplit
              Align = alTop
              ExplicitWidth = 377
            end
            object grdPartsandTasks: TcxGrid
              Left = 1
              Top = 40
              Width = 423
              Height = 305
              Align = alTop
              TabOrder = 0
              LookAndFeel.ScrollbarMode = sbmClassic
              object tvPartsandTasks: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.DataSource = dsPartsTasks
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                OptionsBehavior.CellHints = True
                OptionsCustomize.ColumnsQuickCustomization = True
                OptionsView.CellAutoHeight = True
                OptionsView.ColumnAutoWidth = True
                OptionsView.GroupByBox = False
                OptionsView.HeaderAutoHeight = True
                Styles.ContentOdd = dmPartsTasksBridge.styOddRow
                Styles.Header = dmPartsTasksBridge.cxBold
                object tvPartsandTasksPartID_ID: TcxGridDBColumn
                  DataBinding.FieldName = 'PartID'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DecimalPlaces = 0
                  Properties.DisplayFormat = '0'
                  Properties.ReadOnly = True
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                  Width = 40
                end
                object tvPartsandTasksLaborID_ID: TcxGridDBColumn
                  Caption = 'Labor ID'
                  DataBinding.FieldName = 'LaborID'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DecimalPlaces = 0
                  Properties.DisplayFormat = '0'
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                  Width = 40
                end
                object tvPartsandTasksPartsTasksID: TcxGridDBColumn
                  DataBinding.FieldName = 'PartsTasksID'
                  Visible = False
                  VisibleForCustomization = False
                end
                object tvPartsandTasksPartID: TcxGridDBColumn
                  Caption = 'Part'
                  DataBinding.FieldName = 'PartID'
                  PropertiesClassName = 'TcxLookupComboBoxProperties'
                  Properties.KeyFieldNames = 'PartID'
                  Properties.ListColumns = <
                    item
                      FieldName = 'Part'
                    end>
                  Properties.ListOptions.ShowHeader = False
                  Properties.ListSource = dsPartsTasksParts
                  Width = 135
                end
                object tvPartsandTasksLaborID: TcxGridDBColumn
                  Caption = 'Task'
                  DataBinding.FieldName = 'LaborID'
                  PropertiesClassName = 'TcxLookupComboBoxProperties'
                  Properties.KeyFieldNames = 'LaborID'
                  Properties.ListColumns = <
                    item
                      FieldName = 'Task_Type'
                    end>
                  Properties.ListOptions.ShowHeader = False
                  Properties.ListSource = dsPartsTasksTasks
                  Width = 142
                end
                object tvPartsandTasksMultiplier: TcxGridDBColumn
                  DataBinding.FieldName = 'Multiplier'
                  Visible = False
                end
                object tvPartsandTasksTaskCode: TcxGridDBColumn
                  Caption = 'Task Code'
                  DataBinding.FieldName = 'TaskCode'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  HeaderAlignmentHorz = taCenter
                  Width = 82
                end
                object tvPartsandTasksActive: TcxGridDBColumn
                  DataBinding.FieldName = 'Active'
                  PropertiesClassName = 'TcxCheckBoxProperties'
                  Properties.OnChange = tvPartsandTasksActivePropertiesChange
                  HeaderAlignmentHorz = taCenter
                  Width = 50
                end
              end
              object lvPartsandTasks: TcxGridLevel
                GridView = tvPartsandTasks
              end
            end
            object tbSaveCancel: TToolBar
              Left = 1
              Top = 1
              Width = 423
              Height = 39
              AutoSize = True
              ButtonHeight = 39
              ButtonWidth = 39
              Color = clBtnFace
              Images = dmPartsTasksBridge.ButtonImageList
              ParentColor = False
              TabOrder = 1
              object tbSepLeft: TToolButton
                Left = 0
                Top = 0
                Width = 8
                Style = tbsSeparator
              end
              object btnSave: TToolButton
                Left = 8
                Top = 0
                Action = acSave
              end
              object tbSepMiddle: TToolButton
                Left = 47
                Top = 0
                Width = 8
                ImageIndex = 1
                Style = tbsSeparator
              end
              object btnCancel: TToolButton
                Left = 55
                Top = 0
                Action = acCancel
              end
              object tbSepRight: TToolButton
                Left = 94
                Top = 0
                Width = 8
                ImageIndex = 0
                Style = tbsSeparator
              end
            end
            object pnlBridgeComments: TPanel
              Left = 1
              Top = 348
              Width = 423
              Height = 383
              Align = alClient
              TabOrder = 2
              object cxLabel1: TcxLabel
                Left = 5
                Top = 6
                Caption = 'Comments:'
                TabOrder = 0
              end
              object edtComments: TcxDBMemo
                Left = 29
                Top = 29
                DataBinding.DataField = 'Comments'
                DataBinding.DataSource = dsPartsTasks
                TabOrder = 1
                Height = 342
                Width = 349
              end
            end
          end
          object pnlTasks: TPanel
            Left = 1064
            Top = 1
            Width = 742
            Height = 732
            Align = alRight
            TabOrder = 2
            object pnlTasksSearch: TPanel
              Left = 1
              Top = 1
              Width = 740
              Height = 41
              Align = alTop
              TabOrder = 0
              object Label2: TLabel
                Left = 24
                Top = 13
                Width = 62
                Height = 13
                Caption = 'Task Search:'
              end
              object btnClearTaskSearch: TSpeedButton
                Left = 249
                Top = 10
                Width = 23
                Height = 22
                Glyph.Data = {
                  36030000424D3603000000000000360000002800000010000000100000000100
                  1800000000000003000000000000000000000000000000000000FFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFF404040606060808080808080808080606060404040FFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF20202020206020209F0000BF00
                  00BF0000BF20209F404080808080606060202020FFFFFFFFFFFFFFFFFFFFFFFF
                  00002020209F0000FF0000FF0000FF0000FF0000FF0000FF0000FF20209F6060
                  80808080202020FFFFFFFFFFFF0000200000DF0000FF0000FF0000FF0000FF00
                  00FF0000FF0000FF0000FF0000FF0000DF606080606060FFFFFFFFFFFF00007F
                  0000FF0000FF3F3FFF0000FF0000FF0000FF0000FF0000FF3F3FFF0000FF0000
                  FF20209F8080804040400000400000FF0000FF3F3FFFFFFFFFBFBFFF0000FF00
                  00FF0000FFBFBFFFFFFFFF3F3FFF0000FF0000FF40408060606000007F0000FF
                  0000FF0000FFBFBFFFFFFFFFBFBFFF0000FFBFBFFFFFFFFFBFBFFF0000FF0000
                  FF0000FF20209F8080800000BF0000FF0000FF0000FF0000FFBFBFFFFFFFFFFF
                  FFFFFFFFFFBFBFFF0000FF0000FF0000FF0000FF0000BF8080800000BF0000FF
                  0000FF0000FF0000FF0000FFFFFFFFFFFFFFFFFFFF0000FF0000FF0000FF0000
                  FF0000FF0000BF8080800000BF0000FF0000FF0000FF0000FFBFBFFFFFFFFFFF
                  FFFFFFFFFFBFBFFF0000FF0000FF0000FF0000FF0000BF60606000007F0000FF
                  0000FF0000FFBFBFFFFFFFFFBFBFFF0000FFBFBFFFFFFFFFBFBFFF0000FF0000
                  FF0000FF20209F4040400000400000FF0000FF3F3FFFFFFFFFBFBFFF0000FF00
                  00FF0000FFBFBFFFFFFFFF3F3FFF0000FF0000FF202060FFFFFFFFFFFF00007F
                  0000FF0000FF3F3FFF0000FF0000FF0000FF0000FF0000FF3F3FFF0000FF0000
                  FF20209F202020FFFFFFFFFFFF0000200000DF0000FF0000FF0000FF0000FF00
                  00FF0000FF0000FF0000FF0000FF0000DF000020FFFFFFFFFFFFFFFFFFFFFFFF
                  00002000007F0000FF0000FF0000FF0000FF0000FF0000FF0000FF00007F0000
                  20FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00004000007F0000BF00
                  00BF0000BF00007F000040FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
                OnClick = btnClearTaskSearchClick
              end
              object edtTaskTypeSearch: TEdit
                Left = 97
                Top = 10
                Width = 152
                Height = 21
                TabOrder = 0
                OnChange = edtTaskTypeSearchChange
              end
            end
            object grdTasks: TcxGrid
              Left = 1
              Top = 42
              Width = 740
              Height = 689
              Align = alClient
              TabOrder = 1
              LookAndFeel.ScrollbarMode = sbmClassic
              object tvTasks: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                ScrollbarAnnotations.CustomAnnotations = <>
                DataController.DataSource = dsTasks
                DataController.Filter.Options = [fcoCaseInsensitive]
                DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
                DataController.Summary.DefaultGroupSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    Position = spFooter
                    Column = tvTasksLaborID
                  end>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0'
                    Kind = skCount
                    Column = tvTasksLaborID
                  end>
                DataController.Summary.SummaryGroups = <>
                Filtering.ColumnFilteredItemsList = True
                OptionsBehavior.CellHints = True
                OptionsCustomize.ColumnsQuickCustomization = True
                OptionsData.Deleting = False
                OptionsData.Inserting = False
                OptionsView.ShowEditButtons = gsebAlways
                OptionsView.Footer = True
                OptionsView.HeaderAutoHeight = True
                Styles.ContentOdd = dmPartsTasksBridge.styOddRow
                Styles.Header = dmPartsTasksBridge.cxBold
                OnCustomDrawColumnHeader = tvPartTasksCustomDrawColumnHeader
                object tvTasksAssign: TcxGridDBColumn
                  Caption = 'Assign'
                  DataBinding.IsNullValueType = True
                  PropertiesClassName = 'TcxButtonEditProperties'
                  Properties.Buttons = <
                    item
                      Caption = 'Assign to Part'
                      Default = True
                      Kind = bkText
                    end>
                  Properties.OnButtonClick = tvTasksAssignPropertiesButtonClick
                  HeaderAlignmentHorz = taCenter
                  Options.ShowEditButtons = isebAlways
                  Width = 81
                end
                object tvTasksLaborID: TcxGridDBColumn
                  Caption = 'Labor ID'
                  DataBinding.FieldName = 'LaborID'
                  DataBinding.IsNullValueType = True
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  HeaderAlignmentHorz = taCenter
                  Options.Editing = False
                  Width = 47
                end
                object tvTasksTask_Type: TcxGridDBColumn
                  Caption = 'Task'
                  DataBinding.FieldName = 'Task_Type'
                  DataBinding.IsNullValueType = True
                  Options.Editing = False
                  Width = 100
                end
                object tvTasksJob_Quantity: TcxGridDBColumn
                  Caption = 'Job Quantity'
                  DataBinding.FieldName = 'Job_Quantity'
                  DataBinding.IsNullValueType = True
                  Options.Editing = False
                  Width = 100
                end
                object tvTasksSort_Dept: TcxGridDBColumn
                  Caption = 'Dept.'
                  DataBinding.FieldName = 'Sort_Dept'
                  DataBinding.IsNullValueType = True
                  Options.Editing = False
                  Width = 100
                end
                object tvTasksDepartment: TcxGridDBColumn
                  DataBinding.FieldName = 'Department'
                  DataBinding.IsNullValueType = True
                  Visible = False
                  Options.Editing = False
                  Width = 100
                end
                object tvTasksConstruction_Type: TcxGridDBColumn
                  DataBinding.FieldName = 'Construction_Type'
                  DataBinding.IsNullValueType = True
                  Visible = False
                  Options.Editing = False
                end
                object tvTasksWorkStation: TcxGridDBColumn
                  DataBinding.FieldName = 'WorkStation'
                  DataBinding.IsNullValueType = True
                  Options.Editing = False
                  Width = 100
                end
                object tvTasksTask_Code: TcxGridDBColumn
                  Caption = 'Task Code'
                  DataBinding.FieldName = 'Task_Code'
                  DataBinding.IsNullValueType = True
                  Options.Editing = False
                  Width = 100
                end
                object tvTasksWorkCell: TcxGridDBColumn
                  DataBinding.FieldName = 'WorkCell'
                  DataBinding.IsNullValueType = True
                  Options.Editing = False
                  Width = 100
                end
                object tvTasksTask_Group: TcxGridDBColumn
                  Caption = 'Work Station'
                  DataBinding.FieldName = 'Task_Group'
                  DataBinding.IsNullValueType = True
                  Options.Editing = False
                  Width = 100
                end
                object tvTasksBaseline_UnitsPerHour: TcxGridDBColumn
                  Caption = 'Baseline Units/Hour'
                  DataBinding.FieldName = 'Baseline_UnitsPerHour'
                  DataBinding.IsNullValueType = True
                  HeaderAlignmentHorz = taRightJustify
                  Options.Editing = False
                  Width = 68
                end
                object tvTasksActive: TcxGridDBColumn
                  DataBinding.FieldName = 'Active'
                  DataBinding.IsNullValueType = True
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                  Width = 45
                end
              end
              object lvTasks: TcxGridLevel
                GridView = tvTasks
              end
            end
          end
        end
      end
      object tsView: TcxTabSheet
        Caption = 'View'
        ImageIndex = 1
        object grdView: TcxGrid
          Left = 0
          Top = 0
          Width = 1807
          Height = 734
          Align = alClient
          TabOrder = 0
          LookAndFeel.ScrollbarMode = sbmClassic
          object tvView: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            DataController.DataSource = dsqryPartsTasks
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
            DataController.Summary.DefaultGroupSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                Position = spFooter
                Column = tvViewPartID
              end
              item
                Format = ',0'
                Kind = skCount
                Position = spFooter
                Column = tvViewLaborID
              end>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                Column = tvViewPartID
              end
              item
                Format = ',0'
                Kind = skCount
                Column = tvViewLaborID
              end>
            DataController.Summary.SummaryGroups = <>
            Filtering.ColumnFilteredItemsList = True
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsData.DeletingConfirmation = False
            OptionsData.Inserting = False
            OptionsView.Footer = True
            OptionsView.GroupFooters = gfAlwaysVisible
            OptionsView.GroupSummaryLayout = gslAlignWithColumns
            OptionsView.HeaderAutoHeight = True
            Styles.ContentOdd = dmPartsTasksBridge.styOddRow
            Styles.Header = dmPartsTasksBridge.cxBold
            OnCustomDrawColumnHeader = tvViewCustomDrawColumnHeader
            object tvViewPartsTasksID: TcxGridDBColumn
              Caption = 'Parts Tasks ID'
              DataBinding.FieldName = 'PartsTasksID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
            end
            object tvViewPartID: TcxGridDBColumn
              Caption = 'Part ID'
              DataBinding.FieldName = 'PartID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvViewPart: TcxGridDBColumn
              DataBinding.FieldName = 'Part'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 200
            end
            object tvViewIsCalculated: TcxGridDBColumn
              DataBinding.FieldName = 'Calculated'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 90
            end
            object tvViewLaborID: TcxGridDBColumn
              Caption = 'Task ID'
              DataBinding.FieldName = 'LaborID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
            end
            object tvViewConstructionType: TcxGridDBColumn
              Caption = 'Construction Type'
              DataBinding.FieldName = 'ConstructionType'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvViewPartType: TcxGridDBColumn
              DataBinding.FieldName = 'PartType'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvViewMultiplier: TcxGridDBColumn
              DataBinding.FieldName = 'Multiplier'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
            end
            object tvViewDisplaySequence: TcxGridDBColumn
              DataBinding.FieldName = 'Display Sequence'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
            end
            object tvViewSort_Dept: TcxGridDBColumn
              Caption = 'Sort Dept'
              DataBinding.FieldName = 'Sort_Dept'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvViewDepartment: TcxGridDBColumn
              DataBinding.FieldName = 'Department'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvViewWorkCell: TcxGridDBColumn
              DataBinding.FieldName = 'WorkCell'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvViewWorkstation: TcxGridDBColumn
              DataBinding.FieldName = 'Workstation'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 200
            end
            object tvViewTask_Type: TcxGridDBColumn
              Caption = 'Task Type'
              DataBinding.FieldName = 'Task_Type'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 150
            end
            object tvViewPartsTasksActive: TcxGridDBColumn
              Caption = 'Parts Tasks Active'
              DataBinding.FieldName = 'PartsTasksActive'
              DataBinding.IsNullValueType = True
              HeaderAlignmentHorz = taCenter
              Width = 45
            end
            object tvViewPartActive: TcxGridDBColumn
              Caption = 'Part Active'
              DataBinding.FieldName = 'PartActive'
              DataBinding.IsNullValueType = True
              HeaderAlignmentHorz = taCenter
              Width = 45
            end
            object tvViewTaskActive: TcxGridDBColumn
              Caption = 'Task Active'
              DataBinding.FieldName = 'TaskActive'
              DataBinding.IsNullValueType = True
              HeaderAlignmentHorz = taCenter
              Width = 45
            end
            object tvViewCritical: TcxGridDBColumn
              DataBinding.FieldName = 'Critical'
              DataBinding.IsNullValueType = True
              HeaderAlignmentHorz = taCenter
              Width = 45
            end
            object tvViewConstructionTypeID: TcxGridDBColumn
              DataBinding.FieldName = 'ConstructionTypeID'
              DataBinding.IsNullValueType = True
              Visible = False
            end
            object tvViewPartTypeID: TcxGridDBColumn
              DataBinding.FieldName = 'PartTypeID'
              DataBinding.IsNullValueType = True
              Visible = False
            end
            object tvViewStartRange: TcxGridDBColumn
              Caption = 'Start Range'
              DataBinding.FieldName = 'StartRange'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
          end
          object lvView: TcxGridLevel
            GridView = tvView
          end
        end
      end
      object tsPartsTasks: TcxTabSheet
        Caption = 'Parts - Tasks'
        ImageIndex = 2
        object grdPT: TcxGrid
          Left = 0
          Top = 0
          Width = 1807
          Height = 734
          Align = alClient
          TabOrder = 0
          LookAndFeel.ScrollbarMode = sbmClassic
          object tvPT: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            DataController.DataSource = dsPartsTasksCount
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
            DataController.Summary.DefaultGroupSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                Position = spFooter
                Column = tvPTPartID
              end>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                Column = tvPTPartID
              end>
            DataController.Summary.SummaryGroups = <>
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsData.Deleting = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsView.Footer = True
            OptionsView.HeaderAutoHeight = True
            Styles.ContentOdd = dmPartsTasksBridge.styOddRow
            Styles.Header = dmPartsTasksBridge.cxBold
            object tvPTConstructionTypeID: TcxGridDBColumn
              Caption = 'Construction Type ID'
              DataBinding.FieldName = 'ConstructionTypeID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 92
            end
            object tvPTConstructionType: TcxGridDBColumn
              Caption = 'Construction Type'
              DataBinding.FieldName = 'ConstructionType'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 105
            end
            object tvPTPartID: TcxGridDBColumn
              Caption = 'Part ID'
              DataBinding.FieldName = 'PartID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
            end
            object tvPTPart: TcxGridDBColumn
              DataBinding.FieldName = 'Part'
              DataBinding.IsNullValueType = True
              Width = 211
            end
            object tvPTPartTypeID: TcxGridDBColumn
              Caption = 'Part Type ID'
              DataBinding.FieldName = 'PartTypeID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 60
            end
            object tvPTPartType: TcxGridDBColumn
              Caption = 'Part Type'
              DataBinding.FieldName = 'PartType'
              DataBinding.IsNullValueType = True
              Width = 154
            end
            object tvPTDisplaySequence: TcxGridDBColumn
              Caption = 'Display Sequence'
              DataBinding.FieldName = 'DisplaySequence'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 70
            end
            object tvPTActive: TcxGridDBColumn
              DataBinding.FieldName = 'Active'
              DataBinding.IsNullValueType = True
              HeaderAlignmentHorz = taCenter
              Width = 66
            end
            object tvPTCalculated: TcxGridDBColumn
              DataBinding.FieldName = 'Calculated'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 78
            end
            object tvPTMaxValue: TcxGridDBColumn
              Caption = 'Max Value'
              DataBinding.FieldName = 'MaxValue'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 59
            end
            object tvPTFinishTypeID: TcxGridDBColumn
              Caption = 'Finish Type ID'
              DataBinding.FieldName = 'FinishTypeID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 73
            end
            object tvPTFinishType: TcxGridDBColumn
              Caption = 'Finish Type'
              DataBinding.FieldName = 'FinishType'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 174
            end
            object tvPTCalcParts: TcxGridDBColumn
              Caption = 'Calc Parts'
              DataBinding.FieldName = 'CalcParts'
              DataBinding.IsNullValueType = True
              Width = 236
            end
            object tvPTTasksCount: TcxGridDBColumn
              Caption = 'Tasks Count'
              DataBinding.FieldName = 'TasksCount'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
            end
            object tvPTJobCount: TcxGridDBColumn
              Caption = 'Job Count'
              DataBinding.FieldName = 'JobCount'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              HeaderAlignmentHorz = taCenter
            end
            object tvPTLatestMfgStartDate: TcxGridDBColumn
              Caption = 'Latest Mfg Start'
              DataBinding.FieldName = 'LatestMfgStartDate'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxDateEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
            end
          end
          object lvPT: TcxGridLevel
            GridView = tvPT
          end
        end
      end
      object tsTaskParts: TcxTabSheet
        Caption = 'Tasks - Parts'
        ImageIndex = 3
        object grdTP: TcxGrid
          Left = 0
          Top = 0
          Width = 1807
          Height = 734
          Align = alClient
          TabOrder = 0
          LookAndFeel.ScrollbarMode = sbmClassic
          object tvTP: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            DataController.DataSource = dsTasksPartsCount
            DataController.Summary.DefaultGroupSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                Position = spFooter
                Column = tvTPTask_Type
              end
              item
                Format = ',0.000'
                Kind = skSum
                Column = tvTPBaseline_UnitsPerHour
              end>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                Column = tvTPTask_Type
              end
              item
                Format = ',0.000'
                Kind = skSum
                Column = tvTPBaseline_UnitsPerHour
              end>
            DataController.Summary.SummaryGroups = <>
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsData.Deleting = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsView.Footer = True
            OptionsView.HeaderAutoHeight = True
            Styles.ContentOdd = dmPartsTasksBridge.styOddRow
            Styles.Header = dmPartsTasksBridge.cxBold
            object tvTPLaborID: TcxGridDBColumn
              Caption = 'Labor ID'
              DataBinding.FieldName = 'LaborID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 69
            end
            object tvTPTask_Type: TcxGridDBColumn
              Caption = 'Task Type'
              DataBinding.FieldName = 'Task_Type'
              DataBinding.IsNullValueType = True
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 240
            end
            object tvTPJob_Quantity: TcxGridDBColumn
              Caption = 'Job Quantity'
              DataBinding.FieldName = 'Job_Quantity'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 187
            end
            object tvTPSort_Dept: TcxGridDBColumn
              Caption = 'Sort Dept'
              DataBinding.FieldName = 'Sort_Dept'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 200
            end
            object tvTPDepartment: TcxGridDBColumn
              DataBinding.FieldName = 'Department'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 200
            end
            object tvTPConstruction_Type: TcxGridDBColumn
              Caption = 'Construction Type'
              DataBinding.FieldName = 'Construction_Type'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 200
            end
            object tvTPWorkStation: TcxGridDBColumn
              DataBinding.FieldName = 'WorkStation'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 276
            end
            object tvTPTask_Code: TcxGridDBColumn
              Caption = 'Task Code'
              DataBinding.FieldName = 'Task_Code'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 285
            end
            object tvTPWorkCell: TcxGridDBColumn
              DataBinding.FieldName = 'WorkCell'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 198
            end
            object tvTPTask_Group: TcxGridDBColumn
              Caption = 'Task Group'
              DataBinding.FieldName = 'Task_Group'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 359
            end
            object tvTPBaseline_UnitsPerHour: TcxGridDBColumn
              Caption = 'Baseline Units/Hour'
              DataBinding.FieldName = 'Baseline_UnitsPerHour'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 3
              Properties.DisplayFormat = ',0.000;-,0.000'
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 116
            end
            object tvTPActive: TcxGridDBColumn
              DataBinding.FieldName = 'Active'
              DataBinding.IsNullValueType = True
              HeaderAlignmentHorz = taCenter
              Width = 75
            end
            object tvTPCritical: TcxGridDBColumn
              DataBinding.FieldName = 'Critical'
              DataBinding.IsNullValueType = True
              HeaderAlignmentHorz = taCenter
              Width = 75
            end
            object tvTPProductivity: TcxGridDBColumn
              DataBinding.FieldName = 'Productivity'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 150
            end
            object tvTPPartsCount: TcxGridDBColumn
              Caption = 'Parts Count'
              DataBinding.FieldName = 'PartsCount'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
            end
          end
          object lvTP: TcxGridLevel
            GridView = tvTP
          end
        end
      end
      object tsBridge: TcxTabSheet
        Caption = 'Bridge'
        ImageIndex = 4
        object grdBridge: TcxGrid
          Left = 0
          Top = 0
          Width = 1807
          Height = 734
          Align = alClient
          TabOrder = 0
          LookAndFeel.ScrollbarMode = sbmClassic
          object tvBridge: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            ScrollbarAnnotations.CustomAnnotations = <>
            DataController.DataSource = dsBridge
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsView.Footer = True
            OptionsView.HeaderAutoHeight = True
            Styles.ContentOdd = dmPartsTasksBridge.styOddRow
            Styles.Header = dmPartsTasksBridge.cxBold
            OnCustomDrawColumnHeader = tvPartsCustomDrawColumnHeader
            object tvBridgePartsTasksID: TcxGridDBColumn
              Caption = 'Parts Tasks ID'
              DataBinding.FieldName = 'PartsTasksID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
            end
            object tvBridgePartID: TcxGridDBColumn
              Caption = 'Part ID'
              DataBinding.FieldName = 'PartID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
            end
            object tvBridgeLaborID: TcxGridDBColumn
              Caption = 'Labor ID'
              DataBinding.FieldName = 'LaborID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
            end
            object tvBridgeActive: TcxGridDBColumn
              Caption = 'Bridge Active'
              DataBinding.FieldName = 'Active'
              DataBinding.IsNullValueType = True
              HeaderAlignmentHorz = taCenter
              Width = 51
            end
            object tvBridgeComments: TcxGridDBColumn
              Caption = 'Bridge Comments'
              DataBinding.FieldName = 'Comments'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxBlobEditProperties'
              Properties.BlobEditKind = bekMemo
              Properties.BlobPaintStyle = bpsText
              HeaderAlignmentHorz = taCenter
              Width = 104
            end
            object tvBridgeConstructionTypeID: TcxGridDBColumn
              Caption = 'Construction Type ID'
              DataBinding.FieldName = 'ConstructionTypeID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 86
            end
            object tvBridgeConstructionType: TcxGridDBColumn
              Caption = 'Construction Type'
              DataBinding.FieldName = 'ConstructionType'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 110
            end
            object tvBridgePart: TcxGridDBColumn
              DataBinding.FieldName = 'Part'
              DataBinding.IsNullValueType = True
              HeaderAlignmentHorz = taCenter
              Width = 170
            end
            object tvBridgePartTypeID: TcxGridDBColumn
              Caption = 'Part Type ID'
              DataBinding.FieldName = 'PartTypeID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 91
            end
            object tvBridgePartType: TcxGridDBColumn
              Caption = 'Part Type'
              DataBinding.FieldName = 'PartType'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 122
            end
            object tvBridgeDisplaySequence: TcxGridDBColumn
              Caption = 'Display Sequence'
              DataBinding.FieldName = 'DisplaySequence'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
            end
            object tvBridgePartActive: TcxGridDBColumn
              Caption = 'Part Active'
              DataBinding.FieldName = 'Active_1'
              DataBinding.IsNullValueType = True
              HeaderAlignmentHorz = taCenter
              Width = 73
            end
            object tvBridgeCalculated_1: TcxGridDBColumn
              Caption = 'Calculated'
              DataBinding.FieldName = 'Calculated_1'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 83
            end
            object tvBridgeMaxValue: TcxGridDBColumn
              Caption = 'Max Value'
              DataBinding.FieldName = 'MaxValue'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
            end
            object tvBridgeFinishTypeID: TcxGridDBColumn
              Caption = 'Finish Type ID'
              DataBinding.FieldName = 'FinishTypeID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
            end
            object tvBridgeFinishType: TcxGridDBColumn
              DataBinding.FieldName = 'FinishType'
              DataBinding.IsNullValueType = True
              HeaderAlignmentHorz = taCenter
              Width = 130
            end
            object tvBridgePartCategoryID: TcxGridDBColumn
              Caption = 'Part Category ID'
              DataBinding.FieldName = 'PartCategoryID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
            end
            object tvBridgeCategory: TcxGridDBColumn
              DataBinding.FieldName = 'Category'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvBridgeTask_Type: TcxGridDBColumn
              Caption = 'Task Type'
              DataBinding.FieldName = 'Task_Type'
              DataBinding.IsNullValueType = True
              HeaderAlignmentHorz = taCenter
              Width = 193
            end
            object tvBridgeJob_Quantity: TcxGridDBColumn
              Caption = 'Job Quantity'
              DataBinding.FieldName = 'Job_Quantity'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 149
            end
            object tvBridgeDepartment: TcxGridDBColumn
              DataBinding.FieldName = 'Department'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 115
            end
            object tvBridgeConstruction_Type: TcxGridDBColumn
              Caption = 'Task Construction Type'
              DataBinding.FieldName = 'Construction_Type'
              DataBinding.IsNullValueType = True
              HeaderAlignmentHorz = taCenter
              Width = 168
            end
            object tvBridgeWorkStation: TcxGridDBColumn
              Caption = 'Work Station'
              DataBinding.FieldName = 'WorkStation'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 156
            end
            object tvBridgeTask_Code: TcxGridDBColumn
              Caption = 'Task Code'
              DataBinding.FieldName = 'Task_Code'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 216
            end
            object tvBridgeWorkCell: TcxGridDBColumn
              DataBinding.FieldName = 'WorkCell'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 92
            end
            object tvBridgeTask_Group: TcxGridDBColumn
              Caption = 'Task Group'
              DataBinding.FieldName = 'Task_Group'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 150
            end
            object tvBridgeBaseline_UnitsPerHour: TcxGridDBColumn
              Caption = 'Baseline Units/Hour'
              DataBinding.FieldName = 'Baseline_UnitsPerHour'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 77
            end
            object tvBridgeTaskActive: TcxGridDBColumn
              Caption = 'Task Active'
              DataBinding.FieldName = 'Active_2'
              DataBinding.IsNullValueType = True
              HeaderAlignmentHorz = taCenter
              Width = 53
            end
            object tvBridgeCritical: TcxGridDBColumn
              Caption = 'Critical Task'
              DataBinding.FieldName = 'Critical'
              DataBinding.IsNullValueType = True
              HeaderAlignmentHorz = taCenter
              Width = 50
            end
            object tvBridgeMaster_Schedule_ID: TcxGridDBColumn
              Caption = 'Master Schedule ID'
              DataBinding.FieldName = 'Master_Schedule_ID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 73
            end
            object tvBridgeTaskDepartmentID: TcxGridDBColumn
              Caption = 'Task Department ID'
              DataBinding.FieldName = 'TaskDepartmentID'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 83
            end
            object tvBridgeSort_Dept: TcxGridDBColumn
              Caption = 'Sort Dept'
              DataBinding.FieldName = 'Sort_Dept'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvBridgeStartRange: TcxGridDBColumn
              Caption = 'Start Range'
              DataBinding.FieldName = 'StartRange'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 82
            end
            object tvBridgeCalc_Field: TcxGridDBColumn
              Caption = 'Calc Field'
              DataBinding.FieldName = 'Calc_Field'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 85
            end
            object tvBridgeCalc_Variable: TcxGridDBColumn
              Caption = 'Calc Variable'
              DataBinding.FieldName = 'Calc_Variable'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
            end
            object tvBridgeTaskDepartment: TcxGridDBColumn
              Caption = 'Task Department'
              DataBinding.FieldName = 'TaskDepartment'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 121
            end
            object tvBridgeProductivityPercent: TcxGridDBColumn
              Caption = 'Productivity Percent'
              DataBinding.FieldName = 'ProductivityPercent'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 88
            end
            object tvBridgeSortSequence: TcxGridDBColumn
              Caption = 'Sort Sequence'
              DataBinding.FieldName = 'SortSequence'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
            end
            object tvBridgeSortDepartment: TcxGridDBColumn
              Caption = 'Sort Department'
              DataBinding.FieldName = 'SortDepartment'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 116
            end
            object tvBridgeColumn: TcxGridDBColumn
              DataBinding.FieldName = 'Column'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
            end
            object tvBridgeCaption: TcxGridDBColumn
              DataBinding.FieldName = 'Caption'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 107
            end
            object tvBridgeCaptionStartRange: TcxGridDBColumn
              Caption = 'Caption Start Range'
              DataBinding.FieldName = 'StartRange_1'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
            end
            object tvBridgeDaily_Start_Range_Adj: TcxGridDBColumn
              Caption = 'Daily Start Range Adj'
              DataBinding.FieldName = 'Daily_Start_Range_Adj'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 76
            end
            object tvBridgeShop_Hours: TcxGridDBColumn
              Caption = 'Shop Hours'
              DataBinding.FieldName = 'Shop_Hours'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
            end
            object tvBridgeRunning_Late_Adj: TcxGridDBColumn
              Caption = 'Running Late Adj'
              DataBinding.FieldName = 'Running_Late_Adj'
              DataBinding.IsNullValueType = True
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
            end
          end
          object lvBridge: TcxGridLevel
            GridView = tvBridge
          end
        end
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1809
    Height = 41
    Align = alTop
    TabOrder = 1
    object Label3: TLabel
      Left = 504
      Top = 16
      Width = 685
      Height = 13
      Caption = 
        '1. Create Tasks      2. Create Parts      3. Create Finishes (if' +
        ' required)      4. Select Part below (left)      5. Select Task ' +
        'below (right)      6. Assign'
    end
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 416
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Color = clBtnFace
      Enabled = False
      Images = dmPartsTasksBridge.ButtonImageList
      ParentColor = False
      TabOrder = 0
      Transparent = False
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Enabled = False
        Style = tbsSeparator
      end
      object btnRefresh: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        Enabled = False
        ImageIndex = 25
        ParentShowHint = False
        ShowHint = True
        GridLink = grdView
      end
      object ToolButton6: TToolButton
        Left = 47
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        Enabled = False
        ImageIndex = 11
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 55
        Top = 0
        Hint = 'Print'
        Caption = 'btnPrint'
        Enabled = False
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxPartsTasks
      end
      object btnPrintPreview: TPCTPrintPreview
        Left = 94
        Top = 0
        Hint = 'Print Preview'
        Caption = 'btnPrintPreview'
        Enabled = False
        ImageIndex = 26
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxPartsTasks
      end
      object ToolButton4: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        Enabled = False
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 141
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        Enabled = False
        ImageIndex = 19
        ParentShowHint = False
        ShowHint = True
        GridLink = grdView
      end
      object btnExpandAll: TPCTExpandAll
        Left = 180
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        Enabled = False
        ImageIndex = 18
        ParentShowHint = False
        ShowHint = True
        GridLink = grdView
      end
      object ToolButton2: TToolButton
        Left = 219
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        Enabled = False
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnExcel: TToolButton
        Left = 227
        Top = 0
        Hint = 'Export To Excel'
        Caption = 'btnExcel'
        Enabled = False
        ImageIndex = 23
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExcelClick
      end
      object ToolButton5: TToolButton
        Left = 266
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        Enabled = False
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnChangeLog: TToolButton
        Left = 274
        Top = 0
        Caption = 'Change Log'
        Enabled = False
        ImageIndex = 22
        OnClick = btnChangeLogClick
      end
      object ToolButton3: TToolButton
        Left = 313
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        Enabled = False
        ImageIndex = 23
        Style = tbsSeparator
      end
      object btnSaveGridLayout: TToolButton
        Left = 321
        Top = 0
        Hint = 'Save Grid Layout'
        Caption = 'Save Grid Layout'
        Enabled = False
        ImageIndex = 23
        ParentShowHint = False
        ShowHint = True
        OnClick = btnSaveGridLayoutClick
      end
      object btnLoadGridLayout: TToolButton
        Left = 360
        Top = 0
        Hint = 'Load Grid Layout'
        Caption = 'Load Grid Layout'
        Enabled = False
        ImageIndex = 2
        OnClick = btnLoadGridLayoutClick
      end
    end
  end
  object qryParts: TADODataSet
    Connection = dmPartsTasksBridge.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9' ConstructionTypeID'#13#10#9',ConstructionType'#13#10#9',PartID'#13#10#9',Pa' +
      'rt'#13#10#9',PartTypeID'#13#10#9',PartType'#13#10#9',Active'#13#10#9',FinishTypeID'#13#10#9',Finish' +
      'Type'#13#10#9',UPPER(Part) AS UpperCasePart'#13#10#9',CAST(PartID AS VARCHAR(1' +
      '0)) AS strPartID'#13#10#9',(SELECT COUNT(PT.LaborID) FROM _MfgPartsTask' +
      's PT WHERE PT.PartID = CP.PartID) AS Tasks'#13#10'FROM _vMfgConstructi' +
      'onParts CP'
    Parameters = <>
    Left = 56
    Top = 224
  end
  object dsParts: TDataSource
    DataSet = qryParts
    Left = 88
    Top = 224
  end
  object datPartsTasks: TADODataSet
    Connection = dmPartsTasksBridge.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT'#13#10#9' PartsTasksID'#13#10#9',PartID'#13#10#9',LaborID'#13#10#9',Multiplier'#13#10#9',Act' +
      'ive'#13#10#9',Comments'#13#10'FROM _MfgPartsTasks'#13#10'WHERE PartID = :PartID'
    Parameters = <
      item
        Name = 'PartID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 432
    Top = 216
  end
  object dspPartsTasks: TDataSetProvider
    DataSet = datPartsTasks
    Left = 464
    Top = 216
  end
  object cdsPartsTasks: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspPartsTasks'
    BeforeDelete = cdsPartsTasksBeforeDelete
    OnNewRecord = cdsPartsTasksNewRecord
    Left = 496
    Top = 216
    object cdsPartsTasksPartsTasksID: TAutoIncField
      FieldName = 'PartsTasksID'
      ReadOnly = True
    end
    object cdsPartsTasksPartID: TIntegerField
      FieldName = 'PartID'
    end
    object cdsPartsTasksLaborID: TIntegerField
      FieldName = 'LaborID'
    end
    object cdsPartsTasksMultiplier: TFloatField
      FieldName = 'Multiplier'
    end
    object cdsPartsTasksActive: TBooleanField
      FieldName = 'Active'
    end
    object cdsPartsTasksComments: TStringField
      FieldName = 'Comments'
      Size = 250
    end
    object cdsPartsTasksTaskCode: TStringField
      FieldKind = fkLookup
      FieldName = 'TaskCode'
      LookupDataSet = qryTasks
      LookupKeyFields = 'LaborID'
      LookupResultField = 'Task_Code'
      KeyFields = 'LaborID'
      Size = 50
      Lookup = True
    end
  end
  object dsPartsTasks: TDataSource
    DataSet = cdsPartsTasks
    Left = 528
    Top = 216
  end
  object qryPartsTasksParts: TADODataSet
    Connection = dmPartsTasksBridge.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#9#13#10#9'[ConstructionTypeID]'#13#10#9',[ConstructionType]'#13#10#9',[PartID]' +
      #13#10#9',[Part]'#13#10#9',[PartTypeID]'#13#10#9',[PartType]'#13#10'FROM [_vMfgConstructio' +
      'nParts]'
    Parameters = <>
    Left = 432
    Top = 272
  end
  object dsPartsTasksParts: TDataSource
    DataSet = qryPartsTasksParts
    Left = 432
    Top = 304
  end
  object qryPartsTasksTasks: TADODataSet
    Connection = dmPartsTasksBridge.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9'[LaborID]'#13#10#9',[Task_Type]'#13#10#9',[Job_Quantity]'#13#10#9',[Sort_Dep' +
      't]'#13#10#9',[Department]'#13#10#9',[Construction_Type]'#13#10#9',[WorkStation]'#13#10#9',[T' +
      'ask_Code]'#13#10#9',[WorkCell]'#13#10#9',[Task_Group]'#13#10#9',[Baseline_UnitsPerHou' +
      'r]'#13#10'FROM [_vMfgTasks]'
    Parameters = <>
    Left = 480
    Top = 272
  end
  object dsPartsTasksTasks: TDataSource
    DataSet = qryPartsTasksTasks
    Left = 480
    Top = 304
  end
  object alDB: TActionList
    Images = dmPartsTasksBridge.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 536
    Top = 272
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Enabled = False
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Enabled = False
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object qryTasks: TADODataSet
    Connection = dmPartsTasksBridge.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9' [LaborID]'#13#10#9',[Task_Type]'#13#10#9',[Job_Quantity]'#13#10#9',[Sort_De' +
      'pt]'#13#10#9',[Department]'#13#10#9',[Construction_Type]'#13#10#9',[WorkStation]'#13#10#9',[' +
      'Task_Code]'#13#10#9',[WorkCell]'#13#10#9',[Task_Group]'#13#10#9',[Baseline_UnitsPerHo' +
      'ur]'#13#10#9',UPPER(Task_Type) AS UpperCaseTask'#13#10#9',UPPER(Job_Quantity) ' +
      'AS UpperCaseJobQuantity'#13#10#9',CAST(LaborID AS VARCHAR(10)) AS StrLa' +
      'borID'#13#10#9',Active'#13#10'FROM [mpcs].[dbo].[_vMfgTasks]'
    Parameters = <>
    Left = 896
    Top = 264
  end
  object dsTasks: TDataSource
    DataSet = qryTasks
    Left = 936
    Top = 264
  end
  object dxPartsTasks: TdxComponentPrinter
    CurrentLink = dxPartsTasksLink1
    Version = 0
    Left = 206
    Top = 526
    PixelsPerInch = 96
    object dxPartsTasksLink1: TdxGridReportLink
      Component = grdPT
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Parts and Tasks')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 230
    Top = 261
  end
  object qryPartsTasks: TADODataSet
    Connection = dmPartsTasksBridge.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' P.PartID'#13#10#9',P.Description AS Part'#13#10#9',P.ConstructionTy' +
      'peID'#13#10#9',CT.Description AS ConstructionType'#13#10#9',P.PartTypeID'#13#10#9',TY' +
      '.Description AS PartType'#13#10#9',P.DisplaySequence'#13#10#9',P.Active AS Par' +
      'tActive'#13#10#9',PT.LaborID'#13#10#9',PT.Multiplier'#13#10#9',PT.Active AS PartsTask' +
      'sActive'#13#10#9',T.Sort_Dept'#13#10#9',T.Department'#13#10#9',T.WorkCell'#13#10#9',T.WorkSt' +
      'ation'#13#10#9',T.Task_Type'#13#10#9',T.Active AS TaskActive'#13#10#9',T.Critical'#13#10#9',' +
      'PC.Calculated'#13#10#9',MRL.StartRange'#13#10'FROM _MfgPart P'#13#10#9'LEFT OUTER JO' +
      'IN _MfgConstructionType CT ON CT.ConstructionTypeID = P.Construc' +
      'tionTypeID'#13#10#9'LEFT OUTER JOIN _MfgPartType TY ON TY.PartTypeID = ' +
      'P.PartTypeID'#13#10#9'LEFT OUTER JOIN _MfgPartsTasks PT ON PT.PartID = ' +
      'P.PartID'#13#10#9'LEFT OUTER JOIN _vMfgTasks T ON T.LaborID = PT.LaborI' +
      'D'#13#10#9'LEFT OUTER JOIN '#13#10#9'('#13#10#9'SELECT DISTINCT'#13#10#9#9' P.PartID'#13#10#9#9',CASE' +
      ' '#13#10#9#9#9'WHEN PCM.TotalPartID IS NULL AND PCD.PartID IS NULL THEN '#39 +
      'Stand Alone'#39#13#10#9#9#9'WHEN PCM.TotalPartID IS NOT NULL THEN '#39'Is Calc'#39 +
      #13#10#9#9#9'WHEN PCD.PartID IS NOT NULL THEN '#39'In Calc'#39#13#10#9#9' END AS Calcu' +
      'lated'#13#10#9'FROM _MfgPart P'#13#10#9#9'LEFT OUTER JOIN _MfgPartCalc PCM ON P' +
      'CM.TotalPartID = P.PartID'#13#10#9#9'LEFT OUTER JOIN _MfgPartCalc PCD ON' +
      ' PCD.PartID = P.PartID'#13#10#9') PC ON PC.PartID = P.PartID'#13#10#9'LEFT OUT' +
      'ER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = PT.LaborID'#13#10'O' +
      'RDER BY P.PartID'
    Parameters = <>
    Left = 368
    Top = 184
  end
  object dsqryPartsTasks: TDataSource
    DataSet = qryPartsTasks
    Left = 400
    Top = 184
  end
  object qryTasksPartsCount: TADODataSet
    Connection = dmPartsTasksBridge.conMPCS
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    CommandText = 
      'SELECT '#13#10#9' T.LaborID'#13#10#9',T.Task_Type'#13#10#9',T.Job_Quantity'#13#10#9',T.Sort_' +
      'Dept'#13#10#9',T.Department'#13#10#9',T.Construction_Type'#13#10#9',T.WorkStation'#13#10#9',' +
      'T.Task_Code'#13#10#9',T.WorkCell'#13#10#9',T.Task_Group'#13#10#9',T.Baseline_UnitsPer' +
      'Hour'#13#10#9',T.Active'#13#10#9',T.Critical'#13#10#9',TD.TaskDepartment+ '#39' - '#39' + CAS' +
      'T((TD.ProductivityPercent * 100) AS VARCHAR(10)) AS Productivity' +
      #13#10#9',COUNT(P.PartID) AS PartsCount'#13#10'FROM _vMfgTasks T'#13#10#9'LEFT OUTE' +
      'R JOIN _MfgPartsTasks PT ON T.LaborID = PT.LaborID'#13#10#9'LEFT OUTER ' +
      'JOIN _vMfgAllParts P ON PT.PartID = P.PartID'#13#10#9'LEFT OUTER JOIN M' +
      'anuf_Task_Department TD ON TD.TaskDepartmentID = T.TaskDepartmen' +
      'tID'#13#10'GROUP BY'#13#10#9' T.LaborID'#13#10#9',T.Task_Type'#13#10#9',T.Job_Quantity'#13#10#9',T' +
      '.Sort_Dept'#13#10#9',T.Department'#13#10#9',T.Construction_Type'#13#10#9',T.WorkStati' +
      'on'#13#10#9',T.Task_Code'#13#10#9',T.WorkCell'#13#10#9',T.Task_Group'#13#10#9',T.Baseline_Un' +
      'itsPerHour'#13#10#9',T.Active'#13#10#9',T.Critical'#13#10#9',TD.TaskDepartment+ '#39' - '#39 +
      ' + CAST((TD.ProductivityPercent * 100) AS VARCHAR(10))'#13#10
    Parameters = <>
    Left = 688
    Top = 536
  end
  object qryPartsTasksCount: TADODataSet
    Connection = dmPartsTasksBridge.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' P.ConstructionTypeID'#13#10#9',P.ConstructionType'#13#10#9',P.PartI' +
      'D'#13#10#9',P.Part'#13#10#9',P.PartTypeID'#13#10#9',P.PartType'#13#10#9',P.DisplaySequence'#13#10 +
      #9',P.Active'#13#10#9',PC.Calculated'#13#10#9',P.MaxValue'#13#10#9',P.FinishTypeID'#13#10#9',P' +
      '.FinishType'#13#10#9',COUNT(DISTINCT T.LaborID) AS TasksCount'#13#10#9',(SELEC' +
      'T ISNULL(PS.Description,'#39#39')+'#39'; '#39' FROM _MfgPartCalc PC INNER JOIN' +
      ' _MfgPart PS ON PS.PartID = PC.PartID WHERE PC.TotalPartID = P.P' +
      'artID GROUP BY ISNULL(PS.Description,'#39#39') FOR XML PATH('#39#39'), TYPE)' +
      '.value('#39'(./text())[1]'#39','#39'varchar(max)'#39') AS CalcParts'#13#10#9',COUNT(DIS' +
      'TINCT MTQ.JobID) AS JobCount'#13#10#9',MAX(JD.Mfg_Start) AS LatestMfgSt' +
      'artDate'#13#10'FROM _vMfgAllParts P'#13#10#9'LEFT OUTER JOIN _MfgPartsTasks P' +
      'T ON PT.PartID = P.PartID'#13#10#9'LEFT OUTER JOIN _vMfgTasks T ON T.La' +
      'borID = PT.LaborID'#13#10#9'LEFT OUTER JOIN Manuf_Task_Quantities MTQ O' +
      'N MTQ.PartID = P.PartID'#13#10#9'LEFT OUTER JOIN (SELECT ID, Mfg_Start ' +
      'FROM PCJobData) JD ON JD.ID = MTQ.JobID'#13#10#9'LEFT OUTER JOIN '#13#10#9'('#13#10 +
      #9'SELECT DISTINCT'#13#10#9#9' P.PartID'#13#10#9#9',CASE '#13#10#9#9#9'WHEN PCM.TotalPartID' +
      ' IS NULL AND PCD.PartID IS NULL THEN '#39'Stand Alone'#39#13#10#9#9#9'WHEN PCM.' +
      'TotalPartID IS NOT NULL THEN '#39'Is Calc'#39#13#10#9#9#9'WHEN PCD.PartID IS NO' +
      'T NULL THEN '#39'In Calc'#39#13#10#9#9' END AS Calculated'#13#10#9'FROM _MfgPart P'#13#10#9 +
      #9'LEFT OUTER JOIN _MfgPartCalc PCM ON PCM.TotalPartID = P.PartID'#13 +
      #10#9#9'LEFT OUTER JOIN _MfgPartCalc PCD ON PCD.PartID = P.PartID'#13#10#9')' +
      ' PC ON PC.PartID = P.PartID'#13#10'GROUP BY'#13#10#9' P.ConstructionTypeID'#13#10#9 +
      ',P.ConstructionType'#13#10#9',P.PartID'#13#10#9',P.Part'#13#10#9',P.PartTypeID'#13#10#9',P.P' +
      'artType'#13#10#9',P.DisplaySequence'#13#10#9',P.Active'#13#10#9',PC.Calculated'#13#10#9',P.M' +
      'axValue'#13#10#9',P.FinishTypeID'#13#10#9',P.FinishType'#13#10#13#10
    Parameters = <>
    Left = 752
    Top = 464
  end
  object dsPartsTasksCount: TDataSource
    DataSet = qryPartsTasksCount
    Left = 752
    Top = 552
  end
  object dsTasksPartsCount: TDataSource
    DataSet = qryTasksPartsCount
    Left = 816
    Top = 480
  end
  object qryBridge: TADODataSet
    Connection = dmPartsTasksBridge.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT * '#13#10'FROM _MfgPartsTasks PT'#13#10#9'INNER JOIN _vMfgConstruction' +
      'Parts CP ON CP.PartID = PT.PartID'#13#10#9'INNER JOIN _vMfgTasks T ON T' +
      '.LaborID = PT.LaborID'#13#10#9'LEFT OUTER JOIN Manuf_Task_Department MT' +
      'D ON MTD.TaskDepartmentID = T.TaskDepartmentID'#13#10#9'LEFT OUTER JOIN' +
      ' Manuf_Master_Schedule_Columns MSC ON MSC.Master_Schedule_ID = T' +
      '.Master_Schedule_ID'#13#10#9'LEFT OUTER JOIN '#13#10#9'('#13#10#9'SELECT DISTINCT'#13#10#9#9 +
      ' P.PartID'#13#10#9#9',CASE '#13#10#9#9#9'WHEN PCM.TotalPartID IS NULL AND PCD.Par' +
      'tID IS NULL THEN '#39'Stand Alone'#39#13#10#9#9#9'WHEN PCM.TotalPartID IS NOT N' +
      'ULL THEN '#39'Is Calc'#39#13#10#9#9#9'WHEN PCD.PartID IS NOT NULL THEN '#39'In Calc' +
      #39#13#10#9#9' END AS Calculated'#13#10#9'FROM _MfgPart P'#13#10#9#9'LEFT OUTER JOIN _Mf' +
      'gPartCalc PCM ON PCM.TotalPartID = P.PartID'#13#10#9#9'LEFT OUTER JOIN _' +
      'MfgPartCalc PCD ON PCD.PartID = P.PartID'#13#10#9') PC ON PC.PartID = P' +
      'T.PartID'
    Parameters = <>
    Left = 720
    Top = 176
  end
  object dsBridge: TDataSource
    DataSet = qryBridge
    Left = 752
    Top = 176
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdBridge
    PopupMenus = <>
    Left = 1064
    Top = 488
  end
  object OpenDialog1: TOpenDialog
    Filter = 'Ini Files|*.ini'
    Left = 896
    Top = 304
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    Left = 110
    Top = 353
  end
  object dxMaintenance: TdxComponentPrinter
    CurrentLink = dxMaintenanceLink1
    Version = 0
    Left = 62
    Top = 526
    PixelsPerInch = 96
    object dxMaintenanceLink1: TdxCustomContainerReportLink
      Active = True
      Component = pnlMaintenance
      PageNumberFormat = pnfNumeral
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Maintenance')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45419.625179722220000000
      ShrinkToPageWidth = True
      TimeFormat = 0
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
  object dxView: TdxComponentPrinter
    CurrentLink = dxViewLink1
    Version = 0
    Left = 134
    Top = 526
    PixelsPerInch = 96
    object dxViewLink1: TdxGridReportLink
      Active = True
      Component = grdView
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'View')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45419.625179722220000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object dxTasksParts: TdxComponentPrinter
    CurrentLink = dxTasksPartsLink1
    Version = 0
    Left = 286
    Top = 526
    PixelsPerInch = 96
    object dxTasksPartsLink1: TdxGridReportLink
      Component = grdTP
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Tasks and Parts')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object dxBridge: TdxComponentPrinter
    CurrentLink = dxBridgeLink1
    Version = 0
    Left = 358
    Top = 526
    PixelsPerInch = 96
    object dxBridgeLink1: TdxGridReportLink
      Active = True
      Component = grdBridge
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Bridge')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45419.625179907410000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
end
