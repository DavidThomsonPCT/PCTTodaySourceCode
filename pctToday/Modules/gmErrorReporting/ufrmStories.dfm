inherited frmStories: TfrmStories
  Left = 2006
  Top = 2
  Caption = 'Building Awareness'
  ClientHeight = 995
  ClientWidth = 1270
  WindowState = wsMaximized
  ExplicitWidth = 1288
  ExplicitHeight = 1036
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 976
    Width = 1270
    ExplicitTop = 976
    ExplicitWidth = 1270
  end
  object tlbrButtons: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1270
    Height = 38
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'tlbrButtons'
    DrawingStyle = dsGradient
    Images = dmErrors.imgLstButtonGlyphs
    TabOrder = 1
    object btnRefresh: TPCTRefreshButton
      Left = 0
      Top = 0
      Hint = 'Refresh Grid'
      Caption = 'btnRefresh'
      ImageIndex = 1
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid
    end
    object btnReset: TPCTResetGrid
      Left = 39
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'btnReset'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid
    end
    object Separator1: TToolButton
      Left = 78
      Top = 0
      Width = 8
      Caption = 'Separator1'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object btnPrint: TPCTPrint
      Left = 86
      Top = 0
      Hint = 'Print'
      Caption = 'btnPrint'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      dxPrinter = PCTSecurePrinter
    end
    object btnPrintPreview: TPCTPrintPreview
      Left = 125
      Top = 0
      Hint = 'Print Preview'
      Caption = 'btnPrintPreview'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      dxPrinter = PCTSecurePrinter
    end
    object btnPageSetup: TPCTPageSetup
      Left = 164
      Top = 0
      Hint = 'Page Setup'
      Caption = 'btnPageSetup'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
      dxPrinter = PCTSecurePrinter
    end
    object Separator2: TToolButton
      Left = 203
      Top = 0
      Width = 8
      Caption = 'Separator2'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object btnCollapseAll: TPCTCollapseAll
      Left = 211
      Top = 0
      Hint = 'Collapse All Groups'
      Caption = 'btnCollapseAll'
      ImageIndex = 7
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid
    end
    object btnExpandAll: TPCTExpandAll
      Left = 250
      Top = 0
      Hint = 'Expand All Groups'
      Caption = 'btnExpandAll'
      ImageIndex = 8
      ParentShowHint = False
      ShowHint = True
      GridLink = cxGrid
    end
    object ToolButton1: TToolButton
      Left = 289
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      ImageIndex = 13
      Style = tbsSeparator
    end
    object btnExport: TToolButton
      Left = 297
      Top = 0
      Hint = 'Save Grid to Excel'
      Caption = 'Export'
      ImageIndex = 12
      OnClick = btnExportClick
    end
  end
  object cxGrid: TcxGrid [2]
    Left = 0
    Top = 38
    Width = 1270
    Height = 938
    Align = alClient
    TabOrder = 2
    LookAndFeel.ScrollbarMode = sbmClassic
    object gvErrorList: TcxGridDBTableView
      OnDblClick = gvErrorListDblClick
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
      OnEditing = gvErrorListEditing
      DataController.DataSource = dmErrors.dsCauseErrList
      DataController.KeyFieldNames = 'ErrorID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = gvErrorListErrorID
        end
        item
          Format = '$,0;(1$,0)'
          Kind = skSum
          Position = spFooter
          Column = gvErrorListErrorCost
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = gvErrorListErrorID
        end
        item
          Format = '$,0;(1$,0)'
          Kind = skSum
          Column = gvErrorListErrorCost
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
      Preview.Visible = True
      Styles.ContentOdd = dmErrors.styOddRow
      OnCustomDrawColumnHeader = gvErrorListCustomDrawColumnHeader
      object gvErrorListErrorID: TcxGridDBColumn
        Caption = 'Error #'
        DataBinding.FieldName = 'ErrorID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object gvErrorListJobnum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'Jobnum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvErrorListPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvErrorListWonum: TcxGridDBColumn
        Caption = 'WO #'
        DataBinding.FieldName = 'Wonum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object gvErrorListwoRegion: TcxGridDBColumn
        Caption = 'Install Super. Team'
        DataBinding.FieldName = 'woRegion'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 40
      end
      object gvErrorListMainDept: TcxGridDBColumn
        Caption = 'Main Department'
        DataBinding.FieldName = 'MainDept'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'DeptID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListSource = dmErrors.dsErrorDepartment
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvErrorListMainItem: TcxGridDBColumn
        Caption = 'Main Item'
        DataBinding.FieldName = 'MainItem'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ItemID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListSource = dmErrors.dsErrorItems
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 99
      end
      object gvErrorListSubDept: TcxGridDBColumn
        Caption = 'Sub Department'
        DataBinding.FieldName = 'SubDept'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'SubDeptID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListSource = dmErrors.dsSubDepts
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvErrorListSpecificItem: TcxGridDBColumn
        Caption = 'Specific Item'
        DataBinding.FieldName = 'SpecificItem'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'SpecificItemID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListSource = dmErrors.dsSpecificItem
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object gvErrorListMainError: TcxGridDBColumn
        Caption = 'Main Error'
        DataBinding.FieldName = 'MainError'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'MainErrorID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListSource = dmErrors.dsMainError
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvErrorListErrorCost: TcxGridDBColumn
        Caption = 'Error Cost'
        DataBinding.FieldName = 'ErrorCost'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvErrorListErrorComments: TcxGridDBColumn
        Caption = 'Error Comments'
        DataBinding.FieldName = 'ErrorComments'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvErrorListActionTaken: TcxGridDBColumn
        Caption = 'Action Taken'
        DataBinding.FieldName = 'ActionTaken'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object gvErrorListTheStoryComments: TcxGridDBColumn
        Caption = 'The Story'
        DataBinding.FieldName = 'TheStoryComments'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Options.Filtering = False
        Options.Sorting = False
        Width = 360
      end
      object gvErrorListCauseOfError: TcxGridDBColumn
        Caption = 'Common Cause'
        DataBinding.FieldName = 'CauseOfError'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'CauseID'
        Properties.ListColumns = <
          item
            FieldName = 'Title'
          end>
        Properties.ListSource = dmErrors.dsErrorCauses
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object gvErrorListEmployeeID: TcxGridDBColumn
        Caption = 'Employee'
        DataBinding.FieldName = 'EmployeeID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmErrors.dsEmployees
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object gvErrorListIndividualSuggestion: TcxGridDBColumn
        Caption = 'Individuals Suggestion'
        DataBinding.FieldName = 'IndividualSuggestion'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object gvErrorListTeamSuggestion: TcxGridDBColumn
        Caption = 'Team Suggestion'
        DataBinding.FieldName = 'TeamSuggestion'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object gvErrorListDateErrorOccurred: TcxGridDBColumn
        Caption = 'Date Error Occurred'
        DataBinding.FieldName = 'DateErrorOccurred'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object gvErrorListIndivInformedDate: TcxGridDBColumn
        Caption = 'Individual Informed Date'
        DataBinding.FieldName = 'IndividualInformDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.ShowTime = False
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
    end
    object Level1: TcxGridLevel
      GridView = gvErrorList
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 454
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 504
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 610
  end
  object PCTSecurePrinter: TdxComponentPrinter
    CurrentLink = PCTSecurePrinterLink1
    Version = 0
    Left = 557
    Top = 2
    PixelsPerInch = 96
    object PCTSecurePrinterLink1: TdxGridReportLink
      Active = True
      Component = cxGrid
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
      ReportDocument.CreationDate = 44705.472365787030000000
      ReportTitle.Text = 'Errorlist for Cause'
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object PCTSecureGridPopUp: TcxGridPopupMenu
    Grid = cxGrid
    PopupMenus = <>
    Left = 647
    Top = 2
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 728
    Top = 6
  end
end
