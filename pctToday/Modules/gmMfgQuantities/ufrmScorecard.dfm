inherited frmScorecard: TfrmScorecard
  Left = 1920
  Top = 44
  Caption = 'Workorder Scorecard Report'
  ClientHeight = 974
  ClientWidth = 1505
  ExplicitWidth = 1523
  ExplicitHeight = 1015
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 955
    Width = 1505
    ExplicitTop = 955
    ExplicitWidth = 1505
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 1505
    Height = 24
    Align = alTop
    Color = clBtnFace
    ParentBackground = False
    ParentColor = False
    TabOrder = 1
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Current Week'
      'Last Week'
      'Date Range - By Week'
      'Date Range - By Month'
      'Date Range - By Quarter'
      'Date Range - By Year')
    OnChange = cxTabControl1Change
    ExplicitTop = 161
    ClientRectBottom = 24
    ClientRectLeft = 4
    ClientRectRight = 1501
    ClientRectTop = 24
  end
  object cxGrid1: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 1505
    Height = 890
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.ScrollbarMode = sbmClassic
    ExplicitTop = 288
    ExplicitHeight = 667
    object gvMfgWOScorecard: TcxGridDBTableView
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
      DataController.DataSource = dmMfgQuantities.dsWOScorecard
      DataController.DetailKeyFieldNames = 'JobID'
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = gvMfgWOScorecardJobNum
        end
        item
          Format = '0.00'
          Kind = skAverage
          Position = spFooter
          OnGetText = gvScorecardTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems1GetText
          FieldName = 'MfgPercent'
          Column = gvMfgWOScorecardComplete
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvMfgWOScorecardJobNum
        end
        item
          Format = '0.00'
          Kind = skAverage
          OnGetText = gvScorecardTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText
          FieldName = 'MfgPercent'
          Column = gvMfgWOScorecardComplete
        end>
      DataController.Summary.SummaryGroups = <>
      DataController.OnCompare = DataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmMfgQuantities.styOdder
      OnCustomDrawColumnHeader = gvMfgWOScorecardCustomDrawColumnHeader
      OnCustomDrawGroupCell = gvMfgWOScorecardCustomDrawGroupCell
      object gvMfgWOScorecardID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvMfgWOScorecardJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvMfgWOScorecardJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 60
      end
      object gvMfgWOScorecardPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvMfgWOScorecardType: TcxGridDBColumn
        DataBinding.FieldName = 'Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object gvMfgWOScorecardwonum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object gvMfgWOScorecardMissingItems: TcxGridDBColumn
        Caption = 'Missing Items'
        DataBinding.FieldName = 'MissingItems'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvMfgWOScorecardMissingComments: TcxGridDBColumn
        Caption = 'Missing Comments'
        DataBinding.FieldName = 'MissingComments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvMfgWOScorecardMissingReasons: TcxGridDBColumn
        Caption = 'Missed Reasons'
        DataBinding.FieldName = 'MissingReasons'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvMfgWOScorecardCommitDate: TcxGridDBColumn
        Caption = 'Committed Complete'
        DataBinding.FieldName = 'CommitDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvMfgWOScorecardwoReceived: TcxGridDBColumn
        Caption = 'Received'
        DataBinding.FieldName = 'woReceived'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvMfgWOScorecardwoEngineered: TcxGridDBColumn
        Caption = 'Engineered'
        DataBinding.FieldName = 'woEngineered'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvMfgWOScorecardwoManufactured: TcxGridDBColumn
        Caption = 'Manufactured'
        DataBinding.FieldName = 'woManufactured'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Sorting = False
        Styles.Header = dmMfgQuantities.styGrayHeader
        Width = 65
      end
      object gvMfgWOScorecardwoFinished: TcxGridDBColumn
        Caption = 'Finished'
        DataBinding.FieldName = 'woFinished'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Sorting = False
        Width = 65
      end
      object gvMfgWOScorecardDaysBetween_Mfg: TcxGridDBColumn
        Caption = 'Days Past'
        DataBinding.FieldName = 'DaysBetween_Mfg'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyph.SourceDPI = 96
        HeaderGlyph.Data = {
          424D1E040000000000003600000028000000190000000A000000010020000000
          000000000000C40E0000C40E00000000000000000000FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FCFCFCFF747474FFF9F9F9FFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFBFBFF7474
          74FFFAFAFAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00EFEFEFFF686868FF111111FFF6F6F6FFFFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFA
          FAFF252525FF616161FFEAEAEAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FEFEFEFFC5C5C5FF262626FF101010FF111111FF898989FFD9D9
          D9FFD0D0D0FFD0D0D0FFD0D0D0FFD0D0D0FFD1D1D1FFD0D0D0FFD1D1D1FFDADA
          DAFF9B9B9BFF282828FF2C2C2CFF313131FFBCBCBCFFFEFEFEFFFFFFFF00FFFF
          FF00FFFFFF00F8F8F8FF7C7C7CFF0E0E0EFF0F0F0FFF101010FF121212FF1313
          13FF141414FF171717FF181818FF191919FF1B1B1BFF1D1D1DFF1F1F1FFF2121
          21FF232323FF252525FF262626FF292929FF2D2D2DFF2D2D2DFF747474FFF4F4
          F4FFFFFFFF00D6D6D6FF313131FF0C0C0CFF0D0D0DFF0F0F0FFF101010FF1111
          11FF121212FF141414FF161616FF171717FF191919FF1B1B1BFF1C1C1CFF1F1F
          1FFF202020FF232323FF252525FF262626FF2A2A2AFF2C2C2CFF303030FF3434
          34FF444444FFCFCFCFFFD4D4D4FF2A2A2AFF0B0B0BFF0D0D0DFF0E0E0EFF0F0F
          0FFF111111FF131313FF141414FF151515FF171717FF191919FF1B1B1BFF1C1C
          1CFF1F1F1FFF202020FF232323FF252525FF272727FF2B2B2BFF2D2D2DFF3131
          31FF363636FF444444FFCDCDCDFFFFFFFF00F8F8F8FF7B7B7BFF0D0D0DFF0E0E
          0EFF0F0F0FFF111111FF121212FF141414FF161616FF171717FF191919FF1B1B
          1BFF1C1C1CFF1E1E1EFF202020FF232323FF252525FF272727FF2A2A2AFF2F2F
          2FFF2E2E2EFF797979FFF5F5F5FFFFFFFF00FFFFFF00FFFFFF00FEFEFEFFC9C9
          C9FF282828FF0F0F0FFF111111FF898989FFE1E1E1FFD9D9D9FFD9D9D9FFD9D9
          D9FFD9D9D9FFDADADAFFDADADAFFDADADAFFE1E1E1FF9D9D9DFF282828FF2C2C
          2CFF383838FFC2C2C2FFFEFEFEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00F1F1F1FF6E6E6EFF111111FFF4F4F4FFFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAFAFAFF2525
          25FF6D6D6DFFEEEEEEFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FDFDFDFF7F7F7FFFF9F9F9FFFFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFB
          FBFF7D7D7DFFFCFCFCFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
        HeaderGlyphAlignmentHorz = taCenter
        HeaderGlyphAlignmentVert = vaBottom
        Styles.Header = dmMfgQuantities.styGrayHeader
        Width = 50
      end
      object gvMfgWOScorecardCompleteDate: TcxGridDBColumn
        Caption = 'Mfg Complete'
        DataBinding.FieldName = 'CompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AssignedValues.EditFormat = True
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Options.Sorting = False
        Width = 65
      end
      object gvMfgWOScorecardClass: TcxGridDBColumn
        DataBinding.FieldName = 'Class'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvMfgWOScorecardJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object gvMfgWOScorecardWood_Type_Final: TcxGridDBColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'Wood_Type_Final'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvMfgWOScorecardFinish_Type: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvMfgWOScorecardConstruction_Type: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'Construction_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvMfgWOScorecardCommitted_CabInstall: TcxGridDBColumn
        Caption = 'Committed Install Complete'
        DataBinding.FieldName = 'Committed_CabInstall'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvMfgWOScorecardInstallScorecardDate: TcxGridDBColumn
        Caption = 'Install Complete Date'
        DataBinding.FieldName = 'InstallScorecardDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvMfgWOScorecardwobinnum: TcxGridDBColumn
        Caption = 'Bin #'
        DataBinding.FieldName = 'wobinnum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object gvMfgWOScorecardCabInstall_Complete: TcxGridDBColumn
        Caption = 'Install Complete 100%'
        DataBinding.FieldName = 'CabInstall_Complete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvMfgWOScorecardComplete: TcxGridDBColumn
        Caption = 'Complete 100%'
        DataBinding.FieldName = 'Complete'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvMfgWOScorecardMfgPercent: TcxGridDBColumn
        Caption = 'WO % Complete'
        DataBinding.FieldName = 'MfgPercent'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvMfgWOScorecardwoPartsComment: TcxGridDBColumn
        Caption = 'Parts Comments'
        DataBinding.FieldName = 'woPartsComment'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvMfgWOScorecardLoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvMfgWOScorecardLoggedInDate: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object gvMfgWOScorecardMfg_Missing_Count: TcxGridDBColumn
        Caption = 'WO # of Items'
        DataBinding.FieldName = 'Mfg_Missing_Count'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object gvMfgWOScorecardMfg_Missing: TcxGridDBColumn
        Caption = 'WO Missing Item Description'
        DataBinding.FieldName = 'Mfg_Missing'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvMfgWOScorecardMfg_Reason: TcxGridDBColumn
        Caption = 'WO Missed Reason'
        DataBinding.FieldName = 'Mfg_Reason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvMfgWOScorecardMissing_Dept: TcxGridDBColumn
        Caption = 'WO Missed: Dept'
        DataBinding.FieldName = 'Missing_Dept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvMfgWOScorecardMissing_Process: TcxGridDBColumn
        Caption = 'WO Missed: Process'
        DataBinding.FieldName = 'Missing_Process'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
    end
    object gvScorecardDetails: TcxGridDBTableView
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
      DataController.DataSource = dmMfgQuantities.dsWoParts
      DataController.DetailKeyFieldNames = 'JobID'
      DataController.KeyFieldNames = 'ID'
      DataController.MasterKeyFieldNames = 'JobID'
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Appending = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmMfgQuantities.styOdder
      object gvScorecardDetailsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvScorecardDetailsJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvScorecardDetailswonum: TcxGridDBColumn
        Caption = 'Wo #'
        DataBinding.FieldName = 'wonum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvScorecardDetailsQuantity: TcxGridDBColumn
        Caption = 'Qty'
        DataBinding.FieldName = 'Quantity'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object gvScorecardDetailsParts: TcxGridDBColumn
        DataBinding.FieldName = 'Parts'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object gvScorecardDetailsWood_Type: TcxGridDBColumn
        Caption = 'Wood Type'
        DataBinding.FieldName = 'Wood_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvScorecardDetailsFinish_Type: TcxGridDBColumn
        Caption = 'Finish Type'
        DataBinding.FieldName = 'Finish_Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvScorecardDetailsFinish_Color: TcxGridDBColumn
        Caption = 'Finish Color'
        DataBinding.FieldName = 'Finish_Color'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvScorecardDetailsMfgDate: TcxGridDBColumn
        Caption = 'Mfg Complete Date'
        DataBinding.FieldName = 'MfgDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvScorecardDetailsLoggedInDate_Mfg: TcxGridDBColumn
        Caption = 'Mfg Logged In Date'
        DataBinding.FieldName = 'LoggedInDate_Mfg'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvScorecardDetailsLoggedInBy_Mfg: TcxGridDBColumn
        Caption = 'Mfg Logged In By'
        DataBinding.FieldName = 'LoggedInBy_Mfg'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvScorecardDetailsLastUpdateDate_Mfg: TcxGridDBColumn
        Caption = 'Mfg Last Update Date'
        DataBinding.FieldName = 'LastUpdateDate_Mfg'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvScorecardDetailsLastUpdateBy_Mfg: TcxGridDBColumn
        Caption = 'Mfg Last Update By'
        DataBinding.FieldName = 'LastUpdateBy_Mfg'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvScorecardDetailsMfgNotes: TcxGridDBColumn
        Caption = 'Mfg Notes'
        DataBinding.FieldName = 'MfgNotes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvScorecardDetailsFinishDate: TcxGridDBColumn
        Caption = 'Finish Complete Date'
        DataBinding.FieldName = 'FinishDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvScorecardDetailsLoggedInDate_Fin: TcxGridDBColumn
        Caption = 'Finish Logged In Date'
        DataBinding.FieldName = 'LoggedInDate_Fin'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvScorecardDetailsLoggedInBy_Fin: TcxGridDBColumn
        Caption = 'Finish Logged In By'
        DataBinding.FieldName = 'LoggedInBy_Fin'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvScorecardDetailsLastUpdateDate_Fin: TcxGridDBColumn
        Caption = 'Finish Last Update Date'
        DataBinding.FieldName = 'LastUpdateDate_Fin'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvScorecardDetailsLastUpdateBy_Fin: TcxGridDBColumn
        Caption = 'Finish Last Update By'
        DataBinding.FieldName = 'LastUpdateBy_Fin'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvScorecardDetailsFinishNotes: TcxGridDBColumn
        Caption = 'Finish Notes'
        DataBinding.FieldName = 'FinishNotes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvScorecardDetailsQADate: TcxGridDBColumn
        Caption = 'QA Complete Date'
        DataBinding.FieldName = 'QADate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gvMfgWOScorecard
      object cxGrid1Level2: TcxGridLevel
        GridView = gvScorecardDetails
      end
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 1505
    Height = 41
    Align = alTop
    TabOrder = 3
    ExplicitLeft = 168
    ExplicitTop = 32
    ExplicitWidth = 185
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 368
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmMfgQuantities.imgList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object PCTRefreshButton1: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'PCTRefreshButton1'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = cxGrid1
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 49
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = cxGrid1
      end
      object ToolButton3: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 98
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 139
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 180
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton2: TToolButton
        Left = 221
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 229
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = cxGrid1
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 270
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = cxGrid1
      end
      object ToolButton4: TToolButton
        Left = 311
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnDateRange: TToolButton
        Left = 319
        Top = 0
        Hint = 'Select a specified date range'
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
        OnClick = btnDateRangeClick
      end
      object ToolButton5: TToolButton
        Left = 360
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 11
        Style = tbsSeparator
      end
    end
    object lblDateRange: TcxLabel
      Left = 369
      Top = 1
      Align = alLeft
      AutoSize = False
      Caption = 'Start Date: 1/1/2007 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Height = 39
      Width = 144
      AnchorX = 441
      AnchorY = 21
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 778
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 872
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 704
    Top = 10
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 648
    Top = 10
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = cxGrid1
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Workorder Scorecard')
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
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 846
    Top = 6
  end
end
