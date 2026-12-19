object frmCabinetContractDEF: TfrmCabinetContractDEF
  Left = 0
  Top = 0
  Caption = 'Cabinet Contract'
  ClientHeight = 849
  ClientWidth = 1261
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 42
    Width = 1261
    Height = 174
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Job Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object GroupBox1: TGroupBox
      Left = 8
      Top = 18
      Width = 390
      Height = 145
      Caption = 'Job Info'
      TabOrder = 0
      object cxLabel1: TcxLabel
        Left = 47
        Top = 21
        Caption = 'Job #'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 79
      end
      object cxLabel2: TcxLabel
        Left = 255
        Top = 21
        Caption = 'Part'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 1
        AnchorX = 280
      end
      object cxLabel3: TcxLabel
        Left = 18
        Top = 50
        Caption = 'Contractor'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 79
      end
      object cxLabel4: TcxLabel
        Left = 3
        Top = 79
        Caption = 'Project Name'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 3
        AnchorX = 79
      end
      object cxLabel5: TcxLabel
        Left = 22
        Top = 108
        Caption = 'Job Name'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 4
        AnchorX = 79
      end
      object edtJobNum: TcxDBTextEdit
        Left = 85
        Top = 20
        DataBinding.DataField = 'JobNum'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 84
      end
      object cxDBTextEdit2: TcxDBTextEdit
        Left = 85
        Top = 49
        DataBinding.DataField = 'Contractor'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Width = 250
      end
      object edtProjectName: TcxDBTextEdit
        Left = 85
        Top = 78
        DataBinding.DataField = 'ProjectName'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 250
      end
      object edtJobName: TcxDBTextEdit
        Left = 85
        Top = 107
        DataBinding.DataField = 'Job_Name'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Width = 250
      end
      object edtPart: TcxDBTextEdit
        Left = 286
        Top = 20
        DataBinding.DataField = 'Part'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 49
      end
    end
    object GroupBox2: TGroupBox
      Left = 424
      Top = 18
      Width = 390
      Height = 145
      Caption = 'Buyer info'
      TabOrder = 1
      object cxLabel6: TcxLabel
        Left = 18
        Top = 21
        Caption = 'Name'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 54
      end
      object edtBuyerName: TcxDBTextEdit
        Left = 60
        Top = 17
        DataBinding.DataField = 'BuyerName'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 300
      end
      object cxLabel7: TcxLabel
        Left = 8
        Top = 47
        Caption = 'Address'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 54
      end
      object edtBuyerAddress: TcxDBTextEdit
        Left = 60
        Top = 46
        DataBinding.DataField = 'BuyerAddress'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 300
      end
      object cxLabel8: TcxLabel
        Left = 29
        Top = 76
        Caption = 'City'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 4
        AnchorX = 54
      end
      object edtBuyerCity: TcxDBTextEdit
        Left = 60
        Top = 75
        DataBinding.DataField = 'BuyerCity'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 193
      end
      object cxLabel9: TcxLabel
        Left = 16
        Top = 105
        Caption = 'Phone'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 6
        AnchorX = 54
      end
      object edtBuyerPhone: TcxDBTextEdit
        Left = 60
        Top = 104
        DataBinding.DataField = 'BuyerPhone'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 125
      end
      object edtBuyerState: TcxDBTextEdit
        Left = 273
        Top = 75
        DataBinding.DataField = 'BuyerState'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 8
        Width = 29
      end
      object edtBuyerZip: TcxDBTextEdit
        Left = 308
        Top = 75
        DataBinding.DataField = 'BuyerZip'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 52
      end
      object cxLabel10: TcxLabel
        Left = 205
        Top = 105
        Caption = 'Cell'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 10
        AnchorX = 229
      end
      object edtBuyerCell: TcxDBTextEdit
        Left = 235
        Top = 104
        DataBinding.DataField = 'BuyerCell'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 11
        Width = 125
      end
    end
    object GroupBox3: TGroupBox
      Left = 824
      Top = 18
      Width = 393
      Height = 145
      Caption = 'Delivery Address'
      TabOrder = 2
      object cxLabel12: TcxLabel
        Left = 8
        Top = 47
        Caption = 'Address'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 54
      end
      object edtJobAddress: TcxDBTextEdit
        Left = 68
        Top = 46
        DataBinding.DataField = 'JobAddress'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 300
      end
      object cxLabel13: TcxLabel
        Left = 29
        Top = 76
        Caption = 'City'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 54
      end
      object edtJobLocation: TcxDBTextEdit
        Left = 68
        Top = 75
        DataBinding.DataField = 'Job_Location'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 193
      end
      object cxDBTextEdit16: TcxDBTextEdit
        Left = 281
        Top = 75
        DataBinding.DataField = 'JobState'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 29
      end
      object edtJobZip: TcxDBTextEdit
        Left = 316
        Top = 75
        DataBinding.DataField = 'JobZip'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 52
      end
    end
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 216
    Width = 1261
    Height = 633
    Align = alClient
    TabOrder = 1
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    ExplicitTop = 227
    ExplicitHeight = 622
    ClientRectBottom = 633
    ClientRectRight = 1261
    ClientRectTop = 26
    object cxTabSheet1: TcxTabSheet
      Caption = 'Contract Worksheet'
      ImageIndex = 0
      ExplicitHeight = 596
      object btnAddRoom: TJvCaptionPanel
        Left = 0
        Top = 172
        Width = 1261
        Height = 435
        Align = alClient
        AutoDrag = False
        Buttons = []
        Caption = 'Room Info'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        ExplicitHeight = 397
        object btnAddRooms: TcxButton
          Left = 87
          Top = 0
          Width = 75
          Height = 18
          Caption = 'Add Room'
          TabOrder = 0
          OnClick = btnAddRoomsClick
        end
        object cxPageControl2: TcxPageControl
          Left = 1
          Top = 24
          Width = 1253
          Height = 404
          Align = alClient
          TabOrder = 1
          Properties.ActivePage = tsContractRooms
          Properties.CustomButtons.Buttons = <>
          ExplicitHeight = 366
          ClientRectBottom = 404
          ClientRectRight = 1253
          ClientRectTop = 26
          object tsContractRooms: TcxTabSheet
            Caption = 'Contract Room'
            ImageIndex = 0
            ExplicitHeight = 340
            object grdContractRooms: TcxGrid
              Left = 0
              Top = 0
              Width = 1253
              Height = 378
              Align = alClient
              TabOrder = 0
              ExplicitHeight = 340
              object tvContractRooms: TcxGridDBTableView
                OnDblClick = tvContractRoomsDblClick
                OnEditing = tvContractRoomsEditing
                DataController.DataSource = dsContractRooms
                DataController.Filter.Options = [fcoCaseInsensitive]
                DataController.KeyFieldNames = 'ID'
                DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
                DataController.Summary.DefaultGroupSummaryItems = <
                  item
                    Format = ',0.0;(0.0)'
                    Kind = skSum
                    Position = spFooter
                    Column = tvContractRoomsBase
                  end
                  item
                    Format = ',0.0;(0.0)'
                    Kind = skSum
                    Position = spFooter
                    Column = tvContractRoomsFullHeight
                  end
                  item
                    Format = ',0.0;(0.0)'
                    Kind = skSum
                    Position = spFooter
                    Column = tvContractRoomsIsland
                  end
                  item
                    Format = ',0.0;(0.0)'
                    Kind = skSum
                    Position = spFooter
                    Column = tvContractRoomsMisc
                  end
                  item
                    Format = ',0.0;(0.0)'
                    Kind = skSum
                    Position = spFooter
                    Column = tvContractRoomsPeninsula
                  end
                  item
                    Format = ',0.0;(0.0)'
                    Kind = skSum
                    Position = spFooter
                    Column = tvContractRoomsTotal
                  end
                  item
                    Format = ',0.0;(0.0)'
                    Kind = skSum
                    Position = spFooter
                    Column = tvContractRoomsUpper
                  end
                  item
                    Format = ',0'
                    Kind = skCount
                    Position = spFooter
                    Column = tvContractRoomsRoomNumber
                  end>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0.0;(0.0)'
                    Kind = skSum
                    Column = tvContractRoomsBase
                  end
                  item
                    Format = ',0.0;(0.0)'
                    Kind = skSum
                    Column = tvContractRoomsUpper
                  end
                  item
                    Format = ',0.0;(0.0)'
                    Kind = skSum
                    Column = tvContractRoomsFullHeight
                  end
                  item
                    Format = ',0.0;(0.0)'
                    Kind = skSum
                    Column = tvContractRoomsIsland
                  end
                  item
                    Format = ',0.0;(0.0)'
                    Kind = skSum
                    Column = tvContractRoomsPeninsula
                  end
                  item
                    Format = ',0.0;(0.0)'
                    Kind = skSum
                    Column = tvContractRoomsMisc
                  end
                  item
                    Format = ',0.0;(0.0)'
                    Kind = skSum
                    Column = tvContractRoomsTotal
                  end
                  item
                    Format = ',0'
                    Kind = skCount
                    Column = tvContractRoomsRoomNumber
                  end>
                OptionsBehavior.CellHints = True
                OptionsCustomize.ColumnsQuickCustomization = True
                OptionsView.CellAutoHeight = True
                OptionsView.Footer = True
                OptionsView.GroupByBox = False
                OptionsView.GroupFooters = gfAlwaysVisible
                OptionsView.HeaderAutoHeight = True
                Styles.ContentOdd = dmCabinetContract.styBold
                OnCustomDrawColumnHeader = tvContractRoomsCustomDrawColumnHeader
                object tvContractRoomsID: TcxGridDBColumn
                  DataBinding.FieldName = 'ID'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DecimalPlaces = 0
                  Properties.DisplayFormat = '0'
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                  Width = 55
                end
                object tvContractRoomsContractID: TcxGridDBColumn
                  Caption = 'Contract ID'
                  DataBinding.FieldName = 'ContractID'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DecimalPlaces = 0
                  Properties.DisplayFormat = '0'
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                  Width = 55
                end
                object tvContractRoomsRoomNumber: TcxGridDBColumn
                  Caption = 'Room #'
                  DataBinding.FieldName = 'RoomNumber'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  FooterAlignmentHorz = taCenter
                  GroupSummaryAlignment = taCenter
                  HeaderAlignmentHorz = taCenter
                  SortIndex = 0
                  SortOrder = soAscending
                  Width = 70
                end
                object tvContractRoomsRoomTypeID: TcxGridDBColumn
                  Caption = 'Room Type ID'
                  DataBinding.FieldName = 'RoomTypeID'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DecimalPlaces = 0
                  Properties.DisplayFormat = '0'
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                  Width = 55
                end
                object tvContractRoomsRoomType: TcxGridDBColumn
                  Caption = 'Room Type'
                  DataBinding.FieldName = 'RoomType'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                  Width = 100
                end
                object tvContractRoomsRoomLocationID: TcxGridDBColumn
                  Caption = 'Room Location ID'
                  DataBinding.FieldName = 'RoomLocationID'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DecimalPlaces = 0
                  Properties.DisplayFormat = '0'
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                  Width = 55
                end
                object tvContractRoomsRoomLocation: TcxGridDBColumn
                  Caption = 'Room Location'
                  DataBinding.FieldName = 'RoomLocation'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                  Width = 100
                end
                object tvContractRoomsProjectRoomID: TcxGridDBColumn
                  Caption = 'Project Room ID'
                  DataBinding.FieldName = 'ProjectRoomID'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DecimalPlaces = 0
                  Properties.DisplayFormat = '0'
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                  Width = 55
                end
                object tvContractRoomsProjectRoom: TcxGridDBColumn
                  Caption = 'Room Name'
                  DataBinding.FieldName = 'RoomName'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  HeaderAlignmentHorz = taCenter
                  Width = 150
                end
                object tvContractRoomsInstallRoomTypeID: TcxGridDBColumn
                  Caption = 'Install Room Type ID'
                  DataBinding.FieldName = 'InstallRoomTypeID'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DecimalPlaces = 0
                  Properties.DisplayFormat = '0'
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                  Width = 55
                end
                object tvContractRoomsInstallRoomType: TcxGridDBColumn
                  Caption = 'Install Room Type'
                  DataBinding.FieldName = 'InstallRoomType'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                  Width = 100
                end
                object tvContractRoomsBase: TcxGridDBColumn
                  DataBinding.FieldName = 'Base'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DisplayFormat = ',0.0;(,0.0)'
                  FooterAlignmentHorz = taCenter
                  GroupSummaryAlignment = taCenter
                  HeaderAlignmentHorz = taCenter
                  Width = 75
                end
                object tvContractRoomsUpper: TcxGridDBColumn
                  DataBinding.FieldName = 'Upper'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DisplayFormat = ',0.0;(,0.0)'
                  FooterAlignmentHorz = taCenter
                  GroupSummaryAlignment = taCenter
                  HeaderAlignmentHorz = taCenter
                  Width = 75
                end
                object tvContractRoomsFullHeight: TcxGridDBColumn
                  Caption = 'Full Ht'
                  DataBinding.FieldName = 'FullHeight'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DisplayFormat = ',0.0;(,0.0)'
                  FooterAlignmentHorz = taCenter
                  GroupSummaryAlignment = taCenter
                  HeaderAlignmentHorz = taCenter
                  Width = 75
                end
                object tvContractRoomsIsland: TcxGridDBColumn
                  DataBinding.FieldName = 'Island'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DisplayFormat = ',0.0;(,0.0)'
                  FooterAlignmentHorz = taCenter
                  GroupSummaryAlignment = taCenter
                  HeaderAlignmentHorz = taCenter
                  Width = 75
                end
                object tvContractRoomsPeninsula: TcxGridDBColumn
                  DataBinding.FieldName = 'Peninsula'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DisplayFormat = ',0.0;(,0.0)'
                  FooterAlignmentHorz = taCenter
                  GroupSummaryAlignment = taCenter
                  HeaderAlignmentHorz = taCenter
                  Width = 75
                end
                object tvContractRoomsMisc: TcxGridDBColumn
                  DataBinding.FieldName = 'Misc'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DisplayFormat = ',0.0;(,0.0)'
                  FooterAlignmentHorz = taCenter
                  GroupSummaryAlignment = taCenter
                  HeaderAlignmentHorz = taCenter
                  Width = 75
                end
                object tvContractRoomsTotal: TcxGridDBColumn
                  Caption = 'Total'
                  DataBinding.ValueType = 'Float'
                  DataBinding.Expression = #1'[Base]+[Upper]+[Full Ht]+[Island]+[Peninsula]+[Misc]'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DisplayFormat = ',0.0;(,0.0)'
                  FooterAlignmentHorz = taCenter
                  GroupSummaryAlignment = taCenter
                  HeaderAlignmentHorz = taCenter
                  Width = 75
                end
                object tvContractRoomsNotes: TcxGridDBColumn
                  DataBinding.FieldName = 'Notes'
                  PropertiesClassName = 'TcxMemoProperties'
                  HeaderAlignmentHorz = taCenter
                  Width = 285
                end
              end
              object lvContractRooms: TcxGridLevel
                GridView = tvContractRooms
              end
            end
          end
          object tsProductionRooms: TcxTabSheet
            Caption = 'Production Rooms'
            ImageIndex = 1
            ExplicitHeight = 340
            object grdProductionRooms: TcxGrid
              Left = 0
              Top = 0
              Width = 1253
              Height = 378
              Align = alClient
              TabOrder = 0
              ExplicitHeight = 340
              object tvProductionRooms: TcxGridDBTableView
                OnDblClick = tvProductionRoomsDblClick
                OnEditing = tvProductionRoomsEditing
                DataController.DataSource = dsProductionRooms
                DataController.Filter.Options = [fcoCaseInsensitive]
                DataController.KeyFieldNames = 'ProductionRoomID'
                DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
                DataController.Summary.DefaultGroupSummaryItems = <
                  item
                    Format = ',0.0;(,0.0)'
                    Kind = skSum
                    Position = spFooter
                  end
                  item
                    Format = ',0.0;(,0.0)'
                    Kind = skSum
                    Position = spFooter
                  end
                  item
                    Format = ',0.0;(,0.0)'
                    Kind = skSum
                    Position = spFooter
                  end
                  item
                    Format = ',0.0;(,0.0)'
                    Kind = skSum
                    Position = spFooter
                  end
                  item
                    Format = ',0.0;(,0.0)'
                    Kind = skSum
                    Position = spFooter
                  end
                  item
                    Format = ',0.0;(,0.0)'
                    Kind = skSum
                    Position = spFooter
                  end
                  item
                    Format = ',0'
                    Kind = skCount
                    Position = spFooter
                    Column = tvProductionRoomsRoomNumber
                  end>
                DataController.Summary.FooterSummaryItems = <
                  item
                    Format = ',0.0;(,0.0)'
                    Kind = skSum
                    Column = tvProductionRoomsBase
                  end
                  item
                    Format = ',0.0;(,0.0)'
                    Kind = skSum
                    Column = tvProductionRoomsFullHeight
                  end
                  item
                    Format = ',0.0;(,0.0)'
                    Kind = skSum
                    Column = tvProductionRoomsIsland
                  end
                  item
                    Format = ',0.0;(,0.0)'
                    Kind = skSum
                    Column = tvProductionRoomsMisc
                  end
                  item
                    Format = ',0.0;(,0.0)'
                    Kind = skSum
                    Column = tvProductionRoomsPeninsula
                  end
                  item
                    Format = ',0.0;(,0.0)'
                    Kind = skSum
                    Column = tvProductionRoomsUpper
                  end
                  item
                    Format = ',0'
                    Kind = skCount
                    Column = tvProductionRoomsRoomNumber
                  end>
                OptionsBehavior.CellHints = True
                OptionsCustomize.ColumnsQuickCustomization = True
                OptionsView.CellAutoHeight = True
                OptionsView.Footer = True
                OptionsView.GroupByBox = False
                OptionsView.GroupFooters = gfAlwaysVisible
                OptionsView.HeaderAutoHeight = True
                Styles.ContentOdd = dmCabinetContract.styOddRow
                object tvProductionRoomsProductionRoomID: TcxGridDBColumn
                  DataBinding.FieldName = 'ProductionRoomID'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DecimalPlaces = 0
                  Properties.DisplayFormat = '0'
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                  Width = 55
                end
                object tvProductionRoomsPlanID: TcxGridDBColumn
                  Caption = 'Plan ID'
                  DataBinding.FieldName = 'PlanID'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DecimalPlaces = 0
                  Properties.DisplayFormat = '0'
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                  Width = 55
                end
                object tvProductionRoomsContractAddendumID: TcxGridDBColumn
                  Caption = 'Contract Addendum ID'
                  DataBinding.FieldName = 'ContractAddendumID'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DecimalPlaces = 0
                  Properties.DisplayFormat = '0'
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                  Width = 55
                end
                object tvProductionRoomsSelected: TcxGridDBColumn
                  DataBinding.FieldName = 'Selected'
                  HeaderAlignmentHorz = taCenter
                  Width = 60
                end
                object tvProductionRoomsRoomNumber: TcxGridDBColumn
                  Caption = 'Room #'
                  DataBinding.FieldName = 'RoomNumber'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  FooterAlignmentHorz = taCenter
                  GroupSummaryAlignment = taCenter
                  HeaderAlignmentHorz = taCenter
                  SortIndex = 0
                  SortOrder = soAscending
                  Width = 70
                end
                object tvProductionRoomsProjectRoomName: TcxGridDBColumn
                  Caption = 'Room Name'
                  DataBinding.FieldName = 'ProjectRoomName'
                  HeaderAlignmentHorz = taCenter
                  Width = 150
                end
                object tvProductionRoomsBase: TcxGridDBColumn
                  DataBinding.FieldName = 'Base'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DisplayFormat = ',0.0;(,0.0)'
                  HeaderAlignmentHorz = taCenter
                  Width = 65
                end
                object tvProductionRoomsUpper: TcxGridDBColumn
                  DataBinding.FieldName = 'Upper'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DisplayFormat = ',0.0;(,0.0)'
                  FooterAlignmentHorz = taCenter
                  GroupSummaryAlignment = taCenter
                  HeaderAlignmentHorz = taCenter
                  Width = 65
                end
                object tvProductionRoomsFullHeight: TcxGridDBColumn
                  Caption = 'Full Height'
                  DataBinding.FieldName = 'FullHeight'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DisplayFormat = ',0.0;(,0.0)'
                  FooterAlignmentHorz = taCenter
                  GroupSummaryAlignment = taCenter
                  HeaderAlignmentHorz = taCenter
                  Width = 65
                end
                object tvProductionRoomsIsland: TcxGridDBColumn
                  DataBinding.FieldName = 'Island'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DisplayFormat = ',0.0;(,0.0)'
                  FooterAlignmentHorz = taCenter
                  GroupSummaryAlignment = taCenter
                  HeaderAlignmentHorz = taCenter
                  Width = 65
                end
                object tvProductionRoomsPeninsula: TcxGridDBColumn
                  Caption = 'Penin.'
                  DataBinding.FieldName = 'Peninsula'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DisplayFormat = ',0.0;(,0.0)'
                  FooterAlignmentHorz = taCenter
                  GroupSummaryAlignment = taCenter
                  HeaderAlignmentHorz = taCenter
                  Width = 65
                end
                object tvProductionRoomsMisc: TcxGridDBColumn
                  DataBinding.FieldName = 'Misc'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DisplayFormat = ',0.0;(,0.0)'
                  FooterAlignmentHorz = taCenter
                  GroupSummaryAlignment = taCenter
                  HeaderAlignmentHorz = taCenter
                  Width = 65
                end
                object tvProductionRoomsDescription: TcxGridDBColumn
                  DataBinding.FieldName = 'Description'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                  Width = 110
                end
                object tvProductionRoomsRoomTypeID: TcxGridDBColumn
                  Caption = 'Room Type ID'
                  DataBinding.FieldName = 'RoomTypeID'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DecimalPlaces = 0
                  Properties.DisplayFormat = '0'
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                  Width = 55
                end
                object tvProductionRoomsRoomType: TcxGridDBColumn
                  Caption = 'Room Type'
                  DataBinding.FieldName = 'RoomType'
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                  Width = 150
                end
                object tvProductionRoomsRoomLocationID: TcxGridDBColumn
                  Caption = 'Room Location ID'
                  DataBinding.FieldName = 'RoomLocationID'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DecimalPlaces = 0
                  Properties.DisplayFormat = '0'
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                  Width = 55
                end
                object tvProductionRoomsLocation: TcxGridDBColumn
                  Caption = 'Location Type'
                  DataBinding.FieldName = 'Location'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  HeaderAlignmentHorz = taCenter
                  Width = 110
                end
                object tvProductionRoomsProjectRoomID: TcxGridDBColumn
                  Caption = 'Project Room ID'
                  DataBinding.FieldName = 'ProjectRoomID'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DecimalPlaces = 0
                  Properties.DisplayFormat = '0'
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                  Width = 55
                end
                object tvProductionRoomsInstallRoomTypeID: TcxGridDBColumn
                  Caption = 'Install Room Type ID'
                  DataBinding.FieldName = 'InstallRoomTypeID'
                  PropertiesClassName = 'TcxCurrencyEditProperties'
                  Properties.Alignment.Horz = taCenter
                  Properties.DecimalPlaces = 0
                  Properties.DisplayFormat = '0'
                  Visible = False
                  HeaderAlignmentHorz = taCenter
                  Width = 55
                end
                object tvProductionRoomsInstallRoomType: TcxGridDBColumn
                  Caption = 'Install Room Type'
                  DataBinding.FieldName = 'InstallRoomType'
                  PropertiesClassName = 'TcxTextEditProperties'
                  Properties.Alignment.Horz = taCenter
                  HeaderAlignmentHorz = taCenter
                  Width = 110
                end
                object tvProductionRoomsNotes: TcxGridDBColumn
                  DataBinding.FieldName = 'Notes'
                  HeaderAlignmentHorz = taCenter
                  Width = 330
                end
              end
              object lvProductionRooms: TcxGridLevel
                GridView = tvProductionRooms
              end
            end
          end
        end
      end
      object JvCaptionPanel3: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 1261
        Height = 172
        Align = alTop
        AutoDrag = False
        Buttons = []
        Caption = 'Cabinet Information'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 1
        object cxLabel11: TcxLabel
          Left = 37
          Top = 24
          Caption = 'Exterior'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 0
          AnchorX = 81
        end
        object cxLabel14: TcxLabel
          Left = 39
          Top = 53
          Caption = 'Interior'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 1
          AnchorX = 81
        end
        object cxLabel15: TcxLabel
          Left = 11
          Top = 82
          Caption = 'Drawer Faces'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 2
          AnchorX = 84
        end
        object cxLabel16: TcxLabel
          Left = 9
          Top = 111
          Caption = 'Drawer Boxes'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 3
          AnchorX = 84
        end
        object cxLabel17: TcxLabel
          Left = 377
          Top = 24
          Caption = 'Lower Doors'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 4
          AnchorX = 447
        end
        object cxLabel18: TcxLabel
          Left = 377
          Top = 53
          Caption = 'Upper Doors'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 5
          AnchorX = 447
        end
        object cxLabel19: TcxLabel
          Left = 373
          Top = 82
          Caption = 'Drawer Slides'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 6
          AnchorX = 447
        end
        object cxLabel20: TcxLabel
          Left = 340
          Top = 111
          Caption = 'Outside Edge Detail'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 7
          AnchorX = 447
        end
        object cxLabel21: TcxLabel
          Left = 350
          Top = 140
          Caption = 'Decorative Panels'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 8
          AnchorX = 447
        end
        object cxLabel22: TcxLabel
          Left = 784
          Top = 24
          Caption = 'Hinges'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 9
          AnchorX = 825
        end
        object cxLabel23: TcxLabel
          Left = 729
          Top = 53
          Caption = 'Cabinet Toppings'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 10
          AnchorX = 825
        end
        object cxLabel24: TcxLabel
          Left = 729
          Top = 82
          Caption = 'Crown on Uppers'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 11
          AnchorX = 825
        end
        object cxLabel25: TcxLabel
          Left = 708
          Top = 111
          Caption = 'Cabinet Construction'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 12
          AnchorX = 825
        end
        object cxLabel26: TcxLabel
          Left = 748
          Top = 139
          Caption = 'Factory Finish'
          Properties.Alignment.Horz = taRightJustify
          TabOrder = 13
          AnchorX = 825
        end
        object cbExterior: TcxDBLookupComboBox
          Left = 87
          Top = 23
          DataBinding.DataField = 'ExteriorID'
          DataBinding.DataSource = dsContract
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'WoodTypeID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsExterior
          Properties.OnChange = cbExteriorPropertiesChange
          TabOrder = 14
          Width = 200
        end
        object cbInterior: TcxDBLookupComboBox
          Left = 87
          Top = 52
          DataBinding.DataField = 'InteriorID'
          DataBinding.DataSource = dsContract
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'WoodTypeID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsInterior
          TabOrder = 15
          Width = 200
        end
        object cbDoorBoxes: TcxDBLookupComboBox
          Left = 87
          Top = 110
          DataBinding.DataField = 'DrawerBoxID'
          DataBinding.DataSource = dsContract
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'OPID'
          Properties.ListColumns = <
            item
              FieldName = 'Terminology'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsDoorBoxes
          TabOrder = 16
          Width = 200
        end
        object cbLowerDoors: TcxDBLookupComboBox
          Left = 453
          Top = 23
          DataBinding.DataField = 'LowerDoorsID'
          DataBinding.DataSource = dsContract
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'OPID'
          Properties.ListColumns = <
            item
              FieldName = 'Terminology'
            end
            item
              MinWidth = 0
              Width = 0
              FieldName = 'DoorLinkValue'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsLowerDoors
          Properties.OnChange = cbLowerDoorsPropertiesChange
          TabOrder = 17
          Width = 200
        end
        object cbUpperDoors: TcxDBLookupComboBox
          Left = 453
          Top = 52
          DataBinding.DataField = 'UpperDoorsID'
          DataBinding.DataSource = dsContract
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'OPID'
          Properties.ListColumns = <
            item
              FieldName = 'Terminology'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsUpperDoors
          TabOrder = 18
          Width = 200
        end
        object cbDrawerSlidesID: TcxDBLookupComboBox
          Left = 453
          Top = 81
          DataBinding.DataField = 'DrawerSlidesID'
          DataBinding.DataSource = dsContract
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'OPID'
          Properties.ListColumns = <
            item
              FieldName = 'Terminology'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsUpperDoors
          TabOrder = 19
          Width = 200
        end
        object cbOuterEdgeDetailID: TcxDBLookupComboBox
          Left = 453
          Top = 110
          DataBinding.DataField = 'OuterEdgeDetailID'
          DataBinding.DataSource = dsContract
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'OPID'
          Properties.ListColumns = <
            item
              FieldName = 'Terminology'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsUpperDoors
          TabOrder = 20
          Width = 200
        end
        object cbDecorativePanelID: TcxDBLookupComboBox
          Left = 453
          Top = 139
          DataBinding.DataField = 'DecorativePanelID'
          DataBinding.DataSource = dsContract
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'OPID'
          Properties.ListColumns = <
            item
              FieldName = 'Terminology'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsUpperDoors
          TabOrder = 21
          Width = 200
        end
        object cbHingesID: TcxDBLookupComboBox
          Left = 831
          Top = 23
          DataBinding.DataField = 'HingesID'
          DataBinding.DataSource = dsContract
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsHinges
          TabOrder = 22
          Width = 200
        end
        object edtCabinetTopping: TcxDBTextEdit
          Left = 831
          Top = 52
          DataBinding.DataField = 'CabinetTopping'
          DataBinding.DataSource = dsContract
          Properties.Alignment.Horz = taCenter
          TabOrder = 23
          Width = 200
        end
        object cbCrownOnUpperID: TcxDBLookupComboBox
          Left = 831
          Top = 81
          DataBinding.DataField = 'CrownOnUpperID'
          DataBinding.DataSource = dsContract
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'OPID'
          Properties.ListColumns = <
            item
              FieldName = 'Terminology'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsCrownUppers
          TabOrder = 24
          Width = 200
        end
        object cbConstruction: TcxDBComboBox
          Left = 831
          Top = 110
          DataBinding.DataField = 'Contruction'
          DataBinding.DataSource = dsContract
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.Items.Strings = (
            'Standard Overlay'
            'Full Overlay'
            'Frameless'
            'Inset'
            'Beaded Inset'
            'Custom Construction 1'
            'Custom Construction 2')
          TabOrder = 25
          Width = 200
        end
        object cbFactoryFinishID: TcxDBLookupComboBox
          Left = 831
          Top = 139
          DataBinding.DataField = 'FactoryFinishID'
          DataBinding.DataSource = dsContract
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'FinishColorID'
          Properties.ListColumns = <
            item
              FieldName = 'FinishColor'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsFactoryFinishes
          TabOrder = 26
          Width = 200
        end
        object cbDrawerFaceID: TcxDBLookupComboBox
          Left = 87
          Top = 81
          DataBinding.DataField = 'DrawerFaceID'
          DataBinding.DataSource = dsContract
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'DrawerFace'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsDrawerFaces
          TabOrder = 27
          Width = 200
        end
      end
    end
  end
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 1261
    Height = 42
    ActionManager = ActionManager1
    Caption = 'ActionToolBar1'
    Color = clMenuBar
    ColorMap.DisabledFontColor = 7171437
    ColorMap.HighlightColor = clWhite
    ColorMap.BtnSelectedFont = clBlack
    ColorMap.UnusedColor = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    Spacing = 0
  end
  object qryJobInfo: TFDQuery
    Connection = dmCabinetContract.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Job_Name'
      
        #9',LTRIM(ISNULL(CTL.Street_Num,'#39#39')+'#39' '#39')+ISNULL(CTL.Street_Name,'#39#39 +
        ')+'#39' '#39'+ISNULL(CTL.SuitePOBox,'#39#39') AS JobAddress'
      #9',CTL.State AS JobState'
      #9',CTL.Zip AS JobZip'
      #9',JD.Job_Location'
      #9',JD.Owner'
      #9',JD.ContractorID'
      #9',JD.Role_Owner'
      
        #9',ISNULL(LC.First_Name,'#39#39') + ISNULL(LC.Last_Name,'#39#39') AS BuyerNam' +
        'e'
      
        #9',LTRIM(ISNULL(LC.Street_Number,'#39#39')+'#39' '#39')+ISNULL(LC.Street_Name,'#39 +
        #39') AS BuyerAddress'
      #9',C.Name AS Contractor'
      #9',P.ProjectName'
      #9',LC.City AS BuyerCity'
      #9',LC.State AS BuyerState'
      #9',LC.Zip AS BuyerZip'
      #9',LC.Phone AS BuyerPhone'
      #9',LC.Cell AS BuyerCell'
      'FROM PCJobData JD'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN Leads_Contacts LC ON LC.ID = JD.Role_Owner'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      'WHERE JD.ID = :JobID')
    Left = 848
    Top = 128
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 375503
      end>
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 880
    Top = 128
  end
  object qryExterior: TFDQuery
    Connection = dmCabinetContract.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT WoodTypeID'
      #9',Description'
      #9',Active'
      'FROM _MfgWoodType'
      'WHERE Active = 1'
      'ORDER BY Description'
      '')
    Left = 96
    Top = 276
  end
  object qryInterior: TFDQuery
    Connection = dmCabinetContract.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT WoodTypeID'
      #9',Description'
      #9',Active'
      'FROM _MfgWoodType'
      'WHERE Active = 1'
      'ORDER BY Description'
      '')
    Left = 176
    Top = 300
  end
  object dsExterior: TDataSource
    DataSet = qryExterior
    Left = 128
    Top = 276
  end
  object dsInterior: TDataSource
    DataSet = qryInterior
    Left = 208
    Top = 300
  end
  object qryDoorBoxes: TFDQuery
    Connection = dmCabinetContract.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT OPID'
      #9',Terminology'
      #9',DoorLinkValue'
      'FROM OptionsPricing'
      'WHERE Type = '#39'Doors'#39
      #9'AND Discontinued IS NOT NULL')
    Left = 96
    Top = 364
  end
  object dsDoorBoxes: TDataSource
    DataSet = qryDoorBoxes
    Left = 128
    Top = 364
  end
  object qryLowerDoors: TFDQuery
    Connection = dmCabinetContract.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT OPID'
      #9',Terminology'
      #9',DoorLinkValue'
      'FROM OptionsPricing'
      'WHERE Type = '#39'Doors'#39
      #9'AND Discontinued IS NOT NULL')
    Left = 464
    Top = 276
  end
  object dsLowerDoors: TDataSource
    DataSet = qryLowerDoors
    Left = 496
    Top = 276
  end
  object qryUpperDoors: TFDQuery
    Connection = dmCabinetContract.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT OPID'
      #9',Terminology'
      #9',DoorLinkValue'
      'FROM OptionsPricing'
      'WHERE Type = '#39'Doors'#39
      #9'AND Discontinued IS NOT NULL')
    Left = 576
    Top = 308
  end
  object dsUpperDoors: TDataSource
    DataSet = qryUpperDoors
    Left = 608
    Top = 308
  end
  object qryDrawerSlides: TFDQuery
    Connection = dmCabinetContract.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT OPID'
      #9',Terminology'
      'FROM OptionsPricing'
      'WHERE Type = '#39'Drawer Slides'#39
      #9'AND Discontinued IS NOT NULL'
      'ORDER BY Terminology')
    Left = 464
    Top = 332
  end
  object dsDrawerSlides: TDataSource
    DataSet = qryDrawerSlides
    Left = 496
    Top = 332
  end
  object datContract: TFDQuery
    AfterOpen = datContractAfterOpen
    AfterPost = datContractAfterPost
    OnNewRecord = datContractNewRecord
    Connection = dmCabinetContract.conContracts
    SQL.Strings = (
      'SELECT *'
      'FROM JobContracts'
      'WHERE JobID = :JobID')
    Left = 48
    Top = 519
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 407017
      end>
  end
  object dsContract: TDataSource
    DataSet = datContract
    Left = 80
    Top = 519
  end
  object qryCrownUppers: TFDQuery
    Connection = dmCabinetContract.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT OPID'
      #9',Terminology'
      'FROM OptionsPricing'
      'WHERE Category = '#39'Crown'#39
      #9'AND Discontinued IS NOT NULL'
      'ORDER BY Terminology')
    Left = 832
    Top = 332
  end
  object dsCrownUppers: TDataSource
    DataSet = qryCrownUppers
    Left = 864
    Top = 332
  end
  object qryFactoryFinishes: TFDQuery
    Connection = dmCabinetContract.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT F.FinishesID'
      #9',F.WoodTypeID, WT.Description AS WoodType'
      #9',F.FinishTypeID, FT.Description AS FinishType'
      #9',F.FinishColorID, FC.Description As FinishColor'
      'FROM mpcs.dbo._MfgFinishes F'
      
        #9'INNER JOIN mpcs.dbo._MfgWoodType WT ON WT.WoodTypeID = F.WoodTy' +
        'peID'
      
        #9'INNER JOIN mpcs.dbo._MfgFinishColor FC ON FC.FinishColorID = F.' +
        'FinishColorID'
      
        #9'LEFT OUTER JOIN mpcs.dbo._MfgFinishType FT ON FT.FinishTypeID =' +
        ' F.FinishTypeID'
      'WHERE F.WoodTypeID = :WoodTypeID'
      'ORDER BY FC.Description')
    Left = 832
    Top = 388
    ParamData = <
      item
        Name = 'WOODTYPEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsFactoryFinishes: TDataSource
    DataSet = qryFactoryFinishes
    Left = 864
    Top = 388
  end
  object qryHinges: TFDQuery
    Connection = dmCabinetContract.conContracts
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM Hinges'
      'ORDER by Description'
      '')
    Left = 840
    Top = 276
  end
  object dsHinges: TDataSource
    DataSet = qryHinges
    Left = 872
    Top = 276
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end>
        ActionBar = ActionToolBar1
      end>
    Images = dmCabinetContract.ButtonImageList
    OnUpdate = ActionManager1Update
    Left = 520
    Top = 555
    StyleName = 'Platform Default'
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
  end
  object qryContractRooms: TFDQuery
    Connection = dmCabinetContract.conContracts
    SQL.Strings = (
      'SELECT CR.ID'
      #9',CR.PlanID'
      #9',CR.ContractID'
      #9',CR.ContractAddendumID'
      #9',CR.RoomNumber'
      #9',CR.RoomTypeID, RT.Description AS RoomType'
      #9',CR.RoomLocationID, RL.Description AS RoomLocation'
      #9',CR.ProjectRoomID, PR.Description AS RoomName'
      #9',CR.InstallRoomTypeID, IRT.Description AS InstallRoomType'
      #9',CR.Notes'
      #9',CR.Base'
      #9',CR.[Upper]'
      #9',CR.FullHeight'
      #9',CR.Island'
      #9',CR.Peninsula'
      #9',CR.Misc'
      'FROM ContractRooms CR'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.RoomTypes RT ON RT.ID = CR.R' +
        'oomTypeID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.PlanRoomLocations RL ON RL.ID = CR.Roo' +
        'mLocationID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.ProjectRooms PR ON PR.ID = C' +
        'R.ProjectRoomID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.InstallRoomTypes IRT ON IRT.ID = CR.In' +
        'stallRoomTypeID'
      'WHERE CR.ContractID = :ContractID'
      '')
    Left = 288
    Top = 561
    ParamData = <
      item
        Name = 'CONTRACTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsContractRooms: TDataSource
    DataSet = qryContractRooms
    Left = 320
    Top = 561
  end
  object datProductionRooms: TFDQuery
    CachedUpdates = True
    Connection = dmCabinetContract.conContracts
    SQL.Strings = (
      'SELECT'
      #9'PR.ID AS ProductionRoomID'
      #9',PR.ContractAddendumID'
      #9',PR.RoomNumber'
      #9',PR.RoomTypeID'
      #9',PR.RoomLocationID'
      #9',PR.Notes'
      #9',PR.Base'
      #9',PR.Upper'
      #9',PR.FullHeight'
      #9',PR.Island'
      #9',PR.Peninsula'
      #9',PR.Misc'
      #9',PR.PlanID'
      #9',PR.MainOptional'
      #9',PR.Description'
      #9',PR.ProjectRoomID'
      #9',T.InstallRoomTypeID'
      #9',T.Description AS RoomType'
      #9',L.Description AS Location'#9
      #9',PRJR.Description AS ProjectRoomName'
      #9',IRT.Description AS InstallRoomType'
      
        #9',CAST(CASE WHEN CR.ID IS NULL AND CHARINDEX('#39'Optional'#39',L.Descri' +
        'ption) > 0 THEN 0 ELSE 1 END AS BIT) AS Selected'
      'FROM mpcs.dbo.PlanRooms PR'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.RoomTypes T ON T.ID = PR.Roo' +
        'mTypeID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.PlanRoomLocations L ON L.ID = RoomLoca' +
        'tionID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.ProjectRooms PRJR ON PRJR.ID' +
        ' = PR.ProjectRoomID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.InstallRoomTypes IRT ON IRT.ID = T.Ins' +
        'tallRoomTypeID'
      
        #9'LEFT OUTER JOIN CabinetContracts.dbo.ContractRooms CR ON CR.Pro' +
        'ductionRoomID = PR.ID AND CR.PlanID = PR.PlanID AND CR.ContractA' +
        'ddendumID = PR.ContractAddendumID'
      'WHERE PR.PlanID = :PlanID'
      #9'AND PR.ContractAddendumID = :ContractAddendumID'
      ''
      '')
    Left = 289
    Top = 619
    ParamData = <
      item
        Name = 'PLANID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 314
      end
      item
        Name = 'CONTRACTADDENDUMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 103
      end>
    object datProductionRoomsProductionRoomID: TFDAutoIncField
      FieldName = 'ProductionRoomID'
    end
    object datProductionRoomsContractAddendumID: TIntegerField
      FieldName = 'ContractAddendumID'
      ReadOnly = True
    end
    object datProductionRoomsRoomNumber: TStringField
      FieldName = 'RoomNumber'
      ReadOnly = True
    end
    object datProductionRoomsRoomTypeID: TIntegerField
      FieldName = 'RoomTypeID'
      ReadOnly = True
    end
    object datProductionRoomsRoomLocationID: TIntegerField
      FieldName = 'RoomLocationID'
      ReadOnly = True
    end
    object datProductionRoomsNotes: TStringField
      FieldName = 'Notes'
      ReadOnly = True
      Size = 2000
    end
    object datProductionRoomsBase: TFloatField
      FieldName = 'Base'
      ReadOnly = True
    end
    object datProductionRoomsUpper: TFloatField
      FieldName = 'Upper'
      ReadOnly = True
    end
    object datProductionRoomsFullHeight: TFloatField
      FieldName = 'FullHeight'
      ReadOnly = True
    end
    object datProductionRoomsIsland: TFloatField
      FieldName = 'Island'
      ReadOnly = True
    end
    object datProductionRoomsPeninsula: TFloatField
      FieldName = 'Peninsula'
      ReadOnly = True
    end
    object datProductionRoomsMisc: TFloatField
      FieldName = 'Misc'
      ReadOnly = True
    end
    object datProductionRoomsPlanID: TIntegerField
      FieldName = 'PlanID'
      ReadOnly = True
    end
    object datProductionRoomsMainOptional: TStringField
      FieldName = 'MainOptional'
      ReadOnly = True
      Size = 10
    end
    object datProductionRoomsDescription: TStringField
      FieldName = 'Description'
      ReadOnly = True
      Size = 250
    end
    object datProductionRoomsProjectRoomID: TIntegerField
      FieldName = 'ProjectRoomID'
      ReadOnly = True
    end
    object datProductionRoomsInstallRoomTypeID: TIntegerField
      FieldName = 'InstallRoomTypeID'
      ReadOnly = True
    end
    object datProductionRoomsRoomType: TStringField
      FieldName = 'RoomType'
      ReadOnly = True
      Size = 150
    end
    object datProductionRoomsLocation: TStringField
      FieldName = 'Location'
      ReadOnly = True
      Size = 150
    end
    object datProductionRoomsProjectRoomName: TStringField
      FieldName = 'ProjectRoomName'
      ReadOnly = True
      Size = 150
    end
    object datProductionRoomsInstallRoomType: TStringField
      FieldName = 'InstallRoomType'
      ReadOnly = True
      Size = 150
    end
    object datProductionRoomsSelected: TBooleanField
      FieldName = 'Selected'
    end
  end
  object dsProductionRooms: TDataSource
    DataSet = datProductionRooms
    Left = 321
    Top = 619
  end
  object updProductionRooms: TFDCommand
    Connection = dmCabinetContract.conContracts
    CommandText.Strings = (
      'DECLARE @PRODUCTIONROOMID INT = :ProductionRoomID'
      'DECLARE @PLANID INT = :PlanID'
      'DECLARE @CONTRACTID INT = :ContractID'
      'DECLARE @CONTRACTADDENDUMID INT = :ContractAddendumID'
      'DECLARE @ROOMNUMBER VARCHAR(20) = :RoomNumber'
      'DECLARE @ROOMTYPEID INT = :RoomTypeID'
      'DECLARE @ROOMLOCATIONID INT = :RoomLocationID'
      'DECLARE @PROJECTROOMID INT = :ProjectRoomID'
      'DECLARE @INSTALLROOMTYPEID INT = :InstallRoomTypeID'
      'DECLARE @NOTES VARCHAR(2000) = :Notes'
      'DECLARE @BASE FLOAT = :Base'
      'DECLARE @UPPER FLOAT = :Upper'
      'DECLARE @FULLHEIGHT FLOAT = :FullHeight'
      'DECLARE @ISLAND FLOAT = :Island'
      'DECLARE @PENINSULA FLOAT = :Peninsula'
      'DECLARE @MISC FLOAT = :Misc'
      ''
      ';WITH inputdata AS (SELECT'
      #9' @PRODUCTIONROOMID AS ProductionRoomID'
      #9',@PLANID AS PlanID'
      #9',@CONTRACTID AS ContractID'
      #9',@CONTRACTADDENDUMID AS ContractAddendumID'
      #9',@ROOMNUMBER AS RoomNumber'
      #9',@ROOMTYPEID AS RoomTypeID'
      #9',@ROOMLOCATIONID AS RoomLocationID'
      #9',@PROJECTROOMID AS ProjectRoomID'
      #9',@INSTALLROOMTYPEID AS InstallRoomTypeID'
      #9',@NOTES AS Notes'
      #9',@BASE AS Base'
      #9',@UPPER AS Upper'
      #9',@FULLHEIGHT AS FullHeight'
      #9',@ISLAND AS Island'
      #9',@PENINSULA AS Peninsula'
      #9',@MISC AS Misc)'
      ''
      ' MERGE ContractRooms su'
      ' USING inputdata sa'
      
        #9'ON su.ProductionRoomID = sa.ProductionRoomID AND su.PlanID = sa' +
        '.PlanID AND su.ContractID = sa.ContractID AND su.ContractAddendu' +
        'mID = sa.ContractAddendumID'
      ' WHEN MATCHED '
      #9'THEN'
      #9#9'UPDATE'
      #9#9'SET su.RoomNumber = sa.RoomNumber'
      #9#9#9',su.RoomTypeID = sa.RoomTypeID'
      #9#9#9',su.RoomLocationID = sa.RoomLocationID'
      #9#9#9',su.ProjectRoomID = sa.ProjectRoomID'
      #9#9#9',su.InstallRoomTypeID = sa.InstallRoomTypeID'
      #9#9#9',su.Notes = sa.Notes'
      #9#9#9',su.Base = sa.Base'
      #9#9#9',su.[Upper] = sa.[Upper]'
      #9#9#9',su.FullHeight = sa.FullHeight'
      #9#9#9',su.Island = sa.Island'
      #9#9#9',su.Peninsula = sa.Peninsula'
      #9#9#9',su.Misc = sa.Misc'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      
        #9'INSERT (ProductionRoomID, PlanID, ContractID, ContractAddendumI' +
        'D, RoomNumber, RoomTypeID, RoomLocationID, ProjectRoomID, Instal' +
        'lRoomTypeID, Notes, Base, [Upper], FullHeight, Island, Peninsula' +
        ', Misc)'
      
        #9'VALUES (sa.ProductionRoomID, sa.PlanID, sa.ContractID, sa.Contr' +
        'actAddendumID, sa.RoomNumber, sa.RoomTypeID, sa.RoomLocationID, ' +
        'sa.ProjectRoomID, sa.InstallRoomTypeID, sa.Notes, sa.Base, sa.[U' +
        'pper], sa.FullHeight, sa.Island, sa.Peninsula, sa.Misc);'
      '')
    ParamData = <
      item
        Name = 'PRODUCTIONROOMID'
        ParamType = ptInput
      end
      item
        Name = 'PLANID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CONTRACTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CONTRACTADDENDUMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ROOMNUMBER'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ROOMTYPEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ROOMLOCATIONID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTROOMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'INSTALLROOMTYPEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NOTES'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BASE'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'UPPER'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FULLHEIGHT'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ISLAND'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PENINSULA'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MISC'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end>
    Left = 289
    Top = 683
  end
  object delProductionRoom: TFDCommand
    Connection = dmCabinetContract.conContracts
    CommandText.Strings = (
      'DECLARE @PRODUCTIONROOMID INT = :ProductionRoomID'
      'DECLARE @PLANID INT = :PlanID'
      'DECLARE @CONTRACTID INT = :ContractID'
      'DECLARE @CONTRACTADDENDUMID INT = :ContractAddendumID'
      ''
      'DELETE FROM [dbo].[ContractRooms]'
      'WHERE ProductionRoomID = @PRODUCTIONROOMID '
      #9'AND PlanID = @PLANID '
      #9'AND ContractID = @CONTRACTID '
      #9'AND ContractAddendumID = @CONTRACTADDENDUMID')
    ParamData = <
      item
        Name = 'PRODUCTIONROOMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLANID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CONTRACTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CONTRACTADDENDUMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 321
    Top = 683
  end
  object qryDrawerFaces: TFDQuery
    Connection = dmCabinetContract.conContracts
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DF.ID'
      
        #9','#39'#'#39'+ISNULL(DF.DoorLinkValue,'#39'?'#39') + '#39' '#39' + ISNULL(DFD.Descriptio' +
        'n,'#39#39') AS DrawerFace'
      'FROM CabinetContracts.dbo.DrawerFaces DF'
      
        #9'LEFT OUTER JOIN CabinetContracts.dbo.DrawerFacesDescription DFD' +
        ' ON DFD.ID = DF.DrawerFaceDescriptionID'
      'WHERE DF.DoorLinkValue = :DoorLinkValue'
      
        'ORDER BY '#39'#'#39'+ISNULL(DF.DoorLinkValue,'#39'?'#39') + '#39' '#39' + ISNULL(DFD.Des' +
        'cription,'#39#39') ')
    Left = 49
    Top = 624
    ParamData = <
      item
        Name = 'DOORLINKVALUE'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsDrawerFaces: TDataSource
    DataSet = qryDrawerFaces
    Left = 81
    Top = 624
  end
end
