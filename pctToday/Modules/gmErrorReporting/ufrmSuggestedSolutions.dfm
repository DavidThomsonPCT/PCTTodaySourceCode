inherited frmSuggestedSolutions: TfrmSuggestedSolutions
  Left = 2056
  Top = 10
  Caption = 'Suggested Solutions'
  ClientHeight = 999
  ClientWidth = 1274
  WindowState = wsMaximized
  ExplicitWidth = 1292
  ExplicitHeight = 1040
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 980
    Width = 1274
    ExplicitTop = 980
    ExplicitWidth = 1274
  end
  object tlbrButtons: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1274
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 44
    Caption = 'tlbrButtons'
    Color = clBtnFace
    DrawingStyle = dsGradient
    HotTrackColor = clBtnFace
    Images = dmErrors.imgLstButtonGlyphs
    ParentColor = False
    TabOrder = 1
    object btnRefresh: TPCTRefreshButton
      Left = 0
      Top = 0
      Hint = 'Refresh Grid'
      Caption = 'btnRefresh'
      ImageIndex = 1
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
    object btnReset: TPCTResetGrid
      Left = 44
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'btnReset'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
    object Separator1: TToolButton
      Left = 88
      Top = 0
      Width = 8
      Caption = 'Separator1'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object btnPrint: TPCTPrint
      Left = 96
      Top = 0
      Hint = 'Print'
      Caption = 'btnPrint'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      dxPrinter = PCTSecurePrinter
    end
    object btnPrintPreview: TPCTPrintPreview
      Left = 140
      Top = 0
      Hint = 'Print Preview'
      Caption = 'btnPrintPreview'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      dxPrinter = PCTSecurePrinter
    end
    object btnPageSetup: TPCTPageSetup
      Left = 184
      Top = 0
      Hint = 'Page Setup'
      Caption = 'btnPageSetup'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
      dxPrinter = PCTSecurePrinter
    end
    object Separator2: TToolButton
      Left = 228
      Top = 0
      Width = 8
      Caption = 'Separator2'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object btnCollapseAll: TPCTCollapseAll
      Left = 236
      Top = 0
      Hint = 'Collapse All Groups'
      Caption = 'btnCollapseAll'
      ImageIndex = 7
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
    object btnExpandAll: TPCTExpandAll
      Left = 280
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'btnExpandAll'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid1
    end
  end
  object cxGrid1: TcxGrid [2]
    Left = 0
    Top = 39
    Width = 1274
    Height = 941
    Align = alClient
    TabOrder = 2
    LookAndFeel.ScrollbarMode = sbmClassic
    object gvSuggSolutions: TcxGridDBTableView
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
      OnEditing = gvSuggSolutionsEditing
      DataController.DataSource = dmErrors.dsCauseSugSol
      DataController.KeyFieldNames = 'SuggestionID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = gvSuggSolutionsErrorID
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          Column = gvSuggSolutionsErrorID
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmErrors.styOddRow
      OnCustomDrawColumnHeader = gvSuggSolutionsCustomDrawColumnHeader
      object gvSuggSolutionsSuggestionID: TcxGridDBColumn
        Caption = 'Suggestion ID'
        DataBinding.FieldName = 'SuggestionID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvSuggSolutionsErrorID: TcxGridDBColumn
        Caption = 'Error #'
        DataBinding.FieldName = 'ErrorID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object gvSuggSolutionsMainDept: TcxGridDBColumn
        Caption = 'Department'
        DataBinding.FieldName = 'MainDept'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'DeptID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListSource = dmErrors.dsErrorDepartment
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 74
      end
      object gvSuggSolutionsSubDept: TcxGridDBColumn
        Caption = 'Sub-Department'
        DataBinding.FieldName = 'SubDept'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'SubDeptID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListSource = dmErrors.dsSubDepts
        HeaderAlignmentHorz = taCenter
        Width = 112
      end
      object gvSuggSolutionsMainItem: TcxGridDBColumn
        Caption = 'Main Item'
        DataBinding.FieldName = 'MainItem'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvSuggSolutionsSpecificItem: TcxGridDBColumn
        Caption = 'Specific Item'
        DataBinding.FieldName = 'SpecificItem'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvSuggSolutionsErrorComments: TcxGridDBColumn
        Caption = 'Error Comments'
        DataBinding.FieldName = 'ErrorComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 222
      end
      object gvSuggSolutionsActionTaken: TcxGridDBColumn
        Caption = 'Action Taken'
        DataBinding.FieldName = 'ActionTaken'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 191
      end
      object gvSuggSolutionsTheStoryComments: TcxGridDBColumn
        Caption = 'The Story Comments'
        DataBinding.FieldName = 'TheStoryComments'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 308
      end
      object gvSuggSolutionsSolutionComments: TcxGridDBColumn
        Caption = 'Solution Comments'
        DataBinding.FieldName = 'SolutionComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 230
      end
      object gvSuggSolutionsDateSuggested: TcxGridDBColumn
        Caption = 'Date Suggested'
        DataBinding.FieldName = 'DateSuggested'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvSuggSolutionsSuggestedBy: TcxGridDBColumn
        Caption = 'Suggested By'
        DataBinding.FieldName = 'SuggestedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvSuggSolutionsCauseOfError: TcxGridDBColumn
        Caption = 'Common Cause'
        DataBinding.FieldName = 'CauseOfError'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'CauseID'
        Properties.ListColumns = <
          item
            FieldName = 'Title'
          end>
        Properties.ListSource = dmErrors.dsErrorCauses
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 117
      end
      object gvSuggSolutionsLastChangeBy: TcxGridDBColumn
        Caption = 'Last Change By'
        DataBinding.FieldName = 'LastChangeBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvSuggSolutionsLastChangeDate: TcxGridDBColumn
        Caption = 'Last Change Date'
        DataBinding.FieldName = 'LastChangeDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object Level1: TcxGridLevel
      GridView = gvSuggSolutions
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 436
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 510
    Top = 65532
  end
  inherited tmrCheckUpdate: TTimer
    Left = 678
    Top = 4
  end
  object PCTSecurePrinter: TdxComponentPrinter
    CurrentLink = PCTSecurePrinterLink2
    Version = 0
    Left = 585
    Top = 4
    PixelsPerInch = 96
    object PCTSecurePrinterLink1: TdxGridReportLink
      Component = cxGrid1
      PrinterPage.DMPaper = 5
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 14000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 39917.334304375000000000
      ReportTitle.Text = 'Suggested Solutions Report'
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
    object PCTSecurePrinterLink2: TdxCompositionReportLink
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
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
      ReportDocument.IsCaptionAssigned = True
      Items = <
        item
          BuiltInCompositionItem = True
        end>
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object PCTSecureGridPopUp: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 789
    Top = 2
  end
end
