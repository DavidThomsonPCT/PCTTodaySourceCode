object frmCustomFinishesDEF2: TfrmCustomFinishesDEF2
  Left = 0
  Top = 0
  Caption = 'Custom Finishes DEF'
  ClientHeight = 799
  ClientWidth = 535
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 535
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 533
      Height = 39
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmCustomFinishes.imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnPost: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton4: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 94
        Top = 0
        Caption = 'Admin'
        ImageIndex = 18
        Style = tbsCheck
        OnClick = btnAdminClick
      end
      object btnPrint: TToolButton
        Left = 133
        Top = 0
        Caption = 'btnPrint'
        ImageIndex = 3
      end
      object ToolButton3: TToolButton
        Left = 172
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 4
        Style = tbsSeparator
      end
    end
  end
  object pnlFinishInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 535
    Height = 506
    Align = alTop
    Buttons = []
    Caption = 'Finish Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object lblApproval: TLabel
      Left = 296
      Top = 375
      Width = 105
      Height = 13
      Alignment = taRightJustify
      Caption = 'Approve to Formulate'
      WordWrap = True
    end
    object Label4: TLabel
      Left = 326
      Top = 346
      Width = 75
      Height = 13
      Caption = 'Custom Color #'
    end
    object GroupBox4: TGroupBox
      Left = 7
      Top = 24
      Width = 307
      Height = 264
      Caption = 'Finish Details'
      Color = clBtnFace
      ParentBackground = False
      ParentColor = False
      TabOrder = 0
      object Label1: TLabel
        Left = 43
        Top = 179
        Width = 55
        Height = 13
        Caption = 'Wood Type'
      end
      object Label3: TLabel
        Left = 45
        Top = 19
        Width = 53
        Height = 26
        Alignment = taRightJustify
        Caption = 'Color Description'
        WordWrap = True
      end
      object Label2: TLabel
        Left = 44
        Top = 125
        Width = 54
        Height = 13
        Caption = 'Finish Type'
      end
      object Label9: TLabel
        Left = 68
        Top = 98
        Width = 30
        Height = 13
        Caption = 'Sheen'
      end
      object Label34: TLabel
        Left = 23
        Top = 152
        Width = 75
        Height = 13
        Caption = 'Finish Category'
      end
      object edColorDescription: TcxDBMemo
        Left = 104
        Top = 16
        DataBinding.DataField = 'Color_Description'
        DataBinding.DataSource = dsCCMain
        TabOrder = 0
        Height = 72
        Width = 189
      end
      object lcWoodTypeNew: TcxDBLookupComboBox
        Left = 104
        Top = 176
        DataBinding.DataField = 'WoodTypeID'
        DataBinding.DataSource = dsCCMain
        Properties.Alignment.Horz = taCenter
        Properties.DropDownRows = 9
        Properties.KeyFieldNames = 'WoodTypeID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsWoodType
        TabOrder = 1
        Width = 189
      end
      object cbFinishType: TcxDBComboBox
        Left = 104
        Top = 122
        DataBinding.DataField = 'finishcategory'
        DataBinding.DataSource = dsCCMain
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsEditFixedList
        Properties.Items.Strings = (
          'Paint'
          'Stain'
          'Custom Material')
        TabOrder = 2
        Width = 189
      end
      object cbSheen: TcxDBComboBox
        Left = 104
        Top = 95
        DataBinding.DataField = 'Sheen'
        DataBinding.DataSource = dsCCMain
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsEditFixedList
        Properties.Items.Strings = (
          '20 (Standard)'
          '40'
          '10')
        TabOrder = 3
        Width = 189
      end
      object cbFinishCategory: TcxDBComboBox
        Left = 104
        Top = 149
        DataBinding.DataField = 'FinishPriceGroup'
        DataBinding.DataSource = dsCCMain
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsEditFixedList
        Properties.Items.Strings = (
          'Custom Glaze/Distressing'
          'Custom Paint'
          'Custom Stain'
          'Match Paint')
        TabOrder = 4
        Width = 189
      end
    end
    object GroupBox2: TGroupBox
      Left = 7
      Top = 399
      Width = 514
      Height = 92
      Caption = 'Sample Info'
      TabOrder = 1
      object Label38: TLabel
        Left = 45
        Top = 56
        Width = 73
        Height = 26
        Alignment = taRightJustify
        Caption = 'Mfg Spray Out Complete'
        WordWrap = True
      end
      object Label11: TLabel
        Left = 291
        Top = 30
        Width = 61
        Height = 13
        Alignment = taRightJustify
        Caption = 'Sample Type'
        WordWrap = True
      end
      object Label13: TLabel
        Left = 305
        Top = 62
        Width = 75
        Height = 13
        Caption = 'Admin Approval'
      end
      object dbPrelimApproved: TcxDBDateEdit
        Left = 127
        Top = 59
        DataBinding.DataField = 'SprayOut_Approved'
        DataBinding.DataSource = dsCCMain
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 100
      end
      object cbSampleDescription: TcxDBComboBox
        Left = 358
        Top = 27
        DataBinding.DataField = 'SampleType'
        DataBinding.DataSource = dsCCMain
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.Items.Strings = (
          'Board'
          'Door')
        Style.Color = clWhite
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 131
      end
      object dbMfgSprayOutBoard: TcxDBDateEdit
        Left = 389
        Top = 59
        DataBinding.DataField = 'SprayOut_Date'
        DataBinding.DataSource = dsCCMain
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 100
      end
    end
    object rgSpecialProcess: TDBRadioGroup
      Left = 320
      Top = 287
      Width = 201
      Height = 41
      Align = alCustom
      BiDiMode = bdLeftToRight
      Caption = 'Special Formula Process?'
      Color = clBtnFace
      Columns = 2
      DataField = 'SpecialProcess'
      DataSource = dsCCMain
      Items.Strings = (
        'Yes'
        'No')
      ParentBackground = False
      ParentBiDiMode = False
      ParentColor = False
      TabOrder = 2
      Values.Strings = (
        'True'
        'False')
    end
    object edCCNum: TcxDBCurrencyEdit
      Left = 407
      Top = 343
      DataBinding.DataField = 'PCT_CC_Num'
      DataBinding.DataSource = dsCCMain
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '0'#39'-P'#39
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 96
    end
    object dbApproval: TcxDBDateEdit
      Left = 407
      Top = 372
      DataBinding.DataField = 'Approved_Date'
      DataBinding.DataSource = dsCCMain
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 4
      Width = 96
    end
    object gbDistressing: TGroupBox
      Left = 320
      Top = 186
      Width = 201
      Height = 102
      Caption = 'Distressing'
      Color = clBtnFace
      ParentBackground = False
      ParentColor = False
      TabOrder = 5
      object cbDistressingWH: TcxDBCheckBox
        Left = 6
        Top = 15
        Caption = 'Worm Hole'
        DataBinding.DataField = 'Distress_WH'
        DataBinding.DataSource = dsCCMain
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 0
      end
      object cbDistressingGouge: TcxDBCheckBox
        Left = 6
        Top = 35
        Caption = 'Gouge'
        DataBinding.DataField = 'Distress_Gouge'
        DataBinding.DataSource = dsCCMain
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 1
      end
      object cbDistressingDent: TcxDBCheckBox
        Left = 90
        Top = 15
        Caption = 'Dent'
        DataBinding.DataField = 'Distress_Dent'
        DataBinding.DataSource = dsCCMain
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 2
      end
      object cbDistressingRub: TcxDBCheckBox
        Left = 90
        Top = 35
        Caption = 'Rub'
        DataBinding.DataField = 'Distress_Rub'
        DataBinding.DataSource = dsCCMain
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 3
      end
      object cbDistressingKO: TcxDBCheckBox
        Left = 6
        Top = 56
        Caption = 'Knife-Outs'
        DataBinding.DataField = 'Distress_KO'
        DataBinding.DataSource = dsCCMain
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 4
      end
      object cbDistressingCracks: TcxDBCheckBox
        Left = 90
        Top = 56
        Caption = 'Cracks'
        DataBinding.DataField = 'Distress_Cracks'
        DataBinding.DataSource = dsCCMain
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 5
      end
      object cbDistressingHoned: TcxDBCheckBox
        Left = 6
        Top = 78
        Caption = 'Honed'
        DataBinding.DataField = 'Distress_Honed'
        DataBinding.DataSource = dsCCMain
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 6
      end
      object cbDistressingWB: TcxDBCheckBox
        Left = 90
        Top = 77
        Caption = 'Wire Brushed'
        DataBinding.DataField = 'Distress_WireBrushed'
        DataBinding.DataSource = dsCCMain
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 7
      end
    end
    object gbGlazingColor: TDBRadioGroup
      Left = 320
      Top = 96
      Width = 201
      Height = 90
      Align = alCustom
      BiDiMode = bdLeftToRight
      Caption = 'Glazing Color'
      Color = clBtnFace
      Columns = 2
      DataField = 'GlazeColor'
      DataSource = dsCCMain
      Items.Strings = (
        'Black'
        'Graphite'
        'Pewter'
        'Umber'
        'VD Brown'
        'Custom'
        'None')
      ParentBackground = False
      ParentBiDiMode = False
      ParentColor = False
      TabOrder = 6
      Values.Strings = (
        'Black'
        'Graphite'
        'Pewter'
        'Umber'
        'VD Brown'
        'Custom'
        'None')
    end
    object gbGlazingType: TDBRadioGroup
      Left = 320
      Top = 24
      Width = 201
      Height = 72
      Align = alCustom
      BiDiMode = bdLeftToRight
      Caption = 'Glazing Type'
      Color = clBtnFace
      Columns = 2
      DataField = 'GlazeType'
      DataSource = dsCCMain
      Items.Strings = (
        'Accented'
        'Full Brush'
        'Full Wipe'
        'Custom'
        'None')
      ParentBackground = False
      ParentBiDiMode = False
      ParentColor = False
      TabOrder = 7
      Values.Strings = (
        'Accented'
        'Full Brush'
        'Full Wipe'
        'Custom'
        'None')
    end
  end
  object pnlFollowUp: TJvCaptionPanel
    Left = 0
    Top = 547
    Width = 535
    Height = 252
    Align = alClient
    Buttons = []
    Caption = 'FollowUp Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdFollowUps: TcxGrid
      Left = 1
      Top = 24
      Width = 527
      Height = 221
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvFollowUps: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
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
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCanFocusRecord = tvFollowUpsCanFocusRecord
        OnEditing = tvFollowUpsEditing
        OnEditKeyDown = tvFollowUpsEditKeyDown
        DataController.DataSource = dsFollowUp
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvFollowUpsLoggedInDate
          end>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.InfoText = 'Click here to add a new Follow-Up'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmCustomFinishes.styOddRow
        OnColumnHeaderClick = tvFollowUpsColumnHeaderClick
        OnCustomDrawColumnHeader = tvFollowUpsCustomDrawColumnHeader
        object tvFollowUpsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Visible = False
          VisibleForCustomization = False
        end
        object tvFollowUpsLoggedInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LoggedIn_Date'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ReadOnly = True
          Properties.ShowTime = False
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 70
        end
        object tvFollowUpLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedIn_By'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvFollowUpsContact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvFollowUpsComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 211
        end
        object tvFollowUpsNextFollowUp: TcxGridDBColumn
          Caption = 'Follow-Up Date'
          DataBinding.FieldName = 'NextFollowUp'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ImmediatePost = True
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
      end
      object lvFollowUps: TcxGridLevel
        GridView = tvFollowUps
      end
    end
  end
  object datCCMain: TADODataSet
    Connection = dmCustomFinishes.dbMPCS
    CursorType = ctStatic
    CommandText = 'SELECT *'#13#10'FROM CC_Main'#13#10'WHERE CC_ID = :CCID'
    Parameters = <
      item
        Name = 'CCID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 125
    Top = 310
  end
  object dsCCMain: TDataSource
    DataSet = datCCMain
    Left = 123
    Top = 358
  end
  object dsWoodType: TDataSource
    DataSet = qryWoodType
    Left = 52
    Top = 358
  end
  object qryWoodType: TADODataSet
    Connection = dmCustomFinishes.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT *'#13#10'FROM _MfgWoodType'#13#10'WHERE WoodtypeID IN('#39'8'#39','#39'11'#39','#39'13'#39','#39 +
      '37'#39','#39'41'#39','#39'50'#39','#39'53'#39','#39'98'#39','#39'163'#39')'
    Parameters = <>
    Left = 56
    Top = 310
  end
  object ActionList1: TActionList
    Images = dmCustomFinishes.imgList
    OnUpdate = ActionList1Update
    Left = 240
    Top = 103
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'acCancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object datFollowUp: TADODataSet
    Connection = dmCustomFinishes.dbMPCS
    BeforePost = datFollowUpBeforePost
    OnNewRecord = datFollowUpNewRecord
    CommandText = 'SELECT * '#13#10'FROM CC_Main_Followup'#13#10'WHERE CCID = :CCID'
    Parameters = <
      item
        Name = 'CCID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 194
    Top = 310
  end
  object dsFollowUp: TDataSource
    DataSet = datFollowUp
    Left = 194
    Top = 358
  end
end
