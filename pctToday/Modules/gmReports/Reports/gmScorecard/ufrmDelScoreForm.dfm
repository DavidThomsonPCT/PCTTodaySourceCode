object frmDelScoreForm: TfrmDelScoreForm
  AlignWithMargins = True
  Left = 1920
  Top = 279
  Caption = 'Workorder Score Form'
  ClientHeight = 746
  ClientWidth = 1130
  Color = clCream
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Menu = mmWO
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object pnlParts: TJvCaptionPanel
    Left = 0
    Top = 281
    Width = 1130
    Height = 465
    Align = alClient
    Buttons = []
    Caption = 'Parts Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Color = clSkyBlue
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object grdParts: TcxGrid
      Left = 1
      Top = 24
      Width = 1122
      Height = 434
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmDefault
      LookAndFeel.SkinName = 'Blue'
      object gvParts: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = gvPartsEditing
        DataController.DataSource = dmScorecard.dsPartsList
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = gvPartsParts
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add new Parts or Instructions'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        object gvPartsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvPartswonum: TcxGridDBColumn
          DataBinding.FieldName = 'wonum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvPartsQuantity: TcxGridDBColumn
          Caption = 'Qty'
          DataBinding.FieldName = 'Quantity'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 35
        end
        object gvPartsCategory: TcxGridDBColumn
          DataBinding.FieldName = 'Category'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'Part'
          Properties.ListColumns = <
            item
              FieldName = 'Part'
            end>
          Properties.ListSource = dmScorecard.dsCategory
          Properties.OnValidate = gvPartsCategoryPropertiesValidate
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object gvPartsParts: TcxGridDBColumn
          DataBinding.FieldName = 'Parts'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 280
        end
        object gvPartsInstructions: TcxGridDBColumn
          DataBinding.FieldName = 'Instructions'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 300
        end
        object gvPartsWood_Type: TcxGridDBColumn
          Caption = 'Wood Type'
          DataBinding.FieldName = 'Wood_Type'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownAutoSize = True
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'Wood'
          Properties.ListColumns = <
            item
              FieldName = 'Wood'
            end>
          Properties.ListSource = dmScorecard.dsWoodType
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object gvPartsFinish_Type: TcxGridDBColumn
          Caption = 'Finish Type'
          DataBinding.FieldName = 'Finish_Type'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownAutoSize = True
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'FinishType'
          Properties.ListColumns = <
            item
              FieldName = 'FinishType'
            end>
          Properties.ListSource = dmScorecard.dsFinishType
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object gvPartsFinish_Color: TcxGridDBColumn
          Caption = 'Finish Color'
          DataBinding.FieldName = 'Finish_Color'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownAutoSize = True
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'Finish_Color'
          Properties.ListColumns = <
            item
              FieldName = 'Finish_Color'
            end>
          Properties.ListSource = dmScorecard.dsFinishColor
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvPartsType: TcxGridDBColumn
          DataBinding.FieldName = 'Type'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Customer Service'
            'Delivery Punch List'
            'Install Punch List')
          Visible = False
          HeaderAlignmentHorz = taCenter
          MinWidth = 105
          Options.HorzSizing = False
          Width = 105
        end
        object gvPartsCommitDate: TcxGridDBColumn
          Caption = 'Mfg Committed Date'
          DataBinding.FieldName = 'mfg_commitdate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvPartsMfgNotes: TcxGridDBColumn
          Caption = 'Mfg Notes'
          DataBinding.FieldName = 'MfgNotes'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object gvPartsFinishNotes: TcxGridDBColumn
          Caption = 'Finish Notes'
          DataBinding.FieldName = 'FinishNotes'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object gvPartsMfgDate: TcxGridDBColumn
          Caption = 'Mfg Complete'
          DataBinding.FieldName = 'MfgDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          OnGetDisplayText = gvPartsMfgDateGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvPartsFinishDate: TcxGridDBColumn
          Caption = 'Finish Complete'
          DataBinding.FieldName = 'FinishDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          OnGetDisplayText = gvPartsMfgDateGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvPartsQADate: TcxGridDBColumn
          Caption = 'QA Complete'
          DataBinding.FieldName = 'QADate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          OnGetDisplayText = gvPartsMfgDateGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvPartsLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object gvPartsLoggedInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LoggedInDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
      end
      object Level1: TcxGridLevel
        GridView = gvParts
      end
    end
  end
  object pnlToolBar: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 1130
    Height = 46
    Align = alTop
    Buttons = []
    Caption = ''
    CaptionColor = clBtnFace
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 24
      Top = 1
      Width = 250
      Height = 38
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clSkyBlue
      GradientEndColor = clSkyBlue
      GradientStartColor = clWhite
      Images = dmScorecard.imgLstButtonGlyphs
      ParentColor = False
      TabOrder = 0
      object btnPost: TToolButton
        Left = 0
        Top = 0
        Caption = 'btnPost'
        Enabled = False
        ImageIndex = 11
        OnClick = btnPostClick
      end
      object btnCancel: TToolButton
        Left = 39
        Top = 0
        Caption = 'btnCancel'
        Enabled = False
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
        OnClick = btnCancelClick
      end
      object ToolButton4: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 14
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton1: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object ToolButton3: TToolButton
        Left = 211
        Top = 0
        Caption = 'ToolButton3'
        ImageIndex = 21
        OnClick = ToolButton3Click
      end
    end
    object lblWoNum: TcxLabel
      Left = 307
      Top = 5
      Caption = 'WO #'
      ParentColor = False
      ParentFont = False
      Style.BorderColor = clBlack
      Style.BorderStyle = ebsSingle
      Style.Color = clSkyBlue
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -19
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Properties.ShadowedColor = clBackground
      TabOrder = 1
    end
  end
  object pnlTop: TPanel
    Left = 0
    Top = 46
    Width = 1130
    Height = 235
    Align = alTop
    TabOrder = 2
    object pnlInstall: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 1128
      Height = 233
      Align = alClient
      Buttons = []
      Caption = 'Workorder'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      Color = clSkyBlue
      Locked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Verdana'
      Font.Style = []
      OutlookLook = True
      ParentFont = False
      Resizable = False
      TabOrder = 0
      object Label25: TLabel
        Left = 857
        Top = 201
        Width = 76
        Height = 13
        Caption = 'Logged In By'
      end
      object Label27: TLabel
        Left = 593
        Top = 201
        Width = 88
        Height = 13
        Caption = 'Logged In Date'
      end
      object edWoCompleted: TcxDBDateEdit
        Left = 408
        Top = 144
        DataBinding.DataField = 'Completed'
        DataBinding.DataSource = dmScorecard.dsWorkorders
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        StyleDisabled.TextColor = clBtnText
        TabOrder = 0
        Width = 100
      end
      object cxLabel5: TcxLabel
        Left = 570
        Top = 37
        Caption = '# of Missing Items'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 1
        Transparent = True
      end
      object edMfgMissingItems: TcxDBTextEdit
        Left = 686
        Top = 36
        DataBinding.DataField = 'Missing_Items'
        DataBinding.DataSource = dmScorecard.dsWorkorders
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Style.BorderColor = clWindowFrame
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clWindow
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clWindowText
        Style.TransparentBorder = True
        StyleDisabled.TextColor = clBtnShadow
        TabOrder = 2
        Width = 46
      end
      object cxLabel6: TcxLabel
        Left = 569
        Top = 63
        Caption = 'Missing Comments'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 3
        Transparent = True
      end
      object memMfgMissingComments: TcxDBMemo
        Left = 686
        Top = 63
        DataBinding.DataField = 'Missing_Comments'
        DataBinding.DataSource = dmScorecard.dsWorkorders
        Enabled = False
        StyleDisabled.TextColor = clBtnShadow
        TabOrder = 4
        Height = 55
        Width = 343
      end
      object edLoggedInByWO: TcxDBTextEdit
        Left = 939
        Top = 198
        TabStop = False
        DataBinding.DataField = 'WO_LoggedInBy'
        DataBinding.DataSource = dmScorecard.dsWorkorders
        Enabled = False
        Properties.Alignment.Horz = taLeftJustify
        Properties.ReadOnly = True
        Style.BorderColor = clBtnShadow
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.TextColor = clBtnShadow
        TabOrder = 5
        Width = 90
      end
      object edLoggedInDateWO: TcxDBDateEdit
        Left = 687
        Top = 198
        TabStop = False
        DataBinding.DataField = 'WO_LoggedInDate'
        DataBinding.DataSource = dmScorecard.dsWorkorders
        Enabled = False
        Properties.Alignment.Horz = taRightJustify
        Properties.DisplayFormat = 'mm/dd/yyyy'
        Properties.ReadOnly = True
        Style.BorderColor = clBtnShadow
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.TextColor = clBtnShadow
        TabOrder = 6
        Width = 90
      end
      object edDelCommit: TcxDBDateEdit
        Left = 162
        Top = 63
        DataBinding.DataField = 'WO_Commit_Delivery'
        DataBinding.DataSource = dmScorecard.dsWorkorders
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        StyleDisabled.TextColor = clBtnShadow
        TabOrder = 7
        Width = 100
      end
      object cxLabel12: TcxLabel
        Left = 584
        Top = 125
        Caption = 'Missing Reasons'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 8
        Transparent = True
      end
      object memMfgMissingReasons: TcxDBMemo
        Left = 687
        Top = 124
        DataBinding.DataField = 'Missing_Reasons'
        DataBinding.DataSource = dmScorecard.dsWorkorders
        Enabled = False
        StyleDisabled.TextColor = clBtnShadow
        TabOrder = 9
        Height = 68
        Width = 342
      end
      object edwoEngineered: TcxDBDateEdit
        Left = 408
        Top = 63
        DataBinding.DataField = 'Engineered'
        DataBinding.DataSource = dmScorecard.dsWorkorders
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
        StyleDisabled.TextColor = clBtnText
        TabOrder = 10
        Width = 100
      end
      object edwoManufactured: TcxDBDateEdit
        Left = 408
        Top = 90
        DataBinding.DataField = 'Manufactured'
        DataBinding.DataSource = dmScorecard.dsWorkorders
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        StyleDisabled.TextColor = clBtnText
        TabOrder = 11
        Width = 100
      end
      object edWOFinished: TcxDBDateEdit
        Left = 408
        Top = 117
        DataBinding.DataField = 'Finished'
        DataBinding.DataSource = dmScorecard.dsWorkorders
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        StyleDisabled.TextColor = clBtnText
        TabOrder = 12
        Width = 100
      end
      object cxLabel33: TcxLabel
        Left = 31
        Top = 117
        Caption = 'Comments'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 13
        Transparent = True
      end
      object memWorkorder: TcxDBMemo
        Left = 103
        Top = 117
        DataBinding.DataField = 'WO_Comments'
        DataBinding.DataSource = dmScorecard.dsWorkorders
        Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
        StyleDisabled.TextColor = clBtnText
        TabOrder = 14
        Height = 102
        Width = 159
      end
      object edWoReceivedMFG: TcxDBDateEdit
        Left = 408
        Top = 36
        DataBinding.DataField = 'Received'
        DataBinding.DataSource = dmScorecard.dsWorkorders
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
        StyleDisabled.TextColor = clBtnText
        TabOrder = 15
        Width = 100
      end
      object cxLabel18: TcxLabel
        Left = 346
        Top = 37
        Caption = 'Received'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 16
        Transparent = True
      end
      object cxLabel13: TcxLabel
        Left = 334
        Top = 64
        Caption = 'Engineered'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 17
        Transparent = True
      end
      object cxLabel23: TcxLabel
        Left = 321
        Top = 91
        Caption = 'Manufactured'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 18
        Transparent = True
      end
      object cxLabel24: TcxLabel
        Left = 352
        Top = 118
        Caption = 'Finished'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 19
        Transparent = True
      end
      object cxLabel25: TcxLabel
        Left = 37
        Top = 64
        Caption = 'Committed Delivery'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 20
        Transparent = True
      end
      object cxLabel4: TcxLabel
        Left = 336
        Top = 145
        Caption = 'Completed'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 21
        Transparent = True
      end
      object cxLabel1: TcxLabel
        Left = 50
        Top = 91
        Caption = 'Committed Install'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 22
        Transparent = True
      end
      object edInstCommit: TcxDBDateEdit
        Left = 162
        Top = 90
        DataBinding.DataField = 'WO_Commit_Install'
        DataBinding.DataSource = dmScorecard.dsWorkorders
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        StyleDisabled.TextColor = clBtnShadow
        TabOrder = 23
        Width = 100
      end
      object cxLabel8: TcxLabel
        Left = 343
        Top = 172
        Caption = 'Delivered'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 24
        Transparent = True
      end
      object edWODelivered: TcxDBDateEdit
        Left = 408
        Top = 171
        DataBinding.DataField = 'WO_Delivery_Complete'
        DataBinding.DataSource = dmScorecard.dsWorkorders
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        StyleDisabled.TextColor = clBtnText
        TabOrder = 25
        Width = 100
      end
      object cxLabel9: TcxLabel
        Left = 349
        Top = 199
        Caption = 'Installed'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 26
        Transparent = True
      end
      object edWoInstalled: TcxDBDateEdit
        Left = 408
        Top = 198
        DataBinding.DataField = 'WO_Install_Complete'
        DataBinding.DataSource = dmScorecard.dsWorkorders
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        StyleDisabled.TextColor = clBtnText
        TabOrder = 27
        Width = 100
      end
      object edTargetShop: TcxDBDateEdit
        Left = 162
        Top = 36
        DataBinding.DataField = 'Target_Shop_Complete'
        DataBinding.DataSource = dmScorecard.dsWorkorders
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yyyy'
        StyleDisabled.TextColor = clBtnShadow
        TabOrder = 28
        Width = 100
      end
      object cxLabel10: TcxLabel
        Left = 23
        Top = 36
        Caption = 'Target Shop Complete'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 29
        Transparent = True
      end
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link3
    Version = 0
    Left = 518
    Top = 7
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = pnlTop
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
      ReportDocument.CreationDate = 45639.297515717590000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
    object dxComponentPrinter1Link2: TdxGridReportLink
      Active = True
      Component = grdParts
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
      ReportDocument.CreationDate = 45639.297515717590000000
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
      PrinterPage.Margins.Top = 200
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44159.483172245370000000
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
  object frxWOLabels: TfrxReport
    Version = '2023.3.4'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 43486.629033159700000000
    ReportOptions.LastChange = 43622.483892777770000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 288
    Top = 144
    Datasets = <
      item
        DataSet = frxDBWOBarCode
        DataSetName = 'frxDBWOBarCode'
      end>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 114.300000000000000000
      PaperHeight = 20.320000000000000000
      PaperSize = 256
      RightMargin = 2.540000000000000000
      TopMargin = 2.540000000000000000
      BottomMargin = 2.540000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 110.400000000000000000
        Top = 16.000000000000000000
        Width = 422.400272800000000000
        DataSet = frxDBWOBarCode
        DataSetName = 'frxDBWOBarCode'
        RowCount = 0
        object bcID: TfrxBarCodeView
          AllowVectorExport = True
          Left = 269.760000000000000000
          Top = -1.000000000000000000
          Width = 99.600000000000000000
          Height = 38.400000000000000000
          AutoSize = False
          BarType = bcCode39
          Expression = '<frxDBWOBarCode."ID">'
          Frame.Typ = []
          Rotation = 0
          TestLine = False
          Text = '12345'
          WideBarRatio = 2.000000000000000000
          Zoom = 1.106666666666667000
          ColorBar = clBlack
          BarcodeText.TextSettings.BarTextPos = btpBottom
          BarcodeText.SupSettings.BarTextPos = btpTop
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = -1.400000000000000000
          Top = -4.000000000000000000
          Width = 38.400000000000000000
          Height = 19.200000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Job#:')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = -1.400000000000000000
          Top = 14.400000000000000000
          Width = 38.400000000000000000
          Height = 19.200000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'WO#:')
          ParentFont = False
        end
        object frxJobNumPart: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 38.600000000000000000
          Top = -4.000000000000000000
          Width = 67.200000000000000000
          Height = 19.200000000000000000
          DataSet = frxDBWOBarCode
          DataSetName = 'frxDBWOBarCode'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBWOBarCode."JobNumPart"]')
          ParentFont = False
        end
        object frxWoNum: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 38.600000000000000000
          Top = 14.400000000000000000
          Width = 57.600000000000000000
          Height = 19.200000000000000000
          DataField = 'wonum'
          DataSet = frxDBWOBarCode
          DataSetName = 'frxDBWOBarCode'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBWOBarCode."wonum"]')
          ParentFont = False
        end
        object frxJob_Name: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 96.400000000000000000
          Top = -4.000000000000000000
          Width = 201.600000000000000000
          Height = 19.200000000000000000
          DataField = 'Job_Name'
          DataSet = frxDBWOBarCode
          DataSetName = 'frxDBWOBarCode'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBWOBarCode."Job_Name"]')
          ParentFont = False
        end
        object frxParts: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = -1.400000000000000000
          Top = 33.600000000000000000
          Width = 364.800000000000000000
          Height = 19.200000000000000000
          DataSet = frxDBWOBarCode
          DataSetName = 'frxDBWOBarCode'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBWOBarCode."Parts"]')
          ParentFont = False
          WordWrap = False
        end
        object frxDBWOBarCodeQuantity: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 153.600000000000000000
          Top = 14.400000000000000000
          Width = 48.000000000000000000
          Height = 19.200000000000000000
          DataSet = frxDBWOBarCode
          DataSetName = 'frxDBWOBarCode'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBWOBarCode."Quantity"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 123.600000000000000000
          Top = 14.400000000000000000
          Width = 28.800000000000000000
          Height = 19.200000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Qty:')
          ParentFont = False
        end
      end
    end
  end
  object frxDBWOBarCode: TfrxDBDataset
    UserName = 'frxDBWOBarCode'
    CloseDataSource = False
    FieldAliases.Strings = (
      'wonum=wonum'
      'ID=ID'
      'Quantity=Quantity'
      'Parts=Parts'
      'JobNum=JobNum'
      'Part=Part'
      'JobNumPart=JobNumPart'
      'Job_Name=Job_Name')
    DataSet = dmScorecard.qryWOBarCode
    BCDToCurrency = False
    DataSetOptions = []
    Left = 288
    Top = 200
  end
  object qryCompleted: TADODataSet
    Connection = dmScorecard.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' WI.ID'#13#10#9',WI.wonum'#13#10#9',WI.JobNum, WI.Part'#13#10#9',CASE WHEN ' +
      'LEN(WI.Part) = 0 THEN CAST(WI.JobNum AS VARCHAR(10)) ELSE CAST(W' +
      'I.JobNum AS VARCHAR(10)) + '#39'-'#39' + CAST(WI.Part AS VARCHAR(10)) EN' +
      'D AS JobNumPart'#13#10#9',WI.Parts'#13#10#9',WI.Quantity'#13#10#9',WO.stage'#13#10#9',WC.Com' +
      'pletedDate'#13#10#9',WC.CompletedBy'#13#10#9',WC.CompletedQty'#13#10#9',WC.LocationCo' +
      'de'#13#10#9',WO.woJobID AS JobID'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',S' +
      'C.WOScannedComment'#13#10#9',WD.DeliveryDate'#13#10#9',WD.DeliveryBy'#13#10#9',WD.Del' +
      'iveryQty'#13#10'FROM workorder WO'#13#10#9'INNER JOIN workorder_instructions ' +
      'WI ON WI.wonum = WO.wonum'#13#10#9'INNER JOIN PCJobData JD ON JD.ID = w' +
      'o.woJobID'#13#10#9'LEFT OUTER JOIN Workorder_Completed WC ON WC.WOID = ' +
      'WI.ID'#13#10#9'LEFT OUTER JOIN Workorder_Delivery  WD ON WD.WOID = WI.I' +
      'D'#13#10#9'LEFT OUTER JOIN Workorder_Scanned_Comment SC ON SC.WOID = WI' +
      '.ID'#13#10'WHERE WO.Stage IN ('#39'1 - Customer Requests'#39','#39'2 - Processing'#39 +
      ','#39'3 - Manufacturing'#39')'#13#10#9'AND ISNULL(WI.Quantity,0) <> 0 AND LEN(P' +
      'arts) > 0'#13#10#9'AND ISNULL(WD.DeliveryQty,0) < WI.Quantity'
    Parameters = <>
    Left = 72
    Top = 385
  end
  object qryDelivery: TADODataSet
    Connection = dmScorecard.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' WI.ID'#13#10#9',WI.wonum'#13#10#9',WI.JobNum, WI.Part'#13#10#9',CASE WHEN ' +
      'LEN(WI.Part) = 0 THEN CAST(WI.JobNum AS VARCHAR(10)) ELSE CAST(W' +
      'I.JobNum AS VARCHAR(10)) + '#39'-'#39' + CAST(WI.Part AS VARCHAR(10)) EN' +
      'D AS JobNumPart'#13#10#9',WI.Parts'#13#10#9',WI.Quantity'#13#10#9',WO.stage'#13#10#9',WC.Com' +
      'pletedDate'#13#10#9',WC.CompletedBy'#13#10#9',WC.CompletedQty'#13#10#9',WC.LocationCo' +
      'de'#13#10#9',WO.woJobID AS JobID'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',S' +
      'C.WOScannedComment'#13#10#9',WD.DeliveryDate'#13#10#9',WD.DeliveryBy'#13#10#9',WD.Del' +
      'iveryQty'#13#10'FROM workorder WO'#13#10#9'INNER JOIN workorder_instructions ' +
      'WI ON WI.wonum = WO.wonum'#13#10#9'INNER JOIN PCJobData JD ON JD.ID = w' +
      'o.woJobID'#13#10#9'LEFT OUTER JOIN Workorder_Completed WC ON WC.WOID = ' +
      'WI.ID'#13#10#9'LEFT OUTER JOIN Workorder_Delivery  WD ON WD.WOID = WI.I' +
      'D'#13#10#9'LEFT OUTER JOIN Workorder_Scanned_Comment SC ON SC.WOID = WI' +
      '.ID'#13#10'WHERE WO.Stage IN ('#39'1 - Customer Requests'#39','#39'2 - Processing'#39 +
      ','#39'3 - Manufacturing'#39')'#13#10#9'AND ISNULL(WI.Quantity,0) <> 0 AND LEN(P' +
      'arts) > 0'#13#10#9'AND ISNULL(WC.CompletedQty,0) > 0'
    Parameters = <>
    Left = 176
    Top = 385
  end
  object dspCompleted: TDataSetProvider
    DataSet = qryCompleted
    Left = 72
    Top = 433
  end
  object dspDelivery: TDataSetProvider
    DataSet = qryDelivery
    Left = 176
    Top = 433
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel|*.xlsx|All Files|*.*'
    Left = 280
    Top = 424
  end
  object cdsCompleted: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCompleted'
    Left = 72
    Top = 489
  end
  object cdsDelivery: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspDelivery'
    Left = 176
    Top = 489
  end
  object dsCompleted: TDataSource
    DataSet = cdsCompleted
    Left = 72
    Top = 545
  end
  object dsDelivery: TDataSource
    DataSet = cdsDelivery
    Left = 176
    Top = 545
  end
  object datExpected: TADODataSet
    Connection = dmScorecard.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT '#13#10#9' WI.ID'#13#10#9',WI.wonum'#13#10#9',WI.JobNum, WI.Part'#13#10#9',CASE WHEN ' +
      'LEN(WI.Part) = 0 THEN CAST(WI.JobNum AS VARCHAR(10)) ELSE CAST(W' +
      'I.JobNum AS VARCHAR(10)) + '#39'-'#39' + CAST(WI.Part AS VARCHAR(10)) EN' +
      'D AS JobNumPart'#13#10#9',WI.Parts'#13#10#9',WI.Quantity'#13#10#9',WO.stage'#13#10#9',WC.Com' +
      'pletedDate'#13#10#9',WC.CompletedBy'#13#10#9',WC.CompletedQty'#13#10#9',WC.LocationCo' +
      'de'#13#10#9',WO.woJobID AS JobID'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',S' +
      'C.WOScannedComment'#13#10#9',WD.DeliveryDate'#13#10#9',WD.DeliveryBy'#13#10#9',WD.Del' +
      'iveryQty'#13#10'FROM workorder WO'#13#10#9'INNER JOIN workorder_instructions ' +
      'WI ON WI.wonum = WO.wonum'#13#10#9'INNER JOIN PCJobData JD ON JD.ID = w' +
      'o.woJobID'#13#10#9'LEFT OUTER JOIN Workorder_Completed WC ON WC.WOID = ' +
      'WI.ID'#13#10#9'LEFT OUTER JOIN Workorder_Delivery  WD ON WD.WOID = WI.I' +
      'D'#13#10#9'LEFT OUTER JOIN Workorder_Scanned_Comment SC ON SC.WOID = WI' +
      '.ID'#13#10'WHERE WO.Stage IN ('#39'1 - Customer Requests'#39','#39'2 - Processing'#39 +
      ','#39'3 - Manufacturing'#39')'#13#10#9'AND ISNULL(WI.Quantity,0) <> 0 AND LEN(P' +
      'arts) > 0'
    Parameters = <>
    Left = 400
    Top = 399
  end
  object dspExpected: TDataSetProvider
    DataSet = datExpected
    Left = 400
    Top = 447
  end
  object cdsExpected: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspExpected'
    Left = 400
    Top = 495
  end
  object dsExpected: TDataSource
    DataSet = cdsExpected
    Left = 400
    Top = 540
  end
  object mCompletedImport: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 584
    Top = 540
    object StringField1: TStringField
      FieldName = 'Barcode'
    end
    object DateTimeField1: TDateTimeField
      FieldName = 'ScannedDateTime'
    end
    object StringField2: TStringField
      FieldKind = fkLookup
      FieldName = 'Parts'
      LookupDataSet = cdsExpected
      LookupKeyFields = 'ID'
      LookupResultField = 'Parts'
      KeyFields = 'Barcode'
      Size = 50
      Lookup = True
    end
    object StringField3: TStringField
      FieldKind = fkLookup
      FieldName = 'WONum'
      LookupDataSet = cdsExpected
      LookupKeyFields = 'ID'
      LookupResultField = 'wonum'
      KeyFields = 'Barcode'
      Size = 50
      Lookup = True
    end
    object IntegerField1: TIntegerField
      FieldKind = fkLookup
      FieldName = 'Quantity'
      LookupDataSet = cdsExpected
      LookupKeyFields = 'ID'
      LookupResultField = 'Quantity'
      KeyFields = 'Barcode'
      Lookup = True
    end
    object IntegerField2: TIntegerField
      FieldName = 'CompletedQty'
    end
    object StringField4: TStringField
      FieldName = 'CompletedBy'
    end
    object StringField5: TStringField
      FieldName = 'InsDel'
      Size = 1
    end
    object StringField6: TStringField
      FieldName = 'LocationCode'
      Size = 50
    end
  end
  object dsScanCompleted: TDataSource
    DataSet = mScanCompleted
    Left = 584
    Top = 487
  end
  object mScanCompleted: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 584
    Top = 439
    object mScanCompletedBarcode: TStringField
      FieldName = 'Barcode'
    end
    object mScanCompletedScannedDateTime: TDateTimeField
      FieldName = 'ScannedDateTime'
    end
    object mScanCompletedParts: TStringField
      FieldKind = fkLookup
      FieldName = 'Parts'
      LookupDataSet = cdsExpected
      LookupKeyFields = 'ID'
      LookupResultField = 'Parts'
      KeyFields = 'Barcode'
      Size = 250
      Lookup = True
    end
    object mScanCompletedWONum: TStringField
      FieldKind = fkLookup
      FieldName = 'WONum'
      LookupDataSet = cdsExpected
      LookupKeyFields = 'ID'
      LookupResultField = 'wonum'
      KeyFields = 'Barcode'
      Size = 50
      Lookup = True
    end
    object mScanCompletedQuantity: TIntegerField
      FieldKind = fkLookup
      FieldName = 'Quantity'
      LookupDataSet = cdsExpected
      LookupKeyFields = 'ID'
      LookupResultField = 'Quantity'
      KeyFields = 'Barcode'
      Lookup = True
    end
    object mScanCompletedCompletedQty: TIntegerField
      FieldName = 'CompletedQty'
    end
    object mScanCompletedCompletedBy: TStringField
      FieldName = 'CompletedBy'
    end
    object mScanCompletedInsDel: TStringField
      FieldName = 'InsDel'
      Size = 1
    end
    object mScanCompletedLocationCode: TStringField
      FieldName = 'LocationCode'
      Size = 50
    end
  end
  object mScanDelivery: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 712
    Top = 439
    object mScanDeliveryBarcode: TStringField
      FieldName = 'Barcode'
    end
    object mScanDeliveryScannedDateTime: TDateTimeField
      FieldName = 'ScannedDateTime'
    end
    object mScanDeliveryParts: TStringField
      FieldKind = fkLookup
      FieldName = 'Parts'
      LookupDataSet = cdsExpected
      LookupKeyFields = 'ID'
      LookupResultField = 'Parts'
      KeyFields = 'Barcode'
      Size = 250
      Lookup = True
    end
    object mScanDeliveryWONum: TStringField
      FieldKind = fkLookup
      FieldName = 'WONum'
      LookupDataSet = cdsExpected
      LookupKeyFields = 'ID'
      LookupResultField = 'wonum'
      KeyFields = 'Barcode'
      Size = 50
      Lookup = True
    end
    object mScanDeliveryQuantity: TIntegerField
      FieldKind = fkLookup
      FieldName = 'Quantity'
      LookupDataSet = cdsExpected
      LookupKeyFields = 'ID'
      LookupResultField = 'Quantity'
      KeyFields = 'Barcode'
      Lookup = True
    end
    object mScanDeliveryDeliveryQty: TIntegerField
      FieldName = 'DeliveryQty'
    end
    object mScanDeliveryDeliveryBy: TStringField
      FieldName = 'DeliveryBy'
    end
    object mScanDeliveryInsDel: TStringField
      FieldName = 'InsDel'
      Size = 1
    end
  end
  object dsScanDelivery: TDataSource
    DataSet = mScanDelivery
    Left = 712
    Top = 487
  end
  object mDeliveryImport: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 712
    Top = 540
    object StringField13: TStringField
      FieldName = 'Barcode'
    end
    object DateTimeField3: TDateTimeField
      FieldName = 'ScannedDateTime'
    end
    object StringField14: TStringField
      FieldKind = fkLookup
      FieldName = 'Parts'
      LookupDataSet = cdsExpected
      LookupKeyFields = 'ID'
      LookupResultField = 'Parts'
      KeyFields = 'Barcode'
      Size = 50
      Lookup = True
    end
    object StringField15: TStringField
      FieldKind = fkLookup
      FieldName = 'WONum'
      LookupDataSet = cdsExpected
      LookupKeyFields = 'ID'
      LookupResultField = 'wonum'
      KeyFields = 'Barcode'
      Size = 50
      Lookup = True
    end
    object IntegerField5: TIntegerField
      FieldKind = fkLookup
      FieldName = 'Quantity'
      LookupDataSet = cdsExpected
      LookupKeyFields = 'ID'
      LookupResultField = 'Quantity'
      KeyFields = 'Barcode'
      Lookup = True
    end
    object IntegerField6: TIntegerField
      FieldName = 'DeliveryQty'
    end
    object StringField16: TStringField
      FieldName = 'DeliveryBy'
    end
    object StringField17: TStringField
      FieldName = 'InsDel'
      Size = 1
    end
  end
  object cmdUpdateCompleted: TADOCommand
    CommandText = 
      'DECLARE @WOID INT = :WOID'#13#10'DECLARE @DATE DATETIME = :CompletedDa' +
      'te'#13#10'DECLARE @QTY INT = :CompletedQty'#13#10'DECLARE @LOCATIONCODE VARC' +
      'HAR(20) = :LocationCode'#13#10'DECLARE @USER VARCHAR(20) = :UserID'#13#10#13#10 +
      'DECLARE @SCANNED TABLE(WOID INT, CompletedDate DATETIME, Complet' +
      'edQty INT, CompletedBy VARCHAR(20), LocationCode VARCHAR(20))'#13#10#13 +
      #10'INSERT INTO @SCANNED VALUES (@WOID, @DATE, @QTY, @USER, @LOCATI' +
      'ONCODE)'#13#10#13#10'MERGE Workorder_Completed AS TARGET'#13#10'USING @Scanned A' +
      'S SOURCE ON (TARGET.WOID = SOURCE.WOID) '#13#10#13#10'WHEN MATCHED THEN '#13#10 +
      #9'UPDATE '#13#10#9#9'SET TARGET.CompletedDate = SOURCE.CompletedDate, '#13#10#9 +
      #9#9'TARGET.CompletedQty  = SOURCE.CompletedQty, '#13#10#9#9#9'TARGET.Comple' +
      'tedBy   = SOURCE.CompletedBy,'#13#10#9#9#9'TARGET.LocationCode  = SOURCE.' +
      'LocationCode'#13#10#13#10'WHEN NOT MATCHED BY TARGET THEN '#13#10#9'INSERT (WOID,' +
      ' CompletedDate, CompletedQty, CompletedBy, LocationCode) '#13#10#9#9'VAL' +
      'UES (SOURCE.WOID, SOURCE.CompletedDate, SOURCE.CompletedQty, SOU' +
      'RCE.CompletedBy, SOURCE.LocationCode);'
    Connection = dmScorecard.dbMPCS
    Parameters = <
      item
        Name = 'WOID'
        Size = -1
        Value = Null
      end
      item
        Name = 'CompletedDate'
        Size = -1
        Value = Null
      end
      item
        Name = 'CompletedQty'
        Size = -1
        Value = Null
      end
      item
        Name = 'LocationCode'
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 832
    Top = 489
  end
  object cmdDeleteCompleted: TADOCommand
    Connection = dmScorecard.dbMPCS
    Parameters = <>
    Left = 832
    Top = 540
  end
  object cmdDeleteDelivery: TADOCommand
    Connection = dmScorecard.dbMPCS
    Parameters = <>
    Left = 933
    Top = 540
  end
  object datWOComments: TADODataSet
    Connection = dmScorecard.dbMPCS
    CommandText = 'SELECT *'#13#10'FROM WorkOrder_Scanned_Comment'#13#10'WHERE WOID= :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 933
    Top = 497
  end
  object dsComments: TDataSource
    DataSet = mComments
    Left = 933
    Top = 440
  end
  object mComments: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 933
    Top = 393
    object mCommentsBarcode: TStringField
      FieldName = 'Barcode'
    end
    object mCommentsComments: TStringField
      FieldName = 'Comments'
      Size = 500
    end
  end
  object cmdUpdateDelivery: TADOCommand
    CommandText = 
      'DECLARE @WOID INT = :WOID'#13#10'DECLARE @DATE DATETIME = :DeliveryDat' +
      'e'#13#10'DECLARE @QTY INT = :DeliveryQty'#13#10'DECLARE @USER VARCHAR(20) = ' +
      ':UserID'#13#10#13#10'DECLARE @SCANNED TABLE(WOID INT, DeliveryDate DATETIM' +
      'E, DeliveryQty INT, DeliveryBy VARCHAR(20))'#13#10#13#10'INSERT INTO @SCAN' +
      'NED VALUES (@WOID, @DATE, @QTY, @USER)'#13#10#13#10'MERGE Workorder_Delive' +
      'ry AS TARGET'#13#10'USING @Scanned AS SOURCE ON (TARGET.WOID = SOURCE.' +
      'WOID) '#13#10#13#10'WHEN MATCHED THEN '#13#10#9'UPDATE '#13#10#9#9'SET TARGET.DeliveryDat' +
      'e = SOURCE.DeliveryDate, '#13#10#9#9#9'TARGET.DeliveryQty  = SOURCE.Deliv' +
      'eryQty, '#13#10#9#9#9'TARGET.DeliveryBy   = SOURCE.DeliveryBy'#13#10#13#10'WHEN NOT' +
      ' MATCHED BY TARGET THEN '#13#10#9'INSERT (WOID, DeliveryDate, DeliveryQ' +
      'ty, DeliveryBy) '#13#10#9#9'VALUES (SOURCE.WOID, SOURCE.DeliveryDate, SO' +
      'URCE.DeliveryQty, SOURCE.DeliveryBy);'
    Parameters = <
      item
        Name = 'WOID'
        Size = -1
        Value = Null
      end
      item
        Name = 'DeliveryDate'
        Size = -1
        Value = Null
      end
      item
        Name = 'DeliveryQty'
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 829
    Top = 425
  end
  object mmWO: TMainMenu
    Left = 280
    Top = 486
    object File1: TMenuItem
      Caption = 'File'
      object IniFile1: TMenuItem
        Caption = 'IniFile'
        OnClick = IniFile1Click
      end
    end
  end
  object frxScorecardReport: TfrxReport
    Version = '2023.3.4'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 44159.511390347200000000
    ReportOptions.LastChange = 44159.561290752320000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 264
    Top = 569
    Datasets = <
      item
        DataSet = frxDBParts
        DataSetName = 'frxDBParts'
      end
      item
        DataSet = frxDBWorkOrders
        DataSetName = 'frxDBWorkOrders'
      end>
    Variables = <>
    Style = <
      item
        Name = 'Style1'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
      end
      item
        Name = 'Style2'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        ApplyFrame = False
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 279.400000000000000000
      PaperHeight = 215.900000000000000000
      PaperSize = 1
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 37.795300000000000000
        Top = 18.897650000000000000
        Width = 980.410082000000000000
        object frxDBPartswonum: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 22.677180000000000000
          Width = 941.102970000000000000
          Height = 34.015770000000000000
          DataSet = frxDBParts
          DataSetName = 'frxDBParts'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            
              'Scorecard for Job# [frxDBParts."JobNum"]  (Workorder # [frxDBPar' +
              'ts."wonum"])')
          ParentFont = False
        end
      end
      object DetailData1: TfrxDetailData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 56.692950000000000000
        Top = 370.393940000000000000
        Width = 980.410082000000000000
        DataSet = frxDBParts
        DataSetName = 'frxDBParts'
        RowCount = 0
        object frxDBPartsQuantity: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 7.559060000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          DataField = 'Quantity'
          DataSet = frxDBParts
          DataSetName = 'frxDBParts'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            '[frxDBParts."Quantity"]')
          ParentFont = False
          Style = 'Style2'
        end
        object frxDBPartsCategory: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 64.252010000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          DataField = 'Category'
          DataSet = frxDBParts
          DataSetName = 'frxDBParts'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            '[frxDBParts."Category"]')
          ParentFont = False
          Style = 'Style2'
        end
        object frxDBPartsParts: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 151.181200000000000000
          Width = 113.385826770000000000
          Height = 45.354360000000000000
          DataField = 'Parts'
          DataSet = frxDBParts
          DataSetName = 'frxDBParts'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            '[frxDBParts."Parts"]')
          ParentFont = False
          Style = 'Style2'
        end
        object frxDBPartsWood_Type: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 279.685220000000000000
          Width = 113.385826770000000000
          Height = 18.897650000000000000
          DataField = 'Wood_Type'
          DataSet = frxDBParts
          DataSetName = 'frxDBParts'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            '[frxDBParts."Wood_Type"]')
          ParentFont = False
          Style = 'Style2'
        end
        object frxDBPartsFinish_Type: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 404.409710000000000000
          Width = 113.385826770000000000
          Height = 18.897650000000000000
          DataField = 'Finish_Type'
          DataSet = frxDBParts
          DataSetName = 'frxDBParts'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            '[frxDBParts."Finish_Type"]')
          ParentFont = False
          Style = 'Style2'
        end
        object frxDBPartsFinish_Color: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 529.134200000000000000
          Width = 113.385826770000000000
          Height = 18.897650000000000000
          DataField = 'Finish_Color'
          DataSet = frxDBParts
          DataSetName = 'frxDBParts'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            '[frxDBParts."Finish_Color"]')
          ParentFont = False
          Style = 'Style2'
        end
        object frxDBPartsMfgNotes: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 653.858690000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'MfgNotes'
          DataSet = frxDBParts
          DataSetName = 'frxDBParts'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            '[frxDBParts."MfgNotes"]')
          ParentFont = False
          Style = 'Style2'
        end
        object frxDBPartsFinishNotes: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 744.567410000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'FinishNotes'
          DataSet = frxDBParts
          DataSetName = 'frxDBParts'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            '[frxDBParts."FinishNotes"]')
          ParentFont = False
          Style = 'Style2'
        end
        object frxDBPartsMfgDate: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 831.496600000000000000
          Width = 37.795275590000000000
          Height = 18.897650000000000000
          DataField = 'MfgDate'
          DataSet = frxDBParts
          DataSetName = 'frxDBParts'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            '[frxDBParts."MfgDate"]')
          ParentFont = False
          Style = 'Style2'
        end
        object frxDBPartsFinishDate: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 880.630490000000000000
          Width = 37.795275590000000000
          Height = 18.897650000000000000
          DataField = 'FinishDate'
          DataSet = frxDBParts
          DataSetName = 'frxDBParts'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            '[frxDBParts."FinishDate"]')
          ParentFont = False
          Style = 'Style2'
        end
        object frxDBPartsQADate: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 937.323440000000000000
          Width = 37.795275590000000000
          Height = 18.897650000000000000
          DataField = 'QADate'
          DataSet = frxDBParts
          DataSetName = 'frxDBParts'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            '[frxDBParts."QADate"]')
          ParentFont = False
          Style = 'Style2'
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 230.771800000000000000
        Top = 117.165430000000000000
        Width = 980.410082000000000000
        DataSet = frxDBWorkOrders
        DataSetName = 'frxDBWorkOrders'
        RowCount = 0
        StartNewPage = True
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 11.338590000000000000
          Top = 211.874150000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Qty')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 22.677180000000000000
          Top = 7.779530000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Target Shop Complete')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 22.677180000000000000
          Top = 34.236240000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Committed Delivery')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 22.677180000000000000
          Top = 60.692950000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Committed Install')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 22.677180000000000000
          Top = 87.149660000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Comments')
          ParentFont = False
        end
        object frxDBWorkOrdersTarget_Shop_Complete: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 168.299320000000000000
          Top = 7.779530000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataField = 'Target_Shop_Complete'
          DataSet = frxDBWorkOrders
          DataSetName = 'frxDBWorkOrders'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBWorkOrders."Target_Shop_Complete"]')
          ParentFont = False
          Style = 'Style1'
        end
        object frxDBWorkOrdersWO_Commit_Delivery: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 168.299320000000000000
          Top = 34.236240000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataField = 'WO_Commit_Delivery'
          DataSet = frxDBWorkOrders
          DataSetName = 'frxDBWorkOrders'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBWorkOrders."WO_Commit_Delivery"]')
          ParentFont = False
          Style = 'Style1'
        end
        object frxDBWorkOrdersWO_Commit_Install: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 168.299320000000000000
          Top = 60.692950000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataField = 'WO_Commit_Install'
          DataSet = frxDBWorkOrders
          DataSetName = 'frxDBWorkOrders'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBWorkOrders."WO_Commit_Install"]')
          ParentFont = False
          Style = 'Style1'
        end
        object frxDBWorkOrdersWO_Comments: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 28.456710000000000000
          Top = 105.826840000000000000
          Width = 215.433210000000000000
          Height = 83.149660000000000000
          DataField = 'WO_Comments'
          DataSet = frxDBWorkOrders
          DataSetName = 'frxDBWorkOrders'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            '[frxDBWorkOrders."WO_Comments"]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 298.582870000000000000
          Top = 4.000000000000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Received')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 298.582870000000000000
          Top = 30.456710000000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Engineered')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 298.582870000000000000
          Top = 56.913420000000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Manufactured')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 298.582870000000000000
          Top = 83.370130000000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Finished')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 298.582870000000000000
          Top = 113.606370000000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Completed')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 298.582870000000000000
          Top = 143.842610000000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Delivered')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 298.582870000000000000
          Top = 174.078850000000000000
          Width = 94.488188980000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Install')
          ParentFont = False
        end
        object frxDBWorkOrdersReceived: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 394.527830000000000000
          Top = 4.000000000000000000
          Width = 75.590526770000000000
          Height = 18.897650000000000000
          DataField = 'Received'
          DataSet = frxDBWorkOrders
          DataSetName = 'frxDBWorkOrders'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBWorkOrders."Received"]')
          ParentFont = False
          Style = 'Style1'
        end
        object frxDBWorkOrdersEngineered: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 394.527830000000000000
          Top = 30.456710000000000000
          Width = 75.590526770000000000
          Height = 18.897650000000000000
          DataField = 'Engineered'
          DataSet = frxDBWorkOrders
          DataSetName = 'frxDBWorkOrders'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBWorkOrders."Engineered"]')
          ParentFont = False
          Style = 'Style1'
        end
        object frxDBWorkOrdersManufactured: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 394.527830000000000000
          Top = 56.913420000000000000
          Width = 75.590526770000000000
          Height = 18.897650000000000000
          DataField = 'Manufactured'
          DataSet = frxDBWorkOrders
          DataSetName = 'frxDBWorkOrders'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBWorkOrders."Manufactured"]')
          ParentFont = False
          Style = 'Style1'
        end
        object frxDBWorkOrdersFinished: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 394.527830000000000000
          Top = 83.370130000000000000
          Width = 75.590526770000000000
          Height = 18.897650000000000000
          DataField = 'Finished'
          DataSet = frxDBWorkOrders
          DataSetName = 'frxDBWorkOrders'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBWorkOrders."Finished"]')
          ParentFont = False
          Style = 'Style1'
        end
        object frxDBWorkOrdersCompleted: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 394.527830000000000000
          Top = 113.606370000000000000
          Width = 75.590526770000000000
          Height = 18.897650000000000000
          DataField = 'Completed'
          DataSet = frxDBWorkOrders
          DataSetName = 'frxDBWorkOrders'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBWorkOrders."Completed"]')
          ParentFont = False
          Style = 'Style1'
        end
        object frxDBWorkOrdersWO_Delivery_Complete: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 394.527830000000000000
          Top = 143.842610000000000000
          Width = 75.590526770000000000
          Height = 18.897650000000000000
          DataField = 'WO_Delivery_Complete'
          DataSet = frxDBWorkOrders
          DataSetName = 'frxDBWorkOrders'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBWorkOrders."WO_Delivery_Complete"]')
          ParentFont = False
          Style = 'Style1'
        end
        object frxDBWorkOrdersWO_Install_Complete: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 394.527830000000000000
          Top = 174.078850000000000000
          Width = 75.590526770000000000
          Height = 18.897650000000000000
          DataField = 'WO_Install_Complete'
          DataSet = frxDBWorkOrders
          DataSetName = 'frxDBWorkOrders'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBWorkOrders."WO_Install_Complete"]')
          ParentFont = False
          Style = 'Style1'
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 517.795610000000000000
          Top = 4.000000000000000000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '# of Missing Items')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 517.795610000000000000
          Top = 30.456710000000000000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Missing Comments')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 518.677490000000000000
          Top = 105.606370000000000000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Missing Reasons')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 518.677490000000000000
          Top = 170.299320000000000000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Logged in Date')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 797.583180000000000000
          Top = 174.078850000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Logged in By')
          ParentFont = False
        end
        object frxDBWorkOrdersWO_LoggedInBy: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 882.291900000000000000
          Top = 174.078850000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DataField = 'WO_LoggedInBy'
          DataSet = frxDBWorkOrders
          DataSetName = 'frxDBWorkOrders'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            '[frxDBWorkOrders."WO_LoggedInBy"]')
          ParentFont = False
          Style = 'Style1'
        end
        object frxDBWorkOrdersWO_LoggedInDate: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 637.520100000000000000
          Top = 170.299320000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DataField = 'WO_LoggedInDate'
          DataSet = frxDBWorkOrders
          DataSetName = 'frxDBWorkOrders'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBWorkOrders."WO_LoggedInDate"]')
          ParentFont = False
          Style = 'Style1'
        end
        object frxDBWorkOrdersMissing_Items: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 637.520100000000000000
          Top = 4.000000000000000000
          Width = 49.133841180000000000
          Height = 18.897650000000000000
          DataField = 'Missing_Items'
          DataSet = frxDBWorkOrders
          DataSetName = 'frxDBWorkOrders'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBWorkOrders."Missing_Items"]')
          ParentFont = False
          Style = 'Style1'
        end
        object frxDBWorkOrdersMissing_Comments: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 637.520100000000000000
          Top = 30.456710000000000000
          Width = 332.598566770000000000
          Height = 68.031540000000000000
          DataField = 'Missing_Comments'
          DataSet = frxDBWorkOrders
          DataSetName = 'frxDBWorkOrders'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            '[frxDBWorkOrders."Missing_Comments"]')
          ParentFont = False
          Style = 'Style1'
        end
        object frxDBWorkOrdersMissing_Reasons: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 637.520100000000000000
          Top = 105.606370000000000000
          Width = 332.598640000000000000
          Height = 52.913420000000000000
          DataField = 'Missing_Reasons'
          DataSet = frxDBWorkOrders
          DataSetName = 'frxDBWorkOrders'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            '[frxDBWorkOrders."Missing_Reasons"]')
          ParentFont = False
          Style = 'Style1'
        end
        object Shape1: TfrxShapeView
          AllowVectorExport = True
          Left = 0.220470000000000000
          Width = 978.898270000000000000
          Height = 204.094620000000000000
          Frame.Typ = []
        end
      end
    end
  end
  object qryWOPrint: TADODataSet
    Connection = dmScorecard.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Workorders'#13#10'WHERE ID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = 52340000c
      end>
    Left = 368
    Top = 617
  end
  object frxDBWorkOrders: TfrxDBDataset
    UserName = 'frxDBWorkOrders'
    CloseDataSource = False
    DataSet = qryWOPrint
    BCDToCurrency = False
    DataSetOptions = []
    Left = 280
    Top = 617
  end
  object qryParts: TADODataSet
    Connection = dmScorecard.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM Workorder_Instructions'#13#10'WHERE wonum = :WONUM'#13#10
    Parameters = <
      item
        Name = 'WONUM'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '5234'
      end>
    Left = 368
    Top = 665
  end
  object frxDBParts: TfrxDBDataset
    UserName = 'frxDBParts'
    CloseDataSource = False
    DataSet = qryParts
    BCDToCurrency = False
    DataSetOptions = []
    Left = 280
    Top = 665
  end
  object dsWOPrint: TDataSource
    DataSet = qryWOPrint
    Left = 448
    Top = 617
  end
  object dsParts: TDataSource
    DataSet = qryParts
    Left = 448
    Top = 665
  end
end
