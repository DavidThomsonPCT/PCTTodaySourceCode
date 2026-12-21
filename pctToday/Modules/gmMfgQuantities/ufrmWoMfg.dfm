object frmWoMfg: TfrmWoMfg
  Left = 2004
  Top = 92
  Caption = 'Manufacturing Workorder Parts List'
  ClientHeight = 959
  ClientWidth = 1538
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object grdWorkOrders: TcxGrid
    Left = 0
    Top = 41
    Width = 1538
    Height = 918
    Align = alClient
    TabOrder = 1
    LookAndFeel.ScrollbarMode = sbmClassic
    ExplicitWidth = 1394
    object tvWorkOrders: TcxGridDBBandedTableView
      OnCellClick = tvWorkOrdersCellClick
      OnEditing = tvWorkOrdersEditing
      DataController.DataSource = dsWorkOrders
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvWorkOrdersjobnum
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvWorkOrdersQuantity
        end>
      DateTimeHandling.Grouping = dtgByDate
      DateTimeHandling.UseLongDateFormat = False
      Filtering.ColumnFilteredItemsList = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      OptionsView.BandHeaderHeight = 30
      Styles.ContentOdd = dmMfgQuantities.styOdder
      Styles.Header = dmManufQuantities.cxStyle1
      Styles.BandHeader = dmManufQuantities.cxStyle2
      OnCustomDrawColumnHeader = tvWorkOrdersCustomDrawColumnHeader
      Bands = <
        item
          Caption = 'Job Information'
        end
        item
          Caption = 'Mfg'
        end
        item
          Caption = 'Finish'
        end
        item
          Caption = 'Complete Date'
        end
        item
          Caption = 'Notes'
          Width = 176
        end>
      object tvWorkOrdersID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object tvWorkOrdersJobID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 60
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object tvWorkOrdersmfg_commitdate: TcxGridDBBandedColumn
        Caption = 'Target Shop Complete'
        DataBinding.FieldName = 'mfg_commitdate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        Width = 70
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object tvWorkOrdersjobnum: TcxGridDBBandedColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object tvWorkOrderspart: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object tvWorkOrderswonum: TcxGridDBBandedColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object tvWorkOrderswoClass: TcxGridDBBandedColumn
        Caption = 'Class'
        DataBinding.FieldName = 'woclass'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object tvWorkOrdersType: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object tvWorkOrdersQuantity: TcxGridDBBandedColumn
        Caption = 'Qty'
        DataBinding.FieldName = 'Quantity'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
        Position.BandIndex = 0
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object tvWorkOrdersCategory: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Category'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'Part'
        Properties.ListColumns = <
          item
            FieldName = 'Part'
          end>
        Properties.ListSource = dsCategory
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 9
        Position.RowIndex = 0
      end
      object tvWorkOrdersParts: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Parts'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 300
        Position.BandIndex = 0
        Position.ColIndex = 10
        Position.RowIndex = 0
      end
      object tvWorkOrdersWood_Type: TcxGridDBBandedColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'Wood_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 11
        Position.RowIndex = 0
      end
      object tvWorkOrdersFinish_Type: TcxGridDBBandedColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 12
        Position.RowIndex = 0
      end
      object tvWorkOrdersFinish_Color: TcxGridDBBandedColumn
        Caption = 'Finish Color'
        DataBinding.FieldName = 'Finish_Color'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
        Position.BandIndex = 0
        Position.ColIndex = 13
        Position.RowIndex = 0
      end
      object tvWorkOrdersPartsComment: TcxGridDBBandedColumn
        Caption = 'Comments'
        DataBinding.FieldName = 'PartsComment'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
        Position.BandIndex = 0
        Position.ColIndex = 21
        Position.RowIndex = 0
      end
      object tvWorkOrdersReceived: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Received'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 14
        Position.RowIndex = 0
      end
      object tvWorkOrdersEngineered: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Engineered'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 15
        Position.RowIndex = 0
      end
      object tvWorkOrdersManufactured: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Manufactured'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 16
        Position.RowIndex = 0
      end
      object tvWorkOrdersFinished: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Finished'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 17
        Position.RowIndex = 0
      end
      object tvWorkOrdersCompleted: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Completed'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 18
        Position.RowIndex = 0
      end
      object tvWorkOrdersLoggedInBy: TcxGridDBBandedColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
        Position.BandIndex = 0
        Position.ColIndex = 19
        Position.RowIndex = 0
      end
      object tvWorkOrdersLoggedInDate: TcxGridDBBandedColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
        Position.BandIndex = 0
        Position.ColIndex = 20
        Position.RowIndex = 0
      end
      object gvPunchDelCompleteDate: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Punch_Del_CompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        Width = 75
        Position.BandIndex = 0
        Position.ColIndex = 22
        Position.RowIndex = 0
      end
      object gvPunchInstCompleteDate: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Punch_Inst_CompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        Width = 75
        Position.BandIndex = 0
        Position.ColIndex = 23
        Position.RowIndex = 0
      end
      object tvWorkOrdersMasterSchedule_Comment: TcxGridDBBandedColumn
        Caption = 'Master Schedule Comment'
        DataBinding.FieldName = 'MasterSchedule_Comment'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 300
        Position.BandIndex = 0
        Position.ColIndex = 24
        Position.RowIndex = 0
      end
      object tvWorkOrdersMfgNeeded: TcxGridDBBandedColumn
        Caption = 'Mfg Req.'
        DataBinding.FieldName = 'MfgNeeded'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object tvWorkOrdersMfgDate: TcxGridDBBandedColumn
        AlternateCaption = 'Mfg Complete Date'
        Caption = 'Complete Date'
        DataBinding.FieldName = 'MfgDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvWorkOrdersMfgCompleteStylesGetContentStyle
        Width = 65
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object tvWorkOrdersFinishDate: TcxGridDBBandedColumn
        AlternateCaption = 'Finish Complete Date'
        Caption = 'Complete Date'
        DataBinding.FieldName = 'FinishDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvWorkOrdersFinishCompleteStylesGetContentStyle
        Width = 65
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object tvWorkOrdersQADate: TcxGridDBBandedColumn
        AlternateCaption = 'QA Complete Date'
        Caption = 'QA Date'
        DataBinding.FieldName = 'QADate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvWorkOrdersQACompleteStylesGetContentStyle
        Width = 65
        Position.BandIndex = 3
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object tvWorkOrdersCompletedDate: TcxGridDBBandedColumn
        Caption = 'Scan Date'
        DataBinding.FieldName = 'CompletedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 3
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object tvWorkOrdersLoggedInDate_Mfg: TcxGridDBBandedColumn
        AlternateCaption = 'Mfg Logged In Date/Time'
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'LoggedInDate_Mfg'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object tvWorkOrdersLoggedInBy_Mfg: TcxGridDBBandedColumn
        AlternateCaption = 'Mfg Logged In By'
        Caption = 'Logged In By'
        DataBinding.FieldName = 'LoggedInBy_Mfg'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
        Position.BandIndex = 1
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object tvWorkOrdersLastUpdateDate_Mfg: TcxGridDBBandedColumn
        AlternateCaption = 'Mfg Last Update Date/Time'
        Caption = 'Last Updated Date'
        DataBinding.FieldName = 'LastUpdateDate_Mfg'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
        Position.BandIndex = 1
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object tvWorkOrdersLastUpdateBy_Mfg: TcxGridDBBandedColumn
        AlternateCaption = 'Mfg Last Update By'
        Caption = 'Last Updated By'
        DataBinding.FieldName = 'LastUpdateBy_Mfg'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
        Position.BandIndex = 1
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object tvWorkOrdersFinishNeeded: TcxGridDBBandedColumn
        Caption = 'Finish Req.'
        DataBinding.FieldName = 'FinishNeeded'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.NullStyle = nssUnchecked
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 1
      end
      object tvWorkOrdersLoggedInDate_Fin: TcxGridDBBandedColumn
        AlternateCaption = 'Finish Logged In Date/Time'
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'LoggedInDate_Fin'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 1
      end
      object tvWorkOrdersLoggedInBy_Fin: TcxGridDBBandedColumn
        AlternateCaption = 'Finish Logged In By'
        Caption = 'Logged In By'
        DataBinding.FieldName = 'LoggedInBy_Fin'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
        Position.BandIndex = 2
        Position.ColIndex = 2
        Position.RowIndex = 1
      end
      object tvWorkOrdersLastUpdateDate_Fin: TcxGridDBBandedColumn
        AlternateCaption = 'Finish Last Update Date/Time'
        Caption = 'Finish Last Updated Date'
        DataBinding.FieldName = 'LastUpdateDate_Fin'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
        Position.BandIndex = 2
        Position.ColIndex = 3
        Position.RowIndex = 1
      end
      object tvWorkOrdersLastUpdateBy_Fin: TcxGridDBBandedColumn
        AlternateCaption = 'Finish Last Update By'
        Caption = 'Last Update By'
        DataBinding.FieldName = 'LastUpdateBy_Fin'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
        Position.BandIndex = 2
        Position.ColIndex = 4
        Position.RowIndex = 1
      end
      object tvWorkOrdersLoggedInDate_Comp: TcxGridDBBandedColumn
        AlternateCaption = 'QA Logged In Date/Time'
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'LoggedInDate_Comp'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
        Position.BandIndex = 3
        Position.ColIndex = 0
        Position.RowIndex = 1
      end
      object tvWorkOrdersLoggedInBy_Comp: TcxGridDBBandedColumn
        AlternateCaption = 'QA Logged In By'
        Caption = 'Logged In By'
        DataBinding.FieldName = 'LoggedInBy_Comp'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
        Position.BandIndex = 3
        Position.ColIndex = 1
        Position.RowIndex = 1
      end
      object tvWorkOrdersLastUpdateDate_Comp: TcxGridDBBandedColumn
        AlternateCaption = 'Last Update Date/Time'
        Caption = 'QA Last Updated Date'
        DataBinding.FieldName = 'LastUpdateDate_Comp'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
        Position.BandIndex = 3
        Position.ColIndex = 2
        Position.RowIndex = 1
      end
      object tvWorkOrdersLastUpdateBy_Comp: TcxGridDBBandedColumn
        Caption = 'Last Updated By'
        DataBinding.FieldName = 'LastUpdateBy_Comp'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
        Position.BandIndex = 3
        Position.ColIndex = 3
        Position.RowIndex = 1
      end
      object tvWorkOrdersMfgNotes: TcxGridDBBandedColumn
        Caption = 'Mfg Notes'
        DataBinding.FieldName = 'MfgNotes'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
        Position.BandIndex = 4
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object tvWorkOrdersFinishNotes: TcxGridDBBandedColumn
        Caption = 'Finish Notes'
        DataBinding.FieldName = 'FinishNotes'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 150
        Position.BandIndex = 4
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
    end
    object lvWorkOrders: TcxGridLevel
      GridView = tvWorkOrders
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1538
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1394
    DesignSize = (
      1538
      41)
    object Label1: TLabel
      Left = 1276
      Top = 11
      Width = 119
      Height = 15
      Anchors = [akTop, akRight]
      Caption = 'Post Complete Date as'
      ExplicitLeft = 1193
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 608
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmManufQuantities.imgList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefresh: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdWorkOrders
      end
      object btnReset: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdWorkOrders
      end
      object ToolButton2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 94
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdWorkOrders
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdWorkOrders
      end
      object ToolButton4: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object lblDate: TcxLabel
        Left = 305
        Top = 0
        AutoSize = False
        ParentColor = False
        ParentFont = False
        Style.Color = clBtnFace
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.Shadow = False
        Style.TransparentBorder = True
        Style.IsFontAssigned = True
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        TabOrder = 0
        Height = 38
        Width = 256
        AnchorX = 433
        AnchorY = 19
      end
    end
    object edtCompleteDate: TcxDateEdit
      Left = 1401
      Top = 8
      Anchors = [akTop, akRight]
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.ShowTime = False
      TabOrder = 1
      ExplicitLeft = 1257
      Width = 121
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 418
    Top = 18
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdWorkOrders
      PrinterPage.DMPaper = 5
      PrinterPage.Footer = 292
      PrinterPage.GrayShading = True
      PrinterPage.Header = 292
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Workorder Schedule')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 14000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45765.548834317130000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryTodayPlus3: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @TABLE TABLE (CalendarDate DATETIME)'#13#10#13#10'INSERT INTO @TAB' +
      'LE'#13#10'SELECT TOP 4 CalendarDays FROM Calendar '#13#10'WHERE OfficeWorkda' +
      'ys = '#39'WorkDay'#39#13#10#9'AND CONVERT(VARCHAR(10),CalendarDays,120) >= CO' +
      'NVERT(VARCHAR(10),GETDATE(),120)'#13#10#13#10'SELECT TOP 1 CONVERT(VARCHAR' +
      '(10), CalendarDate, 101) AS CalendarDate'#13#10'FROM @TABLE'#13#10'ORDER BY ' +
      'CalendarDate DESC'
    Parameters = <>
    Left = 216
    Top = 232
  end
  object qryWorkOrders: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT MPV.*'#13#10#9',ISNULL(WC.CompletedDate,QADate) AS CompletedDate' +
      #13#10'FROM Mfg_Parts_View MPV'#13#10#9'LEFT OUTER JOIN WorkOrder_Completed ' +
      'WC ON WC.WOID = MPV.ID'#13#10'WHERE mfg_commitdate  >= '#39'01/01/2026'#39#13#10#9 +
      'AND MPV.Completed IS NULL'#13#10
    Parameters = <>
    Left = 88
    Top = 176
  end
  object dsWorkOrders: TDataSource
    DataSet = qryWorkOrders
    Left = 88
    Top = 232
  end
  object updWorkOrders: TADOCommand
    Connection = dmMfgQuantities.dbMPCS
    Parameters = <>
    Left = 216
    Top = 176
  end
  object qryDates: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @TODAY DATETIME '#13#10'SET @TODAY = CONVERT(VARCHAR(10),GETDA' +
      'TE(),101)'#13#10#13#10'SELECT TOP(5) CalendarDays '#13#10'FROM Calendar '#13#10'WHERE ' +
      '((WorkorderDays like '#39'Workday'#39') '#13#10#9'AND (CalendarDays >= @TODAY))'
    Parameters = <>
    Left = 152
    Top = 296
  end
  object qryCategory: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT Part'#13#10'FROM Parts_Category'#13#10'ORDER BY Part'#13#10
    Parameters = <>
    Left = 112
    Top = 400
  end
  object dsCategory: TDataSource
    DataSet = qryCategory
    Left = 104
    Top = 464
  end
end
