object frmPayments: TfrmPayments
  Left = 0
  Top = 0
  Caption = 'Payments'
  ClientHeight = 804
  ClientWidth = 1785
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object pnlPayment: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 1785
    Height = 804
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Payment'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object pnlToolBar: TPanel
      Left = 1
      Top = 24
      Width = 1777
      Height = 41
      Align = alTop
      TabOrder = 0
      object ToolBar1: TToolBar
        Left = 1
        Top = 1
        Width = 78
        Height = 39
        Align = alLeft
        ButtonHeight = 38
        ButtonWidth = 39
        Caption = 'ToolBar1'
        Images = dmAccounting.imgList
        TabOrder = 0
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
      end
      object btnSearch: TcxButton
        Left = 232
        Top = 9
        Width = 125
        Height = 25
        Caption = 'Advanced Job Search'
        TabOrder = 1
        OnClick = btnSearchClick
      end
      object btnCancelPayment: TcxButton
        Left = 736
        Top = 9
        Width = 125
        Height = 25
        Caption = 'Cancel Payment'
        TabOrder = 2
        OnClick = btnCancelPaymentClick
      end
    end
    object cxPageControl1: TcxPageControl
      Left = 1
      Top = 217
      Width = 1777
      Height = 580
      Align = alClient
      TabOrder = 1
      Properties.ActivePage = tsJobSearch
      Properties.CustomButtons.Buttons = <>
      ClientRectBottom = 580
      ClientRectRight = 1777
      ClientRectTop = 26
      object tsJobSearch: TcxTabSheet
        Caption = 'Job Search'
        ImageIndex = 0
        object pnlFilter: TPanel
          Left = 0
          Top = 0
          Width = 1777
          Height = 66
          Align = alTop
          TabOrder = 0
          object cxLabel8: TcxLabel
            Left = 22
            Top = 10
            Caption = 'Project Name'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 0
            AnchorX = 98
          end
          object cbProjectName: TcxLookupComboBox
            Left = 104
            Top = 7
            Properties.Alignment.Horz = taCenter
            Properties.ClearKey = 46
            Properties.DropDownListStyle = lsFixedList
            Properties.KeyFieldNames = 'ProjectName'
            Properties.ListColumns = <
              item
                FieldName = 'ProjectName'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsProjects
            Properties.OnCloseUp = cbProjectNameExit
            TabOrder = 1
            OnExit = cbProjectNameExit
            Width = 175
          end
          object cxLabel9: TcxLabel
            Left = 3
            Top = 37
            Caption = 'Builder Project ID'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 2
            AnchorX = 98
          end
          object cbBuilderProjectID: TcxLookupComboBox
            Left = 104
            Top = 36
            Properties.Alignment.Horz = taCenter
            Properties.ClearKey = 46
            Properties.DropDownListStyle = lsFixedList
            Properties.KeyFieldNames = 'BuilderProjectID'
            Properties.ListColumns = <
              item
                FieldName = 'BuilderProjectID'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsBuilderProjectIDs
            Properties.OnCloseUp = cbProjectNameExit
            TabOrder = 3
            OnExit = cbProjectNameExit
            Width = 175
          end
          object cxLabel10: TcxLabel
            Left = 325
            Top = 10
            Caption = 'Job #'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 4
            AnchorX = 357
          end
          object edtJobNumber: TcxTextEdit
            Left = 363
            Top = 6
            Properties.Alignment.Horz = taCenter
            TabOrder = 5
            OnExit = cbProjectNameExit
            Width = 75
          end
          object cxLabel11: TcxLabel
            Left = 300
            Top = 37
            Caption = 'Job Name'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 6
            AnchorX = 357
          end
          object edtJobName: TcxTextEdit
            Left = 363
            Top = 35
            Properties.Alignment.Horz = taCenter
            TabOrder = 7
            OnExit = cbProjectNameExit
            Width = 125
          end
          object cxLabel12: TcxLabel
            Left = 512
            Top = 10
            Caption = 'Lot #'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 8
            AnchorX = 543
          end
          object edtLotNumber: TcxTextEdit
            Left = 549
            Top = 7
            Properties.Alignment.Horz = taCenter
            TabOrder = 9
            OnExit = cbProjectNameExit
            Width = 75
          end
          object cxLabel13: TcxLabel
            Left = 516
            Top = 37
            Caption = 'Plan'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 10
            AnchorX = 543
          end
          object edtPlan: TcxTextEdit
            Left = 549
            Top = 36
            Properties.Alignment.Horz = taCenter
            TabOrder = 11
            OnExit = cbProjectNameExit
            Width = 75
          end
          object cxLabel14: TcxLabel
            Left = 686
            Top = 10
            Caption = 'Street #'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 12
            AnchorX = 730
          end
          object edtStreetNumber: TcxTextEdit
            Left = 736
            Top = 7
            Properties.Alignment.Horz = taCenter
            TabOrder = 13
            OnExit = cbProjectNameExit
            Width = 75
          end
          object cxLabel15: TcxLabel
            Left = 661
            Top = 38
            Caption = 'Street Name'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 14
            AnchorX = 730
          end
          object edtStreetName: TcxTextEdit
            Left = 736
            Top = 36
            Properties.Alignment.Horz = taCenter
            TabOrder = 15
            OnExit = cbProjectNameExit
            Width = 125
          end
          object cxLabel16: TcxLabel
            Left = 910
            Top = 10
            Caption = 'Product Line'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 16
            AnchorX = 981
          end
          object cbProductLine: TcxLookupComboBox
            Left = 987
            Top = 7
            Properties.Alignment.Horz = taCenter
            Properties.ClearKey = 46
            Properties.DropDownListStyle = lsFixedList
            Properties.KeyFieldNames = 'ID'
            Properties.ListColumns = <
              item
                FieldName = 'ProductLine'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsProductLines
            Properties.OnCloseUp = cbProjectNameExit
            TabOrder = 17
            OnExit = cbProjectNameExit
            Width = 150
          end
          object cxLabel17: TcxLabel
            Left = 952
            Top = 37
            Caption = 'Type'
            Properties.Alignment.Horz = taRightJustify
            TabOrder = 18
            AnchorX = 981
          end
          object cbType: TcxComboBox
            Left = 987
            Top = 36
            Properties.Alignment.Horz = taCenter
            Properties.ClearKey = 46
            Properties.Items.Strings = (
              'Cabinets Job'
              'Cabinets Workorder'
              'Product Line Workorders'
              'Appliances'
              'Solid Surface'
              'Tile'
              'Wood'
              'Carpet'
              'Window Coverings'
              'Design Service')
            Properties.OnCloseUp = cbProjectNameExit
            TabOrder = 19
            OnExit = cbProjectNameExit
            Width = 150
          end
        end
        object pnlJobSearch: TPanel
          Left = 0
          Top = 66
          Width = 1777
          Height = 488
          Align = alClient
          TabOrder = 1
          object grdRemit: TcxGrid
            Left = 1
            Top = 1
            Width = 1775
            Height = 486
            Align = alClient
            TabOrder = 0
            object tvRemit: TcxGridDBTableView
              OnEditing = tvRemitEditing
              DataController.DataSource = dsLotPayments
              DataController.Filter.Options = [fcoCaseInsensitive]
              DataController.KeyFieldNames = 'ProductID;ProductLineID'
              DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
              DataController.Summary.DefaultGroupSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  Position = spFooter
                  Column = tvRemitContractor
                end
                item
                  Format = '$,0.00;($,0.00)'
                  Kind = skSum
                  Position = spFooter
                  Column = tvRemitAmount
                end
                item
                  Format = '$,0.00;($,0.00)'
                  Kind = skSum
                  Position = spFooter
                  Column = tvRemitFinalizedAmount
                end
                item
                  Format = '$,0.00;($,0.00)'
                  Kind = skSum
                  Position = spFooter
                  Column = tvRemitRemaining
                end>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skCount
                  Column = tvRemitContractor
                end
                item
                  Format = '$,0.00;($,0.00)'
                  Kind = skSum
                  Column = tvRemitAmount
                end
                item
                  Format = '$,0.00;($,0.00)'
                  Kind = skSum
                  Column = tvRemitFinalizedAmount
                end
                item
                  Format = '$,0.00;($,0.00)'
                  Kind = skSum
                  Column = tvRemitRemaining
                end>
              OptionsBehavior.CellHints = True
              OptionsBehavior.FocusCellOnTab = True
              OptionsBehavior.FocusFirstCellOnNewRecord = True
              OptionsBehavior.GoToNextCellOnEnter = True
              OptionsBehavior.FocusCellOnCycle = True
              OptionsCustomize.ColumnsQuickCustomization = True
              OptionsView.CellAutoHeight = True
              OptionsView.Footer = True
              OptionsView.HeaderAutoHeight = True
              Styles.ContentOdd = dmAccounting.styOddRow
              OnCustomDrawColumnHeader = tvRemitCustomDrawColumnHeader
              object tvRemitPaymentID: TcxGridDBColumn
                DataBinding.FieldName = 'PaymentID'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 0
                Properties.DisplayFormat = '0'
                Properties.ReadOnly = True
                Visible = False
                HeaderAlignmentHorz = taCenter
                Options.Focusing = False
                Width = 55
              end
              object tvRemitID: TcxGridDBColumn
                DataBinding.FieldName = 'ID'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 0
                Properties.DisplayFormat = '0'
                Properties.ReadOnly = True
                Visible = False
                HeaderAlignmentHorz = taCenter
                Options.Focusing = False
                Width = 55
              end
              object tvRemitJobID: TcxGridDBColumn
                DataBinding.FieldName = 'JobID'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 0
                Properties.DisplayFormat = '0'
                Properties.ReadOnly = True
                Visible = False
                HeaderAlignmentHorz = taCenter
                Options.Focusing = False
                Width = 55
              end
              object tvRemitProductID: TcxGridDBColumn
                DataBinding.FieldName = 'ProductID'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 0
                Properties.DisplayFormat = '0'
                Properties.ReadOnly = True
                Visible = False
                HeaderAlignmentHorz = taCenter
                Options.Focusing = False
                Width = 55
              end
              object tvRemitContractor: TcxGridDBColumn
                DataBinding.FieldName = 'Contractor'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.ReadOnly = True
                FooterAlignmentHorz = taCenter
                GroupSummaryAlignment = taCenter
                HeaderAlignmentHorz = taCenter
                Options.Focusing = False
                Width = 150
              end
              object tvRemitProjectName: TcxGridDBColumn
                Caption = 'Project Name'
                DataBinding.FieldName = 'ProjectName'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.ReadOnly = True
                HeaderAlignmentHorz = taCenter
                Options.Focusing = False
                Width = 150
              end
              object tvRemitOwner: TcxGridDBColumn
                DataBinding.FieldName = 'Owner'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.ReadOnly = True
                HeaderAlignmentHorz = taCenter
                Options.Focusing = False
                Width = 140
              end
              object tvRemitJobNum: TcxGridDBColumn
                Caption = 'Job #'
                DataBinding.FieldName = 'JobNum'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 0
                Properties.DisplayFormat = '0'
                Properties.ReadOnly = True
                HeaderAlignmentHorz = taCenter
                Options.Focusing = False
                Width = 60
              end
              object tvRemitPart: TcxGridDBColumn
                DataBinding.FieldName = 'Part'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.ReadOnly = True
                HeaderAlignmentHorz = taCenter
                Options.Focusing = False
                Width = 45
              end
              object tvRemitLot_Num: TcxGridDBColumn
                Caption = 'Lot #'
                DataBinding.FieldName = 'Lot_Num'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.ReadOnly = True
                HeaderAlignmentHorz = taCenter
                Options.Focusing = False
                Width = 55
              end
              object tvRemitPlan: TcxGridDBColumn
                DataBinding.FieldName = 'Plan'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.ReadOnly = True
                HeaderAlignmentHorz = taCenter
                Options.Focusing = False
                Width = 55
              end
              object tvRemitStreet_Num: TcxGridDBColumn
                Caption = 'Street #'
                DataBinding.FieldName = 'Street_Num'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.ReadOnly = True
                HeaderAlignmentHorz = taCenter
                Options.Focusing = False
                Width = 55
              end
              object tvRemitStreet_Name: TcxGridDBColumn
                Caption = 'Street Name'
                DataBinding.FieldName = 'Street_Name'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.ReadOnly = True
                HeaderAlignmentHorz = taCenter
                Options.Focusing = False
                Width = 150
              end
              object tvRemitJob_Location: TcxGridDBColumn
                Caption = 'City'
                DataBinding.FieldName = 'Job_Location'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.ReadOnly = True
                HeaderAlignmentHorz = taCenter
                Options.Focusing = False
                Width = 110
              end
              object tvRemitTheType: TcxGridDBColumn
                Caption = 'Type'
                DataBinding.FieldName = 'TheType'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.ReadOnly = True
                HeaderAlignmentHorz = taCenter
                Options.Focusing = False
                Width = 110
              end
              object tvRemitProductLineID: TcxGridDBColumn
                Caption = 'Product Line ID'
                DataBinding.FieldName = 'ProductLineID'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 0
                Properties.DisplayFormat = '0'
                Properties.ReadOnly = True
                Visible = False
                HeaderAlignmentHorz = taCenter
                Options.Focusing = False
                Width = 55
              end
              object tvRemitProductLine: TcxGridDBColumn
                Caption = 'Product Line'
                DataBinding.FieldName = 'ProductLine'
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.ReadOnly = True
                HeaderAlignmentHorz = taCenter
                Options.Focusing = False
                Styles.OnGetContentStyle = tvRemitProductLineStylesGetContentStyle
                Width = 95
              end
              object tvRemitSCheduleDeliveryDate: TcxGridDBColumn
                Caption = 'Schedule Delivery Date'
                DataBinding.FieldName = 'SCheduleDeliveryDate'
                PropertiesClassName = 'TcxDateEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = 'mm/dd/yyyy'
                Properties.ReadOnly = True
                HeaderAlignmentHorz = taCenter
                Options.Focusing = False
                Width = 70
              end
              object tvRemitWONum: TcxGridDBColumn
                Caption = 'WO #'
                DataBinding.FieldName = 'WONum'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 0
                Properties.DisplayFormat = '0'
                Properties.ReadOnly = True
                HeaderAlignmentHorz = taCenter
                Options.Focusing = False
                Width = 65
              end
              object tvRemitFinalizedAmount: TcxGridDBColumn
                Caption = 'Finalized / WO Amount'
                DataBinding.FieldName = 'FinalizedAmount'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = '$,0.00;($,0.00)'
                Properties.ReadOnly = True
                FooterAlignmentHorz = taCenter
                GroupSummaryAlignment = taCenter
                HeaderAlignmentHorz = taCenter
                Options.Focusing = False
                Width = 95
              end
              object tvRemitRemaining: TcxGridDBColumn
                Caption = 'Remaining Balance'
                DataBinding.ValueType = 'Float'
                DataBinding.Expression = #1'[Finalized / WO Amount]-[Application Amount]'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = '$,0.00;($,0.00)'
                FooterAlignmentHorz = taCenter
                GroupSummaryAlignment = taCenter
                HeaderAlignmentHorz = taCenter
                Options.Focusing = False
                Width = 95
              end
              object tvRemitAmount: TcxGridDBColumn
                Caption = 'Application Amount'
                DataBinding.FieldName = 'Amount'
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DisplayFormat = '$,0.00;($,0.00)'
                FooterAlignmentHorz = taCenter
                GroupSummaryAlignment = taCenter
                HeaderAlignmentHorz = taCenter
                Styles.Header = dmAccounting.styAppliances
                Width = 95
              end
              object tvRemitApplicationID: TcxGridDBColumn
                Caption = 'Application'
                DataBinding.FieldName = 'ApplicationID'
                PropertiesClassName = 'TcxLookupComboBoxProperties'
                Properties.Alignment.Horz = taCenter
                Properties.ClearKey = 46
                Properties.DropDownListStyle = lsFixedList
                Properties.KeyFieldNames = 'ID'
                Properties.ListColumns = <
                  item
                    FieldName = 'Application'
                  end>
                Properties.ListOptions.GridLines = glNone
                Properties.ListOptions.ShowHeader = False
                Properties.ListSource = dsApplications
                HeaderAlignmentHorz = taCenter
                Styles.Header = dmAccounting.styAppliances
                Width = 150
              end
            end
            object lvRemit: TcxGridLevel
              GridView = tvRemit
            end
          end
        end
      end
      object tsAllocations: TcxTabSheet
        Caption = 'Allocations'
        ImageIndex = 1
        object grdAllocations: TcxGrid
          Left = 0
          Top = 0
          Width = 1777
          Height = 554
          Align = alClient
          TabOrder = 0
          object tvAllocations: TcxGridDBTableView
            OnDblClick = tvAllocationsDblClick
            OnEditing = tvAllocationsEditing
            DataController.DataSource = dsAllocations
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.KeyFieldNames = 'ProductID;ProductLineID'
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
            DataController.Summary.DefaultGroupSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                Position = spFooter
                Column = tvAllocationsContractor
              end
              item
                Format = '$,0.00;($,0.00)'
                Kind = skSum
                Position = spFooter
                Column = tvAllocationsAmount
              end
              item
                Format = '$,0.00;($,0.00)'
                Kind = skSum
                Position = spFooter
                Column = tvAllocationsFinalizedAmount
              end
              item
                Format = '$,0.00;($,0.00)'
                Kind = skSum
                Position = spFooter
                Column = tvAllocationsRemaining
              end>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                Column = tvAllocationsContractor
              end
              item
                Format = '$,0.00;($,0.00)'
                Kind = skSum
                Column = tvAllocationsAmount
              end
              item
                Format = '$,0.00;($,0.00)'
                Kind = skSum
                Column = tvAllocationsFinalizedAmount
              end
              item
                Format = '$,0.00;($,0.00)'
                Kind = skSum
                Column = tvAllocationsRemaining
              end>
            OptionsBehavior.CellHints = True
            OptionsBehavior.FocusCellOnTab = True
            OptionsBehavior.FocusFirstCellOnNewRecord = True
            OptionsBehavior.GoToNextCellOnEnter = True
            OptionsBehavior.FocusCellOnCycle = True
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsView.CellAutoHeight = True
            OptionsView.Footer = True
            OptionsView.HeaderAutoHeight = True
            Styles.ContentOdd = dmAccounting.styOddRow
            OnCustomDrawColumnHeader = tvRemitCustomDrawColumnHeader
            object tvAllocationsPaymentID: TcxGridDBColumn
              DataBinding.FieldName = 'PaymentID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Properties.ReadOnly = True
              Visible = False
              HeaderAlignmentHorz = taCenter
              Options.Focusing = False
              Width = 55
            end
            object tvAllocationsID: TcxGridDBColumn
              DataBinding.FieldName = 'ID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Properties.ReadOnly = True
              Visible = False
              HeaderAlignmentHorz = taCenter
              Options.Focusing = False
              Width = 55
            end
            object tvAllocationsJobID: TcxGridDBColumn
              DataBinding.FieldName = 'JobID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Properties.ReadOnly = True
              Visible = False
              HeaderAlignmentHorz = taCenter
              Options.Focusing = False
              Width = 55
            end
            object tvAllocationsProductID: TcxGridDBColumn
              DataBinding.FieldName = 'ProductID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Properties.ReadOnly = True
              Visible = False
              HeaderAlignmentHorz = taCenter
              Options.Focusing = False
              Width = 55
            end
            object tvAllocationsJobNum: TcxGridDBColumn
              Caption = 'Job #'
              DataBinding.FieldName = 'JobNum'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Properties.ReadOnly = True
              HeaderAlignmentHorz = taCenter
              Options.Focusing = False
              Width = 60
            end
            object tvAllocationsPart: TcxGridDBColumn
              DataBinding.FieldName = 'Part'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              HeaderAlignmentHorz = taCenter
              Options.Focusing = False
              Width = 45
            end
            object tvAllocationsJobName: TcxGridDBColumn
              Caption = 'Job Name'
              DataBinding.FieldName = 'Job_Name'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 110
            end
            object tvAllocationsProductLineID: TcxGridDBColumn
              Caption = 'Product Line ID'
              DataBinding.FieldName = 'ProductLineID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Properties.ReadOnly = True
              Visible = False
              HeaderAlignmentHorz = taCenter
              Options.Focusing = False
              Width = 55
            end
            object tvAllocationsProductLine: TcxGridDBColumn
              Caption = 'Product Line'
              DataBinding.FieldName = 'ProductLine'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              HeaderAlignmentHorz = taCenter
              Options.Focusing = False
              Styles.OnGetContentStyle = tvRemitProductLineStylesGetContentStyle
              Width = 95
            end
            object tvAllocationsTheType: TcxGridDBColumn
              Caption = 'Type'
              DataBinding.FieldName = 'TheType'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              HeaderAlignmentHorz = taCenter
              Options.Focusing = False
              Width = 110
            end
            object tvAllocationsWONum: TcxGridDBColumn
              Caption = 'WO #'
              DataBinding.FieldName = 'WONum'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Properties.ReadOnly = True
              HeaderAlignmentHorz = taCenter
              Options.Focusing = False
              Width = 65
            end
            object tvAllocationsContractor: TcxGridDBColumn
              DataBinding.FieldName = 'Contractor'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              Visible = False
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              Options.Focusing = False
              Width = 150
            end
            object tvAllocationsProjectName: TcxGridDBColumn
              Caption = 'Project Name'
              DataBinding.FieldName = 'ProjectName'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              Visible = False
              HeaderAlignmentHorz = taCenter
              Options.Focusing = False
              Width = 150
            end
            object tvAllocationsOwner: TcxGridDBColumn
              DataBinding.FieldName = 'Owner'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              Visible = False
              HeaderAlignmentHorz = taCenter
              Options.Focusing = False
              Width = 140
            end
            object tvAllocationsLot_Num: TcxGridDBColumn
              Caption = 'Lot #'
              DataBinding.FieldName = 'Lot_Num'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              Visible = False
              HeaderAlignmentHorz = taCenter
              Options.Focusing = False
              Width = 55
            end
            object tvAllocationsPlan: TcxGridDBColumn
              DataBinding.FieldName = 'Plan'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              Visible = False
              HeaderAlignmentHorz = taCenter
              Options.Focusing = False
              Width = 55
            end
            object tvAllocationsStreet_Num: TcxGridDBColumn
              Caption = 'Street #'
              DataBinding.FieldName = 'Street_Num'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              Visible = False
              HeaderAlignmentHorz = taCenter
              Options.Focusing = False
              Width = 55
            end
            object tvAllocationsStreet_Name: TcxGridDBColumn
              Caption = 'Street Name'
              DataBinding.FieldName = 'Street_Name'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              Visible = False
              HeaderAlignmentHorz = taCenter
              Options.Focusing = False
              Width = 150
            end
            object tvAllocationsJob_Location: TcxGridDBColumn
              Caption = 'City'
              DataBinding.FieldName = 'Job_Location'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              Visible = False
              HeaderAlignmentHorz = taCenter
              Options.Focusing = False
              Width = 110
            end
            object tvAllocationsSCheduleDeliveryDate: TcxGridDBColumn
              Caption = 'Schedule Delivery Date'
              DataBinding.FieldName = 'SCheduleDeliveryDate'
              PropertiesClassName = 'TcxDateEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = 'mm/dd/yyyy'
              Properties.ReadOnly = True
              HeaderAlignmentHorz = taCenter
              Options.Focusing = False
              Width = 90
            end
            object tvAllocationsFinalizedAmount: TcxGridDBColumn
              Caption = 'Finalized / Workorder Amount'
              DataBinding.FieldName = 'FinalizedAmount'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0.00;($,0.00)'
              Properties.ReadOnly = True
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              Options.Focusing = False
              Width = 105
            end
            object tvAllocationsRemaining: TcxGridDBColumn
              Caption = 'Remaining Balance'
              DataBinding.ValueType = 'Currency'
              DataBinding.Expression = #1'[Finalized / WO Amount]-[Application Amount]'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0.00;($,0.00)'
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              Options.Focusing = False
              Width = 105
            end
            object tvAllocationsAmount: TcxGridDBColumn
              Caption = 'Application Amount'
              DataBinding.FieldName = 'Amount'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0.00;($,0.00)'
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              Styles.Header = dmAccounting.styAppliances
              Width = 105
            end
            object tvAllocationsApplicationID: TcxGridDBColumn
              Caption = 'Application'
              DataBinding.FieldName = 'ApplicationID'
              PropertiesClassName = 'TcxLookupComboBoxProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ClearKey = 46
              Properties.DropDownListStyle = lsFixedList
              Properties.KeyFieldNames = 'ID'
              Properties.ListColumns = <
                item
                  FieldName = 'Application'
                end>
              Properties.ListOptions.GridLines = glNone
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = dsApplications
              HeaderAlignmentHorz = taCenter
              Styles.Header = dmAccounting.styAppliances
              Width = 175
            end
          end
          object lvAllocations: TcxGridLevel
            GridView = tvAllocations
          end
        end
      end
    end
    object pnlPaymentDEF: TPanel
      Left = 1
      Top = 65
      Width = 1777
      Height = 152
      Align = alTop
      TabOrder = 2
      object cxLabel1: TcxLabel
        Left = 308
        Top = 7
        Caption = 'Contractor'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 8
        AnchorX = 369
      end
      object cbContractor: TcxDBLookupComboBox
        Left = 375
        Top = 6
        DataBinding.DataField = 'ContractorID'
        DataBinding.DataSource = dsPayment
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsContractors
        Properties.OnCloseUp = cbContractorPropertiesCloseUp
        TabOrder = 9
        Width = 200
      end
      object cxLabel2: TcxLabel
        Left = 47
        Top = 7
        Caption = 'Payment #'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 108
      end
      object edtID: TcxDBCurrencyEdit
        Left = 114
        Top = 6
        DataBinding.DataField = 'ID'
        DataBinding.DataSource = dsPayment
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 65
      end
      object cxLabel3: TcxLabel
        Left = 60
        Top = 94
        Caption = 'Amount'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 108
      end
      object edtAmount: TcxDBCurrencyEdit
        Left = 114
        Top = 35
        DataBinding.DataField = 'Amount'
        DataBinding.DataSource = dsPayment
        Properties.Alignment.Horz = taCenter
        TabOrder = 3
        Width = 110
      end
      object cxLabel4: TcxLabel
        Left = 290
        Top = 36
        Caption = 'Payment Type'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 10
        AnchorX = 369
      end
      object cbPaymentTypeID: TcxDBLookupComboBox
        Left = 375
        Top = 35
        DataBinding.DataField = 'PaymentTypeID'
        DataBinding.DataSource = dsPayment
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsPaymentTypes
        TabOrder = 11
        Width = 150
      end
      object cxLabel5: TcxLabel
        Left = 291
        Top = 94
        Caption = 'Received Date'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 14
        AnchorX = 369
      end
      object edtReceived: TcxDBDateEdit
        Left = 375
        Top = 93
        DataBinding.DataField = 'Received'
        DataBinding.DataSource = dsPayment
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yyyy'
        Properties.ShowTime = False
        TabOrder = 15
        Width = 121
      end
      object cxLabel6: TcxLabel
        Left = 273
        Top = 65
        Caption = 'Payment Method'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 12
        AnchorX = 369
      end
      object cbMethodID: TcxDBLookupComboBox
        Left = 375
        Top = 64
        DataBinding.DataField = 'MethodID'
        DataBinding.DataSource = dsPayment
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Method'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsPaymentMethods
        TabOrder = 13
        Width = 150
      end
      object cxLabel7: TcxLabel
        Left = 313
        Top = 123
        Caption = 'Reference'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 16
        AnchorX = 369
      end
      object edtReference: TcxDBTextEdit
        Left = 375
        Top = 122
        DataBinding.DataField = 'Reference'
        DataBinding.DataSource = dsPayment
        Properties.Alignment.Horz = taCenter
        TabOrder = 17
        Width = 230
      end
      object mNotes: TcxDBMemo
        Left = 817
        Top = 50
        DataBinding.DataField = 'Notes'
        DataBinding.DataSource = dsPayment
        TabOrder = 22
        Height = 81
        Width = 782
      end
      object cxLabel18: TcxLabel
        Left = 706
        Top = 22
        Caption = 'Support Document'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 18
        AnchorX = 811
      end
      object edtSupportDocument: TcxDBHyperLinkEdit
        Left = 817
        Top = 21
        DataBinding.DataField = 'SupportDocument'
        DataBinding.DataSource = dsPayment
        Properties.Alignment.Horz = taCenter
        Properties.UsePrefix = upNever
        TabOrder = 19
        Width = 782
      end
      object btnClear: TButton
        Left = 1600
        Top = 21
        Width = 37
        Height = 23
        Hint = 'Clear Doc'
        ImageIndex = 17
        Images = dmAccounting.imgList
        TabOrder = 20
        OnClick = btnClearClick
      end
      object cxLabel19: TcxLabel
        Left = 5
        Top = 36
        Caption = 'Total Paid Amount'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 6
        AnchorX = 108
      end
      object cxLabel20: TcxLabel
        Left = 27
        Top = 65
        Caption = 'Merchant Fees'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 4
        AnchorX = 108
      end
      object edtMerchantFees: TcxDBCurrencyEdit
        Left = 114
        Top = 64
        DataBinding.DataField = 'MerchantFees'
        DataBinding.DataSource = dsPayment
        Properties.Alignment.Horz = taCenter
        TabOrder = 5
        Width = 110
      end
      object edtTotalPaidAmount: TcxCurrencyEdit
        Left = 114
        Top = 93
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 110
      end
      object cxLabel21: TcxLabel
        Left = 776
        Top = 51
        Caption = 'Notes'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 21
        AnchorX = 811
      end
    end
  end
  object ActionList1: TActionList
    Images = dmAccounting.imgList
    OnUpdate = ActionList1Update
    Left = 248
    Top = 96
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
  object qryContractors: TFDQuery
    Connection = dmAccounting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID, Name'
      'FROM COntractor'
      'ORDER BY Name')
    Left = 368
    Top = 376
  end
  object dsContractors: TDataSource
    DataSet = qryContractors
    Left = 416
    Top = 376
  end
  object datPayment: TFDQuery
    AfterOpen = datPaymentAfterOpen
    BeforePost = datPaymentBeforePost
    AfterPost = datPaymentAfterPost
    OnNewRecord = datPaymentNewRecord
    Connection = dmAccounting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT CP.*'
      '    ,M.Method'
      'FROM CustomerPayment CP'
      
        '    LEFT OUTER JOIN CustomerPaymentMethod M ON M.ID = CP.MethodI' +
        'D'
      'WHERE CP.ID = :PaymentID')
    Left = 752
    Top = 400
    ParamData = <
      item
        Name = 'PAYMENTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsPayment: TDataSource
    DataSet = datPayment
    Left = 872
    Top = 400
  end
  object qryPaymentTypes: TFDQuery
    Connection = dmAccounting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID, Description'
      'FROM CustomerPaymentTypes'
      'ORDER BY Description')
    Left = 584
    Top = 96
  end
  object dsPaymentTypes: TDataSource
    DataSet = qryPaymentTypes
    Left = 632
    Top = 96
  end
  object qryPaymentMethods: TFDQuery
    Connection = dmAccounting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID, Method'
      'FROM CustomerPaymentMethod'
      'ORDER BY Method')
    Left = 560
    Top = 128
  end
  object dsPaymentMethods: TDataSource
    DataSet = qryPaymentMethods
    Left = 608
    Top = 128
  end
  object qryProjects: TFDQuery
    Connection = dmAccounting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT P.ProjectName'
      'FROM PCJobData JD'
      #9'INNER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      'WHERE JD.ContractorID = :ContractorID'
      'ORDER BY P.ProjectName'
      '')
    Left = 520
    Top = 393
    ParamData = <
      item
        Name = 'CONTRACTORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 535
      end>
  end
  object dsProjects: TDataSource
    DataSet = qryProjects
    Left = 568
    Top = 393
  end
  object qryBuilderProjectIDs: TFDQuery
    Connection = dmAccounting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT P.BuilderProjectID'
      'FROM ProductProjects P '
      'WHERE P.BuilderID = :ContractorID'
      'ORDER BY P.BuilderProjectID'
      '')
    Left = 192
    Top = 385
    ParamData = <
      item
        Name = 'CONTRACTORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsBuilderProjectIDs: TDataSource
    DataSet = qryBuilderProjectIDs
    Left = 224
    Top = 385
  end
  object qryProductLines: TFDQuery
    Connection = dmAccounting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ProductLine'
      'ORDER BY SortOrder')
    Left = 624
    Top = 384
  end
  object dsProductLines: TDataSource
    DataSet = qryProductLines
    Left = 672
    Top = 384
  end
  object datLotPayments: TFDQuery
    OnNewRecord = datLotPaymentsNewRecord
    CachedUpdates = True
    Connection = dmAccounting.conMPCS
    SQL.Strings = (
      'DECLARE @CONTRACTOR VARCHAR (250) = :Contractor'
      'DECLARE @PROJECTNAME VARCHAR(250) = :ProjectName'
      'DECLARE @BUILDERPROJECTID VARCHAR(250) = :BuilderProjectID'
      ''
      'DECLARE @JOBNUM VARCHAR(250) = :JobNum'
      'DECLARE @JOBNAME VARCHAR(250) = :JobName'
      'DECLARE @LOTNUMBER VARCHAR(250) = :LotNumber'
      'DECLARE @PLAN VARCHAR(250) = :Plan'
      'DECLARE @STREETNUMBER VARCHAR(250) = :StreetNumber'
      'DECLARE @STREETNAME VARCHAR(250) = :StreetName'
      'DECLARE @PRODUCTLINE VARCHAR(250) = :ProductLine'
      'DECLARE @TYPE VARCHAR(250) = :Type'
      ''
      'DECLARE @PAYMENTID INT = :PaymentID'
      ''
      'SELECT PJ.JobID'
      #9',PJ.ProductID'
      #9',C.Name AS Contractor'
      #9',P.ProjectName'
      #9',JD.Owner'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Lot_Num'
      #9',PP.[Plan]'
      #9',CTL.Street_Num'
      #9',CTL.Street_Name'
      #9',JD.Job_Location'
      #9',PJ.TheType'
      #9',PJ.ProductLineID'
      
        #9',CASE WHEN PJ.ProductLineID  = 100 THEN '#39'Cabinets'#39' ELSE PL.Prod' +
        'uctLine END AS ProductLine'
      #9',PJ.ScheduleDeliveryDate AS ScheduleDeliveryDate'
      #9',PJ.WONum'
      #9',PJ.FinalizedAmount'
      #9',CPS.ID '
      #9',CPS.PaymentID'
      #9',CPS.ProductID AS PaymentProductID'
      #9',CPS.Amount'
      #9',CPS.ApplicationID'
      'FROM PCJobData JD'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'INNER JOIN '
      #9#9'(-- Cabinets'
      #9#9'SELECT JD.ID '
      #9#9#9',JD.ID AS JobID'
      #9#9#9',JD.ID AS ProductID'
      #9#9#9',NULL AS WONum'
      
        #9#9'--'#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(' +
        '10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobN' +
        'umPart'
      #9#9#9',JD.Finalized_Sales_Amount_Gross AS FinalizedAmount'
      #9#9#9','#39'Cabinets Job'#39' AS TheType'
      #9#9#9',1 AS ProductLineID'
      #9#9#9',JD.Committed_Delivery_Date AS ScheduleDeliveryDate'
      #9#9'FROM PCJobData JD'
      '    '#9#9'WHERE ISNULL(JD.SplitPart,'#39#39') IN ('#39#39','#39'A'#39')'
      #9#9'UNION ALL'
      ''
      #9#9'-- Cabinet WorkOrders'
      #9#9'SELECT '
      #9#9#9'W.ID AS WOID'
      #9#9#9',W.woJobID AS WOJobID'
      #9#9#9',W.ID AS ProductID'
      #9#9#9',W.wonum AS WONum'
      #9#9#9',W.woFinalizedAmount AS FinalizedAmount'
      #9#9#9','#39'Cabinets Workorder'#39' AS TheType'
      #9#9#9',100 AS ProductLineID'
      #9#9#9',woappt_commitdate AS ScheduleDeliveryDate'
      #9#9'FROM workorder W'
      #9#9#9'LEFT OUTER JOIN '
      
        #9#9#9#9'(SELECT JD.ID, JD.JobNum, JD.Part, JD.Job_Name, JD.Sales_Ini' +
        'tial, C.Name AS Contractor, P.ProjectName, JD.Lot_Num, PP.[Plan]' +
        ', JD.CustomProduction'
      #9#9#9#9' FROM PCJobData JD '
      #9#9#9#9#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9#9#9#9#9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9#9#9#9#9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9#9#9#9#9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PD.PlanID'
      #9#9#9#9') JD ON JD.ID = W.woJobID'
      #9#9'WHERE W.woFinalizedAmount <> 0'
      #9#9'UNION ALL'
      ''
      #9#9'-- Product line WorkOrders'
      #9#9'SELECT PWO.ID'
      #9#9#9',PWO.JobID'
      #9#9#9',PWO.ProductID'
      #9#9#9',PWO.ID AS WONum'
      #9#9#9',CASE WHEN '
      #9#9#9#9'CASE '
      
        #9#9#9#9'WHEN PWO.TypeID = 3 THEN (ISNULL(PC.OnSiteLaborCost,0)+ISNUL' +
        'L(PC.OnSiteMaterialCost,0)+ISNULL(PC.AdminCost,0)+ISNULL(PC.Deli' +
        'veryCost,0)+ISNULL(PC.OffSiteLaborCost,0)+ISNULL(PC.OffSiteMater' +
        'ial,0))+ISNULL(POM.POAMount,0)+ISNULL(PC.Markup,0)'
      #9#9#9#9'ELSE'
      
        #9#9#9#9#9'(ISNULL(PC.OnSiteLaborCost,0)+ISNULL(PC.OnSiteMaterialCost,' +
        '0)+ISNULL(PC.AdminCost,0)+ISNULL(PC.DeliveryCost,0)+ISNULL(PC.Of' +
        'fSiteLaborCost,0)+ISNULL(PC.OffSiteMaterial,0))+ISNULL(POM.POAMo' +
        'unt,0)+ISNULL(PC.Markup,0)'
      #9#9#9#9'END = 0 THEN NULL'
      #9#9#9#9'ELSE '
      #9#9#9'CASE '
      
        #9#9#9#9'WHEN PWO.TypeID = 3 THEN (ISNULL(PC.OnSiteLaborCost,0)+ISNUL' +
        'L(PC.OnSiteMaterialCost,0)+ISNULL(PC.AdminCost,0)+ISNULL(PC.Deli' +
        'veryCost,0)+ISNULL(PC.OffSiteLaborCost,0)+ISNULL(PC.OffSiteMater' +
        'ial,0))+ISNULL(POM.POAMount,0)+ISNULL(PC.Markup,0)'
      #9#9#9#9'ELSE'
      
        #9#9#9#9#9'(ISNULL(PC.OnSiteLaborCost,0)+ISNULL(PC.OnSiteMaterialCost,' +
        '0)+ISNULL(PC.AdminCost,0)+ISNULL(PC.DeliveryCost,0)+ISNULL(PC.Of' +
        'fSiteLaborCost,0)+ISNULL(PC.OffSiteMaterial,0))+ISNULL(POM.POAMo' +
        'unt,0)+ISNULL(PC.Markup,0)'
      #9#9#9#9'END'
      #9#9#9' END AS FinalizedAmount'
      ''
      #9#9#9','#39'Product Line Workorders'#39' AS TheType'
      #9#9#9',PWO.ProductLineID'
      #9#9#9',PWO.ScheduledDate AS ScheduleDeliveryDate'
      #9#9'FROM ProductWorkOrders PWO'
      #9#9#9'LEFT OUTER JOIN ProductCosting PC ON PC.WOID = PWO.ID'
      
        #9#9#9'LEFT OUTER JOIN (SELECT WOID,SUM(Amount) AS POAMount FROM _MT' +
        'O_PurchaseOrders GROUP BY WOID) POM ON POM.WOID = PC.WOID'
      #9#9'WHERE '
      #9#9#9'CASE WHEN '
      #9#9#9#9'CASE '
      
        #9#9#9#9'WHEN PWO.TypeID = 3 THEN (ISNULL(PC.OnSiteLaborCost,0)+ISNUL' +
        'L(PC.OnSiteMaterialCost,0)+ISNULL(PC.AdminCost,0)+ISNULL(PC.Deli' +
        'veryCost,0)+ISNULL(PC.OffSiteLaborCost,0)+ISNULL(PC.OffSiteMater' +
        'ial,0))+ISNULL(POM.POAMount,0)+ISNULL(PC.Markup,0)'
      #9#9#9#9'ELSE'
      
        #9#9#9#9#9'(ISNULL(PC.OnSiteLaborCost,0)+ISNULL(PC.OnSiteMaterialCost,' +
        '0)+ISNULL(PC.AdminCost,0)+ISNULL(PC.DeliveryCost,0)+ISNULL(PC.Of' +
        'fSiteLaborCost,0)+ISNULL(PC.OffSiteMaterial,0))+ISNULL(POM.POAMo' +
        'unt,0)+ISNULL(PC.Markup,0)'
      #9#9#9#9'END = 0 THEN NULL'
      #9#9#9#9'ELSE '
      #9#9#9'CASE '
      
        #9#9#9#9'WHEN PWO.TypeID = 3 THEN (ISNULL(PC.OnSiteLaborCost,0)+ISNUL' +
        'L(PC.OnSiteMaterialCost,0)+ISNULL(PC.AdminCost,0)+ISNULL(PC.Deli' +
        'veryCost,0)+ISNULL(PC.OffSiteLaborCost,0)+ISNULL(PC.OffSiteMater' +
        'ial,0))+ISNULL(POM.POAMount,0)+ISNULL(PC.Markup,0)'
      #9#9#9#9'ELSE'
      
        #9#9#9#9#9'(ISNULL(PC.OnSiteLaborCost,0)+ISNULL(PC.OnSiteMaterialCost,' +
        '0)+ISNULL(PC.AdminCost,0)+ISNULL(PC.DeliveryCost,0)+ISNULL(PC.Of' +
        'fSiteLaborCost,0)+ISNULL(PC.OffSiteMaterial,0))+ISNULL(POM.POAMo' +
        'unt,0)+ISNULL(PC.Markup,0)'
      #9#9#9#9'END'
      #9#9#9' END <> 0'
      #9#9'UNION ALL'
      ''
      #9#9'-- Appliances'
      #9#9'SELECT AJ.ID'
      #9#9#9',AJ.JobID'
      #9#9#9',AJ.ID AS ProductID'
      #9#9#9',NULL AS WONum'
      
        #9#9#9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) ' +
        'AS FinalizedAmount'
      #9#9#9','#39'Appliances'#39' AS TheType'
      #9#9#9',2 AS ProductLineID'
      #9#9#9',AJ.DeliveryInstall_Scheduled'
      #9#9'FROM Appliance_Jobs AJ'
      
        #9#9'WHERE ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount' +
        ',0) <> 0'
      #9#9'UNION ALL'
      ''
      #9#9'-- Solid Surface'
      #9#9'SELECT CT.ID'
      #9#9#9',CT.JobID'
      #9#9#9',CT.ID AS ProductID'
      #9#9#9',NULL AS WONum'
      #9#9#9',ISNULL(CT.Finalized_Amount,0) AS FinalizedAmount'
      #9#9#9','#39'Solid Surface'#39' AS TheType'
      #9#9#9',3 AS ProductLineID'
      #9#9#9',CT.DeliveryInstall_Scheduled'
      #9#9'FROM CounterTop_Jobs CT'
      #9#9'WHERE ISNULL(CT.Finalized_Amount,0) <> 0'
      #9#9'UNION ALL'
      ''
      #9#9'-- Tile'
      #9#9'SELECT TJ.ID'
      #9#9#9',TJ.JobID'
      #9#9#9',TJ.ID AS ProductID'
      #9#9#9',NULL AS WONum'
      #9#9#9',ISNULL(TJ.Finalized_Amount,0) AS FinalizedAmount'
      #9#9#9','#39'Tile'#39' AS TheType'
      #9#9#9',5 AS ProductLineID'
      #9#9#9',TJ.DeliveryInstall_Scheduled'
      #9#9'FROM Tile_Jobs TJ'
      #9#9'WHERE ISNULL(TJ.Finalized_Amount,0) <> 0'
      #9#9'UNION ALL'
      ''
      #9#9'-- Wood'
      #9#9'SELECT WJ.ID'
      #9#9#9',WJ.JobID'
      #9#9#9',WJ.ID AS ProductID'
      #9#9#9',NULL AS WONum'
      #9#9#9',ISNULL(WJ.Finalized_Amount,0) AS FinalizedAmount'
      #9#9#9','#39'Wood'#39' AS TheType'
      #9#9#9',6 AS ProductLineID'
      #9#9#9',WJ.DeliveryInstall_Scheduled'
      #9#9'FROM Wood_Jobs WJ'
      #9#9'WHERE ISNULL(WJ.Finalized_Amount,0) <> 0'
      #9#9'UNION ALL'
      ''
      #9#9'-- Carpet'
      #9#9'SELECT CJ.ID'
      #9#9#9',CJ.JobID'
      #9#9#9',CJ.ID AS ProductID'
      #9#9#9',NULL AS WONum'
      #9#9#9',ISNULL(CJ.Finalized_Amount,0) AS FinalizedAmount'
      #9#9#9','#39'Carpet'#39' AS TheType'
      #9#9#9',7 AS ProductLineID'
      #9#9#9',CJ.DeliveryInstall_Scheduled'
      #9#9'FROM Carpet_Jobs CJ'
      #9#9'WHERE ISNULL(CJ.Finalized_Amount,0) <> 0'
      #9#9'UNION ALL'
      ''
      #9#9'-- Window Coverings'
      #9#9'SELECT WC.ID'
      #9#9#9',WC.JobID'
      #9#9#9',WC.ID AS ProductID'
      #9#9#9',NULL AS WONum'
      #9#9#9',ISNULL(WC.Finalized_Amount,0) AS FinalizedAmount'
      #9#9#9','#39'Window Coverings'#39' AS TheType'
      #9#9#9',8 AS ProductLineID'
      #9#9#9',WC.DeliveryInstall_Scheduled'
      #9#9'FROM Window_Jobs WC'
      #9#9'WHERE ISNULL(WC.Finalized_Amount,0) <> 0'
      #9#9'UNION ALL'
      ''
      #9#9'-- Design Services'
      #9#9'SELECT DS.ID'
      #9#9#9',DS.JobID'
      #9#9#9',DS.ID AS ProductID'
      #9#9#9',NULL AS WONum'
      #9#9#9',ISNULL(DS.Finalized_Amount,0) AS FinalizedAmount'
      #9#9#9','#39'Design Service'#39' AS TheType'
      #9#9#9',9 AS ProductLineID'
      #9#9#9',DS.DeliveryInstall_Scheduled'
      #9#9'FROM Design_Jobs DS'
      
        #9#9'WHERE ISNULL(DS.Finalized_Amount,0) <> 0) PJ ON PJ.JobID = JD.' +
        'ID'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PD.PlanID'
      
        #9'LEFT OUTER JOIN (SELECT ID, Name FROM Contractor) C ON C.ID = J' +
        'D.ContractorID'
      #9'LEFT OUTER JOIN ProductLine PL ON PL.ID = PJ.ProductLineID'
      
        #9'LEFT OUTER JOIN CustomerPayments CPS ON CPS.PaymentID = @PAYMEN' +
        'TID AND CPS.ProductLineID = PJ.ProductLineID AND CPS.ProductID =' +
        ' PJ.ProductID'
      'WHERE --ISNULL(JD.SplitPart,'#39#39') IN ('#39#39','#39'A'#39') AND'
      
        #9'((@CONTRACTOR IS NULL OR @CONTRACTOR = '#39#39' OR C.Name LIKE '#39'%'#39' + ' +
        '@CONTRACTOR + '#39'%'#39')'
      
        #9'AND (@PROJECTNAME IS NULL OR @PROJECTNAME = '#39#39' OR P.ProjectName' +
        ' LIKE '#39'%'#39' + @PROJECTNAME + '#39'%'#39')'
      
        #9'AND (@BUILDERPROJECTID IS NULL OR @BUILDERPROJECTID = '#39#39' OR P.B' +
        'uilderProjectID LIKE '#39'%'#39' + @BUILDERPROJECTID + '#39'%'#39')'
      
        #9'AND (@JOBNUM IS NULL OR @JOBNUM = '#39#39' OR JD.JobNum LIKE '#39'%'#39' + @J' +
        'OBNUM + '#39'%'#39')'
      
        #9'AND (@JOBNAME IS NULL OR @JOBNAME = '#39#39' OR JD.Job_Name LIKE '#39'%'#39' ' +
        '+ @JOBNAME + '#39'%'#39')'
      
        #9'AND (@LOTNUMBER IS NULL OR @LOTNUMBER = '#39#39' OR JD.Lot_Num LIKE '#39 +
        '%'#39' + @LOTNUMBER + '#39'%'#39')'
      
        #9'AND (@PLAN IS NULL OR @PLAN = '#39#39' OR PP.[Plan] LIKE '#39'%'#39' + @PLAN ' +
        '+ '#39'%'#39')'
      
        #9'AND (@STREETNUMBER IS NULL OR @STREETNUMBER = '#39#39' OR CTL.Street_' +
        'Num LIKE '#39'%'#39' + @STREETNUMBER + '#39'%'#39')'
      
        #9'AND (@STREETNAME IS NULL OR @STREETNAME = '#39#39' OR CTL.Street_Name' +
        ' LIKE '#39'%'#39' + @STREETNAME + '#39'%'#39')'
      
        #9'AND (@TYPE IS NULL OR @TYPE = '#39#39' OR PJ.TheType LIKE '#39'%'#39' + @TYPE' +
        ' + '#39'%'#39')'
      
        #9'AND NOT(@CONTRACTOR = '#39#39' AND @PROJECTNAME = '#39#39' AND @BUILDERPROJ' +
        'ECTID = '#39#39' AND @JOBNUM = '#39#39' AND'
      
        #9' @JOBNAME  = '#39#39' AND @LOTNUMBER  = '#39#39' AND @PLAN  = '#39#39' AND @STREE' +
        'TNUMBER  = '#39#39' AND @STREETNAME = '#39#39' AND @TYPE = '#39#39'))'
      '')
    Left = 760
    Top = 465
    ParamData = <
      item
        Name = 'CONTRACTOR'
        DataType = ftString
        ParamType = ptInput
        Value = 'Toll Brothers'
      end
      item
        Name = 'PROJECTNAME'
        DataType = ftString
        ParamType = ptInput
        Value = 'Borello 3'
      end
      item
        Name = 'BUILDERPROJECTID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'JOBNUM'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'JOBNAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LOTNUMBER'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLAN'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'STREETNUMBER'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'STREETNAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRODUCTLINE'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TYPE'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PAYMENTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsLotPayments: TDataSource
    DataSet = datLotPayments
    Left = 872
    Top = 465
  end
  object qryApplications: TFDQuery
    Connection = dmAccounting.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CustomerPaymentApplication'
      '')
    Left = 80
    Top = 400
  end
  object dsApplications: TDataSource
    DataSet = qryApplications
    Left = 112
    Top = 400
  end
  object updPayments: TFDCommand
    Connection = dmAccounting.conMPCS
    CommandText.Strings = (
      'DECLARE @PAYMENTSID INT = :PaymentsID'
      'DECLARE @PAYMENTID INT = :PaymentID'
      'DECLARE @PRODUCTLINEID INT = :ProductLineID'
      'DECLARE @PRODUCTID INT = :ProductID'
      'DECLARE @APPLICATIONID INT = :ApplicationID'
      'DECLARE @AMOUNT MONEY = :Amount'
      'DECLARE @USERID VARCHAR(50) = :UserID;'
      ''
      'WITH periodsales AS ('
      #9'SELECT @PAYMENTSID AS PaymentsID'
      #9#9',@PAYMENTID AS PaymentID'
      #9#9',@PRODUCTLINEID AS ProductLineID'
      #9#9',@PRODUCTID AS ProductID'
      #9#9',@APPLICATIONID AS ApplicationID'
      #9#9',@AMOUNT AS Amount'
      #9#9',@USERID AS UserID'
      #9')'
      ''
      ' MERGE CustomerPayments su'
      ' USING periodsales sa'
      #9'ON su.ID = sa.PaymentsID'
      ' WHEN MATCHED '
      #9'THEN'
      #9#9'UPDATE'
      #9#9'SET '
      #9#9#9' su.ProductID = sa.ProductID'
      #9#9#9',su.ApplicationID = sa.ApplicationID'
      #9#9#9',su.Amount = sa.Amount'
      #9#9#9',su.LoggedBy = sa.UserID'
      #9#9#9',su.LoggedDate = GETDATE()'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      
        #9'INSERT (PaymentID, ProductLineID, ProductID, ApplicationID, Amo' +
        'unt, LoggedBy, LoggedDate)'
      
        #9'VALUES (sa.PaymentID, sa.ProductLineID, sa.ProductID, sa.Applic' +
        'ationID, sa.Amount, sa.UserID, GETDATE());'
      '')
    ParamData = <
      item
        Name = 'PAYMENTSID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PAYMENTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRODUCTLINEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'APPLICATIONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'AMOUNT'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 304
    Top = 457
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    PopupMenus = <>
    Left = 112
    Top = 481
  end
  object datAllocations: TFDQuery
    OnNewRecord = datAllocationsNewRecord
    CachedUpdates = True
    Connection = dmAccounting.conMPCS
    SQL.Strings = (
      'DECLARE @PAYMENTID INT = :PaymentID'
      ''
      'SELECT PJ.JobID'
      #9',PJ.ProductID'
      #9',C.Name AS Contractor'
      #9',P.ProjectName'
      #9',JD.Owner'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Lot_Num'
      #9',JD.Job_Name'
      #9',PP.[Plan]'
      #9',CTL.Street_Num'
      #9',CTL.Street_Name'
      #9',JD.Job_Location'
      #9',PJ.TheType'
      #9',PJ.ProductLineID'
      
        #9',CASE WHEN PJ.ProductLineID  = 100 THEN '#39'Cabinets'#39' ELSE PL.Prod' +
        'uctLine END AS ProductLine'
      #9',PJ.ScheduleDeliveryDate AS ScheduleDeliveryDate'
      #9',PJ.WONum'
      #9',PJ.FinalizedAmount'
      #9',CPS.ID '
      #9',CPS.PaymentID'
      #9',CPS.ProductID AS PaymentProductID'
      #9',CPS.Amount'
      #9',CPS.ApplicationID'
      'FROM PCJobData JD'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'INNER JOIN '
      #9#9'(-- Cabinets'
      #9#9'SELECT JD.ID '
      #9#9#9',JD.ID AS JobID'
      #9#9#9',JD.ID AS ProductID'
      #9#9#9',NULL AS WONum'
      
        #9#9'--'#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(' +
        '10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobN' +
        'umPart'
      #9#9#9',JD.Finalized_Sales_Amount_Gross AS FinalizedAmount'
      #9#9#9','#39'Cabinets Job'#39' AS TheType'
      #9#9#9',1 AS ProductLineID'
      #9#9#9',JD.Committed_Delivery_Date AS ScheduleDeliveryDate'
      #9#9'FROM PCJobData JD'
      #9#9'WHERE ISNULL(JD.SplitPart,'#39#39') IN ('#39#39','#39'A'#39')'
      #9#9'UNION ALL'
      ''
      #9#9'-- Cabinet WorkOrders'
      #9#9'SELECT '
      #9#9#9'W.ID AS WOID'
      #9#9#9',W.woJobID AS WOJobID'
      #9#9#9',W.ID AS ProductID'
      #9#9#9',W.wonum AS WONum'
      #9#9#9',W.woFinalizedAmount AS FinalizedAmount'
      #9#9#9','#39'Cabinets Workorder'#39' AS TheType'
      #9#9#9',100 AS ProductLineID'
      #9#9#9',woappt_commitdate AS ScheduleDeliveryDate'
      #9#9'FROM workorder W'
      #9#9#9'LEFT OUTER JOIN '
      
        #9#9#9#9'(SELECT JD.ID, JD.JobNum, JD.Part, JD.Job_Name, JD.Sales_Ini' +
        'tial, C.Name AS Contractor, P.ProjectName, JD.Lot_Num, PP.[Plan]' +
        ', JD.CustomProduction'
      #9#9#9#9' FROM PCJobData JD '
      #9#9#9#9#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9#9#9#9#9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9#9#9#9#9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9#9#9#9#9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PD.PlanID'
      #9#9#9#9') JD ON JD.ID = W.woJobID'
      #9#9'UNION ALL'
      ''
      #9#9'-- Product line WorkOrders'
      #9#9'SELECT PWO.ID'
      #9#9#9',PWO.JobID'
      #9#9#9',PWO.ProductID'
      #9#9#9',PWO.ID AS WONum'
      #9#9#9',CASE WHEN '
      #9#9#9#9'CASE '
      
        #9#9#9#9'WHEN PWO.TypeID = 3 THEN (ISNULL(PC.OnSiteLaborCost,0)+ISNUL' +
        'L(PC.OnSiteMaterialCost,0)+ISNULL(PC.AdminCost,0)+ISNULL(PC.Deli' +
        'veryCost,0)+ISNULL(PC.OffSiteLaborCost,0)+ISNULL(PC.OffSiteMater' +
        'ial,0))+ISNULL(POM.POAMount,0)+ISNULL(PC.Markup,0)'
      #9#9#9#9'ELSE'
      
        #9#9#9#9#9'(ISNULL(PC.OnSiteLaborCost,0)+ISNULL(PC.OnSiteMaterialCost,' +
        '0)+ISNULL(PC.AdminCost,0)+ISNULL(PC.DeliveryCost,0)+ISNULL(PC.Of' +
        'fSiteLaborCost,0)+ISNULL(PC.OffSiteMaterial,0))+ISNULL(POM.POAMo' +
        'unt,0)+ISNULL(PC.Markup,0)'
      #9#9#9#9'END = 0 THEN NULL'
      #9#9#9#9'ELSE '
      #9#9#9'CASE '
      
        #9#9#9#9'WHEN PWO.TypeID = 3 THEN (ISNULL(PC.OnSiteLaborCost,0)+ISNUL' +
        'L(PC.OnSiteMaterialCost,0)+ISNULL(PC.AdminCost,0)+ISNULL(PC.Deli' +
        'veryCost,0)+ISNULL(PC.OffSiteLaborCost,0)+ISNULL(PC.OffSiteMater' +
        'ial,0))+ISNULL(POM.POAMount,0)+ISNULL(PC.Markup,0)'
      #9#9#9#9'ELSE'
      
        #9#9#9#9#9'(ISNULL(PC.OnSiteLaborCost,0)+ISNULL(PC.OnSiteMaterialCost,' +
        '0)+ISNULL(PC.AdminCost,0)+ISNULL(PC.DeliveryCost,0)+ISNULL(PC.Of' +
        'fSiteLaborCost,0)+ISNULL(PC.OffSiteMaterial,0))+ISNULL(POM.POAMo' +
        'unt,0)+ISNULL(PC.Markup,0)'
      #9#9#9#9'END'
      #9#9#9' END AS FinalizedAmount'
      ''
      #9#9#9','#39'Product Line Workorders'#39' AS TheType'
      #9#9#9',PWO.ProductLineID'
      #9#9#9',PWO.ScheduledDate AS ScheduleDeliveryDate'
      #9#9'FROM ProductWorkOrders PWO'
      #9#9#9'LEFT OUTER JOIN ProductCosting PC ON PC.WOID = PWO.ID'
      
        #9#9#9'LEFT OUTER JOIN (SELECT WOID,SUM(Amount) AS POAMount FROM _MT' +
        'O_PurchaseOrders GROUP BY WOID) POM ON POM.WOID = PC.WOID'
      #9#9'UNION ALL'
      ''
      #9#9'-- Appliances'
      #9#9'SELECT AJ.ID'
      #9#9#9',AJ.JobID'
      #9#9#9',AJ.ID AS ProductID'
      #9#9#9',NULL AS WONum'
      
        #9#9#9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) ' +
        'AS FinalizedAmount'
      #9#9#9','#39'Appliances'#39' AS TheType'
      #9#9#9',2 AS ProductLineID'
      #9#9#9',AJ.DeliveryInstall_Scheduled'
      #9#9'FROM Appliance_Jobs AJ'
      #9#9'UNION ALL'
      ''
      #9#9'-- Solid Surface'
      #9#9'SELECT CT.ID'
      #9#9#9',CT.JobID'
      #9#9#9',CT.ID AS ProductID'
      #9#9#9',NULL AS WONum'
      #9#9#9',ISNULL(CT.Finalized_Amount,0) AS FinalizedAmount'
      #9#9#9','#39'Solid Surface'#39' AS TheType'
      #9#9#9',3 AS ProductLineID'
      #9#9#9',CT.DeliveryInstall_Scheduled'
      #9#9'FROM CounterTop_Jobs CT'
      #9#9'UNION ALL'
      ''
      #9#9'-- Tile'
      #9#9'SELECT TJ.ID'
      #9#9#9',TJ.JobID'
      #9#9#9',TJ.ID AS ProductID'
      #9#9#9',NULL AS WONum'
      #9#9#9',ISNULL(TJ.Finalized_Amount,0) AS FinalizedAmount'
      #9#9#9','#39'Tile'#39' AS TheType'
      #9#9#9',5 AS ProductLineID'
      #9#9#9',TJ.DeliveryInstall_Scheduled'
      #9#9'FROM Tile_Jobs TJ'
      #9#9'UNION ALL'
      ''
      #9#9'-- Wood'
      #9#9'SELECT WJ.ID'
      #9#9#9',WJ.JobID'
      #9#9#9',WJ.ID AS ProductID'
      #9#9#9',NULL AS WONum'
      #9#9#9',ISNULL(WJ.Finalized_Amount,0) AS FinalizedAmount'
      #9#9#9','#39'Wood'#39' AS TheType'
      #9#9#9',6 AS ProductLineID'
      #9#9#9',WJ.DeliveryInstall_Scheduled'
      #9#9'FROM Wood_Jobs WJ'
      #9#9'UNION ALL'
      ''
      #9#9'-- Carpet'
      #9#9'SELECT CJ.ID'
      #9#9#9',CJ.JobID'
      #9#9#9',CJ.ID AS ProductID'
      #9#9#9',NULL AS WONum'
      #9#9#9',ISNULL(CJ.Finalized_Amount,0) AS FinalizedAmount'
      #9#9#9','#39'Carpet'#39' AS TheType'
      #9#9#9',7 AS ProductLineID'
      #9#9#9',CJ.DeliveryInstall_Scheduled'
      #9#9'FROM Carpet_Jobs CJ'
      #9#9'UNION ALL'
      ''
      #9#9'-- Window Coverings'
      #9#9'SELECT WC.ID'
      #9#9#9',WC.JobID'
      #9#9#9',WC.ID AS ProductID'
      #9#9#9',NULL AS WONum'
      #9#9#9',ISNULL(WC.Finalized_Amount,0) AS FinalizedAmount'
      #9#9#9','#39'Window Coverings'#39' AS TheType'
      #9#9#9',8 AS ProductLineID'
      #9#9#9',WC.DeliveryInstall_Scheduled'
      #9#9'FROM Window_Jobs WC'
      #9#9'UNION ALL'
      ''
      #9#9'-- Design Services'
      #9#9'SELECT DS.ID'
      #9#9#9',DS.JobID'
      #9#9#9',DS.ID AS ProductID'
      #9#9#9',NULL AS WONum'
      #9#9#9',ISNULL(DS.Finalized_Amount,0) AS FinalizedAmount'
      #9#9#9','#39'Design Service'#39' AS TheType'
      #9#9#9',9 AS ProductLineID'
      #9#9#9',DS.DeliveryInstall_Scheduled'
      #9#9'FROM Design_Jobs DS) PJ ON PJ.JobID = JD.ID'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      #9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PD.PlanID'
      
        #9'LEFT OUTER JOIN (SELECT ID, Name FROM Contractor) C ON C.ID = J' +
        'D.ContractorID'
      #9'LEFT OUTER JOIN ProductLine PL ON PL.ID = PJ.ProductLineID'
      
        #9'INNER JOIN CustomerPayments CPS ON CPS.PaymentID = @PAYMENTID A' +
        'ND CPS.ProductLineID = PJ.ProductLineID AND CPS.ProductID = PJ.P' +
        'roductID'
      '')
    Left = 760
    Top = 521
    ParamData = <
      item
        Name = 'PAYMENTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 5123
      end>
  end
  object dsAllocations: TDataSource
    DataSet = datAllocations
    Left = 872
    Top = 521
  end
  object JvCreateProcess: TJvCreateProcess
    Left = 622
    Top = 31
  end
  object updDeposit: TFDCommand
    Connection = dmAccounting.conMPCS
    CommandText.Strings = (
      'DECLARE @PRODUCTID INT = :ProductID'
      'DECLARE @APPLICATIONID INT = :ApplicationID'
      'DECLARE @AMOUNT MONEY = :Amount'
      'DECLARE @RECEIVEDDATE DATETIME = :ReceivedDate'
      'DECLARE @PRODUCTLINEID INT = :ProductLineID'
      ''
      'DECLARE @TOTALDEPOSIT MONEY '
      ''
      'IF @APPLICATIONID = 2 -- Deposit'
      'BEGIN'
      #9'IF @PRODUCTLINEID = 1 -- Cabinets'
      #9'BEGIN'
      
        #9#9'UPDATE PCJoBData SET Deposit_Amount = P.DepositAmount, Deposit' +
        '_Received = P.LoggedDate'
      #9#9'FROM PCJoBData JD'
      #9#9#9'INNER JOIN'
      
        #9#9#9#9'(SELECT CPS.ProductID, SUM(CPS.Amount) AS DepositAmount, JD.' +
        'Deposit_Amount, MAX(CPS.LoggedDate) AS LoggedDate'
      #9#9#9#9'FROM CustomerPayments CPS'
      
        #9#9#9#9#9'INNER JOIN (SELECT ID, Deposit_Amount FROM PCJobData) JD ON' +
        ' JD.ID = CPS.ProductID'
      #9#9#9#9'WHERE CPS.ProductLineID = 1'
      #9#9#9#9#9'AND CPS.ApplicationID = 2'
      #9#9#9#9'GROUP BY CPS.ProductID, JD.Deposit_Amount'
      
        #9#9#9#9'HAVING ISNULL(SUM(CPS.Amount),0) <> ISNULL(JD.Deposit_Amount' +
        ',0)) P ON P.ProductID = JD.ID'
      #9#9'WHERE JD.ID = @PRODUCTID '
      ''
      #9'END'
      #9'ELSE'
      #9'IF @PRODUCTLINEID = 2 -- Appliances'
      #9'BEGIN'
      
        #9#9'UPDATE PCJobData SET Deposit_Amount = DepositAmount, Deposit_R' +
        'eceived = GETDATE()'
      #9#9'FROM PCJobData JD'
      #9#9#9'INNER JOIN '
      #9#9#9#9'(SELECT CPS.ProductID, SUM(CPS.Amount) AS DepositAmount'
      #9#9#9#9'FROM CustomerPayments CPS'
      #9#9#9#9'WHERE CPS.ProductLineID = 1'
      #9#9#9#9#9'AND CPS.ApplicationID = 2'
      #9#9#9#9'GROUP BY CPS.ProductID) P ON P.ProductID = JD.ID'
      #9#9'WHERE JD.ID = @PRODUCTID'
      ''
      #9#9'UPDATE Appliance_Jobs'
      #9#9#9'SET Deposit_Received = @RECEIVEDDATE '
      #9#9#9#9',Deposit_Amount = @AMOUNT'
      #9#9'WHERE ID = @PRODUCTID'
      #9'END'
      #9'ELSE'
      #9'IF @PRODUCTLINEID = 3 -- Solid Surfaces'
      #9'BEGIN'
      #9#9'UPDATE CounterTop_Jobs'
      #9#9#9'SET Deposit_Received = @RECEIVEDDATE '
      #9#9#9#9',Deposit_Amount = @AMOUNT'
      #9#9'WHERE ID = @PRODUCTID'
      #9'END'
      #9'ELSE'
      #9'IF @PRODUCTLINEID = 5 -- Tile'
      #9'BEGIN'
      #9#9'UPDATE Tile_Jobs'
      #9#9#9'SET Deposit_Received = @RECEIVEDDATE '
      #9#9#9#9',Deposit_Amount = @AMOUNT'
      #9#9'WHERE ID = @PRODUCTID'
      #9'END'
      #9'ELSE'
      #9'IF @PRODUCTLINEID = 6 -- Wood'
      #9'BEGIN'
      #9#9'UPDATE Wood_Jobs'
      #9#9#9'SET Deposit_Received = @RECEIVEDDATE '
      #9#9#9#9',Deposit_Amount = @AMOUNT'
      #9#9'WHERE ID = @PRODUCTID'
      #9'END'
      #9'ELSE'
      #9'IF @PRODUCTLINEID = 7 -- Carpet'
      #9'BEGIN'
      #9#9'UPDATE Carpet_Jobs'
      #9#9#9'SET Deposit_Received = @RECEIVEDDATE '
      #9#9#9#9',Deposit_Amount = @AMOUNT'
      #9#9'WHERE ID = @PRODUCTID'
      #9'END'
      #9'ELSE'
      #9'IF @PRODUCTLINEID = 8 -- Window Covering'
      #9'BEGIN'
      #9#9'UPDATE Window_Jobs'
      #9#9#9'SET Deposit_Received = @RECEIVEDDATE '
      #9#9#9#9',Deposit_Amount = @AMOUNT'
      #9#9'WHERE ID = @PRODUCTID'
      #9'END'
      #9'ELSE'
      #9'IF @PRODUCTLINEID = 9 -- Design Service'
      #9'BEGIN'
      #9#9'UPDATE Design_Jobs'
      #9#9#9'SET Deposit_Received = @RECEIVEDDATE '
      #9#9#9#9',Deposit_Amount = @AMOUNT'
      #9#9'WHERE ID = @PRODUCTID'
      #9'END'
      'END'
      'ELSE'
      'IF @APPLICATIONID = 1 -- Design Deposits'
      'BEGIN'
      
        #9'UPDATE PCJoBData SET Design_Deposit_Amount = P.DesignDepositAmo' +
        'unt, Design_Deposit_Received = P.LoggedDate'
      #9'FROM PCJoBData JD'
      #9#9'INNER JOIN'
      
        #9#9#9'(SELECT CPS.ProductID, SUM(CPS.Amount) AS DesignDepositAmount' +
        ', JD.Design_Deposit_Amount, MAX(CPS.LoggedDate) AS LoggedDate'
      #9#9#9'FROM CustomerPayments CPS'
      
        #9#9#9#9'INNER JOIN (SELECT ID, Design_Deposit_Amount FROM PCJobData)' +
        ' JD ON JD.ID = CPS.ProductID'
      #9#9#9'WHERE CPS.ProductLineID = 1'
      #9#9#9#9'AND CPS.ApplicationID = 1'
      #9#9#9'GROUP BY CPS.ProductID, JD.Design_Deposit_Amount'
      
        #9#9#9'HAVING SUM(CPS.Amount) <> JD.Design_Deposit_Amount) P ON P.Pr' +
        'oductID = JD.ID'
      #9'WHERE JD.ID = @PRODUCTID'
      'END'
      '')
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'APPLICATIONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'AMOUNT'
        DataType = ftCurrency
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RECEIVEDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRODUCTLINEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 360
    Top = 521
  end
  object delCustomerPayments: TFDCommand
    Connection = dmAccounting.conMPCS
    CommandText.Strings = (
      'DECLARE @ID INT = :ID'
      ''
      'DECLARE @DEPOSIT MONEY = 0'
      'DECLARE @DESIGNDEPOSIT MONEY = 0'
      'DECLARE @JOBID INT'
      'SELECT '
      #9'@JOBID = ProductID,'
      
        #9'@DESIGNDEPOSIT = CASE WHEN ApplicationID = 1 THEN SUM(ISNULL(Am' +
        'ount,0)) END,'
      
        #9'@DEPOSIT = CASE WHEN ApplicationID = 2 THEN SUM(ISNULL(Amount,0' +
        ')) END'
      'FROM CustomerPayments'
      'WHERE ID = @ID AND ProductLineID = 1'
      'GROUP BY ProductID, ApplicationID'
      ''
      'IF @DEPOSIT <> 0'
      'BEGIN'
      #9'--SELECT '#39'Deposit'#39', @DEPOSIT, Deposit_Amount'
      #9'--FROM PCJobData '
      #9'--WHERE ID = @JOBID'
      
        #9'UPDATE PCJobData SET Deposit_Amount = Deposit_Amount - @DEPOSIT' +
        ' WHERE ID = @JOBID'
      'END'
      ''
      'IF @DESIGNDEPOSIT <> 0'
      'BEGIN'
      
        #9'--SELECT '#39'Design Deposit'#39', @DESIGNDEPOSIT, Design_Deposit_Amoun' +
        't'
      #9'--FROM PCJobData '
      #9'--WHERE ID = @JOBID'
      
        #9'UPDATE PCJobData SET Design_Deposit_Amount = Design_Deposit_Amo' +
        'unt - @DESIGNDEPOSIT WHERE ID = @JOBID'
      'END'
      ''
      '--SELECT '#39'Delete'#39', @ID '
      'DELETE FROM CustomerPayments WHERE ID = @ID ')
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 361
    Top = 579
  end
end
