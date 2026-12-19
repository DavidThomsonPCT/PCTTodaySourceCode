inherited frmCustomerSurvey: TfrmCustomerSurvey
  Left = 24
  Top = 119
  Caption = 'Custom Sales Goals Report'
  ClientHeight = 838
  ClientWidth = 1840
  Menu = MainMenu1
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1858
  ExplicitHeight = 899
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 819
    Width = 1840
    ExplicitTop = 819
    ExplicitWidth = 1840
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1840
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 360
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Images = dmCustomSalesGoalReport.imgList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 8
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 49
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 90
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 131
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
    end
  end
  object cxPageControl1: TcxPageControl [2]
    Left = 0
    Top = 41
    Width = 1840
    Height = 778
    Align = alClient
    TabOrder = 2
    Properties.ActivePage = tsFinalized
    Properties.CustomButtons.Buttons = <>
    ClientRectBottom = 774
    ClientRectLeft = 4
    ClientRectRight = 1836
    ClientRectTop = 24
    object tsFinalized: TcxTabSheet
      Caption = 'Finalized'
      ImageIndex = 0
      object JvCaptionPanel1: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 1832
        Height = 430
        Align = alTop
        Buttons = []
        Caption = 'Cabinets'
        CaptionColor = clSkyBlue
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        object lbCurrentYearFinalized: TLabel
          Left = 14
          Top = 18
          Width = 48
          Height = 23
          Caption = '2023'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -19
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbLastYearFinalized: TLabel
          Left = 14
          Top = 146
          Width = 40
          Height = 23
          Caption = '2022'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -19
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbTwoYearsFinalized: TLabel
          Left = 14
          Top = 283
          Width = 40
          Height = 23
          Caption = '2021'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -19
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object grdCurrentFinalized: TcxGrid
          Left = 7
          Top = 42
          Width = 1426
          Height = 92
          TabOrder = 0
          object tvCurrentFinalized: TcxGridDBTableView
            OnEditing = btvCurrentOverallEditing
            DataController.DataSource = dsCurrentYearFinalized
            OptionsBehavior.CellHints = True
            OptionsCustomize.ColumnMoving = False
            OptionsView.GroupByBox = False
            Styles.ContentOdd = dmCustomSalesGoalReport.styOddRow
            object tvCurrentFinalizedLoginYear: TcxGridDBColumn
              Caption = 'Login Year'
              DataBinding.FieldName = 'LoginYear'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvCurrentFinalizedBidSoldFinal: TcxGridDBColumn
              DataBinding.FieldName = 'BidSoldFinal'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 115
              IsCaptionAssigned = True
            end
            object tvCurrentFinalizedJan: TcxGridDBColumn
              Caption = 'January'
              DataBinding.FieldName = 'Jan'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvCurrentFinalizedFeb: TcxGridDBColumn
              Caption = 'February'
              DataBinding.FieldName = 'Feb'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvCurrentFinalizedMar: TcxGridDBColumn
              Caption = 'March'
              DataBinding.FieldName = 'Mar'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvCurrentFinalizedApr: TcxGridDBColumn
              Caption = 'April'
              DataBinding.FieldName = 'Apr'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvCurrentFinalizedMay: TcxGridDBColumn
              DataBinding.FieldName = 'May'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvCurrentFinalizedJun: TcxGridDBColumn
              Caption = 'June'
              DataBinding.FieldName = 'Jun'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvCurrentFinalizedJul: TcxGridDBColumn
              Caption = 'July'
              DataBinding.FieldName = 'Jul'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvCurrentFinalizedAug: TcxGridDBColumn
              Caption = 'August'
              DataBinding.FieldName = 'Aug'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvCurrentFinalizedSep: TcxGridDBColumn
              Caption = 'September'
              DataBinding.FieldName = 'Sep'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvCurrentFinalizedOct: TcxGridDBColumn
              Caption = 'October'
              DataBinding.FieldName = 'Oct'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvCurrentFinalizedNov: TcxGridDBColumn
              Caption = 'November'
              DataBinding.FieldName = 'Nov'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvCurrentFinalizedDec: TcxGridDBColumn
              Caption = 'December'
              DataBinding.FieldName = 'Dec'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object tvCurrentFinalizedTotalAmount: TcxGridDBColumn
              Caption = 'Total'
              DataBinding.FieldName = 'TotalAmount'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
          end
          object lvCurrentFinalized: TcxGridLevel
            GridView = tvCurrentFinalized
          end
        end
        object grdLastYearFinalized: TcxGrid
          Left = 7
          Top = 175
          Width = 1426
          Height = 45
          TabOrder = 1
          object tvLastYearFinalized: TcxGridDBTableView
            OnEditing = btvCurrentOverallEditing
            DataController.DataSource = dsLastYearFinalized
            OptionsBehavior.CellHints = True
            OptionsCustomize.ColumnMoving = False
            OptionsView.GroupByBox = False
            Styles.ContentOdd = dmCustomSalesGoalReport.styOddRow
            object cxGridDBColumn1: TcxGridDBColumn
              Caption = 'Login Year'
              DataBinding.FieldName = 'LoginYear'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object cxGridDBColumn2: TcxGridDBColumn
              DataBinding.FieldName = 'BidSoldFinal'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 115
              IsCaptionAssigned = True
            end
            object cxGridDBColumn3: TcxGridDBColumn
              Caption = 'January'
              DataBinding.FieldName = 'Jan'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn4: TcxGridDBColumn
              Caption = 'February'
              DataBinding.FieldName = 'Feb'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn5: TcxGridDBColumn
              Caption = 'March'
              DataBinding.FieldName = 'Mar'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn6: TcxGridDBColumn
              Caption = 'April'
              DataBinding.FieldName = 'Apr'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn7: TcxGridDBColumn
              DataBinding.FieldName = 'May'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn8: TcxGridDBColumn
              Caption = 'June'
              DataBinding.FieldName = 'Jun'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn9: TcxGridDBColumn
              Caption = 'July'
              DataBinding.FieldName = 'Jul'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn10: TcxGridDBColumn
              Caption = 'August'
              DataBinding.FieldName = 'Aug'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn11: TcxGridDBColumn
              Caption = 'September'
              DataBinding.FieldName = 'Sep'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn12: TcxGridDBColumn
              Caption = 'October'
              DataBinding.FieldName = 'Oct'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn13: TcxGridDBColumn
              Caption = 'November'
              DataBinding.FieldName = 'Nov'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn14: TcxGridDBColumn
              Caption = 'December'
              DataBinding.FieldName = 'Dec'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn15: TcxGridDBColumn
              Caption = 'Total'
              DataBinding.FieldName = 'TotalGoal'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
          end
          object lvLastYearFinalized: TcxGridLevel
            GridView = tvLastYearFinalized
          end
        end
        object grdTwoYearsFinalized: TcxGrid
          Left = 7
          Top = 312
          Width = 1426
          Height = 50
          TabOrder = 2
          object tvTwoYearsFinalized: TcxGridDBTableView
            OnEditing = btvCurrentOverallEditing
            DataController.DataSource = dsTwoYearsFinalized
            OptionsBehavior.CellHints = True
            OptionsCustomize.ColumnMoving = False
            OptionsView.GroupByBox = False
            Styles.ContentOdd = dmCustomSalesGoalReport.styOddRow
            object cxGridDBColumn16: TcxGridDBColumn
              Caption = 'Login Year'
              DataBinding.FieldName = 'LoginYear'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object cxGridDBColumn17: TcxGridDBColumn
              DataBinding.FieldName = 'BidSoldFinal'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 115
              IsCaptionAssigned = True
            end
            object cxGridDBColumn18: TcxGridDBColumn
              Caption = 'January'
              DataBinding.FieldName = 'Jan'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn19: TcxGridDBColumn
              Caption = 'February'
              DataBinding.FieldName = 'Feb'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn20: TcxGridDBColumn
              Caption = 'March'
              DataBinding.FieldName = 'Mar'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn21: TcxGridDBColumn
              Caption = 'April'
              DataBinding.FieldName = 'Apr'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn22: TcxGridDBColumn
              DataBinding.FieldName = 'May'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn23: TcxGridDBColumn
              Caption = 'June'
              DataBinding.FieldName = 'Jun'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn24: TcxGridDBColumn
              Caption = 'July'
              DataBinding.FieldName = 'Jul'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn25: TcxGridDBColumn
              Caption = 'August'
              DataBinding.FieldName = 'Aug'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn26: TcxGridDBColumn
              Caption = 'September'
              DataBinding.FieldName = 'Sep'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn27: TcxGridDBColumn
              Caption = 'October'
              DataBinding.FieldName = 'Oct'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn28: TcxGridDBColumn
              Caption = 'November'
              DataBinding.FieldName = 'Nov'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn29: TcxGridDBColumn
              Caption = 'December'
              DataBinding.FieldName = 'Dec'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn30: TcxGridDBColumn
              Caption = 'Total'
              DataBinding.FieldName = 'TotalGoal'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
          end
          object lvTwoYearsFinalized: TcxGridLevel
            GridView = tvTwoYearsFinalized
          end
        end
      end
      object JvCaptionPanel2: TJvCaptionPanel
        Left = 0
        Top = 430
        Width = 1832
        Height = 259
        Align = alTop
        Buttons = []
        Caption = 'Appliances'
        CaptionColor = clMoneyGreen
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 1
        object lbAppliancesCurrentYearFinalized: TLabel
          Left = 14
          Top = 20
          Width = 48
          Height = 23
          Caption = '2023'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -19
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbAppliancesLastYearFinalized: TLabel
          Left = 14
          Top = 129
          Width = 40
          Height = 23
          Caption = '2022'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -19
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object grdAppliancesFinalized: TcxGrid
          Left = 7
          Top = 44
          Width = 1426
          Height = 79
          TabOrder = 0
          object tvAppliancesFinalized: TcxGridDBTableView
            OnEditing = btvCurrentOverallEditing
            DataController.DataSource = dsAppliancesFinalized
            OptionsBehavior.CellHints = True
            OptionsCustomize.ColumnMoving = False
            OptionsView.GroupByBox = False
            Styles.ContentOdd = dmCustomSalesGoalReport.styOddRow
            object cxGridDBColumn31: TcxGridDBColumn
              Caption = 'Login Year'
              DataBinding.FieldName = 'LoginYear'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object cxGridDBColumn32: TcxGridDBColumn
              DataBinding.FieldName = 'BidSoldFinal'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 115
              IsCaptionAssigned = True
            end
            object cxGridDBColumn33: TcxGridDBColumn
              Caption = 'January'
              DataBinding.FieldName = 'Jan'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn34: TcxGridDBColumn
              Caption = 'February'
              DataBinding.FieldName = 'Feb'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn35: TcxGridDBColumn
              Caption = 'March'
              DataBinding.FieldName = 'Mar'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn36: TcxGridDBColumn
              Caption = 'April'
              DataBinding.FieldName = 'Apr'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn37: TcxGridDBColumn
              DataBinding.FieldName = 'May'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn38: TcxGridDBColumn
              Caption = 'June'
              DataBinding.FieldName = 'Jun'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn39: TcxGridDBColumn
              Caption = 'July'
              DataBinding.FieldName = 'Jul'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn40: TcxGridDBColumn
              Caption = 'August'
              DataBinding.FieldName = 'Aug'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn41: TcxGridDBColumn
              Caption = 'September'
              DataBinding.FieldName = 'Sep'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn42: TcxGridDBColumn
              Caption = 'October'
              DataBinding.FieldName = 'Oct'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn43: TcxGridDBColumn
              Caption = 'November'
              DataBinding.FieldName = 'Nov'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn44: TcxGridDBColumn
              Caption = 'December'
              DataBinding.FieldName = 'Dec'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn45: TcxGridDBColumn
              Caption = 'Total'
              DataBinding.FieldName = 'TotalAmount'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
          end
          object lvAppliancesFinalized: TcxGridLevel
            GridView = tvAppliancesFinalized
          end
        end
        object grdAppliancesFinalizedLastYear: TcxGrid
          Left = 7
          Top = 158
          Width = 1426
          Height = 79
          TabOrder = 1
          object tvAppliancesFinalizedLastYear: TcxGridDBTableView
            OnEditing = btvCurrentOverallEditing
            DataController.DataSource = dsAppliancesFinalizedLastYear
            OptionsBehavior.CellHints = True
            OptionsCustomize.ColumnMoving = False
            OptionsView.GroupByBox = False
            Styles.ContentOdd = dmCustomSalesGoalReport.styOddRow
            object cxGridDBColumn61: TcxGridDBColumn
              Caption = 'Login Year'
              DataBinding.FieldName = 'LoginYear'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object cxGridDBColumn62: TcxGridDBColumn
              DataBinding.FieldName = 'BidSoldFinal'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 115
              IsCaptionAssigned = True
            end
            object cxGridDBColumn63: TcxGridDBColumn
              Caption = 'January'
              DataBinding.FieldName = 'Jan'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn64: TcxGridDBColumn
              Caption = 'February'
              DataBinding.FieldName = 'Feb'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn65: TcxGridDBColumn
              Caption = 'March'
              DataBinding.FieldName = 'Mar'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn66: TcxGridDBColumn
              Caption = 'April'
              DataBinding.FieldName = 'Apr'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn67: TcxGridDBColumn
              DataBinding.FieldName = 'May'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn68: TcxGridDBColumn
              Caption = 'June'
              DataBinding.FieldName = 'Jun'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn69: TcxGridDBColumn
              Caption = 'July'
              DataBinding.FieldName = 'Jul'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn70: TcxGridDBColumn
              Caption = 'August'
              DataBinding.FieldName = 'Aug'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn71: TcxGridDBColumn
              Caption = 'September'
              DataBinding.FieldName = 'Sep'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn72: TcxGridDBColumn
              Caption = 'October'
              DataBinding.FieldName = 'Oct'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn73: TcxGridDBColumn
              Caption = 'November'
              DataBinding.FieldName = 'Nov'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn74: TcxGridDBColumn
              Caption = 'December'
              DataBinding.FieldName = 'Dec'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn75: TcxGridDBColumn
              Caption = 'Total'
              DataBinding.FieldName = 'TotalAmount'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
          end
          object lvAppliancesFinalizedLastYear: TcxGridLevel
            GridView = tvAppliancesFinalizedLastYear
          end
        end
      end
      object JvCaptionPanel3: TJvCaptionPanel
        Left = 0
        Top = 689
        Width = 1832
        Height = 160
        Align = alTop
        Buttons = []
        Caption = 'Solid Surface'
        CaptionColor = clYellow
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 2
        Visible = False
        object lbCounterFloorFinalized: TLabel
          Left = 14
          Top = 20
          Width = 48
          Height = 23
          Caption = '2023'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -19
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object grdCounterFloorFinalized: TcxGrid
          Left = 7
          Top = 44
          Width = 1426
          Height = 79
          TabOrder = 0
          object tvCounterFloorFinalized: TcxGridDBTableView
            OnEditing = btvCurrentOverallEditing
            DataController.DataSource = dsCounterFloorFinalized
            OptionsBehavior.CellHints = True
            OptionsCustomize.ColumnMoving = False
            OptionsView.GroupByBox = False
            Styles.ContentOdd = dmCustomSalesGoalReport.styOddRow
            object cxGridDBColumn46: TcxGridDBColumn
              Caption = 'Login Year'
              DataBinding.FieldName = 'LoginYear'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object cxGridDBColumn47: TcxGridDBColumn
              DataBinding.FieldName = 'BidSoldFinal'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 115
              IsCaptionAssigned = True
            end
            object cxGridDBColumn48: TcxGridDBColumn
              Caption = 'January'
              DataBinding.FieldName = 'Jan'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn49: TcxGridDBColumn
              Caption = 'February'
              DataBinding.FieldName = 'Feb'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn50: TcxGridDBColumn
              Caption = 'March'
              DataBinding.FieldName = 'Mar'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn51: TcxGridDBColumn
              Caption = 'April'
              DataBinding.FieldName = 'Apr'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn52: TcxGridDBColumn
              DataBinding.FieldName = 'May'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn53: TcxGridDBColumn
              Caption = 'June'
              DataBinding.FieldName = 'Jun'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn54: TcxGridDBColumn
              Caption = 'July'
              DataBinding.FieldName = 'Jul'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn55: TcxGridDBColumn
              Caption = 'August'
              DataBinding.FieldName = 'Aug'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn56: TcxGridDBColumn
              Caption = 'September'
              DataBinding.FieldName = 'Sep'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn57: TcxGridDBColumn
              Caption = 'October'
              DataBinding.FieldName = 'Oct'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn58: TcxGridDBColumn
              Caption = 'November'
              DataBinding.FieldName = 'Nov'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn59: TcxGridDBColumn
              Caption = 'December'
              DataBinding.FieldName = 'Dec'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
            object cxGridDBColumn60: TcxGridDBColumn
              Caption = 'Total'
              DataBinding.FieldName = 'TotalAmount'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taRightJustify
              HeaderAlignmentHorz = taCenter
              Width = 100
            end
          end
          object lvCounterFloorFinalized: TcxGridLevel
            GridView = tvCounterFloorFinalized
          end
        end
      end
    end
    object tsOverall: TcxTabSheet
      Caption = 'Overall'
      ImageIndex = 1
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object pnlCounterFloorOverall: TJvCaptionPanel
        Left = 0
        Top = 730
        Width = 1832
        Height = 20
        Align = alClient
        Buttons = []
        Caption = 'Solid Surface'
        CaptionColor = clYellow
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        Visible = False
        object lbCounterFloor: TLabel
          Left = 6
          Top = 20
          Width = 48
          Height = 23
          Caption = '2023'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -19
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object grdCounterFloorOverall: TcxGrid
          Left = -1
          Top = 44
          Width = 1829
          Height = 104
          TabOrder = 0
          object btvCounterFloorOverall: TcxGridDBBandedTableView
            OnEditing = btvCurrentOverallEditing
            DataController.DataSource = dsCounterFloorOverall
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
            OptionsBehavior.CellHints = True
            OptionsCustomize.ColumnMoving = False
            OptionsCustomize.BandMoving = False
            OptionsView.GroupByBox = False
            Styles.ContentOdd = dmCustomSalesGoalReport.styOddRow
            Bands = <
              item
              end
              item
                Caption = 'January'
              end
              item
                Caption = 'February'
              end
              item
                Caption = 'March'
              end
              item
                Caption = 'April'
              end
              item
                Caption = 'May'
              end
              item
                Caption = 'June'
              end
              item
                Caption = 'July'
              end
              item
                Caption = 'August'
              end
              item
                Caption = 'September'
              end
              item
                Caption = 'October'
              end
              item
                Caption = 'November'
              end
              item
                Caption = 'December'
              end
              item
                Caption = 'Total'
              end>
            object cxGridDBBandedColumn85: TcxGridDBBandedColumn
              Caption = 'Year'
              DataBinding.FieldName = 'LoginYear'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 0
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn86: TcxGridDBBandedColumn
              DataBinding.FieldName = 'BidSoldFinal'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Position.BandIndex = 0
              Position.ColIndex = 1
              Position.RowIndex = 0
              IsCaptionAssigned = True
            end
            object cxGridDBBandedColumn87: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Jan'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 1
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn88: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'JanGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 1
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn89: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Feb'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 2
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn90: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'FebGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 2
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn91: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Mar'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 3
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn92: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'MarGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 3
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn93: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Apr'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 4
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn94: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'AprGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 4
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn95: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'May'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 5
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn96: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'MayGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 5
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn97: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Jun'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 6
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn98: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'JunGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 6
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn99: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Jul'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 7
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn100: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'JulGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 7
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn101: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Aug'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 8
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn102: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'AugGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 8
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn103: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Sep'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 9
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn104: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'SepGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 9
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn105: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Oct'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 10
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn106: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'OctGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 10
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn107: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Nov'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 11
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn108: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'NovGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 11
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn109: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Dec'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 12
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn110: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'DecGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 12
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn111: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'TotalAmount'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 13
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn112: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'TotalGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 13
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
          end
          object lvCounterFloorOverall: TcxGridLevel
            GridView = btvCounterFloorOverall
          end
        end
      end
      object pnlAppliancesOverall: TJvCaptionPanel
        Left = 0
        Top = 430
        Width = 1832
        Height = 300
        Align = alTop
        Buttons = []
        Caption = 'Appliances'
        CaptionColor = clMoneyGreen
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 1
        object lbAppliancesCurrentYear: TLabel
          Left = 6
          Top = 20
          Width = 48
          Height = 23
          Caption = '2023'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -19
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbAppliancesLastYear: TLabel
          Left = 6
          Top = 154
          Width = 40
          Height = 23
          Caption = '2022'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -19
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object grdAppliancesOverall: TcxGrid
          Left = -1
          Top = 44
          Width = 1829
          Height = 104
          TabOrder = 0
          object btvAppliancesOverall: TcxGridDBBandedTableView
            OnEditing = btvCurrentOverallEditing
            DataController.DataSource = dsAppliancesOverall
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
            OptionsBehavior.CellHints = True
            OptionsCustomize.ColumnMoving = False
            OptionsCustomize.BandMoving = False
            OptionsView.GroupByBox = False
            Styles.ContentOdd = dmCustomSalesGoalReport.styOddRow
            Bands = <
              item
              end
              item
                Caption = 'January'
              end
              item
                Caption = 'February'
              end
              item
                Caption = 'March'
              end
              item
                Caption = 'April'
              end
              item
                Caption = 'May'
              end
              item
                Caption = 'June'
              end
              item
                Caption = 'July'
              end
              item
                Caption = 'August'
              end
              item
                Caption = 'September'
              end
              item
                Caption = 'October'
              end
              item
                Caption = 'November'
              end
              item
                Caption = 'December'
              end
              item
                Caption = 'Total'
              end>
            object cxGridDBBandedColumn57: TcxGridDBBandedColumn
              Caption = 'Year'
              DataBinding.FieldName = 'LoginYear'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 0
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn58: TcxGridDBBandedColumn
              DataBinding.FieldName = 'BidSoldFinal'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Position.BandIndex = 0
              Position.ColIndex = 1
              Position.RowIndex = 0
              IsCaptionAssigned = True
            end
            object cxGridDBBandedColumn59: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Jan'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 1
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn60: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'JanGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 1
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn61: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Feb'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 2
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn62: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'FebGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 2
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn63: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Mar'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 3
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn64: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'MarGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 3
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn65: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Apr'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 4
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn66: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'AprGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 4
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn67: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'May'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 5
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn68: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'MayGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 5
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn69: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Jun'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 6
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn70: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'JunGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 6
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn71: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Jul'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 7
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn72: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'JulGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 7
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn73: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Aug'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 8
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn74: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'AugGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 8
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn75: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Sep'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 9
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn76: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'SepGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 9
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn77: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Oct'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 10
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn78: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'OctGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 10
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn79: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Nov'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 11
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn80: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'NovGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 11
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn81: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Dec'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 12
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn82: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'DescGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 12
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn83: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'TotalAmount'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 13
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn84: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'TotalGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 13
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
          end
          object lvAppliancesOverall: TcxGridLevel
            GridView = btvAppliancesOverall
          end
        end
        object grdAppliancesLastYear: TcxGrid
          Left = -1
          Top = 183
          Width = 1829
          Height = 104
          TabOrder = 1
          object btvAppliancesLastYear: TcxGridDBBandedTableView
            OnEditing = btvCurrentOverallEditing
            DataController.DataSource = dsAppliancesOverallLastYear
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
            OptionsBehavior.CellHints = True
            OptionsCustomize.ColumnMoving = False
            OptionsCustomize.BandMoving = False
            OptionsView.GroupByBox = False
            Styles.ContentOdd = dmCustomSalesGoalReport.styOddRow
            Bands = <
              item
              end
              item
                Caption = 'January'
              end
              item
                Caption = 'February'
              end
              item
                Caption = 'March'
              end
              item
                Caption = 'April'
              end
              item
                Caption = 'May'
              end
              item
                Caption = 'June'
              end
              item
                Caption = 'July'
              end
              item
                Caption = 'August'
              end
              item
                Caption = 'September'
              end
              item
                Caption = 'October'
              end
              item
                Caption = 'November'
              end
              item
                Caption = 'December'
              end
              item
                Caption = 'Total'
              end>
            object cxGridDBBandedColumn113: TcxGridDBBandedColumn
              Caption = 'Year'
              DataBinding.FieldName = 'LoginYear'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 0
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn114: TcxGridDBBandedColumn
              DataBinding.FieldName = 'BidSoldFinal'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Position.BandIndex = 0
              Position.ColIndex = 1
              Position.RowIndex = 0
              IsCaptionAssigned = True
            end
            object cxGridDBBandedColumn115: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Jan'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 1
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn116: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'JanGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 1
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn117: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Feb'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 2
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn118: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'FebGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 2
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn119: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Mar'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 3
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn120: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'MarGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 3
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn121: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Apr'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 4
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn122: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'AprGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 4
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn123: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'May'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 5
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn124: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'MayGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 5
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn125: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Jun'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 6
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn126: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'JunGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 6
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn127: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Jul'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 7
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn128: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'JulGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 7
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn129: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Aug'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 8
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn130: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'AugGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 8
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn131: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Sep'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 9
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn132: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'SepGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 9
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn133: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Oct'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 10
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn134: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'OctGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 10
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn135: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Nov'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 11
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn136: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'NovGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 11
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn137: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Dec'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 12
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn138: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'DescGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 12
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn139: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'TotalAmount'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 13
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn140: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'TotalGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 13
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
          end
          object lvAppliancesLastYear: TcxGridLevel
            GridView = btvAppliancesLastYear
          end
        end
      end
      object pnlCabinetsOverall: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 1832
        Height = 430
        Align = alTop
        Buttons = []
        Caption = 'Cabinets'
        CaptionColor = clSkyBlue
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 2
        object lbCurrentYear: TLabel
          Left = 6
          Top = 18
          Width = 48
          Height = 23
          Caption = '2023'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -19
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbLastYear: TLabel
          Left = 11
          Top = 152
          Width = 40
          Height = 23
          Caption = '2022'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -19
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbTwoYears: TLabel
          Left = 14
          Top = 285
          Width = 40
          Height = 23
          Caption = '2021'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -19
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object grdCurrentOverall: TcxGrid
          Left = -1
          Top = 42
          Width = 1829
          Height = 104
          TabOrder = 0
          object btvCurrentOverall: TcxGridDBBandedTableView
            OnEditing = btvCurrentOverallEditing
            DataController.DataSource = dsCurrentYearOverall
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
            OptionsBehavior.CellHints = True
            OptionsCustomize.ColumnMoving = False
            OptionsCustomize.BandMoving = False
            OptionsView.GroupByBox = False
            Styles.ContentOdd = dmCustomSalesGoalReport.styOddRow
            Bands = <
              item
              end
              item
                Caption = 'January'
              end
              item
                Caption = 'February'
              end
              item
                Caption = 'March'
              end
              item
                Caption = 'April'
              end
              item
                Caption = 'May'
              end
              item
                Caption = 'June'
              end
              item
                Caption = 'July'
              end
              item
                Caption = 'August'
              end
              item
                Caption = 'September'
              end
              item
                Caption = 'October'
              end
              item
                Caption = 'November'
              end
              item
                Caption = 'December'
              end
              item
                Caption = 'Total'
              end>
            object btvCurrentOverallLoginYear: TcxGridDBBandedColumn
              Caption = 'Year'
              DataBinding.FieldName = 'LoginYear'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 0
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object btvCurrentOverallBidSoldFinal: TcxGridDBBandedColumn
              DataBinding.FieldName = 'BidSoldFinal'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Position.BandIndex = 0
              Position.ColIndex = 1
              Position.RowIndex = 0
              IsCaptionAssigned = True
            end
            object btvCurrentOverallJan: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Jan'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 1
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object btvCurrentOverallJanGoal: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'JanGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 1
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object btvCurrentOverallFeb: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Feb'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 2
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object btvCurrentOverallFebGoal: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'FebGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 2
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object btvCurrentOverallMar: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Mar'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 3
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object btvCurrentOverallMarGoal: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'MarGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 3
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object btvCurrentOverallApr: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Apr'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 4
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object btvCurrentOverallAprGoal: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'AprGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 4
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object btvCurrentOverallMay: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'May'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 5
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object btvCurrentOverallMayGoal: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'MayGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 5
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object btvCurrentOverallJun: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Jun'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 6
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object btvCurrentOverallJunGoal: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'JunGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 6
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object btvCurrentOverallJul: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Jul'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 7
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object btvCurrentOverallJulGoal: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'JulGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 7
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object btvCurrentOverallAug: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Aug'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 8
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object btvCurrentOverallAugGoal: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'AugGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 8
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object btvCurrentOverallSep: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Sep'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 9
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object btvCurrentOverallSepGoal: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'SepGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 9
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object btvCurrentOverallOct: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Oct'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 10
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object btvCurrentOverallOctGoal: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'OctGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 10
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object btvCurrentOverallNov: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Nov'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 11
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object btvCurrentOverallNovGoal: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'NovGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 11
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object btvCurrentOverallDec: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Dec'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 12
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object btvCurrentOverallDesGoal: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'DecGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 12
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object btvCurrentOverallTotalAmount: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'TotalAmount'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 13
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object btvCurrentOverallTotalGoal: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'TotalGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Styles.Content = dmCustomSalesGoalReport.styBold
              Width = 55
              Position.BandIndex = 13
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
          end
          object lvCurrentOverall: TcxGridLevel
            GridView = btvCurrentOverall
          end
        end
        object grdLastOverall: TcxGrid
          Left = -1
          Top = 175
          Width = 1829
          Height = 104
          TabOrder = 1
          object btvLastOverall: TcxGridDBBandedTableView
            OnEditing = btvCurrentOverallEditing
            DataController.DataSource = dsLastYearOverall
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
            OptionsBehavior.CellHints = True
            OptionsCustomize.ColumnMoving = False
            OptionsCustomize.BandMoving = False
            OptionsView.GroupByBox = False
            Styles.ContentOdd = dmCustomSalesGoalReport.styOddRow
            Bands = <
              item
              end
              item
                Caption = 'January'
              end
              item
                Caption = 'February'
              end
              item
                Caption = 'March'
              end
              item
                Caption = 'April'
              end
              item
                Caption = 'May'
              end
              item
                Caption = 'June'
              end
              item
                Caption = 'July'
              end
              item
                Caption = 'August'
              end
              item
                Caption = 'September'
              end
              item
                Caption = 'October'
              end
              item
                Caption = 'November'
              end
              item
                Caption = 'December'
              end
              item
                Caption = 'Total'
              end>
            object cxGridDBBandedColumn1: TcxGridDBBandedColumn
              Caption = 'Year'
              DataBinding.FieldName = 'LoginYear'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 0
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn2: TcxGridDBBandedColumn
              DataBinding.FieldName = 'BidSoldFinal'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Position.BandIndex = 0
              Position.ColIndex = 1
              Position.RowIndex = 0
              IsCaptionAssigned = True
            end
            object cxGridDBBandedColumn3: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Jan'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 1
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn4: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'JanGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 1
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn5: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Feb'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 2
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn6: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'FebGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 2
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn7: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Mar'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 3
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn8: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'MarGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 3
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn9: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Apr'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 4
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn10: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'AprGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 4
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn11: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'May'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 5
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn12: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'MayGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 5
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn13: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Jun'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 6
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn14: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'JunGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 6
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn15: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Jul'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 7
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn16: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'JulGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 7
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn17: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Aug'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 8
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn18: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'AugGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 8
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn19: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Sep'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 9
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn20: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'SepGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 9
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn21: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Oct'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 10
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn22: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'OctGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 10
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn23: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Nov'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 11
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn24: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'NovGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 11
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn25: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Dec'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 12
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn26: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'DecGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 12
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn27: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'TotalAmount'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 13
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn28: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'TotalGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 13
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
          end
          object lvLastOverall: TcxGridLevel
            GridView = btvLastOverall
          end
        end
        object grdTwoYearsOverall: TcxGrid
          Left = -1
          Top = 312
          Width = 1829
          Height = 104
          TabOrder = 2
          object btvTwoYearsOverall: TcxGridDBBandedTableView
            OnEditing = btvCurrentOverallEditing
            DataController.DataSource = dsTwoYearsOverall
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
            OptionsBehavior.CellHints = True
            OptionsCustomize.ColumnMoving = False
            OptionsCustomize.BandMoving = False
            OptionsView.GroupByBox = False
            Styles.ContentOdd = dmCustomSalesGoalReport.styOddRow
            Bands = <
              item
              end
              item
                Caption = 'January'
              end
              item
                Caption = 'February'
              end
              item
                Caption = 'March'
              end
              item
                Caption = 'April'
              end
              item
                Caption = 'May'
              end
              item
                Caption = 'June'
              end
              item
                Caption = 'July'
              end
              item
                Caption = 'August'
              end
              item
                Caption = 'September'
              end
              item
                Caption = 'October'
              end
              item
                Caption = 'November'
              end
              item
                Caption = 'December'
              end
              item
                Caption = 'Total'
              end>
            object cxGridDBBandedColumn29: TcxGridDBBandedColumn
              Caption = 'Year'
              DataBinding.FieldName = 'LoginYear'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 0
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn30: TcxGridDBBandedColumn
              DataBinding.FieldName = 'BidSoldFinal'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Position.BandIndex = 0
              Position.ColIndex = 1
              Position.RowIndex = 0
              IsCaptionAssigned = True
            end
            object cxGridDBBandedColumn31: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Jan'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 1
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn32: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'JanGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 1
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn33: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Feb'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 2
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn34: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'FebGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 2
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn35: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Mar'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 3
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn36: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'MarGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 3
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn37: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Apr'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 4
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn38: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'AprGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 4
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn39: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'May'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 5
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn40: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'MayGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 5
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn41: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Jun'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 6
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn42: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'JunGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 6
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn43: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Jul'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 7
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn44: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'JulGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 7
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn45: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Aug'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 8
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn46: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'AugGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 8
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn47: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Sep'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 9
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn48: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'SepGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 9
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn49: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Oct'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 10
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn50: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'OctGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 10
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn51: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Nov'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 11
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn52: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'NovGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 11
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn53: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'Dec'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 12
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn54: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'DecGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 12
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn55: TcxGridDBBandedColumn
              Caption = 'Amount'
              DataBinding.FieldName = 'TotalAmount'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              HeaderAlignmentHorz = taCenter
              Width = 80
              Position.BandIndex = 13
              Position.ColIndex = 0
              Position.RowIndex = 0
            end
            object cxGridDBBandedColumn56: TcxGridDBBandedColumn
              Caption = '% of Goal'
              DataBinding.FieldName = 'TotalGoal'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = ',0%;(,0%)'
              HeaderAlignmentHorz = taCenter
              Width = 55
              Position.BandIndex = 13
              Position.ColIndex = 1
              Position.RowIndex = 0
            end
          end
          object lvTwoYearsOverall: TcxGridLevel
            GridView = btvTwoYearsOverall
          end
        end
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 562
    Top = 8
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 702
    Top = 8
  end
  inherited tmrCheckUpdate: TTimer
    Left = 527
    Top = 8
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 492
    Top = 8
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    PopupMenus = <>
    Left = 632
    Top = 8
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link2
    Version = 0
    Left = 597
    Top = 8
    PixelsPerInch = 96
    object dxComponentPrinter1Link2: TdxCustomContainerReportLink
      Active = True
      Component = Owner
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Custom Sales Goals Report')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45730.533497743050000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 667
    Top = 8
  end
  object qryCurrentYearOverall: TFDQuery
    Connection = dmCustomSalesGoalReport.comMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      '-- Overall'
      'DECLARE @YEAR INT = :Year'
      'DECLARE @TOTALMONTHDAYS FLOAT'
      'DECLARE @MONTHDAYSOFAR  FLOAT'
      'DECLARE @JANFACTOR FLOAT = 1'
      'DECLARE @FEBFACTOR FLOAT = 1'
      'DECLARE @MARFACTOR FLOAT = 1'
      'DECLARE @APRFACTOR FLOAT = 1'
      'DECLARE @MAYFACTOR FLOAT = 1'
      'DECLARE @JUNFACTOR FLOAT = 1'
      'DECLARE @JULFACTOR FLOAT = 1'
      'DECLARE @AUGFACTOR FLOAT = 1'
      'DECLARE @SEPFACTOR FLOAT = 1'
      'DECLARE @OCTFACTOR FLOAT = 1'
      'DECLARE @NOVFACTOR FLOAT = 1'
      'DECLARE @DECFACTOR FLOAT = 1'
      'DECLARE @MONTHFACTOR FLOAT'
      ''
      'DECLARE @THISYEARDAYS FLOAT'
      'DECLARE @THISYEARDAYSOFAR  FLOAT'
      'DECLARE @THISYEARFACTOR FLOAT = 1'
      ''
      'SET @TOTALMONTHDAYS = '
      #9'(SELECT COUNT(ID) AS DaysInMonth'
      #9' FROM Calendar'
      #9' WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND MONTH(CalendarDays) = MONTH(GETDATE())'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @MONTHDAYSOFAR ='
      #9'(SELECT COUNT(ID) AS DaysCount'
      #9'FROM Calendar'
      #9'WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND MONTH(CalendarDays) = MONTH(GETDATE())'
      
        #9#9'AND CONVERT(VARCHAR(10),CalendarDays,120) <= CONVERT(VARCHAR(1' +
        '0),GETDATE(),120)'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @THISYEARDAYS = '
      #9'(SELECT COUNT(ID) AS DaysInMonth'
      #9' FROM Calendar'
      #9' WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @THISYEARDAYSOFAR ='
      #9'(SELECT COUNT(ID) AS DaysCount'
      #9'FROM Calendar'
      #9'WHERE YEAR(CalendarDays) = @YEAR'
      
        #9#9'AND CONVERT(VARCHAR(10),CalendarDays,120) <= CONVERT(VARCHAR(1' +
        '0),GETDATE(),120)'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      
        '--SELECT @TOTALMONTHDAYS AS TotalMonthDays, @MONTHDAYSOFAR AS Mo' +
        'nthDaysSoFar, '
      
        '--'#9'@THISYEARDAYS AS ThisYearDays, @THISYEARDAYSOFAR AS DaysThisY' +
        'earSoFar,'
      ''
      
        'SET @MONTHFACTOR = 1 --(CASE WHEN @TOTALMONTHDAYS = 0 THEN 0 ELS' +
        'E @MONTHDAYSOFAR / @TOTALMONTHDAYS END)'
      ''
      
        'SET @THISYEARFACTOR = 1 --(CASE WHEN @THISYEARDAYS = 0 THEN 0 EL' +
        'SE @THISYEARDAYSOFAR / @THISYEARDAYS END)'
      ''
      'IF MONTH(GETDATE()) = 1 '
      #9'SET @JANFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 2 '
      #9'SET @FEBFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 3 '
      #9'SET @MARFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 4'
      #9'SET @APRFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 5 '
      #9'SET @MAYFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 6'
      #9'SET @JUNFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 7'
      #9'SET @JULFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 8 '
      #9'SET @AUGFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 9 '
      #9'SET @SEPFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 10 '
      #9'SET'#9'@OCTFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 11 '
      #9'SET'#9'@NOVFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 12 '
      #9'SET'#9'@DECFACTOR = @MONTHFACTOR '
      ''
      '--SELECT'
      '--'#9'@JANFACTOR AS JanFactor'
      '--'#9',@FEBFACTOR AS FebFactor'
      '--'#9',@MARFACTOR AS MarFactor'
      '--'#9',@APRFACTOR AS AprFactor'
      '--'#9',@MAYFACTOR AS MayFactor'
      '--'#9',@JUNFACTOR AS JunFactor'
      '--'#9',@JULFACTOR AS JulFactor'
      '--'#9',@AUGFACTOR AS AugFactor'
      '--'#9',@SEPFACTOR AS SepFactor'
      '--'#9',@OCTFACTOR AS OctFactor'
      '--'#9',@NOVFACTOR AS NovFactor'
      '--'#9',@DECFACTOR AS DecFactor'
      '--'#9',@THISYEARFACTOR AS ThisYearFactor'
      ''
      'SELECT R.*'
      
        #9',CASE WHEN K.M1Bid  * @JANFACTOR <> 0 THEN ((R.Jan/(K.M1Bid  * ' +
        '@JANFACTOR)) * 100) ELSE 0 END JanGoal'
      
        #9',CASE WHEN K.M2Bid  * @FEBFACTOR <> 0 THEN ((R.Feb/(K.M2Bid  * ' +
        '@FEBFACTOR)) * 100) ELSE 0 END FebGoal'
      
        #9',CASE WHEN K.M3Bid  * @MARFACTOR <> 0 THEN ((R.Mar/(K.M3Bid  * ' +
        '@MARFACTOR)) * 100) ELSE 0 END MarGoal'
      
        #9',CASE WHEN K.M4Bid  * @APRFACTOR <> 0 THEN ((R.Apr/(K.M4Bid  * ' +
        '@APRFACTOR)) * 100) ELSE 0 END AprGoal'
      
        #9',CASE WHEN K.M5Bid  * @MAYFACTOR <> 0 THEN ((R.May/(K.M5Bid  * ' +
        '@MAYFACTOR)) * 100) ELSE 0 END MayGoal'
      
        #9',CASE WHEN K.M6Bid  * @JUNFACTOR <> 0 THEN ((R.Jun/(K.M6Bid  * ' +
        '@JUNFACTOR)) * 100) ELSE 0 END JunGoal'
      
        #9',CASE WHEN K.M7Bid  * @JULFACTOR <> 0 THEN ((R.Jul/(K.M7Bid  * ' +
        '@JULFACTOR)) * 100) ELSE 0 END JulGoal'
      
        #9',CASE WHEN K.M8Bid  * @AUGFACTOR <> 0 THEN ((R.Aug/(K.M8Bid  * ' +
        '@AUGFACTOR)) * 100) ELSE 0 END AugGoal'
      
        #9',CASE WHEN K.M9Bid  * @SEPFACTOR <> 0 THEN ((R.Sep/(K.M9Bid  * ' +
        '@SEPFACTOR)) * 100) ELSE 0 END SepGoal'
      
        #9',CASE WHEN K.M10Bid * @OCTFACTOR <> 0 THEN ((R.Oct/(K.M10Bid * ' +
        '@OCTFACTOR)) * 100) ELSE 0 END OctGoal'
      
        #9',CASE WHEN K.M11Bid * @NOVFACTOR <> 0 THEN ((R.Nov/(K.M11Bid * ' +
        '@NOVFACTOR)) * 100) ELSE 0 END NovGoal'
      
        #9',CASE WHEN K.M12Bid * @DECFACTOR<> 0 THEN ((R.Dec/(K.M12Bid * @' +
        'DECFACTOR)) * 100) ELSE 0 END DecGoal'
      
        #9',(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,' +
        '0)+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) AS TotalPCT'
      
        #9',(ISNULL(K.M1Bid,0)+ISNULL(K.M2Bid,0)+ISNULL(K.M3Bid,0)+ISNULL(' +
        'K.M4Bid,0)+ISNULL(K.M5Bid,0)+ISNULL(K.M6Bid,0)+'
      
        #9#9'ISNULL(K.M7Bid,0)+ISNULL(K.M8Bid,0)+ISNULL(K.M9Bid,0)+ISNULL(K' +
        '.M10Bid,0)+ISNULL(K.M11Bid,0)+ISNULL(K.M12Bid,0)) AS TotalKPI'
      
        #9',CASE WHEN ((ISNULL(K.M1Bid,0)+ISNULL(K.M2Bid,0)+ISNULL(K.M3Bid' +
        ',0)+ISNULL(K.M4Bid,0)+ISNULL(K.M5Bid,0)+ISNULL(K.M6Bid,0)+'
      
        #9#9#9#9'  ISNULL(K.M7Bid,0)+ISNULL(K.M8Bid,0)+ISNULL(K.M9Bid,0)+ISNU' +
        'LL(K.M10Bid,0)+ISNULL(K.M11Bid,0)+ISNULL(K.M12Bid,0)) * @THISYEA' +
        'RFACTOR) = 0 THEN 0 '
      #9#9'ELSE'
      
        #9'(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,0' +
        ')+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) / '
      
        #9#9#9'((ISNULL(K.M1Bid,0)+ISNULL(K.M2Bid,0)+ISNULL(K.M3Bid,0)+ISNUL' +
        'L(K.M4Bid,0)+ISNULL(K.M5Bid,0)+ISNULL(K.M6Bid,0)+'
      
        #9#9'ISNULL(K.M7Bid,0)+ISNULL(K.M8Bid,0)+ISNULL(K.M9Bid,0)+ISNULL(K' +
        '.M10Bid,0)+ISNULL(K.M11Bid,0)+ISNULL(K.M12Bid,0)) * @THISYEARFAC' +
        'TOR) * 100 END AS TotalGoal'
      'FROM'
      #9'(SELECT '
      #9#9' YEAR(CTL.bidsubmitted) AS LoginYear'
      #9#9','#39'Bid'#39' AS BidSoldFinal'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) =  1 THEN CTL.bidamount' +
        ' END) AS Jan'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) =  2 THEN CTL.bidamount' +
        ' END) AS Feb'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) =  3 THEN CTL.bidamount' +
        ' END) AS Mar'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) =  4 THEN CTL.bidamount' +
        ' END) AS Apr'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) =  5 THEN CTL.bidamount' +
        ' END) AS May'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) =  6 THEN CTL.bidamount' +
        ' END) AS Jun'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) =  7 THEN CTL.bidamount' +
        ' END) AS Jul'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) =  8 THEN CTL.bidamount' +
        ' END) AS Aug'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) =  9 THEN CTL.bidamount' +
        ' END) AS Sep'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) = 10 THEN CTL.bidamount' +
        ' END) AS Oct'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) = 11 THEN CTL.bidamount' +
        ' END) AS Nov'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) = 12 THEN CTL.bidamount' +
        ' END) AS Dec'
      #9#9',SUM(CTL.bidamount) AS TotalAmount'
      #9'FROM PCJobData JD'
      #9#9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'WHERE Sales_Initial NOT IN ('#39'PD'#39','#39'PT'#39')'
      #9#9'AND YEAR(CTL.bidsubmitted) = @YEAR'
      
        '        AND CONVERT(VARCHAR(10),CTL.bidsubmitted,120) <= CONVERT' +
        '(VARCHAR(10),CAST(CAST(MONTH(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+CAST' +
        '(DAY(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+ CAST(@YEAR AS VARCHAR(4)) A' +
        'S DATETIME),120)'
      #9'GROUP BY '
      #9#9'YEAR(CTL.bidsubmitted)) R '
      
        #9'LEFT OUTER JOIN ProductLinesMonthlyKPI K ON K.Year = @YEAR AND ' +
        'K.ProductLineID = 1'
      ''
      'UNION ALL'
      ''
      'SELECT R.*'
      
        #9',CASE WHEN K.M1Sold  * @JANFACTOR <> 0 THEN ((R.Jan/(K.M1Sold  ' +
        '* @JANFACTOR)) * 100) ELSE 0 END JanGoal'
      
        #9',CASE WHEN K.M2Sold  * @FEBFACTOR <> 0 THEN ((R.Feb/(K.M2Sold  ' +
        '* @FEBFACTOR)) * 100) ELSE 0 END FebGoal'
      
        #9',CASE WHEN K.M3Sold  * @MARFACTOR <> 0 THEN ((R.Mar/(K.M3Sold  ' +
        '* @MARFACTOR)) * 100) ELSE 0 END MarGoal'
      
        #9',CASE WHEN K.M4Sold  * @APRFACTOR <> 0 THEN ((R.Apr/(K.M4Sold  ' +
        '* @APRFACTOR)) * 100) ELSE 0 END AprGoal'
      
        #9',CASE WHEN K.M5Sold  * @MAYFACTOR <> 0 THEN ((R.May/(K.M5Sold  ' +
        '* @MAYFACTOR)) * 100) ELSE 0 END MayGoal'
      
        #9',CASE WHEN K.M6Sold  * @JUNFACTOR <> 0 THEN ((R.Jun/(K.M6Sold  ' +
        '* @JUNFACTOR)) * 100) ELSE 0 END JunGoal'
      
        #9',CASE WHEN K.M7Sold  * @JULFACTOR <> 0 THEN ((R.Jul/(K.M7Sold  ' +
        '* @JULFACTOR)) * 100) ELSE 0 END JulGoal'
      
        #9',CASE WHEN K.M8Sold  * @AUGFACTOR <> 0 THEN ((R.Aug/(K.M8Sold  ' +
        '* @AUGFACTOR)) * 100) ELSE 0 END AugGoal'
      
        #9',CASE WHEN K.M9Sold  * @SEPFACTOR <> 0 THEN ((R.Sep/(K.M9Sold  ' +
        '* @SEPFACTOR)) * 100) ELSE 0 END SepGoal'
      
        #9',CASE WHEN K.M10Sold * @OCTFACTOR <> 0 THEN ((R.Oct/(K.M10Sold ' +
        '* @OCTFACTOR)) * 100) ELSE 0 END OctGoal'
      
        #9',CASE WHEN K.M11Sold * @NOVFACTOR <> 0 THEN ((R.Nov/(K.M11Sold ' +
        '* @NOVFACTOR)) * 100) ELSE 0 END NovGoal'
      
        #9',CASE WHEN K.M12Sold * @DECFACTOR <> 0 THEN ((R.Dec/(K.M12Sold ' +
        '* @DECFACTOR)) * 100) ELSE 0 END DecGoal'
      
        #9',(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,' +
        '0)+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) AS TotalPCT'
      
        #9',(ISNULL(K.M1Sold,0)+ISNULL(K.M2Sold,0)+ISNULL(K.M3Sold,0)+ISNU' +
        'LL(K.M4Sold,0)+ISNULL(K.M5Sold,0)+ISNULL(K.M6Sold,0)+'
      
        #9#9'ISNULL(K.M7Sold,0)+ISNULL(K.M8Sold,0)+ISNULL(K.M9Sold,0)+ISNUL' +
        'L(K.M10Sold,0)+ISNULL(K.M11Sold,0)+ISNULL(K.M12Sold,0)) AS Total' +
        'KPI'
      
        #9',CASE WHEN ((ISNULL(K.M1Sold,0)+ISNULL(K.M2Sold,0)+ISNULL(K.M3S' +
        'old,0)+ISNULL(K.M4Sold,0)+ISNULL(K.M5Sold,0)+ISNULL(K.M6Sold,0)+'
      
        #9#9#9#9'  ISNULL(K.M7Sold,0)+ISNULL(K.M8Sold,0)+ISNULL(K.M9Sold,0)+I' +
        'SNULL(K.M10Sold,0)+ISNULL(K.M11Sold,0)+ISNULL(K.M12Sold,0)) * @T' +
        'HISYEARFACTOR) = 0 THEN 0 '
      #9#9'ELSE'
      
        #9'(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,0' +
        ')+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) / '
      
        #9#9#9'((ISNULL(K.M1Sold,0)+ISNULL(K.M2Sold,0)+ISNULL(K.M3Sold,0)+IS' +
        'NULL(K.M4Sold,0)+ISNULL(K.M5Sold,0)+ISNULL(K.M6Sold,0)+'
      
        #9#9'ISNULL(K.M7Sold,0)+ISNULL(K.M8Sold,0)+ISNULL(K.M9Sold,0)+ISNUL' +
        'L(K.M10Sold,0)+ISNULL(K.M11Sold,0)+ISNULL(K.M12Sold,0)) * @THISY' +
        'EARFACTOR) * 100 END AS TotalGoal'
      'FROM'
      #9'(SELECT TheYear AS LoginYear, '#39'Sold'#39' AS BidSoldFinal'
      #9#9#9',SUM(CASE WHEN TheMonth = 1 THEN Sales_Amount END) AS Jan'
      #9#9#9',SUM(CASE WHEN TheMonth = 2 THEN Sales_Amount END) AS Feb'
      #9#9#9',SUM(CASE WHEN TheMonth = 3 THEN Sales_Amount END) AS Mar'
      #9#9#9',SUM(CASE WHEN TheMonth = 4 THEN Sales_Amount END) AS Apr'
      #9#9#9',SUM(CASE WHEN TheMonth = 5 THEN Sales_Amount END) AS May'
      #9#9#9',SUM(CASE WHEN TheMonth = 6 THEN Sales_Amount END) AS Jun'
      #9#9#9',SUM(CASE WHEN TheMonth = 7 THEN Sales_Amount END) AS Jul'
      #9#9#9',SUM(CASE WHEN TheMonth = 8 THEN Sales_Amount END) AS Aug'
      #9#9#9',SUM(CASE WHEN TheMonth = 9 THEN Sales_Amount END) AS Sep'
      #9#9#9',SUM(CASE WHEN TheMonth = 10 THEN Sales_Amount END) AS Oct'
      #9#9#9',SUM(CASE WHEN TheMonth = 11 THEN Sales_Amount END) AS Nov'
      #9#9#9',SUM(CASE WHEN TheMonth = 12 THEN Sales_Amount END) AS Dec'
      #9#9#9',SUM(Sales_Amount) AS TotalAmount'
      #9#9'FROM'
      
        #9#9#9'(SELECT YEAR(JD.Approved_Sales) AS TheYear,MONTH(JD.Approved_' +
        'Sales) AS TheMonth, JD.Sales_Amount'
      #9#9#9'FROM dbo.PCJobData AS JD'
      #9#9#9#9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'
      #9#9#9'WHERE YEAR(JD.Approved_Sales) = @YEAR'
      
        #9#9#9#9'AND CONVERT(VARCHAR(10),JD.Qualifying_Close_Date,120) IS NUL' +
        'L'
      #9#9#9#9'AND JD.Sales_Initial NOT IN ('#39'PD'#39','#39'IT'#39')'
      ''
      #9#9#9'UNION ALL '
      ''
      
        #9#9#9'SELECT YEAR(COALESCE(CTL.Lost_Sales_Date,JD.Approved_Sales)) ' +
        'AS TheYear,MONTH(COALESCE(CTL.Lost_Sales_Date,JD.Approved_Sales)' +
        ') AS TheMonth,- JD.Sales_Amount'
      #9#9#9'FROM dbo.PCJobData AS JD'
      #9#9#9#9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'
      #9#9#9'WHERE YEAR(CTL.Lost_Sales_Date) = @YEAR'
      
        #9#9#9#9'AND CONVERT(VARCHAR(10),JD.Qualifying_Close_Date,120) IS NUL' +
        'L'
      #9#9#9#9'AND JD.Sales_Initial NOT IN ('#39'PD'#39','#39'IT'#39') '
      #9#9#9#9') S'
      #9#9'GROUP BY TheYear'#9
      #9') R'
      
        #9'LEFT OUTER JOIN ProductLinesMonthlyKPI K ON K.Year = @YEAR AND ' +
        'K.ProductLineID = 1'
      ''
      'UNION ALL'
      'SELECT R.*'
      
        #9',CASE WHEN K.M1Finalized  * @JANFACTOR <> 0 THEN ((R.Jan/(K.M1F' +
        'inalized * @JANFACTOR)) * 100) ELSE 0 END JanGoal'
      
        #9',CASE WHEN K.M2Finalized  * @FEBFACTOR <> 0 THEN ((R.Feb/(K.M2F' +
        'inalized * @FEBFACTOR)) * 100) ELSE 0 END FebGoal'
      
        #9',CASE WHEN K.M3Finalized  * @MARFACTOR <> 0 THEN ((R.Mar/(K.M3F' +
        'inalized * @MARFACTOR)) * 100) ELSE 0 END MarGoal'
      
        #9',CASE WHEN K.M4Finalized  * @APRFACTOR <> 0 THEN ((R.Apr/(K.M4F' +
        'inalized * @APRFACTOR)) * 100) ELSE 0 END AprGoal'
      
        #9',CASE WHEN K.M5Finalized  * @MAYFACTOR <> 0 THEN ((R.May/(K.M5F' +
        'inalized * @MAYFACTOR)) * 100) ELSE 0 END MayGoal'
      
        #9',CASE WHEN K.M6Finalized  * @JUNFACTOR <> 0 THEN ((R.Jun/(K.M6F' +
        'inalized * @JUNFACTOR)) * 100) ELSE 0 END JunGoal'
      
        #9',CASE WHEN K.M7Finalized  * @JULFACTOR <> 0 THEN ((R.Jul/(K.M7F' +
        'inalized * @JULFACTOR)) * 100) ELSE 0 END JulGoal'
      
        #9',CASE WHEN K.M8Finalized  * @AUGFACTOR <> 0 THEN ((R.Aug/(K.M8F' +
        'inalized * @AUGFACTOR)) * 100) ELSE 0 END AugGoal'
      
        #9',CASE WHEN K.M9Finalized  * @SEPFACTOR <> 0 THEN ((R.Sep/(K.M9F' +
        'inalized * @SEPFACTOR)) * 100) ELSE 0 END SepGoal'
      
        #9',CASE WHEN K.M10Finalized * @OCTFACTOR <> 0 THEN ((R.Oct/(K.M10' +
        'Finalized * @OCTFACTOR)) * 100) ELSE 0 END OctGoal'
      
        #9',CASE WHEN K.M11Finalized * @NOVFACTOR <> 0 THEN ((R.Nov/(K.M11' +
        'Finalized * @NOVFACTOR)) * 100) ELSE 0 END NovGoal'
      
        #9',CASE WHEN K.M12Finalized * @DECFACTOR <> 0 THEN ((R.Dec/(K.M12' +
        'Finalized * @DECFACTOR)) * 100) ELSE 0 END DecGoal'
      
        #9',(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,' +
        '0)+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) AS TotalPCT'
      
        #9',(ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalized,0)+ISNULL(K.M3Fi' +
        'nalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5Finalized,0)+ISNUL' +
        'L(K.M6Finalized,0)+'
      
        #9#9'ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M9Fin' +
        'alized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+ISNU' +
        'LL(K.M12Finalized,0)) AS TotalKPI'
      
        #9',CASE WHEN ((ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalized,0)+IS' +
        'NULL(K.M3Finalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5Finaliz' +
        'ed,0)+ISNULL(K.M6Finalized,0)+'
      
        #9#9#9#9'  ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M' +
        '9Finalized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+' +
        'ISNULL(K.M12Finalized,0)) * @THISYEARFACTOR) = 0 THEN 0 '
      #9#9'ELSE'
      
        #9'(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,0' +
        ')+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) / '
      
        #9#9#9'((ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalized,0)+ISNULL(K.M3' +
        'Finalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5Finalized,0)+ISN' +
        'ULL(K.M6Finalized,0)+'
      
        #9#9'ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M9Fin' +
        'alized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+ISNU' +
        'LL(K.M12Finalized,0)) * @THISYEARFACTOR) * 100 END AS TotalGoal'
      'FROM'
      #9'('
      #9'SELECT '
      #9#9' YEAR(JD.Finalized_Sales) AS LoginYear'
      #9#9','#39'Finalized'#39' AS BidSoldFinal'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  1 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Jan'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  2 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Feb'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  3 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Mar'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  4 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Apr'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  5 THEN JD.Finalize' +
        'd_Sales_Amount END) AS May'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  6 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Jun'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  7 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Jul'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  8 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Aug'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  9 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Sep'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) = 10 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Oct'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) = 11 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Nov'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) = 12 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Dec'
      #9#9',SUM(JD.Finalized_Sales_Amount) AS TotalAmount'
      #9'FROM PCJobData JD'
      #9'WHERE Sales_Initial NOT IN ('#39'PD'#39','#39'PT'#39')'
      #9#9'AND YEAR(JD.Finalized_Sales) = @YEAR'
      
        '        AND CONVERT(VARCHAR(10),JD.Finalized_Sales,120) <= CONVE' +
        'RT(VARCHAR(10),CAST(CAST(MONTH(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+CA' +
        'ST(DAY(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+ CAST(@YEAR AS VARCHAR(4))' +
        ' AS DATETIME),120)'
      #9'GROUP BY '
      #9#9'YEAR(JD.Finalized_Sales)) R'
      
        #9'LEFT OUTER JOIN ProductLinesMonthlyKPI K ON K.Year = @YEAR AND ' +
        'K.ProductLineID = 1'
      '')
    Left = 664
    Top = 167
    ParamData = <
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2023
      end>
  end
  object qryLastYearOverall: TFDQuery
    Connection = dmCustomSalesGoalReport.comMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @YEAR INT = :Year'
      'DECLARE @TOTALMONTHDAYS FLOAT'
      'DECLARE @MONTHDAYSOFAR  FLOAT'
      'DECLARE @JANFACTOR FLOAT = 1'
      'DECLARE @FEBFACTOR FLOAT = 1'
      'DECLARE @MARFACTOR FLOAT = 1'
      'DECLARE @APRFACTOR FLOAT = 1'
      'DECLARE @MAYFACTOR FLOAT = 1'
      'DECLARE @JUNFACTOR FLOAT = 1'
      'DECLARE @JULFACTOR FLOAT = 1'
      'DECLARE @AUGFACTOR FLOAT = 1'
      'DECLARE @SEPFACTOR FLOAT = 1'
      'DECLARE @OCTFACTOR FLOAT = 1'
      'DECLARE @NOVFACTOR FLOAT = 1'
      'DECLARE @DECFACTOR FLOAT = 1'
      'DECLARE @MONTHFACTOR FLOAT'
      ''
      'DECLARE @THISYEARDAYS FLOAT'
      'DECLARE @THISYEARDAYSOFAR  FLOAT'
      'DECLARE @THISYEARFACTOR FLOAT = 1'
      ''
      'SET @TOTALMONTHDAYS = '
      #9'(SELECT COUNT(ID) AS DaysInMonth'
      #9' FROM Calendar'
      #9' WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND MONTH(CalendarDays) = MONTH(GETDATE())'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @MONTHDAYSOFAR ='
      #9'(SELECT COUNT(ID) AS DaysCount'
      #9'FROM Calendar'
      #9'WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND MONTH(CalendarDays) = MONTH(GETDATE())'
      
        #9#9'AND CONVERT(VARCHAR(10),CalendarDays,120) <= CONVERT(VARCHAR(1' +
        '0),GETDATE(),120)'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @THISYEARDAYS = '
      #9'(SELECT COUNT(ID) AS DaysInMonth'
      #9' FROM Calendar'
      #9' WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @THISYEARDAYSOFAR ='
      #9'(SELECT COUNT(ID) AS DaysCount'
      #9'FROM Calendar'
      #9'WHERE YEAR(CalendarDays) = @YEAR'
      
        #9#9'AND CONVERT(VARCHAR(10),CalendarDays,120) <= CONVERT(VARCHAR(1' +
        '0),GETDATE(),120)'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      
        '--SELECT @TOTALMONTHDAYS AS TotalMonthDays, @MONTHDAYSOFAR AS Mo' +
        'nthDaysSoFar, '
      
        '--'#9'@THISYEARDAYS AS ThisYearDays, @THISYEARDAYSOFAR AS DaysThisY' +
        'earSoFar,'
      ''
      
        'SET @MONTHFACTOR = 1 --(CASE WHEN @TOTALMONTHDAYS = 0 THEN 0 ELS' +
        'E @MONTHDAYSOFAR / @TOTALMONTHDAYS END)'
      ''
      
        'SET @THISYEARFACTOR = 1 --(CASE WHEN @THISYEARDAYS = 0 THEN 0 EL' +
        'SE @THISYEARDAYSOFAR / @THISYEARDAYS END)'
      ''
      'IF MONTH(GETDATE()) = 1 '
      #9'SET @JANFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 2 '
      #9'SET @FEBFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 3 '
      #9'SET @MARFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 4'
      #9'SET @APRFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 5 '
      #9'SET @MAYFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 6'
      #9'SET @JUNFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 7'
      #9'SET @JULFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 8 '
      #9'SET @AUGFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 9 '
      #9'SET @SEPFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 10 '
      #9'SET'#9'@OCTFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 11 '
      #9'SET'#9'@NOVFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 12 '
      #9'SET'#9'@DECFACTOR = @MONTHFACTOR '
      ''
      '--SELECT'
      '--'#9'@JANFACTOR AS JanFactor'
      '--'#9',@FEBFACTOR AS FebFactor'
      '--'#9',@MARFACTOR AS MarFactor'
      '--'#9',@APRFACTOR AS AprFactor'
      '--'#9',@MAYFACTOR AS MayFactor'
      '--'#9',@JUNFACTOR AS JunFactor'
      '--'#9',@JULFACTOR AS JulFactor'
      '--'#9',@AUGFACTOR AS AugFactor'
      '--'#9',@SEPFACTOR AS SepFactor'
      '--'#9',@OCTFACTOR AS OctFactor'
      '--'#9',@NOVFACTOR AS NovFactor'
      '--'#9',@DECFACTOR AS DecFactor'
      '--'#9',@THISYEARFACTOR AS ThisYearFactor'
      ''
      'SELECT R.*'
      
        #9',CASE WHEN K.M1Bid  * @JANFACTOR <> 0 THEN ((R.Jan/(K.M1Bid  * ' +
        '@JANFACTOR)) * 100) ELSE 0 END JanGoal'
      
        #9',CASE WHEN K.M2Bid  * @FEBFACTOR <> 0 THEN ((R.Feb/(K.M2Bid  * ' +
        '@FEBFACTOR)) * 100) ELSE 0 END FebGoal'
      
        #9',CASE WHEN K.M3Bid  * @MARFACTOR <> 0 THEN ((R.Mar/(K.M3Bid  * ' +
        '@MARFACTOR)) * 100) ELSE 0 END MarGoal'
      
        #9',CASE WHEN K.M4Bid  * @APRFACTOR <> 0 THEN ((R.Apr/(K.M4Bid  * ' +
        '@APRFACTOR)) * 100) ELSE 0 END AprGoal'
      
        #9',CASE WHEN K.M5Bid  * @MAYFACTOR <> 0 THEN ((R.May/(K.M5Bid  * ' +
        '@MAYFACTOR)) * 100) ELSE 0 END MayGoal'
      
        #9',CASE WHEN K.M6Bid  * @JUNFACTOR <> 0 THEN ((R.Jun/(K.M6Bid  * ' +
        '@JUNFACTOR)) * 100) ELSE 0 END JunGoal'
      
        #9',CASE WHEN K.M7Bid  * @JULFACTOR <> 0 THEN ((R.Jul/(K.M7Bid  * ' +
        '@JULFACTOR)) * 100) ELSE 0 END JulGoal'
      
        #9',CASE WHEN K.M8Bid  * @AUGFACTOR <> 0 THEN ((R.Aug/(K.M8Bid  * ' +
        '@AUGFACTOR)) * 100) ELSE 0 END AugGoal'
      
        #9',CASE WHEN K.M9Bid  * @SEPFACTOR <> 0 THEN ((R.Sep/(K.M9Bid  * ' +
        '@SEPFACTOR)) * 100) ELSE 0 END SepGoal'
      
        #9',CASE WHEN K.M10Bid * @OCTFACTOR <> 0 THEN ((R.Oct/(K.M10Bid * ' +
        '@OCTFACTOR)) * 100) ELSE 0 END OctGoal'
      
        #9',CASE WHEN K.M11Bid * @NOVFACTOR <> 0 THEN ((R.Nov/(K.M11Bid * ' +
        '@NOVFACTOR)) * 100) ELSE 0 END NovGoal'
      
        #9',CASE WHEN K.M12Bid * @DECFACTOR<> 0 THEN ((R.Dec/(K.M12Bid * @' +
        'DECFACTOR)) * 100) ELSE 0 END DecGoal'
      
        #9',(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,' +
        '0)+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) AS TotalPCT'
      
        #9',(ISNULL(K.M1Bid,0)+ISNULL(K.M2Bid,0)+ISNULL(K.M3Bid,0)+ISNULL(' +
        'K.M4Bid,0)+ISNULL(K.M5Bid,0)+ISNULL(K.M6Bid,0)+'
      
        #9#9'ISNULL(K.M7Bid,0)+ISNULL(K.M8Bid,0)+ISNULL(K.M9Bid,0)+ISNULL(K' +
        '.M10Bid,0)+ISNULL(K.M11Bid,0)+ISNULL(K.M12Bid,0)) AS TotalKPI'
      
        #9',CASE WHEN ((ISNULL(K.M1Bid,0)+ISNULL(K.M2Bid,0)+ISNULL(K.M3Bid' +
        ',0)+ISNULL(K.M4Bid,0)+ISNULL(K.M5Bid,0)+ISNULL(K.M6Bid,0)+'
      
        #9#9#9#9'  ISNULL(K.M7Bid,0)+ISNULL(K.M8Bid,0)+ISNULL(K.M9Bid,0)+ISNU' +
        'LL(K.M10Bid,0)+ISNULL(K.M11Bid,0)+ISNULL(K.M12Bid,0)) * @THISYEA' +
        'RFACTOR) = 0 THEN 0 '
      #9#9'ELSE'
      
        #9'(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,0' +
        ')+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) / '
      
        #9#9#9'((ISNULL(K.M1Bid,0)+ISNULL(K.M2Bid,0)+ISNULL(K.M3Bid,0)+ISNUL' +
        'L(K.M4Bid,0)+ISNULL(K.M5Bid,0)+ISNULL(K.M6Bid,0)+'
      
        #9#9'ISNULL(K.M7Bid,0)+ISNULL(K.M8Bid,0)+ISNULL(K.M9Bid,0)+ISNULL(K' +
        '.M10Bid,0)+ISNULL(K.M11Bid,0)+ISNULL(K.M12Bid,0)) * @THISYEARFAC' +
        'TOR) * 100 END AS TotalGoal'
      'FROM'
      #9'(SELECT '
      #9#9' YEAR(CTL.bidsubmitted) AS LoginYear'
      #9#9','#39'Bid'#39' AS BidSoldFinal'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) =  1 THEN CTL.bidamount' +
        ' END) AS Jan'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) =  2 THEN CTL.bidamount' +
        ' END) AS Feb'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) =  3 THEN CTL.bidamount' +
        ' END) AS Mar'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) =  4 THEN CTL.bidamount' +
        ' END) AS Apr'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) =  5 THEN CTL.bidamount' +
        ' END) AS May'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) =  6 THEN CTL.bidamount' +
        ' END) AS Jun'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) =  7 THEN CTL.bidamount' +
        ' END) AS Jul'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) =  8 THEN CTL.bidamount' +
        ' END) AS Aug'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) =  9 THEN CTL.bidamount' +
        ' END) AS Sep'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) = 10 THEN CTL.bidamount' +
        ' END) AS Oct'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) = 11 THEN CTL.bidamount' +
        ' END) AS Nov'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) = 12 THEN CTL.bidamount' +
        ' END) AS Dec'
      #9#9',SUM(CTL.bidamount) AS TotalAmount'
      #9'FROM PCJobData JD'
      #9#9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'WHERE Sales_Initial NOT IN ('#39'PD'#39','#39'PT'#39')'
      #9#9'AND YEAR(CTL.bidsubmitted) = @YEAR'
      
        '        AND CONVERT(VARCHAR(10),CTL.bidsubmitted,120) <= CONVERT' +
        '(VARCHAR(10),CAST(CAST(MONTH(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+CAST' +
        '(DAY(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+ CAST(@YEAR AS VARCHAR(4)) A' +
        'S DATETIME),120)'
      #9'GROUP BY '
      #9#9'YEAR(CTL.bidsubmitted)) R '
      
        #9'LEFT OUTER JOIN ProductLinesMonthlyKPI K ON K.Year = @YEAR AND ' +
        'K.ProductLineID = 1'
      ''
      'UNION ALL'
      ''
      'SELECT R.*'
      
        #9',CASE WHEN K.M1Sold  * @JANFACTOR <> 0 THEN ((R.Jan/(K.M1Sold  ' +
        '* @JANFACTOR)) * 100) ELSE 0 END JanGoal'
      
        #9',CASE WHEN K.M2Sold  * @FEBFACTOR <> 0 THEN ((R.Feb/(K.M2Sold  ' +
        '* @FEBFACTOR)) * 100) ELSE 0 END FebGoal'
      
        #9',CASE WHEN K.M3Sold  * @MARFACTOR <> 0 THEN ((R.Mar/(K.M3Sold  ' +
        '* @MARFACTOR)) * 100) ELSE 0 END MarGoal'
      
        #9',CASE WHEN K.M4Sold  * @APRFACTOR <> 0 THEN ((R.Apr/(K.M4Sold  ' +
        '* @APRFACTOR)) * 100) ELSE 0 END AprGoal'
      
        #9',CASE WHEN K.M5Sold  * @MAYFACTOR <> 0 THEN ((R.May/(K.M5Sold  ' +
        '* @MAYFACTOR)) * 100) ELSE 0 END MayGoal'
      
        #9',CASE WHEN K.M6Sold  * @JUNFACTOR <> 0 THEN ((R.Jun/(K.M6Sold  ' +
        '* @JUNFACTOR)) * 100) ELSE 0 END JunGoal'
      
        #9',CASE WHEN K.M7Sold  * @JULFACTOR <> 0 THEN ((R.Jul/(K.M7Sold  ' +
        '* @JULFACTOR)) * 100) ELSE 0 END JulGoal'
      
        #9',CASE WHEN K.M8Sold  * @AUGFACTOR <> 0 THEN ((R.Aug/(K.M8Sold  ' +
        '* @AUGFACTOR)) * 100) ELSE 0 END AugGoal'
      
        #9',CASE WHEN K.M9Sold  * @SEPFACTOR <> 0 THEN ((R.Sep/(K.M9Sold  ' +
        '* @SEPFACTOR)) * 100) ELSE 0 END SepGoal'
      
        #9',CASE WHEN K.M10Sold * @OCTFACTOR <> 0 THEN ((R.Oct/(K.M10Sold ' +
        '* @OCTFACTOR)) * 100) ELSE 0 END OctGoal'
      
        #9',CASE WHEN K.M11Sold * @NOVFACTOR <> 0 THEN ((R.Nov/(K.M11Sold ' +
        '* @NOVFACTOR)) * 100) ELSE 0 END NovGoal'
      
        #9',CASE WHEN K.M12Sold * @DECFACTOR <> 0 THEN ((R.Dec/(K.M12Sold ' +
        '* @DECFACTOR)) * 100) ELSE 0 END DecGoal'
      
        #9',(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,' +
        '0)+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) AS TotalPCT'
      
        #9',(ISNULL(K.M1Sold,0)+ISNULL(K.M2Sold,0)+ISNULL(K.M3Sold,0)+ISNU' +
        'LL(K.M4Sold,0)+ISNULL(K.M5Sold,0)+ISNULL(K.M6Sold,0)+'
      
        #9#9'ISNULL(K.M7Sold,0)+ISNULL(K.M8Sold,0)+ISNULL(K.M9Sold,0)+ISNUL' +
        'L(K.M10Sold,0)+ISNULL(K.M11Sold,0)+ISNULL(K.M12Sold,0)) AS Total' +
        'KPI'
      
        #9',CASE WHEN ((ISNULL(K.M1Sold,0)+ISNULL(K.M2Sold,0)+ISNULL(K.M3S' +
        'old,0)+ISNULL(K.M4Sold,0)+ISNULL(K.M5Sold,0)+ISNULL(K.M6Sold,0)+'
      
        #9#9#9#9'  ISNULL(K.M7Sold,0)+ISNULL(K.M8Sold,0)+ISNULL(K.M9Sold,0)+I' +
        'SNULL(K.M10Sold,0)+ISNULL(K.M11Sold,0)+ISNULL(K.M12Sold,0)) * @T' +
        'HISYEARFACTOR) = 0 THEN 0 '
      #9#9'ELSE'
      
        #9'(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,0' +
        ')+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) / '
      
        #9#9#9'((ISNULL(K.M1Sold,0)+ISNULL(K.M2Sold,0)+ISNULL(K.M3Sold,0)+IS' +
        'NULL(K.M4Sold,0)+ISNULL(K.M5Sold,0)+ISNULL(K.M6Sold,0)+'
      
        #9#9'ISNULL(K.M7Sold,0)+ISNULL(K.M8Sold,0)+ISNULL(K.M9Sold,0)+ISNUL' +
        'L(K.M10Sold,0)+ISNULL(K.M11Sold,0)+ISNULL(K.M12Sold,0)) * @THISY' +
        'EARFACTOR) * 100 END AS TotalGoal'
      'FROM'
      #9'(SELECT '
      #9#9' YEAR(JD.Approved_Sales) AS LoginYear'
      #9#9','#39'Sold'#39' AS BidSoldFinal'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Approved_Sales) =  1 THEN JD.Sales_Amo' +
        'unt END) AS Jan'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Approved_Sales) =  2 THEN JD.Sales_Amo' +
        'unt END) AS Feb'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Approved_Sales) =  3 THEN JD.Sales_Amo' +
        'unt END) AS Mar'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Approved_Sales) =  4 THEN JD.Sales_Amo' +
        'unt END) AS Apr'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Approved_Sales) =  5 THEN JD.Sales_Amo' +
        'unt END) AS May'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Approved_Sales) =  6 THEN JD.Sales_Amo' +
        'unt END) AS Jun'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Approved_Sales) =  7 THEN JD.Sales_Amo' +
        'unt END) AS Jul'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Approved_Sales) =  8 THEN JD.Sales_Amo' +
        'unt END) AS Aug'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Approved_Sales) =  9 THEN JD.Sales_Amo' +
        'unt END) AS Sep'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Approved_Sales) = 10 THEN JD.Sales_Amo' +
        'unt END) AS Oct'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Approved_Sales) = 11 THEN JD.Sales_Amo' +
        'unt END) AS Nov'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Approved_Sales) = 12 THEN JD.Sales_Amo' +
        'unt END) AS Dec'
      #9#9',SUM(JD.Sales_Amount) AS TotalAmount'
      #9'FROM PCJobData JD'
      #9'WHERE Sales_Initial NOT IN ('#39'PD'#39','#39'PT'#39')'
      #9#9'AND YEAR(JD.Approved_Sales) = @YEAR'
      
        '        AND CONVERT(VARCHAR(10),JD.Approved_Sales,120) <= CONVER' +
        'T(VARCHAR(10),CAST(CAST(MONTH(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+CAS' +
        'T(DAY(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+ CAST(@YEAR AS VARCHAR(4)) ' +
        'AS DATETIME),120)'
      #9'GROUP BY '
      #9#9'YEAR(JD.Approved_Sales)) R'
      
        #9'LEFT OUTER JOIN ProductLinesMonthlyKPI K ON K.Year = @YEAR AND ' +
        'K.ProductLineID = 1'
      ''
      'UNION ALL'
      'SELECT R.*'
      
        #9',CASE WHEN K.M1Finalized  * @JANFACTOR <> 0 THEN ((R.Jan/(K.M1F' +
        'inalized * @JANFACTOR)) * 100) ELSE 0 END JanGoal'
      
        #9',CASE WHEN K.M2Finalized  * @FEBFACTOR <> 0 THEN ((R.Feb/(K.M2F' +
        'inalized * @FEBFACTOR)) * 100) ELSE 0 END FebGoal'
      
        #9',CASE WHEN K.M3Finalized  * @MARFACTOR <> 0 THEN ((R.Mar/(K.M3F' +
        'inalized * @MARFACTOR)) * 100) ELSE 0 END MarGoal'
      
        #9',CASE WHEN K.M4Finalized  * @APRFACTOR <> 0 THEN ((R.Apr/(K.M4F' +
        'inalized * @APRFACTOR)) * 100) ELSE 0 END AprGoal'
      
        #9',CASE WHEN K.M5Finalized  * @MAYFACTOR <> 0 THEN ((R.May/(K.M5F' +
        'inalized * @MAYFACTOR)) * 100) ELSE 0 END MayGoal'
      
        #9',CASE WHEN K.M6Finalized  * @JUNFACTOR <> 0 THEN ((R.Jun/(K.M6F' +
        'inalized * @JUNFACTOR)) * 100) ELSE 0 END JunGoal'
      
        #9',CASE WHEN K.M7Finalized  * @JULFACTOR <> 0 THEN ((R.Jul/(K.M7F' +
        'inalized * @JULFACTOR)) * 100) ELSE 0 END JulGoal'
      
        #9',CASE WHEN K.M8Finalized  * @AUGFACTOR <> 0 THEN ((R.Aug/(K.M8F' +
        'inalized * @AUGFACTOR)) * 100) ELSE 0 END AugGoal'
      
        #9',CASE WHEN K.M9Finalized  * @SEPFACTOR <> 0 THEN ((R.Sep/(K.M9F' +
        'inalized * @SEPFACTOR)) * 100) ELSE 0 END SepGoal'
      
        #9',CASE WHEN K.M10Finalized * @OCTFACTOR <> 0 THEN ((R.Oct/(K.M10' +
        'Finalized * @OCTFACTOR)) * 100) ELSE 0 END OctGoal'
      
        #9',CASE WHEN K.M11Finalized * @NOVFACTOR <> 0 THEN ((R.Nov/(K.M11' +
        'Finalized * @NOVFACTOR)) * 100) ELSE 0 END NovGoal'
      
        #9',CASE WHEN K.M12Finalized * @DECFACTOR <> 0 THEN ((R.Dec/(K.M12' +
        'Finalized * @DECFACTOR)) * 100) ELSE 0 END DecGoal'
      
        #9',(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,' +
        '0)+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) AS TotalPCT'
      
        #9',(ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalized,0)+ISNULL(K.M3Fi' +
        'nalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5Finalized,0)+ISNUL' +
        'L(K.M6Finalized,0)+'
      
        #9#9'ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M9Fin' +
        'alized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+ISNU' +
        'LL(K.M12Finalized,0)) AS TotalKPI'
      
        #9',CASE WHEN ((ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalized,0)+IS' +
        'NULL(K.M3Finalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5Finaliz' +
        'ed,0)+ISNULL(K.M6Finalized,0)+'
      
        #9#9#9#9'  ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M' +
        '9Finalized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+' +
        'ISNULL(K.M12Finalized,0)) * @THISYEARFACTOR) = 0 THEN 0 '
      #9#9'ELSE'
      
        #9'(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,0' +
        ')+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) / '
      
        #9#9#9'((ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalized,0)+ISNULL(K.M3' +
        'Finalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5Finalized,0)+ISN' +
        'ULL(K.M6Finalized,0)+'
      
        #9#9'ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M9Fin' +
        'alized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+ISNU' +
        'LL(K.M12Finalized,0)) * @THISYEARFACTOR) * 100 END AS TotalGoal'
      'FROM'
      #9'('
      #9'SELECT '
      #9#9' YEAR(JD.Finalized_Sales) AS LoginYear'
      #9#9','#39'Finalized'#39' AS BidSoldFinal'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  1 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Jan'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  2 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Feb'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  3 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Mar'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  4 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Apr'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  5 THEN JD.Finalize' +
        'd_Sales_Amount END) AS May'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  6 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Jun'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  7 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Jul'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  8 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Aug'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  9 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Sep'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) = 10 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Oct'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) = 11 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Nov'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) = 12 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Dec'
      #9#9',SUM(JD.Finalized_Sales_Amount) AS TotalAmount'
      #9'FROM PCJobData JD'
      #9'WHERE Sales_Initial NOT IN ('#39'PD'#39','#39'PT'#39')'
      #9#9'AND YEAR(JD.Finalized_Sales) = @YEAR'
      
        '        AND CONVERT(VARCHAR(10),JD.Finalized_Sales,120) <= CONVE' +
        'RT(VARCHAR(10),CAST(CAST(MONTH(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+CA' +
        'ST(DAY(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+ CAST(@YEAR AS VARCHAR(4))' +
        ' AS DATETIME),120)'
      #9'GROUP BY '
      #9#9'YEAR(JD.Finalized_Sales)) R'
      
        #9'LEFT OUTER JOIN ProductLinesMonthlyKPI K ON K.Year = @YEAR AND ' +
        'K.ProductLineID = 1'
      '')
    Left = 664
    Top = 215
    ParamData = <
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2022
      end>
  end
  object qryTwoYearsOverall: TFDQuery
    Connection = dmCustomSalesGoalReport.comMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @YEAR INT = :Year'
      'DECLARE @TOTALMONTHDAYS FLOAT'
      'DECLARE @MONTHDAYSOFAR  FLOAT'
      'DECLARE @JANFACTOR FLOAT = 1'
      'DECLARE @FEBFACTOR FLOAT = 1'
      'DECLARE @MARFACTOR FLOAT = 1'
      'DECLARE @APRFACTOR FLOAT = 1'
      'DECLARE @MAYFACTOR FLOAT = 1'
      'DECLARE @JUNFACTOR FLOAT = 1'
      'DECLARE @JULFACTOR FLOAT = 1'
      'DECLARE @AUGFACTOR FLOAT = 1'
      'DECLARE @SEPFACTOR FLOAT = 1'
      'DECLARE @OCTFACTOR FLOAT = 1'
      'DECLARE @NOVFACTOR FLOAT = 1'
      'DECLARE @DECFACTOR FLOAT = 1'
      'DECLARE @MONTHFACTOR FLOAT'
      ''
      'DECLARE @THISYEARDAYS FLOAT'
      'DECLARE @THISYEARDAYSOFAR  FLOAT'
      'DECLARE @THISYEARFACTOR FLOAT = 1'
      ''
      'SET @TOTALMONTHDAYS = '
      #9'(SELECT COUNT(ID) AS DaysInMonth'
      #9' FROM Calendar'
      #9' WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND MONTH(CalendarDays) = MONTH(GETDATE())'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @MONTHDAYSOFAR ='
      #9'(SELECT COUNT(ID) AS DaysCount'
      #9'FROM Calendar'
      #9'WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND MONTH(CalendarDays) = MONTH(GETDATE())'
      
        #9#9'AND CONVERT(VARCHAR(10),CalendarDays,120) <= CONVERT(VARCHAR(1' +
        '0),GETDATE(),120)'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @THISYEARDAYS = '
      #9'(SELECT COUNT(ID) AS DaysInMonth'
      #9' FROM Calendar'
      #9' WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @THISYEARDAYSOFAR ='
      #9'(SELECT COUNT(ID) AS DaysCount'
      #9'FROM Calendar'
      #9'WHERE YEAR(CalendarDays) = @YEAR'
      
        #9#9'AND CONVERT(VARCHAR(10),CalendarDays,120) <= CONVERT(VARCHAR(1' +
        '0),GETDATE(),120)'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      
        '--SELECT @TOTALMONTHDAYS AS TotalMonthDays, @MONTHDAYSOFAR AS Mo' +
        'nthDaysSoFar, '
      
        '--'#9'@THISYEARDAYS AS ThisYearDays, @THISYEARDAYSOFAR AS DaysThisY' +
        'earSoFar,'
      ''
      
        'SET @MONTHFACTOR = 1 --(CASE WHEN @TOTALMONTHDAYS = 0 THEN 0 ELS' +
        'E @MONTHDAYSOFAR / @TOTALMONTHDAYS END)'
      ''
      
        'SET @THISYEARFACTOR = 1 --(CASE WHEN @THISYEARDAYS = 0 THEN 0 EL' +
        'SE @THISYEARDAYSOFAR / @THISYEARDAYS END)'
      ''
      'IF MONTH(GETDATE()) = 1 '
      #9'SET @JANFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 2 '
      #9'SET @FEBFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 3 '
      #9'SET @MARFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 4'
      #9'SET @APRFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 5 '
      #9'SET @MAYFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 6'
      #9'SET @JUNFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 7'
      #9'SET @JULFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 8 '
      #9'SET @AUGFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 9 '
      #9'SET @SEPFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 10 '
      #9'SET'#9'@OCTFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 11 '
      #9'SET'#9'@NOVFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 12 '
      #9'SET'#9'@DECFACTOR = @MONTHFACTOR '
      ''
      '--SELECT'
      '--'#9'@JANFACTOR AS JanFactor'
      '--'#9',@FEBFACTOR AS FebFactor'
      '--'#9',@MARFACTOR AS MarFactor'
      '--'#9',@APRFACTOR AS AprFactor'
      '--'#9',@MAYFACTOR AS MayFactor'
      '--'#9',@JUNFACTOR AS JunFactor'
      '--'#9',@JULFACTOR AS JulFactor'
      '--'#9',@AUGFACTOR AS AugFactor'
      '--'#9',@SEPFACTOR AS SepFactor'
      '--'#9',@OCTFACTOR AS OctFactor'
      '--'#9',@NOVFACTOR AS NovFactor'
      '--'#9',@DECFACTOR AS DecFactor'
      '--'#9',@THISYEARFACTOR AS ThisYearFactor'
      ''
      'SELECT R.*'
      
        #9',CASE WHEN K.M1Bid  * @JANFACTOR <> 0 THEN ((R.Jan/(K.M1Bid  * ' +
        '@JANFACTOR)) * 100) ELSE 0 END JanGoal'
      
        #9',CASE WHEN K.M2Bid  * @FEBFACTOR <> 0 THEN ((R.Feb/(K.M2Bid  * ' +
        '@FEBFACTOR)) * 100) ELSE 0 END FebGoal'
      
        #9',CASE WHEN K.M3Bid  * @MARFACTOR <> 0 THEN ((R.Mar/(K.M3Bid  * ' +
        '@MARFACTOR)) * 100) ELSE 0 END MarGoal'
      
        #9',CASE WHEN K.M4Bid  * @APRFACTOR <> 0 THEN ((R.Apr/(K.M4Bid  * ' +
        '@APRFACTOR)) * 100) ELSE 0 END AprGoal'
      
        #9',CASE WHEN K.M5Bid  * @MAYFACTOR <> 0 THEN ((R.May/(K.M5Bid  * ' +
        '@MAYFACTOR)) * 100) ELSE 0 END MayGoal'
      
        #9',CASE WHEN K.M6Bid  * @JUNFACTOR <> 0 THEN ((R.Jun/(K.M6Bid  * ' +
        '@JUNFACTOR)) * 100) ELSE 0 END JunGoal'
      
        #9',CASE WHEN K.M7Bid  * @JULFACTOR <> 0 THEN ((R.Jul/(K.M7Bid  * ' +
        '@JULFACTOR)) * 100) ELSE 0 END JulGoal'
      
        #9',CASE WHEN K.M8Bid  * @AUGFACTOR <> 0 THEN ((R.Aug/(K.M8Bid  * ' +
        '@AUGFACTOR)) * 100) ELSE 0 END AugGoal'
      
        #9',CASE WHEN K.M9Bid  * @SEPFACTOR <> 0 THEN ((R.Sep/(K.M9Bid  * ' +
        '@SEPFACTOR)) * 100) ELSE 0 END SepGoal'
      
        #9',CASE WHEN K.M10Bid * @OCTFACTOR <> 0 THEN ((R.Oct/(K.M10Bid * ' +
        '@OCTFACTOR)) * 100) ELSE 0 END OctGoal'
      
        #9',CASE WHEN K.M11Bid * @NOVFACTOR <> 0 THEN ((R.Nov/(K.M11Bid * ' +
        '@NOVFACTOR)) * 100) ELSE 0 END NovGoal'
      
        #9',CASE WHEN K.M12Bid * @DECFACTOR<> 0 THEN ((R.Dec/(K.M12Bid * @' +
        'DECFACTOR)) * 100) ELSE 0 END DecGoal'
      
        #9',(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,' +
        '0)+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) AS TotalPCT'
      
        #9',(ISNULL(K.M1Bid,0)+ISNULL(K.M2Bid,0)+ISNULL(K.M3Bid,0)+ISNULL(' +
        'K.M4Bid,0)+ISNULL(K.M5Bid,0)+ISNULL(K.M6Bid,0)+'
      
        #9#9'ISNULL(K.M7Bid,0)+ISNULL(K.M8Bid,0)+ISNULL(K.M9Bid,0)+ISNULL(K' +
        '.M10Bid,0)+ISNULL(K.M11Bid,0)+ISNULL(K.M12Bid,0)) AS TotalKPI'
      
        #9',CASE WHEN ((ISNULL(K.M1Bid,0)+ISNULL(K.M2Bid,0)+ISNULL(K.M3Bid' +
        ',0)+ISNULL(K.M4Bid,0)+ISNULL(K.M5Bid,0)+ISNULL(K.M6Bid,0)+'
      
        #9#9#9#9'  ISNULL(K.M7Bid,0)+ISNULL(K.M8Bid,0)+ISNULL(K.M9Bid,0)+ISNU' +
        'LL(K.M10Bid,0)+ISNULL(K.M11Bid,0)+ISNULL(K.M12Bid,0)) * @THISYEA' +
        'RFACTOR) = 0 THEN 0 '
      #9#9'ELSE'
      
        #9'(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,0' +
        ')+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) / '
      
        #9#9#9'((ISNULL(K.M1Bid,0)+ISNULL(K.M2Bid,0)+ISNULL(K.M3Bid,0)+ISNUL' +
        'L(K.M4Bid,0)+ISNULL(K.M5Bid,0)+ISNULL(K.M6Bid,0)+'
      
        #9#9'ISNULL(K.M7Bid,0)+ISNULL(K.M8Bid,0)+ISNULL(K.M9Bid,0)+ISNULL(K' +
        '.M10Bid,0)+ISNULL(K.M11Bid,0)+ISNULL(K.M12Bid,0)) * @THISYEARFAC' +
        'TOR) * 100 END AS TotalGoal'
      'FROM'
      #9'(SELECT '
      #9#9' YEAR(CTL.bidsubmitted) AS LoginYear'
      #9#9','#39'Bid'#39' AS BidSoldFinal'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) =  1 THEN CTL.bidamount' +
        ' END) AS Jan'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) =  2 THEN CTL.bidamount' +
        ' END) AS Feb'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) =  3 THEN CTL.bidamount' +
        ' END) AS Mar'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) =  4 THEN CTL.bidamount' +
        ' END) AS Apr'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) =  5 THEN CTL.bidamount' +
        ' END) AS May'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) =  6 THEN CTL.bidamount' +
        ' END) AS Jun'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) =  7 THEN CTL.bidamount' +
        ' END) AS Jul'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) =  8 THEN CTL.bidamount' +
        ' END) AS Aug'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) =  9 THEN CTL.bidamount' +
        ' END) AS Sep'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) = 10 THEN CTL.bidamount' +
        ' END) AS Oct'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) = 11 THEN CTL.bidamount' +
        ' END) AS Nov'
      
        #9#9',SUM(CASE WHEN MONTH(CTL.bidsubmitted) = 12 THEN CTL.bidamount' +
        ' END) AS Dec'
      #9#9',SUM(CTL.bidamount) AS TotalAmount'
      #9'FROM PCJobData JD'
      #9#9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'WHERE Sales_Initial NOT IN ('#39'PD'#39','#39'PT'#39')'
      #9#9'AND YEAR(CTL.bidsubmitted) = @YEAR'
      
        '        AND CONVERT(VARCHAR(10),CTL.bidsubmitted,120) <= CONVERT' +
        '(VARCHAR(10),CAST(CAST(MONTH(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+CAST' +
        '(DAY(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+ CAST(@YEAR AS VARCHAR(4)) A' +
        'S DATETIME),120)'
      #9'GROUP BY '
      #9#9'YEAR(CTL.bidsubmitted)) R '
      
        #9'LEFT OUTER JOIN ProductLinesMonthlyKPI K ON K.Year = @YEAR AND ' +
        'K.ProductLineID = 1'
      ''
      'UNION ALL'
      ''
      'SELECT R.*'
      
        #9',CASE WHEN K.M1Sold  * @JANFACTOR <> 0 THEN ((R.Jan/(K.M1Sold  ' +
        '* @JANFACTOR)) * 100) ELSE 0 END JanGoal'
      
        #9',CASE WHEN K.M2Sold  * @FEBFACTOR <> 0 THEN ((R.Feb/(K.M2Sold  ' +
        '* @FEBFACTOR)) * 100) ELSE 0 END FebGoal'
      
        #9',CASE WHEN K.M3Sold  * @MARFACTOR <> 0 THEN ((R.Mar/(K.M3Sold  ' +
        '* @MARFACTOR)) * 100) ELSE 0 END MarGoal'
      
        #9',CASE WHEN K.M4Sold  * @APRFACTOR <> 0 THEN ((R.Apr/(K.M4Sold  ' +
        '* @APRFACTOR)) * 100) ELSE 0 END AprGoal'
      
        #9',CASE WHEN K.M5Sold  * @MAYFACTOR <> 0 THEN ((R.May/(K.M5Sold  ' +
        '* @MAYFACTOR)) * 100) ELSE 0 END MayGoal'
      
        #9',CASE WHEN K.M6Sold  * @JUNFACTOR <> 0 THEN ((R.Jun/(K.M6Sold  ' +
        '* @JUNFACTOR)) * 100) ELSE 0 END JunGoal'
      
        #9',CASE WHEN K.M7Sold  * @JULFACTOR <> 0 THEN ((R.Jul/(K.M7Sold  ' +
        '* @JULFACTOR)) * 100) ELSE 0 END JulGoal'
      
        #9',CASE WHEN K.M8Sold  * @AUGFACTOR <> 0 THEN ((R.Aug/(K.M8Sold  ' +
        '* @AUGFACTOR)) * 100) ELSE 0 END AugGoal'
      
        #9',CASE WHEN K.M9Sold  * @SEPFACTOR <> 0 THEN ((R.Sep/(K.M9Sold  ' +
        '* @SEPFACTOR)) * 100) ELSE 0 END SepGoal'
      
        #9',CASE WHEN K.M10Sold * @OCTFACTOR <> 0 THEN ((R.Oct/(K.M10Sold ' +
        '* @OCTFACTOR)) * 100) ELSE 0 END OctGoal'
      
        #9',CASE WHEN K.M11Sold * @NOVFACTOR <> 0 THEN ((R.Nov/(K.M11Sold ' +
        '* @NOVFACTOR)) * 100) ELSE 0 END NovGoal'
      
        #9',CASE WHEN K.M12Sold * @DECFACTOR <> 0 THEN ((R.Dec/(K.M12Sold ' +
        '* @DECFACTOR)) * 100) ELSE 0 END DecGoal'
      
        #9',(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,' +
        '0)+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) AS TotalPCT'
      
        #9',(ISNULL(K.M1Sold,0)+ISNULL(K.M2Sold,0)+ISNULL(K.M3Sold,0)+ISNU' +
        'LL(K.M4Sold,0)+ISNULL(K.M5Sold,0)+ISNULL(K.M6Sold,0)+'
      
        #9#9'ISNULL(K.M7Sold,0)+ISNULL(K.M8Sold,0)+ISNULL(K.M9Sold,0)+ISNUL' +
        'L(K.M10Sold,0)+ISNULL(K.M11Sold,0)+ISNULL(K.M12Sold,0)) AS Total' +
        'KPI'
      
        #9',CASE WHEN ((ISNULL(K.M1Sold,0)+ISNULL(K.M2Sold,0)+ISNULL(K.M3S' +
        'old,0)+ISNULL(K.M4Sold,0)+ISNULL(K.M5Sold,0)+ISNULL(K.M6Sold,0)+'
      
        #9#9#9#9'  ISNULL(K.M7Sold,0)+ISNULL(K.M8Sold,0)+ISNULL(K.M9Sold,0)+I' +
        'SNULL(K.M10Sold,0)+ISNULL(K.M11Sold,0)+ISNULL(K.M12Sold,0)) * @T' +
        'HISYEARFACTOR) = 0 THEN 0 '
      #9#9'ELSE'
      
        #9'(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,0' +
        ')+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) / '
      
        #9#9#9'((ISNULL(K.M1Sold,0)+ISNULL(K.M2Sold,0)+ISNULL(K.M3Sold,0)+IS' +
        'NULL(K.M4Sold,0)+ISNULL(K.M5Sold,0)+ISNULL(K.M6Sold,0)+'
      
        #9#9'ISNULL(K.M7Sold,0)+ISNULL(K.M8Sold,0)+ISNULL(K.M9Sold,0)+ISNUL' +
        'L(K.M10Sold,0)+ISNULL(K.M11Sold,0)+ISNULL(K.M12Sold,0)) * @THISY' +
        'EARFACTOR) * 100 END AS TotalGoal'
      'FROM'
      #9'(SELECT '
      #9#9' YEAR(JD.Approved_Sales) AS LoginYear'
      #9#9','#39'Sold'#39' AS BidSoldFinal'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Approved_Sales) =  1 THEN JD.Sales_Amo' +
        'unt END) AS Jan'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Approved_Sales) =  2 THEN JD.Sales_Amo' +
        'unt END) AS Feb'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Approved_Sales) =  3 THEN JD.Sales_Amo' +
        'unt END) AS Mar'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Approved_Sales) =  4 THEN JD.Sales_Amo' +
        'unt END) AS Apr'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Approved_Sales) =  5 THEN JD.Sales_Amo' +
        'unt END) AS May'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Approved_Sales) =  6 THEN JD.Sales_Amo' +
        'unt END) AS Jun'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Approved_Sales) =  7 THEN JD.Sales_Amo' +
        'unt END) AS Jul'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Approved_Sales) =  8 THEN JD.Sales_Amo' +
        'unt END) AS Aug'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Approved_Sales) =  9 THEN JD.Sales_Amo' +
        'unt END) AS Sep'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Approved_Sales) = 10 THEN JD.Sales_Amo' +
        'unt END) AS Oct'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Approved_Sales) = 11 THEN JD.Sales_Amo' +
        'unt END) AS Nov'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Approved_Sales) = 12 THEN JD.Sales_Amo' +
        'unt END) AS Dec'
      #9#9',SUM(JD.Sales_Amount) AS TotalAmount'
      #9'FROM PCJobData JD'
      #9'WHERE Sales_Initial NOT IN ('#39'PD'#39','#39'PT'#39')'
      #9#9'AND YEAR(JD.Approved_Sales) = @YEAR'
      
        '        AND CONVERT(VARCHAR(10),JD.Approved_Sales,120) <= CONVER' +
        'T(VARCHAR(10),CAST(CAST(MONTH(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+CAS' +
        'T(DAY(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+ CAST(@YEAR AS VARCHAR(4)) ' +
        'AS DATETIME),120)'
      #9'GROUP BY '
      #9#9'YEAR(JD.Approved_Sales)) R'
      
        #9'LEFT OUTER JOIN ProductLinesMonthlyKPI K ON K.Year = @YEAR AND ' +
        'K.ProductLineID = 1'
      ''
      'UNION ALL'
      'SELECT R.*'
      
        #9',CASE WHEN K.M1Finalized  * @JANFACTOR <> 0 THEN ((R.Jan/(K.M1F' +
        'inalized * @JANFACTOR)) * 100) ELSE 0 END JanGoal'
      
        #9',CASE WHEN K.M2Finalized  * @FEBFACTOR <> 0 THEN ((R.Feb/(K.M2F' +
        'inalized * @FEBFACTOR)) * 100) ELSE 0 END FebGoal'
      
        #9',CASE WHEN K.M3Finalized  * @MARFACTOR <> 0 THEN ((R.Mar/(K.M3F' +
        'inalized * @MARFACTOR)) * 100) ELSE 0 END MarGoal'
      
        #9',CASE WHEN K.M4Finalized  * @APRFACTOR <> 0 THEN ((R.Apr/(K.M4F' +
        'inalized * @APRFACTOR)) * 100) ELSE 0 END AprGoal'
      
        #9',CASE WHEN K.M5Finalized  * @MAYFACTOR <> 0 THEN ((R.May/(K.M5F' +
        'inalized * @MAYFACTOR)) * 100) ELSE 0 END MayGoal'
      
        #9',CASE WHEN K.M6Finalized  * @JUNFACTOR <> 0 THEN ((R.Jun/(K.M6F' +
        'inalized * @JUNFACTOR)) * 100) ELSE 0 END JunGoal'
      
        #9',CASE WHEN K.M7Finalized  * @JULFACTOR <> 0 THEN ((R.Jul/(K.M7F' +
        'inalized * @JULFACTOR)) * 100) ELSE 0 END JulGoal'
      
        #9',CASE WHEN K.M8Finalized  * @AUGFACTOR <> 0 THEN ((R.Aug/(K.M8F' +
        'inalized * @AUGFACTOR)) * 100) ELSE 0 END AugGoal'
      
        #9',CASE WHEN K.M9Finalized  * @SEPFACTOR <> 0 THEN ((R.Sep/(K.M9F' +
        'inalized * @SEPFACTOR)) * 100) ELSE 0 END SepGoal'
      
        #9',CASE WHEN K.M10Finalized * @OCTFACTOR <> 0 THEN ((R.Oct/(K.M10' +
        'Finalized * @OCTFACTOR)) * 100) ELSE 0 END OctGoal'
      
        #9',CASE WHEN K.M11Finalized * @NOVFACTOR <> 0 THEN ((R.Nov/(K.M11' +
        'Finalized * @NOVFACTOR)) * 100) ELSE 0 END NovGoal'
      
        #9',CASE WHEN K.M12Finalized * @DECFACTOR <> 0 THEN ((R.Dec/(K.M12' +
        'Finalized * @DECFACTOR)) * 100) ELSE 0 END DecGoal'
      
        #9',(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,' +
        '0)+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) AS TotalPCT'
      
        #9',(ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalized,0)+ISNULL(K.M3Fi' +
        'nalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5Finalized,0)+ISNUL' +
        'L(K.M6Finalized,0)+'
      
        #9#9'ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M9Fin' +
        'alized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+ISNU' +
        'LL(K.M12Finalized,0)) AS TotalKPI'
      
        #9',CASE WHEN ((ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalized,0)+IS' +
        'NULL(K.M3Finalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5Finaliz' +
        'ed,0)+ISNULL(K.M6Finalized,0)+'
      
        #9#9#9#9'  ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M' +
        '9Finalized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+' +
        'ISNULL(K.M12Finalized,0)) * @THISYEARFACTOR) = 0 THEN 0 '
      #9#9'ELSE'
      
        #9'(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,0' +
        ')+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) / '
      
        #9#9#9'((ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalized,0)+ISNULL(K.M3' +
        'Finalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5Finalized,0)+ISN' +
        'ULL(K.M6Finalized,0)+'
      
        #9#9'ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M9Fin' +
        'alized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+ISNU' +
        'LL(K.M12Finalized,0)) * @THISYEARFACTOR) * 100 END AS TotalGoal'
      'FROM'
      #9'('
      #9'SELECT '
      #9#9' YEAR(JD.Finalized_Sales) AS LoginYear'
      #9#9','#39'Finalized'#39' AS BidSoldFinal'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  1 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Jan'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  2 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Feb'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  3 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Mar'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  4 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Apr'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  5 THEN JD.Finalize' +
        'd_Sales_Amount END) AS May'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  6 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Jun'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  7 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Jul'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  8 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Aug'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  9 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Sep'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) = 10 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Oct'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) = 11 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Nov'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) = 12 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Dec'
      #9#9',SUM(JD.Finalized_Sales_Amount) AS TotalAmount'
      #9'FROM PCJobData JD'
      #9'WHERE Sales_Initial NOT IN ('#39'PD'#39','#39'PT'#39')'
      #9#9'AND YEAR(JD.Finalized_Sales) = @YEAR'
      
        '        AND CONVERT(VARCHAR(10),JD.Finalized_Sales,120) <= CONVE' +
        'RT(VARCHAR(10),CAST(CAST(MONTH(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+CA' +
        'ST(DAY(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+ CAST(@YEAR AS VARCHAR(4))' +
        ' AS DATETIME),120)'
      #9'GROUP BY '
      #9#9'YEAR(JD.Finalized_Sales)) R'
      
        #9'LEFT OUTER JOIN ProductLinesMonthlyKPI K ON K.Year = @YEAR AND ' +
        'K.ProductLineID = 1'
      '')
    Left = 664
    Top = 271
    ParamData = <
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2021
      end>
  end
  object dsCurrentYearOverall: TDataSource
    DataSet = qryCurrentYearOverall
    Left = 760
    Top = 167
  end
  object dsLastYearOverall: TDataSource
    DataSet = qryLastYearOverall
    Left = 760
    Top = 215
  end
  object dsTwoYearsOverall: TDataSource
    DataSet = qryTwoYearsOverall
    Left = 760
    Top = 271
  end
  object qryAppliancesOverall: TFDQuery
    Connection = dmCustomSalesGoalReport.comMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @YEAR INT = :Year'
      'DECLARE @TOTALDAYS FLOAT'
      'DECLARE @DAYSOFAR  FLOAT'
      'DECLARE @JANFACTOR FLOAT = 1'
      'DECLARE @FEBFACTOR FLOAT = 1'
      'DECLARE @MARFACTOR FLOAT = 1'
      'DECLARE @APRFACTOR FLOAT = 1'
      'DECLARE @MAYFACTOR FLOAT = 1'
      'DECLARE @JUNFACTOR FLOAT = 1'
      'DECLARE @JULFACTOR FLOAT = 1'
      'DECLARE @AUGFACTOR FLOAT = 1'
      'DECLARE @SEPFACTOR FLOAT = 1'
      'DECLARE @OCTFACTOR FLOAT = 1'
      'DECLARE @NOVFACTOR FLOAT = 1'
      'DECLARE @DECFACTOR FLOAT = 1'
      'DECLARE @MONTHFACTOR FLOAT'
      ''
      'DECLARE @THISYEARDAYS FLOAT'
      'DECLARE @THISYEARDAYSOFAR  FLOAT'
      'DECLARE @THISYEARFACTOR FLOAT = 1'
      ''
      'SET @TOTALDAYS = '
      #9'(SELECT COUNT(ID) AS DaysInMonth'
      #9' FROM Calendar'
      #9' WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND MONTH(CalendarDays) = MONTH(GETDATE())'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @DAYSOFAR ='
      #9'(SELECT COUNT(ID) AS DaysCount'
      #9'FROM Calendar'
      #9'WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND MONTH(CalendarDays) = MONTH(GETDATE())'
      
        #9#9'AND CONVERT(VARCHAR(10),CalendarDays,120) <= CONVERT(VARCHAR(1' +
        '0),GETDATE(),120)'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @THISYEARDAYS = '
      #9'(SELECT COUNT(ID) AS DaysInMonth'
      #9' FROM Calendar'
      #9' WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @THISYEARDAYSOFAR ='
      #9'(SELECT COUNT(ID) AS DaysCount'
      #9'FROM Calendar'
      #9'WHERE YEAR(CalendarDays) = @YEAR'
      
        #9#9'AND CONVERT(VARCHAR(10),CalendarDays,120) <= CONVERT(VARCHAR(1' +
        '0),GETDATE(),120)'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      
        '--SELECT @TOTALMONTHDAYS AS TotalMonthDays, @MONTHDAYSOFAR AS Mo' +
        'nthDaysSoFar, '
      
        '--'#9'@THISYEARDAYS AS ThisYearDays, @THISYEARDAYSOFAR AS DaysThisY' +
        'earSoFar,'
      ''
      
        'SET @MONTHFACTOR = 1 --(CASE WHEN @TOTALDAYS = 0 THEN 0 ELSE @DA' +
        'YSOFAR / @TOTALDAYS END)'
      
        'SET @THISYEARFACTOR = 1 --(CASE WHEN @THISYEARDAYS = 0 THEN 0 EL' +
        'SE @THISYEARDAYSOFAR / @THISYEARDAYS END)'
      ''
      'IF MONTH(GETDATE()) = 1 '
      #9'SET @JANFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 2 '
      #9'SET @FEBFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 3 '
      #9'SET @MARFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 4'
      #9'SET @APRFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 5 '
      #9'SET @MAYFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 6'
      #9'SET @JUNFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 7'
      #9'SET @JULFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 8 '
      #9'SET @AUGFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 9 '
      #9'SET @SEPFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 10 '
      #9'SET'#9'@OCTFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 11 '
      #9'SET'#9'@NOVFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 12 '
      #9'SET'#9'@DECFACTOR = @MONTHFACTOR '
      ''
      '--SELECT'
      '--'#9' @JANFACTOR AS JanFactor'
      '--'#9',@FEBFACTOR AS FebFactor'
      '--'#9',@MARFACTOR AS MarFactor'
      '--'#9',@APRFACTOR AS AprFactor'
      '--'#9',@MAYFACTOR AS MayFactor'
      '--'#9',@JUNFACTOR AS JunFactor'
      '--'#9',@JULFACTOR AS JulFactor'
      '--'#9',@AUGFACTOR AS AugFactor'
      '--'#9',@SEPFACTOR AS SepFactor'
      '--'#9',@OCTFACTOR AS OctFactor'
      '--'#9',@NOVFACTOR AS NovFactor'
      '--'#9',@DECFACTOR AS DecFactor'
      '--'#9',@THISYEARFACTOR AS ThisYearFactor'
      ''
      'SELECT R.*'
      
        #9',CASE WHEN K.M1Bid  * @JANFACTOR <> 0 THEN ((R.Jan/(K.M1Bid  * ' +
        '@JANFACTOR)) * 100) ELSE 0 END JanGoal'
      
        #9',CASE WHEN K.M2Bid  * @FEBFACTOR <> 0 THEN ((R.Feb/(K.M2Bid  * ' +
        '@FEBFACTOR)) * 100) ELSE 0 END FebGoal'
      
        #9',CASE WHEN K.M3Bid  * @MARFACTOR <> 0 THEN ((R.Mar/(K.M3Bid  * ' +
        '@MARFACTOR)) * 100) ELSE 0 END MarGoal'
      
        #9',CASE WHEN K.M4Bid  * @APRFACTOR <> 0 THEN ((R.Apr/(K.M4Bid  * ' +
        '@APRFACTOR)) * 100) ELSE 0 END AprGoal'
      
        #9',CASE WHEN K.M5Bid  * @MAYFACTOR <> 0 THEN ((R.May/(K.M5Bid  * ' +
        '@MAYFACTOR)) * 100) ELSE 0 END MayGoal'
      
        #9',CASE WHEN K.M6Bid  * @JUNFACTOR <> 0 THEN ((R.Jun/(K.M6Bid  * ' +
        '@JUNFACTOR)) * 100) ELSE 0 END JunGoal'
      
        #9',CASE WHEN K.M7Bid  * @JULFACTOR <> 0 THEN ((R.Jul/(K.M7Bid  * ' +
        '@JULFACTOR)) * 100) ELSE 0 END JulGoal'
      
        #9',CASE WHEN K.M8Bid  * @AUGFACTOR <> 0 THEN ((R.Aug/(K.M8Bid  * ' +
        '@AUGFACTOR)) * 100) ELSE 0 END AugGoal'
      
        #9',CASE WHEN K.M9Bid  * @SEPFACTOR <> 0 THEN ((R.Sep/(K.M9Bid  * ' +
        '@SEPFACTOR)) * 100) ELSE 0 END SepGoal'
      
        #9',CASE WHEN K.M10Bid * @OCTFACTOR <> 0 THEN ((R.Oct/(K.M10Bid * ' +
        '@OCTFACTOR)) * 100) ELSE 0 END OctGoal'
      
        #9',CASE WHEN K.M11Bid * @NOVFACTOR <> 0 THEN ((R.Nov/(K.M11Bid * ' +
        '@NOVFACTOR)) * 100) ELSE 0 END NovGoal'
      
        #9',CASE WHEN K.M12Bid * @DECFACTOR <> 0 THEN ((R.Dec/(K.M12Bid * ' +
        '@DECFACTOR)) * 100) ELSE 0 END DecGoal'
      
        #9',(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,' +
        '0)+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) AS TotalPCT'
      
        #9',(ISNULL(K.M1Bid,0)+ISNULL(K.M2Bid,0)+ISNULL(K.M3Bid,0)+ISNULL(' +
        'K.M4Bid,0)+ISNULL(K.M5Bid,0)+ISNULL(K.M6Bid,0)+'
      
        #9#9'ISNULL(K.M7Bid,0)+ISNULL(K.M8Bid,0)+ISNULL(K.M9Bid,0)+ISNULL(K' +
        '.M10Bid,0)+ISNULL(K.M11Bid,0)+ISNULL(K.M12Bid,0)) AS TotalKPI'
      
        #9',CASE WHEN ((ISNULL(K.M1Bid,0)+ISNULL(K.M2Bid,0)+ISNULL(K.M3Bid' +
        ',0)+ISNULL(K.M4Bid,0)+ISNULL(K.M5Bid,0)+ISNULL(K.M6Bid,0)+'
      
        #9#9#9#9'  ISNULL(K.M7Bid,0)+ISNULL(K.M8Bid,0)+ISNULL(K.M9Bid,0)+ISNU' +
        'LL(K.M10Bid,0)+ISNULL(K.M11Bid,0)+ISNULL(K.M12Bid,0)) * @THISYEA' +
        'RFACTOR) = 0 THEN 0 '
      #9#9'ELSE'
      
        #9'(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,0' +
        ')+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) / '
      
        #9#9#9'((ISNULL(K.M1Bid,0)+ISNULL(K.M2Bid,0)+ISNULL(K.M3Bid,0)+ISNUL' +
        'L(K.M4Bid,0)+ISNULL(K.M5Bid,0)+ISNULL(K.M6Bid,0)+'
      
        #9#9'ISNULL(K.M7Bid,0)+ISNULL(K.M8Bid,0)+ISNULL(K.M9Bid,0)+ISNULL(K' +
        '.M10Bid,0)+ISNULL(K.M11Bid,0)+ISNULL(K.M12Bid,0)) * @THISYEARFAC' +
        'TOR) * 100 END AS TotalGoal'
      'FROM'
      #9'(SELECT '
      #9#9' YEAR(P.BidSent_Date) AS LoginYear'
      #9#9','#39'Bid'#39' AS BidSoldFinal'
      
        #9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  1 THEN P.BidSent_Amoun' +
        't END) AS Jan'
      
        #9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  2 THEN P.BidSent_Amoun' +
        't END) AS Feb'
      
        #9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  3 THEN P.BidSent_Amoun' +
        't END) AS Mar'
      
        #9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  4 THEN P.BidSent_Amoun' +
        't END) AS Apr'
      
        #9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  5 THEN P.BidSent_Amoun' +
        't END) AS May'
      
        #9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  6 THEN P.BidSent_Amoun' +
        't END) AS Jun'
      
        #9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  7 THEN P.BidSent_Amoun' +
        't END) AS Jul'
      
        #9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  8 THEN P.BidSent_Amoun' +
        't END) AS Aug'
      
        #9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  9 THEN P.BidSent_Amoun' +
        't END) AS Sep'
      
        #9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) = 10 THEN P.BidSent_Amoun' +
        't END) AS Oct'
      
        #9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) = 11 THEN P.BidSent_Amoun' +
        't END) AS Nov'
      
        #9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) = 12 THEN P.BidSent_Amoun' +
        't END) AS Dec'
      #9#9',SUM(P.BidSent_Amount) AS TotalAmount'
      #9'FROM Appliance_Jobs P'
      
        #9#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON JD.' +
        'ID = P.JobID'
      
        ' '#9'WHERE  YEAR(P.BidSent_Date) = @YEAR AND Sales_Initial NOT IN (' +
        #39'PD'#39','#39'PT'#39','#39'EB'#39') '
      #9'GROUP BY '
      #9#9'YEAR(P.BidSent_Date)) R '
      
        #9'LEFT OUTER JOIN ProductLinesMonthlyKPI K ON K.Year = @YEAR AND ' +
        'K.ProductLineID = 2'
      'UNION ALL'
      'SELECT R.*'
      
        #9',CASE WHEN K.M1Sold  * @JANFACTOR <> 0 THEN ((R.Jan/(K.M1Sold  ' +
        '* @JANFACTOR)) * 100) ELSE 0 END JanGoal'
      
        #9',CASE WHEN K.M2Sold  * @FEBFACTOR <> 0 THEN ((R.Feb/(K.M2Sold  ' +
        '* @FEBFACTOR)) * 100) ELSE 0 END FebGoal'
      
        #9',CASE WHEN K.M3Sold  * @MARFACTOR <> 0 THEN ((R.Mar/(K.M3Sold  ' +
        '* @MARFACTOR)) * 100) ELSE 0 END MarGoal'
      
        #9',CASE WHEN K.M4Sold  * @APRFACTOR <> 0 THEN ((R.Apr/(K.M4Sold  ' +
        '* @APRFACTOR)) * 100) ELSE 0 END AprGoal'
      
        #9',CASE WHEN K.M5Sold  * @MAYFACTOR <> 0 THEN ((R.May/(K.M5Sold  ' +
        '* @MAYFACTOR)) * 100) ELSE 0 END MayGoal'
      
        #9',CASE WHEN K.M6Sold  * @JUNFACTOR <> 0 THEN ((R.Jun/(K.M6Sold  ' +
        '* @JUNFACTOR)) * 100) ELSE 0 END JunGoal'
      
        #9',CASE WHEN K.M7Sold  * @JULFACTOR <> 0 THEN ((R.Jul/(K.M7Sold  ' +
        '* @JULFACTOR)) * 100) ELSE 0 END JulGoal'
      
        #9',CASE WHEN K.M8Sold  * @AUGFACTOR <> 0 THEN ((R.Aug/(K.M8Sold  ' +
        '* @AUGFACTOR)) * 100) ELSE 0 END AugGoal'
      
        #9',CASE WHEN K.M9Sold  * @SEPFACTOR <> 0 THEN ((R.Sep/(K.M9Sold  ' +
        '* @SEPFACTOR)) * 100) ELSE 0 END SepGoal'
      
        #9',CASE WHEN K.M10Sold * @OCTFACTOR <> 0 THEN ((R.Oct/(K.M10Sold ' +
        '* @OCTFACTOR)) * 100) ELSE 0 END OctGoal'
      
        #9',CASE WHEN K.M11Sold * @NOVFACTOR <> 0 THEN ((R.Nov/(K.M11Sold ' +
        '* @NOVFACTOR)) * 100) ELSE 0 END NovGoal'
      
        #9',CASE WHEN K.M12Sold * @DECFACTOR <> 0 THEN ((R.Dec/(K.M12Sold ' +
        '* @DECFACTOR)) * 100) ELSE 0 END DecGoal'
      
        #9',(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,' +
        '0)+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) AS TotalPCT'
      
        #9',(ISNULL(K.M1Sold,0)+ISNULL(K.M2Sold,0)+ISNULL(K.M3Sold,0)+ISNU' +
        'LL(K.M4Sold,0)+ISNULL(K.M5Sold,0)+ISNULL(K.M6Sold,0)+'
      
        #9#9'ISNULL(K.M7Sold,0)+ISNULL(K.M8Sold,0)+ISNULL(K.M9Sold,0)+ISNUL' +
        'L(K.M10Sold,0)+ISNULL(K.M11Sold,0)+ISNULL(K.M12Sold,0)) AS Total' +
        'KPI'
      
        #9',CASE WHEN ((ISNULL(K.M1Sold,0)+ISNULL(K.M2Sold,0)+ISNULL(K.M3S' +
        'old,0)+ISNULL(K.M4Sold,0)+ISNULL(K.M5Sold,0)+ISNULL(K.M6Sold,0)+'
      
        #9#9#9#9'  ISNULL(K.M7Sold,0)+ISNULL(K.M8Sold,0)+ISNULL(K.M9Sold,0)+I' +
        'SNULL(K.M10Sold,0)+ISNULL(K.M11Sold,0)+ISNULL(K.M12Sold,0)) * @T' +
        'HISYEARFACTOR) = 0 THEN 0 '
      #9#9'ELSE'
      
        #9'(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,0' +
        ')+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) / '
      
        #9#9#9'((ISNULL(K.M1Sold,0)+ISNULL(K.M2Sold,0)+ISNULL(K.M3Sold,0)+IS' +
        'NULL(K.M4Sold,0)+ISNULL(K.M5Sold,0)+ISNULL(K.M6Sold,0)+'
      
        #9#9'ISNULL(K.M7Sold,0)+ISNULL(K.M8Sold,0)+ISNULL(K.M9Sold,0)+ISNUL' +
        'L(K.M10Sold,0)+ISNULL(K.M11Sold,0)+ISNULL(K.M12Sold,0)) * @THISY' +
        'EARFACTOR) * 100 END AS TotalGoal'
      'FROM'
      #9'(SELECT '
      #9#9' YEAR(P.Sold_Date) AS LoginYear'
      #9#9','#39'Sold'#39' AS SoldSoldFinal'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  1 THEN P.Sold_Amount END)' +
        ' AS Jan'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  2 THEN P.Sold_Amount END)' +
        ' AS Feb'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  3 THEN P.Sold_Amount END)' +
        ' AS Mar'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  4 THEN P.Sold_Amount END)' +
        ' AS Apr'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  5 THEN P.Sold_Amount END)' +
        ' AS May'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  6 THEN P.Sold_Amount END)' +
        ' AS Jun'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  7 THEN P.Sold_Amount END)' +
        ' AS Jul'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  8 THEN P.Sold_Amount END)' +
        ' AS Aug'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  9 THEN P.Sold_Amount END)' +
        ' AS Sep'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) = 10 THEN P.Sold_Amount END)' +
        ' AS Oct'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) = 11 THEN P.Sold_Amount END)' +
        ' AS Nov'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) = 12 THEN P.Sold_Amount END)' +
        ' AS Dec'
      #9#9',SUM(P.Sold_Amount) AS TotalAmount'
      #9'FROM Appliance_Jobs P'
      
        #9#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON JD.' +
        'ID = P.JobID'
      
        ' '#9'WHERE YEAR(P.Sold_Date) = @YEAR AND Sales_Initial NOT IN ('#39'PD'#39 +
        ','#39'PT'#39','#39'EB'#39') '
      #9'GROUP BY '
      #9#9'YEAR(P.Sold_Date)) R '
      
        #9'LEFT OUTER JOIN ProductLinesMonthlyKPI K ON K.Year = @YEAR AND ' +
        'K.ProductLineID = 2'
      'UNION ALL'
      'SELECT R.*'
      
        #9',CASE WHEN K.M1Finalized  * @JANFACTOR <> 0 THEN ((R.Jan/(K.M1F' +
        'inalized * @JANFACTOR)) * 100) ELSE 0 END JanGoal'
      
        #9',CASE WHEN K.M2Finalized  * @FEBFACTOR <> 0 THEN ((R.Feb/(K.M2F' +
        'inalized * @FEBFACTOR)) * 100) ELSE 0 END FebGoal'
      
        #9',CASE WHEN K.M3Finalized  * @MARFACTOR <> 0 THEN ((R.Mar/(K.M3F' +
        'inalized * @MARFACTOR)) * 100) ELSE 0 END MarGoal'
      
        #9',CASE WHEN K.M4Finalized  * @APRFACTOR <> 0 THEN ((R.Apr/(K.M4F' +
        'inalized * @APRFACTOR)) * 100) ELSE 0 END AprGoal'
      
        #9',CASE WHEN K.M5Finalized  * @MAYFACTOR <> 0 THEN ((R.May/(K.M5F' +
        'inalized * @MAYFACTOR)) * 100) ELSE 0 END MayGoal'
      
        #9',CASE WHEN K.M6Finalized  * @JUNFACTOR <> 0 THEN ((R.Jun/(K.M6F' +
        'inalized * @JUNFACTOR)) * 100) ELSE 0 END JunGoal'
      
        #9',CASE WHEN K.M7Finalized  * @JULFACTOR <> 0 THEN ((R.Jul/(K.M7F' +
        'inalized * @JULFACTOR)) * 100) ELSE 0 END JulGoal'
      
        #9',CASE WHEN K.M8Finalized  * @AUGFACTOR <> 0 THEN ((R.Aug/(K.M8F' +
        'inalized * @AUGFACTOR)) * 100) ELSE 0 END AugGoal'
      
        #9',CASE WHEN K.M9Finalized  * @SEPFACTOR <> 0 THEN ((R.Sep/(K.M9F' +
        'inalized * @SEPFACTOR)) * 100) ELSE 0 END SepGoal'
      
        #9',CASE WHEN K.M10Finalized * @OCTFACTOR <> 0 THEN ((R.Oct/(K.M10' +
        'Finalized * @OCTFACTOR)) * 100) ELSE 0 END OctGoal'
      
        #9',CASE WHEN K.M11Finalized * @NOVFACTOR <> 0 THEN ((R.Nov/(K.M11' +
        'Finalized * @NOVFACTOR)) * 100) ELSE 0 END NovGoal'
      
        #9',CASE WHEN K.M12Finalized * @DECFACTOR <> 0 THEN ((R.Dec/(K.M12' +
        'Finalized * @DECFACTOR)) * 100) ELSE 0 END DecGoal'
      
        #9',(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,' +
        '0)+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) AS TotalPCT'
      
        #9',(ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalized,0)+ISNULL(K.M3Fi' +
        'nalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5Finalized,0)+ISNUL' +
        'L(K.M6Finalized,0)+'
      
        #9#9'ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M9Fin' +
        'alized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+ISNU' +
        'LL(K.M12Finalized,0)) AS TotalKPI'
      
        #9',CASE WHEN ((ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalized,0)+IS' +
        'NULL(K.M3Finalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5Finaliz' +
        'ed,0)+ISNULL(K.M6Finalized,0)+'
      
        #9#9#9#9'  ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M' +
        '9Finalized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+' +
        'ISNULL(K.M12Finalized,0)) * @THISYEARFACTOR) = 0 THEN 0 '
      #9#9'ELSE'
      
        #9'(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,0' +
        ')+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) / '
      
        #9#9#9'((ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalized,0)+ISNULL(K.M3' +
        'Finalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5Finalized,0)+ISN' +
        'ULL(K.M6Finalized,0)+'
      
        #9#9'ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M9Fin' +
        'alized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+ISNU' +
        'LL(K.M12Finalized,0)) * @THISYEARFACTOR) * 100 END AS TotalGoal'
      'FROM'
      #9'(SELECT '
      #9#9' YEAR(P.Finalized_Date) AS LoginYear'
      #9#9','#39'Finalized'#39' AS FinalizedFinalizedFinal'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  1 THEN P.Finalized_A' +
        'mount END) AS Jan'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  2 THEN P.Finalized_A' +
        'mount END) AS Feb'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  3 THEN P.Finalized_A' +
        'mount END) AS Mar'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  4 THEN P.Finalized_A' +
        'mount END) AS Apr'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  5 THEN P.Finalized_A' +
        'mount END) AS May'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  6 THEN P.Finalized_A' +
        'mount END) AS Jun'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  7 THEN P.Finalized_A' +
        'mount END) AS Jul'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  8 THEN P.Finalized_A' +
        'mount END) AS Aug'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  9 THEN P.Finalized_A' +
        'mount END) AS Sep'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 10 THEN P.Finalized_A' +
        'mount END) AS Oct'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 11 THEN P.Finalized_A' +
        'mount END) AS Nov'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 12 THEN P.Finalized_A' +
        'mount END) AS Dec'
      #9#9',SUM(P.Finalized_Amount) AS TotalAmount'
      #9'FROM Appliance_Jobs P'
      
        #9#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON JD.' +
        'ID = P.JobID'
      
        ' '#9'WHERE YEAR(P.Finalized_Date) = @YEAR AND Sales_Initial NOT IN ' +
        '('#39'PD'#39','#39'PT'#39','#39'EB'#39') '
      #9'GROUP BY '
      #9#9'YEAR(P.Finalized_Date)) R '
      
        #9'LEFT OUTER JOIN ProductLinesMonthlyKPI K ON K.Year = @YEAR AND ' +
        'K.ProductLineID = 2')
    Left = 672
    Top = 431
    ParamData = <
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2023
      end>
  end
  object dsAppliancesOverall: TDataSource
    DataSet = qryAppliancesOverall
    Left = 768
    Top = 431
  end
  object qryCounterFloorOverall: TFDQuery
    Connection = dmCustomSalesGoalReport.comMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @YEAR INT = :Year'
      'DECLARE @TOTALDAYS FLOAT'
      'DECLARE @DAYSOFAR  FLOAT'
      'DECLARE @JANFACTOR FLOAT = 1'
      'DECLARE @FEBFACTOR FLOAT = 1'
      'DECLARE @MARFACTOR FLOAT = 1'
      'DECLARE @APRFACTOR FLOAT = 1'
      'DECLARE @MAYFACTOR FLOAT = 1'
      'DECLARE @JUNFACTOR FLOAT = 1'
      'DECLARE @JULFACTOR FLOAT = 1'
      'DECLARE @AUGFACTOR FLOAT = 1'
      'DECLARE @SEPFACTOR FLOAT = 1'
      'DECLARE @OCTFACTOR FLOAT = 1'
      'DECLARE @NOVFACTOR FLOAT = 1'
      'DECLARE @DECFACTOR FLOAT = 1'
      'DECLARE @MONTHFACTOR FLOAT'
      ''
      'DECLARE @THISYEARDAYS FLOAT'
      'DECLARE @THISYEARDAYSOFAR  FLOAT'
      'DECLARE @THISYEARFACTOR FLOAT = 1'
      ''
      'SET @TOTALDAYS = '
      #9'(SELECT COUNT(ID) AS DaysInMonth'
      #9' FROM Calendar'
      #9' WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND MONTH(CalendarDays) = MONTH(GETDATE())'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @DAYSOFAR ='
      #9'(SELECT COUNT(ID) AS DaysCount'
      #9'FROM Calendar'
      #9'WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND MONTH(CalendarDays) = MONTH(GETDATE())'
      
        #9#9'AND CONVERT(VARCHAR(10),CalendarDays,120) <= CONVERT(VARCHAR(1' +
        '0),GETDATE(),120)'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @THISYEARDAYS = '
      #9'(SELECT COUNT(ID) AS DaysInMonth'
      #9' FROM Calendar'
      #9' WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @THISYEARDAYSOFAR ='
      #9'(SELECT COUNT(ID) AS DaysCount'
      #9'FROM Calendar'
      #9'WHERE YEAR(CalendarDays) = @YEAR'
      
        #9#9'AND CONVERT(VARCHAR(10),CalendarDays,120) <= CONVERT(VARCHAR(1' +
        '0),GETDATE(),120)'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      
        '--SELECT @TOTALMONTHDAYS AS TotalMonthDays, @MONTHDAYSOFAR AS Mo' +
        'nthDaysSoFar, '
      
        '--'#9'@THISYEARDAYS AS ThisYearDays, @THISYEARDAYSOFAR AS DaysThisY' +
        'earSoFar,'
      ''
      
        'SET @MONTHFACTOR = 1 --(CASE WHEN @TOTALDAYS = 0 THEN 0 ELSE @DA' +
        'YSOFAR / @TOTALDAYS END)'
      
        'SET @THISYEARFACTOR = 1 --(CASE WHEN @THISYEARDAYS = 0 THEN 0 EL' +
        'SE @THISYEARDAYSOFAR / @THISYEARDAYS END)'
      ''
      'IF MONTH(GETDATE()) = 1 '
      #9'SET @JANFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 2 '
      #9'SET @FEBFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 3 '
      #9'SET @MARFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 4'
      #9'SET @APRFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 5 '
      #9'SET @MAYFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 6'
      #9'SET @JUNFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 7'
      #9'SET @JULFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 8 '
      #9'SET @AUGFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 9 '
      #9'SET @SEPFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 10 '
      #9'SET'#9'@OCTFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 11 '
      #9'SET'#9'@NOVFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 12 '
      #9'SET'#9'@DECFACTOR = @MONTHFACTOR '
      ''
      '--SELECT'
      '--'#9' @JANFACTOR AS JanFactor'
      '--'#9',@FEBFACTOR AS FebFactor'
      '--'#9',@MARFACTOR AS MarFactor'
      '--'#9',@APRFACTOR AS AprFactor'
      '--'#9',@MAYFACTOR AS MayFactor'
      '--'#9',@JUNFACTOR AS JunFactor'
      '--'#9',@JULFACTOR AS JulFactor'
      '--'#9',@AUGFACTOR AS AugFactor'
      '--'#9',@SEPFACTOR AS SepFactor'
      '--'#9',@OCTFACTOR AS OctFactor'
      '--'#9',@NOVFACTOR AS NovFactor'
      '--'#9',@DECFACTOR AS DecFactor'
      '--'#9',@THISYEARFACTOR AS ThisYearFactor'
      ''
      'SELECT R.*'
      
        #9',CASE WHEN K.M1Bid  * @JANFACTOR <> 0 THEN ((R.Jan/(K.M1Bid  * ' +
        '@JANFACTOR)) * 100) ELSE 0 END JanGoal'
      
        #9',CASE WHEN K.M2Bid  * @FEBFACTOR <> 0 THEN ((R.Feb/(K.M2Bid  * ' +
        '@FEBFACTOR)) * 100) ELSE 0 END FebGoal'
      
        #9',CASE WHEN K.M3Bid  * @MARFACTOR <> 0 THEN ((R.Mar/(K.M3Bid  * ' +
        '@MARFACTOR)) * 100) ELSE 0 END MarGoal'
      
        #9',CASE WHEN K.M4Bid  * @APRFACTOR <> 0 THEN ((R.Apr/(K.M4Bid  * ' +
        '@APRFACTOR)) * 100) ELSE 0 END AprGoal'
      
        #9',CASE WHEN K.M5Bid  * @MAYFACTOR <> 0 THEN ((R.May/(K.M5Bid  * ' +
        '@MAYFACTOR)) * 100) ELSE 0 END MayGoal'
      
        #9',CASE WHEN K.M6Bid  * @JUNFACTOR <> 0 THEN ((R.Jun/(K.M6Bid  * ' +
        '@JUNFACTOR)) * 100) ELSE 0 END JunGoal'
      
        #9',CASE WHEN K.M7Bid  * @JULFACTOR <> 0 THEN ((R.Jul/(K.M7Bid  * ' +
        '@JULFACTOR)) * 100) ELSE 0 END JulGoal'
      
        #9',CASE WHEN K.M8Bid  * @AUGFACTOR <> 0 THEN ((R.Aug/(K.M8Bid  * ' +
        '@AUGFACTOR)) * 100) ELSE 0 END AugGoal'
      
        #9',CASE WHEN K.M9Bid  * @SEPFACTOR <> 0 THEN ((R.Sep/(K.M9Bid  * ' +
        '@SEPFACTOR)) * 100) ELSE 0 END SepGoal'
      
        #9',CASE WHEN K.M10Bid * @OCTFACTOR <> 0 THEN ((R.Oct/(K.M10Bid * ' +
        '@OCTFACTOR)) * 100) ELSE 0 END OctGoal'
      
        #9',CASE WHEN K.M11Bid * @NOVFACTOR <> 0 THEN ((R.Nov/(K.M11Bid * ' +
        '@NOVFACTOR)) * 100) ELSE 0 END NovGoal'
      
        #9',CASE WHEN K.M12Bid * @DECFACTOR <> 0 THEN ((R.Dec/(K.M12Bid * ' +
        '@DECFACTOR)) * 100) ELSE 0 END DecGoal'
      
        #9',(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,' +
        '0)+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) AS TotalPCT'
      
        #9',(ISNULL(K.M1Bid,0)+ISNULL(K.M2Bid,0)+ISNULL(K.M3Bid,0)+ISNULL(' +
        'K.M4Bid,0)+ISNULL(K.M5Bid,0)+ISNULL(K.M6Bid,0)+'
      
        #9#9'ISNULL(K.M7Bid,0)+ISNULL(K.M8Bid,0)+ISNULL(K.M9Bid,0)+ISNULL(K' +
        '.M10Bid,0)+ISNULL(K.M11Bid,0)+ISNULL(K.M12Bid,0)) AS TotalKPI'
      
        #9',CASE WHEN ((ISNULL(K.M1Bid,0)+ISNULL(K.M2Bid,0)+ISNULL(K.M3Bid' +
        ',0)+ISNULL(K.M4Bid,0)+ISNULL(K.M5Bid,0)+ISNULL(K.M6Bid,0)+'
      
        #9#9#9#9'  ISNULL(K.M7Bid,0)+ISNULL(K.M8Bid,0)+ISNULL(K.M9Bid,0)+ISNU' +
        'LL(K.M10Bid,0)+ISNULL(K.M11Bid,0)+ISNULL(K.M12Bid,0)) * @THISYEA' +
        'RFACTOR) = 0 THEN 0 '
      #9#9'ELSE'
      
        #9'(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,0' +
        ')+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) / '
      
        #9#9#9'((ISNULL(K.M1Bid,0)+ISNULL(K.M2Bid,0)+ISNULL(K.M3Bid,0)+ISNUL' +
        'L(K.M4Bid,0)+ISNULL(K.M5Bid,0)+ISNULL(K.M6Bid,0)+'
      
        #9#9'ISNULL(K.M7Bid,0)+ISNULL(K.M8Bid,0)+ISNULL(K.M9Bid,0)+ISNULL(K' +
        '.M10Bid,0)+ISNULL(K.M11Bid,0)+ISNULL(K.M12Bid,0)) * @THISYEARFAC' +
        'TOR) * 100 END AS TotalGoal'
      'FROM'
      #9'('
      #9'SELECT CF.LoginYear'
      #9#9',CF.BidSoldFinal'
      #9#9',SUM(CF.Jan) AS Jan'
      #9#9',SUM(CF.Feb) AS Feb'
      #9#9',SUM(CF.Mar) AS Mar'
      #9#9',SUM(CF.Apr) AS Apr'
      #9#9',SUM(CF.May) AS May'
      #9#9',SUM(CF.Jun) AS Jun'
      #9#9',SUM(CF.Jul) AS Jul'
      #9#9',SUM(CF.Aug) AS Aug'
      #9#9',SUM(CF.Sep) AS Sep'
      #9#9',SUM(CF.Oct) AS Oct'
      #9#9',SUM(CF.Nov) AS Nov'
      #9#9',SUM(CF.Dec) AS Dec'
      #9#9',SUM(CF.TotalAmount) AS TotalAmount'
      #9'FROM'
      #9#9'('
      #9#9'--SELECT '
      #9#9'--'#9' YEAR(P.BidSent_Date) AS LoginYear'
      #9#9'--'#9','#39'Bid'#39' AS BidSoldFinal'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  1 THEN P.BidSent_Am' +
        'ount END) AS Jan'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  2 THEN P.BidSent_Am' +
        'ount END) AS Feb'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  3 THEN P.BidSent_Am' +
        'ount END) AS Mar'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  4 THEN P.BidSent_Am' +
        'ount END) AS Apr'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  5 THEN P.BidSent_Am' +
        'ount END) AS May'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  6 THEN P.BidSent_Am' +
        'ount END) AS Jun'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  7 THEN P.BidSent_Am' +
        'ount END) AS Jul'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  8 THEN P.BidSent_Am' +
        'ount END) AS Aug'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  9 THEN P.BidSent_Am' +
        'ount END) AS Sep'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) = 10 THEN P.BidSent_Am' +
        'ount END) AS Oct'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) = 11 THEN P.BidSent_Am' +
        'ount END) AS Nov'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) = 12 THEN P.BidSent_Am' +
        'ount END) AS Dec'
      #9#9'--'#9',SUM(P.BidSent_Amount) AS TotalAmount'
      #9#9'--FROM Tile_Jobs P'
      
        #9#9'--'#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON ' +
        'JD.ID = P.JobID'
      
        #9#9'--WHERE YEAR(P.BidSent_Date) = @YEAR AND Sales_Initial NOT IN ' +
        '('#39'PD'#39','#39'PT'#39','#39'EB'#39')'
      #9#9'--GROUP BY '
      #9#9'--'#9'YEAR(P.BidSent_Date)'
      #9#9'--UNION ALL'
      #9#9'--SELECT '
      #9#9'--'#9' YEAR(P.BidSent_Date) AS LoginYear'
      #9#9'--'#9','#39'Bid'#39' AS BidSoldFinal'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  1 THEN P.BidSent_Am' +
        'ount END) AS Jan'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  2 THEN P.BidSent_Am' +
        'ount END) AS Feb'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  3 THEN P.BidSent_Am' +
        'ount END) AS Mar'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  4 THEN P.BidSent_Am' +
        'ount END) AS Apr'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  5 THEN P.BidSent_Am' +
        'ount END) AS May'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  6 THEN P.BidSent_Am' +
        'ount END) AS Jun'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  7 THEN P.BidSent_Am' +
        'ount END) AS Jul'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  8 THEN P.BidSent_Am' +
        'ount END) AS Aug'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  9 THEN P.BidSent_Am' +
        'ount END) AS Sep'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) = 10 THEN P.BidSent_Am' +
        'ount END) AS Oct'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) = 11 THEN P.BidSent_Am' +
        'ount END) AS Nov'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) = 12 THEN P.BidSent_Am' +
        'ount END) AS Dec'
      #9#9'--'#9',SUM(P.BidSent_Amount) AS TotalAmount'
      #9#9'--FROM Wood_Jobs P'
      
        #9#9'--'#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON ' +
        'JD.ID = P.JobID'
      
        #9#9'--WHERE YEAR(P.BidSent_Date) = @YEAR AND Sales_Initial NOT IN ' +
        '('#39'PD'#39','#39'PT'#39','#39'EB'#39')'
      #9#9'--GROUP BY '
      #9#9'--'#9'YEAR(P.BidSent_Date)'
      #9#9'--UNION ALL'#9
      #9#9'--SELECT '
      #9#9'--'#9' YEAR(P.BidSent_Date) AS LoginYear'
      #9#9'--'#9','#39'Bid'#39' AS BidSoldFinal'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  1 THEN P.BidSent_Am' +
        'ount END) AS Jan'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  2 THEN P.BidSent_Am' +
        'ount END) AS Feb'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  3 THEN P.BidSent_Am' +
        'ount END) AS Mar'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  4 THEN P.BidSent_Am' +
        'ount END) AS Apr'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  5 THEN P.BidSent_Am' +
        'ount END) AS May'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  6 THEN P.BidSent_Am' +
        'ount END) AS Jun'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  7 THEN P.BidSent_Am' +
        'ount END) AS Jul'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  8 THEN P.BidSent_Am' +
        'ount END) AS Aug'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  9 THEN P.BidSent_Am' +
        'ount END) AS Sep'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) = 10 THEN P.BidSent_Am' +
        'ount END) AS Oct'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) = 11 THEN P.BidSent_Am' +
        'ount END) AS Nov'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.BidSent_Date) = 12 THEN P.BidSent_Am' +
        'ount END) AS Dec'
      #9#9'--'#9',SUM(P.BidSent_Amount) AS TotalAmount'
      #9#9'--FROM Carpet_Jobs P'
      
        #9#9'--'#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON ' +
        'JD.ID = P.JobID'
      
        #9#9'--WHERE YEAR(P.BidSent_Date) = @YEAR AND Sales_Initial NOT IN ' +
        '('#39'PD'#39','#39'PT'#39','#39'EB'#39')'
      #9#9'--GROUP BY '
      #9#9'--'#9'YEAR(P.BidSent_Date)'
      #9#9'--UNION ALL'#9
      #9#9'SELECT '
      #9#9#9' YEAR(P.BidSent_Date) AS LoginYear'
      #9#9#9','#39'Bid'#39' AS BidSoldFinal'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  1 THEN P.BidSent_Amou' +
        'nt END) AS Jan'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  2 THEN P.BidSent_Amou' +
        'nt END) AS Feb'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  3 THEN P.BidSent_Amou' +
        'nt END) AS Mar'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  4 THEN P.BidSent_Amou' +
        'nt END) AS Apr'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  5 THEN P.BidSent_Amou' +
        'nt END) AS May'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  6 THEN P.BidSent_Amou' +
        'nt END) AS Jun'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  7 THEN P.BidSent_Amou' +
        'nt END) AS Jul'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  8 THEN P.BidSent_Amou' +
        'nt END) AS Aug'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  9 THEN P.BidSent_Amou' +
        'nt END) AS Sep'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) = 10 THEN P.BidSent_Amou' +
        'nt END) AS Oct'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) = 11 THEN P.BidSent_Amou' +
        'nt END) AS Nov'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) = 12 THEN P.BidSent_Amou' +
        'nt END) AS Dec'
      #9#9#9',SUM(P.BidSent_Amount) AS TotalAmount'
      #9#9'FROM CounterTop_Jobs P'
      
        #9#9#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON JD' +
        '.ID = P.JobID'
      
        #9#9'WHERE YEAR(P.BidSent_Date) = @YEAR AND Sales_Initial NOT IN ('#39 +
        'PD'#39','#39'PT'#39','#39'EB'#39')'
      #9#9'GROUP BY '
      #9#9#9'YEAR(P.BidSent_Date)'
      #9#9') CF'
      #9'GROUP BY CF.LoginYear'
      #9#9',CF.BidSoldFinal'#9#9
      ''
      #9#9') R '
      #9'LEFT OUTER JOIN '
      #9'(SELECT Year'
      #9#9',SUM(M1Bid) AS M1Bid'
      #9#9',SUM(M2Bid) AS M2Bid'
      #9#9',SUM(M3Bid) AS M3Bid'
      #9#9',SUM(M4Bid) AS M4Bid'
      #9#9',SUM(M5Bid) AS M5Bid'
      #9#9',SUM(M6Bid) AS M6Bid'
      #9#9',SUM(M7Bid) AS M7Bid'
      #9#9',SUM(M8Bid) AS M8Bid'
      #9#9',SUM(M9Bid) AS M9Bid'
      #9#9',SUM(M10Bid) AS M10Bid'
      #9#9',SUM(M11Bid) AS M11Bid'
      #9#9',SUM(M12Bid) AS M12Bid'
      #9'FROM ProductLinesMonthlyKPI '
      #9'WHERE ProductLineID IN (4)'
      #9'GROUP BY Year) K ON K.Year = @YEAR'
      'UNION ALL'
      'SELECT R.*'
      
        #9',CASE WHEN K.M1Sold  * @JANFACTOR <> 0 THEN ((R.Jan/(K.M1Sold  ' +
        '* @JANFACTOR)) * 100) ELSE 0 END JanGoal'
      
        #9',CASE WHEN K.M2Sold  * @FEBFACTOR <> 0 THEN ((R.Feb/(K.M2Sold  ' +
        '* @FEBFACTOR)) * 100) ELSE 0 END FebGoal'
      
        #9',CASE WHEN K.M3Sold  * @MARFACTOR <> 0 THEN ((R.Mar/(K.M3Sold  ' +
        '* @MARFACTOR)) * 100) ELSE 0 END MarGoal'
      
        #9',CASE WHEN K.M4Sold  * @APRFACTOR <> 0 THEN ((R.Apr/(K.M4Sold  ' +
        '* @APRFACTOR)) * 100) ELSE 0 END AprGoal'
      
        #9',CASE WHEN K.M5Sold  * @MAYFACTOR <> 0 THEN ((R.May/(K.M5Sold  ' +
        '* @MAYFACTOR)) * 100) ELSE 0 END MayGoal'
      
        #9',CASE WHEN K.M6Sold  * @JUNFACTOR <> 0 THEN ((R.Jun/(K.M6Sold  ' +
        '* @JUNFACTOR)) * 100) ELSE 0 END JunGoal'
      
        #9',CASE WHEN K.M7Sold  * @JULFACTOR <> 0 THEN ((R.Jul/(K.M7Sold  ' +
        '* @JULFACTOR)) * 100) ELSE 0 END JulGoal'
      
        #9',CASE WHEN K.M8Sold  * @AUGFACTOR <> 0 THEN ((R.Aug/(K.M8Sold  ' +
        '* @AUGFACTOR)) * 100) ELSE 0 END AugGoal'
      
        #9',CASE WHEN K.M9Sold  * @SEPFACTOR <> 0 THEN ((R.Sep/(K.M9Sold  ' +
        '* @SEPFACTOR)) * 100) ELSE 0 END SepGoal'
      
        #9',CASE WHEN K.M10Sold * @OCTFACTOR <> 0 THEN ((R.Oct/(K.M10Sold ' +
        '* @OCTFACTOR)) * 100) ELSE 0 END OctGoal'
      
        #9',CASE WHEN K.M11Sold * @NOVFACTOR <> 0 THEN ((R.Nov/(K.M11Sold ' +
        '* @NOVFACTOR)) * 100) ELSE 0 END NovGoal'
      
        #9',CASE WHEN K.M12Sold * @DECFACTOR <> 0 THEN ((R.Dec/(K.M12Sold ' +
        '* @DECFACTOR)) * 100) ELSE 0 END DecGoal'
      
        #9',(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,' +
        '0)+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) AS TotalPCT'
      
        #9',(ISNULL(K.M1Sold,0)+ISNULL(K.M2Sold,0)+ISNULL(K.M3Sold,0)+ISNU' +
        'LL(K.M4Sold,0)+ISNULL(K.M5Sold,0)+ISNULL(K.M6Sold,0)+'
      
        #9#9'ISNULL(K.M7Sold,0)+ISNULL(K.M8Sold,0)+ISNULL(K.M9Sold,0)+ISNUL' +
        'L(K.M10Sold,0)+ISNULL(K.M11Sold,0)+ISNULL(K.M12Sold,0)) AS Total' +
        'KPI'
      
        #9',CASE WHEN ((ISNULL(K.M1Sold,0)+ISNULL(K.M2Sold,0)+ISNULL(K.M3S' +
        'old,0)+ISNULL(K.M4Sold,0)+ISNULL(K.M5Sold,0)+ISNULL(K.M6Sold,0)+'
      
        #9#9#9#9'  ISNULL(K.M7Sold,0)+ISNULL(K.M8Sold,0)+ISNULL(K.M9Sold,0)+I' +
        'SNULL(K.M10Sold,0)+ISNULL(K.M11Sold,0)+ISNULL(K.M12Sold,0)) * @T' +
        'HISYEARFACTOR) = 0 THEN 0 '
      #9#9'ELSE'
      
        #9'(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,0' +
        ')+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) / '
      
        #9#9#9'((ISNULL(K.M1Sold,0)+ISNULL(K.M2Sold,0)+ISNULL(K.M3Sold,0)+IS' +
        'NULL(K.M4Sold,0)+ISNULL(K.M5Sold,0)+ISNULL(K.M6Sold,0)+'
      
        #9#9'ISNULL(K.M7Sold,0)+ISNULL(K.M8Sold,0)+ISNULL(K.M9Sold,0)+ISNUL' +
        'L(K.M10Sold,0)+ISNULL(K.M11Sold,0)+ISNULL(K.M12Sold,0)) * @THISY' +
        'EARFACTOR) * 100 END AS TotalGoal'
      'FROM'
      #9'('
      #9'SELECT CF.LoginYear'
      #9#9',CF.SoldSoldFinal'
      #9#9',SUM(CF.Jan) AS Jan'
      #9#9',SUM(CF.Feb) AS Feb'
      #9#9',SUM(CF.Mar) AS Mar'
      #9#9',SUM(CF.Apr) AS Apr'
      #9#9',SUM(CF.May) AS May'
      #9#9',SUM(CF.Jun) AS Jun'
      #9#9',SUM(CF.Jul) AS Jul'
      #9#9',SUM(CF.Aug) AS Aug'
      #9#9',SUM(CF.Sep) AS Sep'
      #9#9',SUM(CF.Oct) AS Oct'
      #9#9',SUM(CF.Nov) AS Nov'
      #9#9',SUM(CF.Dec) AS Dec'
      #9#9',SUM(CF.TotalAmount) AS TotalAmount'
      #9'FROM'
      #9#9'('
      #9#9'--SELECT '
      #9#9'--'#9' YEAR(P.Sold_Date) AS LoginYear'
      #9#9'--'#9','#39'Sold'#39' AS SoldSoldFinal'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  1 THEN P.Sold_Amount E' +
        'ND) AS Jan'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  2 THEN P.Sold_Amount E' +
        'ND) AS Feb'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  3 THEN P.Sold_Amount E' +
        'ND) AS Mar'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  4 THEN P.Sold_Amount E' +
        'ND) AS Apr'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  5 THEN P.Sold_Amount E' +
        'ND) AS May'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  6 THEN P.Sold_Amount E' +
        'ND) AS Jun'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  7 THEN P.Sold_Amount E' +
        'ND) AS Jul'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  8 THEN P.Sold_Amount E' +
        'ND) AS Aug'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  9 THEN P.Sold_Amount E' +
        'ND) AS Sep'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) = 10 THEN P.Sold_Amount E' +
        'ND) AS Oct'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) = 11 THEN P.Sold_Amount E' +
        'ND) AS Nov'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) = 12 THEN P.Sold_Amount E' +
        'ND) AS Dec'
      #9#9'--'#9',SUM(P.Sold_Amount) AS TotalAmount'
      #9#9'--FROM Tile_Jobs P'
      
        #9#9'--'#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON ' +
        'JD.ID = P.JobID'
      
        #9#9'--WHERE YEAR(P.Sold_Date) = @YEAR AND Sales_Initial NOT IN ('#39'P' +
        'D'#39','#39'PT'#39','#39'EB'#39')'
      #9#9'--GROUP BY '
      #9#9'--'#9'YEAR(P.Sold_Date)'
      #9#9'--UNION ALL'
      #9#9'--SELECT '
      #9#9'--'#9' YEAR(P.Sold_Date) AS LoginYear'
      #9#9'--'#9','#39'Sold'#39' AS SoldSoldFinal'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  1 THEN P.Sold_Amount E' +
        'ND) AS Jan'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  2 THEN P.Sold_Amount E' +
        'ND) AS Feb'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  3 THEN P.Sold_Amount E' +
        'ND) AS Mar'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  4 THEN P.Sold_Amount E' +
        'ND) AS Apr'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  5 THEN P.Sold_Amount E' +
        'ND) AS May'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  6 THEN P.Sold_Amount E' +
        'ND) AS Jun'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  7 THEN P.Sold_Amount E' +
        'ND) AS Jul'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  8 THEN P.Sold_Amount E' +
        'ND) AS Aug'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  9 THEN P.Sold_Amount E' +
        'ND) AS Sep'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) = 10 THEN P.Sold_Amount E' +
        'ND) AS Oct'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) = 11 THEN P.Sold_Amount E' +
        'ND) AS Nov'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) = 12 THEN P.Sold_Amount E' +
        'ND) AS Dec'
      #9#9'--'#9',SUM(P.Sold_Amount) AS TotalAmount'
      #9#9'--FROM Wood_Jobs P'
      
        #9#9'--'#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON ' +
        'JD.ID = P.JobID'
      
        #9#9'--WHERE YEAR(P.Sold_Date) = @YEAR AND Sales_Initial NOT IN ('#39'P' +
        'D'#39','#39'PT'#39','#39'EB'#39')'
      #9#9'--GROUP BY '
      #9#9'--'#9'YEAR(P.Sold_Date)'
      #9#9'--UNION ALL'#9
      #9#9'--SELECT '
      #9#9'--'#9' YEAR(P.Sold_Date) AS LoginYear'
      #9#9'--'#9','#39'Sold'#39' AS SoldSoldFinal'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  1 THEN P.Sold_Amount E' +
        'ND) AS Jan'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  2 THEN P.Sold_Amount E' +
        'ND) AS Feb'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  3 THEN P.Sold_Amount E' +
        'ND) AS Mar'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  4 THEN P.Sold_Amount E' +
        'ND) AS Apr'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  5 THEN P.Sold_Amount E' +
        'ND) AS May'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  6 THEN P.Sold_Amount E' +
        'ND) AS Jun'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  7 THEN P.Sold_Amount E' +
        'ND) AS Jul'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  8 THEN P.Sold_Amount E' +
        'ND) AS Aug'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  9 THEN P.Sold_Amount E' +
        'ND) AS Sep'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) = 10 THEN P.Sold_Amount E' +
        'ND) AS Oct'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) = 11 THEN P.Sold_Amount E' +
        'ND) AS Nov'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) = 12 THEN P.Sold_Amount E' +
        'ND) AS Dec'
      #9#9'--'#9',SUM(P.Sold_Amount) AS TotalAmount'
      #9#9'--FROM Carpet_Jobs P'
      
        #9#9'--'#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON ' +
        'JD.ID = P.JobID'
      
        #9#9'--WHERE YEAR(P.Sold_Date) = @YEAR AND Sales_Initial NOT IN ('#39'P' +
        'D'#39','#39'PT'#39','#39'EB'#39')'
      #9#9'--GROUP BY '
      #9#9'--'#9'YEAR(P.Sold_Date)'
      #9#9'--UNION ALL'#9
      #9#9'SELECT '
      #9#9#9' YEAR(P.Sold_Date) AS LoginYear'
      #9#9#9','#39'Sold'#39' AS SoldSoldFinal'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  1 THEN P.Sold_Amount END' +
        ') AS Jan'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  2 THEN P.Sold_Amount END' +
        ') AS Feb'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  3 THEN P.Sold_Amount END' +
        ') AS Mar'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  4 THEN P.Sold_Amount END' +
        ') AS Apr'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  5 THEN P.Sold_Amount END' +
        ') AS May'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  6 THEN P.Sold_Amount END' +
        ') AS Jun'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  7 THEN P.Sold_Amount END' +
        ') AS Jul'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  8 THEN P.Sold_Amount END' +
        ') AS Aug'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  9 THEN P.Sold_Amount END' +
        ') AS Sep'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Sold_Date) = 10 THEN P.Sold_Amount END' +
        ') AS Oct'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Sold_Date) = 11 THEN P.Sold_Amount END' +
        ') AS Nov'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Sold_Date) = 12 THEN P.Sold_Amount END' +
        ') AS Dec'
      #9#9#9',SUM(P.Sold_Amount) AS TotalAmount'
      #9#9'FROM CounterTop_Jobs P'
      
        #9#9#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON JD' +
        '.ID = P.JobID'
      
        #9#9'WHERE YEAR(P.Sold_Date) = @YEAR AND Sales_Initial NOT IN ('#39'PD'#39 +
        ','#39'PT'#39','#39'EB'#39')'
      #9#9'GROUP BY '
      #9#9#9'YEAR(P.Sold_Date)'
      #9#9') CF'
      #9'GROUP BY CF.LoginYear'
      #9#9',CF.SoldSoldFinal'#9#9
      ''
      #9#9') R '
      #9'LEFT OUTER JOIN '
      #9'(SELECT Year'
      #9#9',SUM(M1Sold) AS M1Sold'
      #9#9',SUM(M2Sold) AS M2Sold'
      #9#9',SUM(M3Sold) AS M3Sold'
      #9#9',SUM(M4Sold) AS M4Sold'
      #9#9',SUM(M5Sold) AS M5Sold'
      #9#9',SUM(M6Sold) AS M6Sold'
      #9#9',SUM(M7Sold) AS M7Sold'
      #9#9',SUM(M8Sold) AS M8Sold'
      #9#9',SUM(M9Sold) AS M9Sold'
      #9#9',SUM(M10Sold) AS M10Sold'
      #9#9',SUM(M11Sold) AS M11Sold'
      #9#9',SUM(M12Sold) AS M12Sold'
      #9'FROM ProductLinesMonthlyKPI '
      #9'WHERE ProductLineID IN (4)'
      #9'GROUP BY Year) K ON K.Year = @YEAR'
      'UNION ALL'
      'SELECT R.*'
      
        #9',CASE WHEN K.M1Finalized  * @JANFACTOR <> 0 THEN ((R.Jan/(K.M1F' +
        'inalized * @JANFACTOR)) * 100) ELSE 0 END JanGoal'
      
        #9',CASE WHEN K.M2Finalized  * @FEBFACTOR <> 0 THEN ((R.Feb/(K.M2F' +
        'inalized * @FEBFACTOR)) * 100) ELSE 0 END FebGoal'
      
        #9',CASE WHEN K.M3Finalized  * @MARFACTOR <> 0 THEN ((R.Mar/(K.M3F' +
        'inalized * @MARFACTOR)) * 100) ELSE 0 END MarGoal'
      
        #9',CASE WHEN K.M4Finalized  * @APRFACTOR <> 0 THEN ((R.Apr/(K.M4F' +
        'inalized * @APRFACTOR)) * 100) ELSE 0 END AprGoal'
      
        #9',CASE WHEN K.M5Finalized  * @MAYFACTOR <> 0 THEN ((R.May/(K.M5F' +
        'inalized * @MAYFACTOR)) * 100) ELSE 0 END MayGoal'
      
        #9',CASE WHEN K.M6Finalized  * @JUNFACTOR <> 0 THEN ((R.Jun/(K.M6F' +
        'inalized * @JUNFACTOR)) * 100) ELSE 0 END JunGoal'
      
        #9',CASE WHEN K.M7Finalized  * @JULFACTOR <> 0 THEN ((R.Jul/(K.M7F' +
        'inalized * @JULFACTOR)) * 100) ELSE 0 END JulGoal'
      
        #9',CASE WHEN K.M8Finalized  * @AUGFACTOR <> 0 THEN ((R.Aug/(K.M8F' +
        'inalized * @AUGFACTOR)) * 100) ELSE 0 END AugGoal'
      
        #9',CASE WHEN K.M9Finalized  * @SEPFACTOR <> 0 THEN ((R.Sep/(K.M9F' +
        'inalized * @SEPFACTOR)) * 100) ELSE 0 END SepGoal'
      
        #9',CASE WHEN K.M10Finalized * @OCTFACTOR <> 0 THEN ((R.Oct/(K.M10' +
        'Finalized * @OCTFACTOR)) * 100) ELSE 0 END OctGoal'
      
        #9',CASE WHEN K.M11Finalized * @NOVFACTOR <> 0 THEN ((R.Nov/(K.M11' +
        'Finalized * @NOVFACTOR)) * 100) ELSE 0 END NovGoal'
      
        #9',CASE WHEN K.M12Finalized * @DECFACTOR <> 0 THEN ((R.Dec/(K.M12' +
        'Finalized * @DECFACTOR)) * 100) ELSE 0 END DecGoal'
      
        #9',(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,' +
        '0)+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) AS TotalPCT'
      
        #9',(ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalized,0)+ISNULL(K.M3Fi' +
        'nalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5Finalized,0)+ISNUL' +
        'L(K.M6Finalized,0)+'
      
        #9#9'ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M9Fin' +
        'alized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+ISNU' +
        'LL(K.M12Finalized,0)) AS TotalKPI'
      
        #9',CASE WHEN ((ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalized,0)+IS' +
        'NULL(K.M3Finalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5Finaliz' +
        'ed,0)+ISNULL(K.M6Finalized,0)+'
      
        #9#9#9#9'  ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M' +
        '9Finalized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+' +
        'ISNULL(K.M12Finalized,0)) * @THISYEARFACTOR) = 0 THEN 0 '
      #9#9'ELSE'
      
        #9'(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,0' +
        ')+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) / '
      
        #9#9#9'((ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalized,0)+ISNULL(K.M3' +
        'Finalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5Finalized,0)+ISN' +
        'ULL(K.M6Finalized,0)+'
      
        #9#9'ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M9Fin' +
        'alized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+ISNU' +
        'LL(K.M12Finalized,0)) * @THISYEARFACTOR) * 100 END AS TotalGoal'
      'FROM'
      #9'('
      #9'SELECT CF.LoginYear'
      #9#9',CF.FinalizedSoldFinal'
      #9#9',SUM(CF.Jan) AS Jan'
      #9#9',SUM(CF.Feb) AS Feb'
      #9#9',SUM(CF.Mar) AS Mar'
      #9#9',SUM(CF.Apr) AS Apr'
      #9#9',SUM(CF.May) AS May'
      #9#9',SUM(CF.Jun) AS Jun'
      #9#9',SUM(CF.Jul) AS Jul'
      #9#9',SUM(CF.Aug) AS Aug'
      #9#9',SUM(CF.Sep) AS Sep'
      #9#9',SUM(CF.Oct) AS Oct'
      #9#9',SUM(CF.Nov) AS Nov'
      #9#9',SUM(CF.Dec) AS Dec'
      #9#9',SUM(CF.TotalAmount) AS TotalAmount'
      #9'FROM'
      #9#9'('
      #9#9'--SELECT '
      #9#9'--'#9' YEAR(P.Finalized_Date) AS LoginYear'
      #9#9'--'#9','#39'Finalized'#39' AS FinalizedSoldFinal'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  1 THEN P.Finalize' +
        'd_Amount END) AS Jan'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  2 THEN P.Finalize' +
        'd_Amount END) AS Feb'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  3 THEN P.Finalize' +
        'd_Amount END) AS Mar'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  4 THEN P.Finalize' +
        'd_Amount END) AS Apr'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  5 THEN P.Finalize' +
        'd_Amount END) AS May'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  6 THEN P.Finalize' +
        'd_Amount END) AS Jun'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  7 THEN P.Finalize' +
        'd_Amount END) AS Jul'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  8 THEN P.Finalize' +
        'd_Amount END) AS Aug'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  9 THEN P.Finalize' +
        'd_Amount END) AS Sep'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 10 THEN P.Finalize' +
        'd_Amount END) AS Oct'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 11 THEN P.Finalize' +
        'd_Amount END) AS Nov'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 12 THEN P.Finalize' +
        'd_Amount END) AS Dec'
      #9#9'--'#9',SUM(P.Finalized_Amount) AS TotalAmount'
      #9#9'--FROM Tile_Jobs P'
      
        #9#9'--'#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON ' +
        'JD.ID = P.JobID'
      
        #9#9'--WHERE YEAR(P.Finalized_Date) = @YEAR AND Sales_Initial NOT I' +
        'N ('#39'PD'#39','#39'PT'#39','#39'EB'#39')'
      #9#9'--GROUP BY '
      #9#9'--'#9'YEAR(P.Finalized_Date)'
      #9#9'--UNION ALL'
      #9#9'--SELECT '
      #9#9'--'#9' YEAR(P.Finalized_Date) AS LoginYear'
      #9#9'--'#9','#39'Finalized'#39' AS FinalizedSoldFinal'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  1 THEN P.Finalize' +
        'd_Amount END) AS Jan'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  2 THEN P.Finalize' +
        'd_Amount END) AS Feb'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  3 THEN P.Finalize' +
        'd_Amount END) AS Mar'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  4 THEN P.Finalize' +
        'd_Amount END) AS Apr'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  5 THEN P.Finalize' +
        'd_Amount END) AS May'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  6 THEN P.Finalize' +
        'd_Amount END) AS Jun'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  7 THEN P.Finalize' +
        'd_Amount END) AS Jul'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  8 THEN P.Finalize' +
        'd_Amount END) AS Aug'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  9 THEN P.Finalize' +
        'd_Amount END) AS Sep'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 10 THEN P.Finalize' +
        'd_Amount END) AS Oct'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 11 THEN P.Finalize' +
        'd_Amount END) AS Nov'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 12 THEN P.Finalize' +
        'd_Amount END) AS Dec'
      #9#9'--'#9',SUM(P.Finalized_Amount) AS TotalAmount'
      #9#9'--FROM Wood_Jobs P'
      
        #9#9'--'#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON ' +
        'JD.ID = P.JobID'
      
        #9#9'--WHERE YEAR(P.Finalized_Date) = @YEAR AND Sales_Initial NOT I' +
        'N ('#39'PD'#39','#39'PT'#39','#39'EB'#39')'
      #9#9'--GROUP BY '
      #9#9'--'#9'YEAR(P.Finalized_Date)'
      #9#9'--UNION ALL'#9
      #9#9'--SELECT '
      #9#9'--'#9' YEAR(P.Finalized_Date) AS LoginYear'
      #9#9'--'#9','#39'Finalized'#39' AS FinalizedSoldFinal'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  1 THEN P.Finalize' +
        'd_Amount END) AS Jan'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  2 THEN P.Finalize' +
        'd_Amount END) AS Feb'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  3 THEN P.Finalize' +
        'd_Amount END) AS Mar'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  4 THEN P.Finalize' +
        'd_Amount END) AS Apr'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  5 THEN P.Finalize' +
        'd_Amount END) AS May'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  6 THEN P.Finalize' +
        'd_Amount END) AS Jun'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  7 THEN P.Finalize' +
        'd_Amount END) AS Jul'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  8 THEN P.Finalize' +
        'd_Amount END) AS Aug'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  9 THEN P.Finalize' +
        'd_Amount END) AS Sep'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 10 THEN P.Finalize' +
        'd_Amount END) AS Oct'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 11 THEN P.Finalize' +
        'd_Amount END) AS Nov'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 12 THEN P.Finalize' +
        'd_Amount END) AS Dec'
      #9#9'--'#9',SUM(P.Finalized_Amount) AS TotalAmount'
      #9#9'--FROM Carpet_Jobs P'
      
        #9#9'--'#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON ' +
        'JD.ID = P.JobID'
      
        #9#9'--WHERE YEAR(P.Finalized_Date) = @YEAR AND Sales_Initial NOT I' +
        'N ('#39'PD'#39','#39'PT'#39','#39'EB'#39')'
      #9#9'--GROUP BY '
      #9#9'--'#9'YEAR(P.Finalized_Date)'
      #9#9'--UNION ALL'#9
      #9#9'SELECT '
      #9#9#9' YEAR(P.Finalized_Date) AS LoginYear'
      #9#9#9','#39'Finalized'#39' AS FinalizedSoldFinal'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  1 THEN P.Finalized_' +
        'Amount END) AS Jan'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  2 THEN P.Finalized_' +
        'Amount END) AS Feb'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  3 THEN P.Finalized_' +
        'Amount END) AS Mar'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  4 THEN P.Finalized_' +
        'Amount END) AS Apr'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  5 THEN P.Finalized_' +
        'Amount END) AS May'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  6 THEN P.Finalized_' +
        'Amount END) AS Jun'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  7 THEN P.Finalized_' +
        'Amount END) AS Jul'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  8 THEN P.Finalized_' +
        'Amount END) AS Aug'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  9 THEN P.Finalized_' +
        'Amount END) AS Sep'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 10 THEN P.Finalized_' +
        'Amount END) AS Oct'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 11 THEN P.Finalized_' +
        'Amount END) AS Nov'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 12 THEN P.Finalized_' +
        'Amount END) AS Dec'
      #9#9#9',SUM(P.Finalized_Amount) AS TotalAmount'
      #9#9'FROM CounterTop_Jobs P'
      
        #9#9#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON JD' +
        '.ID = P.JobID'
      
        #9#9'WHERE YEAR(P.Finalized_Date) = @YEAR AND Sales_Initial NOT IN ' +
        '('#39'PD'#39','#39'PT'#39','#39'EB'#39')'
      #9#9'GROUP BY '
      #9#9#9'YEAR(P.Finalized_Date)'
      #9#9') CF'
      #9'GROUP BY CF.LoginYear'
      #9#9',CF.FinalizedSoldFinal'#9#9
      #9#9') R '
      #9'LEFT OUTER JOIN '
      #9'(SELECT Year'
      #9#9',SUM(M1Finalized) AS M1Finalized'
      #9#9',SUM(M2Finalized) AS M2Finalized'
      #9#9',SUM(M3Finalized) AS M3Finalized'
      #9#9',SUM(M4Finalized) AS M4Finalized'
      #9#9',SUM(M5Finalized) AS M5Finalized'
      #9#9',SUM(M6Finalized) AS M6Finalized'
      #9#9',SUM(M7Finalized) AS M7Finalized'
      #9#9',SUM(M8Finalized) AS M8Finalized'
      #9#9',SUM(M9Finalized) AS M9Finalized'
      #9#9',SUM(M10Finalized) AS M10Finalized'
      #9#9',SUM(M11Finalized) AS M11Finalized'
      #9#9',SUM(M12Finalized) AS M12Finalized'
      #9'FROM ProductLinesMonthlyKPI '
      #9'WHERE ProductLineID IN (4)'
      #9'GROUP BY Year) K ON K.Year = @YEAR'
      '')
    Left = 680
    Top = 599
    ParamData = <
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsCounterFloorOverall: TDataSource
    DataSet = qryCounterFloorOverall
    Left = 792
    Top = 599
  end
  object MainMenu1: TMainMenu
    Left = 176
    Top = 89
    object Modules1: TMenuItem
      Caption = 'Modules'
      object ProductLineKPI1: TMenuItem
        Caption = 'Product Line KPI'
        OnClick = ProductLineKPI1Click
      end
      object Calendar1: TMenuItem
        Caption = 'Calendar'
        OnClick = Calendar1Click
      end
    end
  end
  object JvCreateProcess: TJvCreateProcess
    Left = 736
    Top = 8
  end
  object qryCurrentYearFinalized: TFDQuery
    Connection = dmCustomSalesGoalReport.comMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @YEAR INT = :Year'
      'DECLARE @TOTALMONTHDAYS FLOAT'
      'DECLARE @MONTHDAYSOFAR  FLOAT'
      'DECLARE @JANFACTOR FLOAT = 1'
      'DECLARE @FEBFACTOR FLOAT = 1'
      'DECLARE @MARFACTOR FLOAT = 1'
      'DECLARE @APRFACTOR FLOAT = 1'
      'DECLARE @MAYFACTOR FLOAT = 1'
      'DECLARE @JUNFACTOR FLOAT = 1'
      'DECLARE @JULFACTOR FLOAT = 1'
      'DECLARE @AUGFACTOR FLOAT = 1'
      'DECLARE @SEPFACTOR FLOAT = 1'
      'DECLARE @OCTFACTOR FLOAT = 1'
      'DECLARE @NOVFACTOR FLOAT = 1'
      'DECLARE @DECFACTOR FLOAT = 1'
      'DECLARE @MONTHFACTOR FLOAT'
      ''
      'DECLARE @THISYEARDAYS FLOAT'
      'DECLARE @THISYEARDAYSOFAR  FLOAT'
      'DECLARE @THISYEARFACTOR FLOAT = 1'
      ''
      'SET @TOTALMONTHDAYS = '
      #9'(SELECT COUNT(ID) AS DaysInMonth'
      #9' FROM Calendar'
      #9' WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND MONTH(CalendarDays) = MONTH(GETDATE())'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @MONTHDAYSOFAR ='
      #9'(SELECT COUNT(ID) AS DaysCount'
      #9'FROM Calendar'
      #9'WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND MONTH(CalendarDays) = MONTH(GETDATE())'
      
        #9#9'AND CONVERT(VARCHAR(10),CalendarDays,120) <= CONVERT(VARCHAR(1' +
        '0),GETDATE(),120)'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @THISYEARDAYS = '
      #9'(SELECT COUNT(ID) AS DaysInMonth'
      #9' FROM Calendar'
      #9' WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @THISYEARDAYSOFAR ='
      #9'(SELECT COUNT(ID) AS DaysCount'
      #9'FROM Calendar'
      #9'WHERE YEAR(CalendarDays) = @YEAR'
      
        #9#9'AND CONVERT(VARCHAR(10),CalendarDays,120) <= CONVERT(VARCHAR(1' +
        '0),GETDATE(),120)'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      
        '--SELECT @TOTALMONTHDAYS AS TotalMonthDays, @MONTHDAYSOFAR AS Mo' +
        'nthDaysSoFar, '
      
        '--'#9'@THISYEARDAYS AS ThisYearDays, @THISYEARDAYSOFAR AS DaysThisY' +
        'earSoFar,'
      ''
      
        'SET @MONTHFACTOR = 1 --(CASE WHEN @TOTALMONTHDAYS = 0 THEN 0 ELS' +
        'E @MONTHDAYSOFAR / @TOTALMONTHDAYS END)'
      ''
      
        'SET @THISYEARFACTOR = 1 --(CASE WHEN @THISYEARDAYS = 0 THEN 0 EL' +
        'SE @THISYEARDAYSOFAR / @THISYEARDAYS END)'
      ''
      'IF MONTH(GETDATE()) = 1 '
      #9'SET @JANFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 2 '
      #9'SET @FEBFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 3 '
      #9'SET @MARFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 4'
      #9'SET @APRFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 5 '
      #9'SET @MAYFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 6'
      #9'SET @JUNFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 7'
      #9'SET @JULFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 8 '
      #9'SET @AUGFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 9 '
      #9'SET @SEPFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 10 '
      #9'SET'#9'@OCTFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 11 '
      #9'SET'#9'@NOVFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 12 '
      #9'SET'#9'@DECFACTOR = @MONTHFACTOR '
      ''
      '--SELECT'
      '--'#9'@JANFACTOR AS JanFactor'
      '--'#9',@FEBFACTOR AS FebFactor'
      '--'#9',@MARFACTOR AS MarFactor'
      '--'#9',@APRFACTOR AS AprFactor'
      '--'#9',@MAYFACTOR AS MayFactor'
      '--'#9',@JUNFACTOR AS JunFactor'
      '--'#9',@JULFACTOR AS JulFactor'
      '--'#9',@AUGFACTOR AS AugFactor'
      '--'#9',@SEPFACTOR AS SepFactor'
      '--'#9',@OCTFACTOR AS OctFactor'
      '--'#9',@NOVFACTOR AS NovFactor'
      '--'#9',@DECFACTOR AS DecFactor'
      '--'#9',@THISYEARFACTOR AS ThisYearFactor'
      ''
      'SELECT TheYear AS LoginYear, '#39'Sold'#39' AS BidSoldFinal'
      
        #9',FORMAT(SUM(CASE WHEN TheMonth = 1 THEN Sales_Amount END), '#39'$0,' +
        '0.00'#39') AS Jan'
      
        #9',FORMAT(SUM(CASE WHEN TheMonth = 2 THEN Sales_Amount END), '#39'$0,' +
        '0.00'#39') AS Feb'
      
        #9',FORMAT(SUM(CASE WHEN TheMonth = 3 THEN Sales_Amount END), '#39'$0,' +
        '0.00'#39') AS Mar'
      
        #9',FORMAT(SUM(CASE WHEN TheMonth = 4 THEN Sales_Amount END), '#39'$0,' +
        '0.00'#39') AS Apr'
      
        #9',FORMAT(SUM(CASE WHEN TheMonth = 5 THEN Sales_Amount END), '#39'$0,' +
        '0.00'#39') AS May'
      
        #9',FORMAT(SUM(CASE WHEN TheMonth = 6 THEN Sales_Amount END), '#39'$0,' +
        '0.00'#39') AS Jun'
      
        #9',FORMAT(SUM(CASE WHEN TheMonth = 7 THEN Sales_Amount END), '#39'$0,' +
        '0.00'#39') AS Jul'
      
        #9',FORMAT(SUM(CASE WHEN TheMonth = 8 THEN Sales_Amount END), '#39'$0,' +
        '0.00'#39') AS Aug'
      
        #9',FORMAT(SUM(CASE WHEN TheMonth = 9 THEN Sales_Amount END), '#39'$0,' +
        '0.00'#39') AS Sep'
      
        #9',FORMAT(SUM(CASE WHEN TheMonth = 10 THEN Sales_Amount END), '#39'$0' +
        ',0.00'#39') AS Oct'
      
        #9',FORMAT(SUM(CASE WHEN TheMonth = 11 THEN Sales_Amount END), '#39'$0' +
        ',0.00'#39') AS Nov'
      
        #9',FORMAT(SUM(CASE WHEN TheMonth = 12 THEN Sales_Amount END), '#39'$0' +
        ',0.00'#39') AS Dec'
      #9',FORMAT(SUM(Sales_Amount), '#39'$0,0.00'#39') AS TotalAmount'
      'FROM'
      
        #9'(SELECT YEAR(JD.Approved_Sales) AS TheYear,MONTH(JD.Approved_Sa' +
        'les) AS TheMonth, JD.Sales_Amount'
      #9'FROM dbo.PCJobData AS JD'
      #9#9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'
      #9'WHERE YEAR(JD.Approved_Sales) = @YEAR'
      #9#9'AND CONVERT(VARCHAR(10),JD.Qualifying_Close_Date,120) IS NULL'
      #9#9'AND JD.Sales_Initial NOT IN ('#39'PD'#39','#39'IT'#39')'
      ''
      #9'UNION ALL '
      ''
      
        #9'SELECT YEAR(COALESCE(CTL.Lost_Sales_Date,JD.Approved_Sales)) AS' +
        ' TheYear,MONTH(COALESCE(CTL.Lost_Sales_Date,JD.Approved_Sales)) ' +
        'AS TheMonth,- JD.Sales_Amount'
      #9'FROM dbo.PCJobData AS JD'
      #9#9'INNER JOIN dbo.customteamlog AS CTL ON JD.ID = CTL.jobnum'
      #9'WHERE YEAR(CTL.Lost_Sales_Date) = @YEAR'
      #9#9'AND CONVERT(VARCHAR(10),JD.Qualifying_Close_Date,120) IS NULL'
      #9#9'AND JD.Sales_Initial NOT IN ('#39'PD'#39','#39'IT'#39') '
      #9#9') S'
      'GROUP BY TheYear'
      #9
      ''
      'UNION ALL'
      'SELECT '
      #9' YEAR(JD.Finalized_Sales) AS LoginYear'
      #9','#39'Finalized'#39' AS BidSoldFinal'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  1 THEN JD.Fi' +
        'nalized_Sales_Amount END), '#39'$0,0.00'#39') AS Jan'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  2 THEN JD.Fi' +
        'nalized_Sales_Amount END), '#39'$0,0.00'#39') AS Feb'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  3 THEN JD.Fi' +
        'nalized_Sales_Amount END), '#39'$0,0.00'#39') AS Mar'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  4 THEN JD.Fi' +
        'nalized_Sales_Amount END), '#39'$0,0.00'#39') AS Apr'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  5 THEN JD.Fi' +
        'nalized_Sales_Amount END), '#39'$0,0.00'#39') AS May'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  6 THEN JD.Fi' +
        'nalized_Sales_Amount END), '#39'$0,0.00'#39') AS Jun'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  7 THEN JD.Fi' +
        'nalized_Sales_Amount END), '#39'$0,0.00'#39') AS Jul'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  8 THEN JD.Fi' +
        'nalized_Sales_Amount END), '#39'$0,0.00'#39') AS Aug'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  9 THEN JD.Fi' +
        'nalized_Sales_Amount END), '#39'$0,0.00'#39') AS Sep'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(JD.Finalized_Sales) = 10 THEN JD.Fi' +
        'nalized_Sales_Amount END), '#39'$0,0.00'#39') AS Oct'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(JD.Finalized_Sales) = 11 THEN JD.Fi' +
        'nalized_Sales_Amount END), '#39'$0,0.00'#39') AS Nov'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(JD.Finalized_Sales) = 12 THEN JD.Fi' +
        'nalized_Sales_Amount END), '#39'$0,0.00'#39') AS Dec'
      
        #9',FORMAT(SUM(JD.Finalized_Sales_Amount), '#39'$0,0.00'#39') AS TotalAmou' +
        'nt'
      'FROM PCJobData JD'
      'WHERE Sales_Initial NOT IN ('#39'PD'#39','#39'IT'#39')'
      #9'AND YEAR(JD.Finalized_Sales) = @YEAR'
      
        '    AND CONVERT(VARCHAR(10),JD.Finalized_Sales,120) <= CONVERT(V' +
        'ARCHAR(10),CAST(CAST(MONTH(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+CAST(D' +
        'AY(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+ CAST(@YEAR AS VARCHAR(4)) AS ' +
        'DATETIME),120)'
      'GROUP BY '
      #9'YEAR(JD.Finalized_Sales)'
      ''
      ''
      ''
      ''
      'UNION ALL'
      'SELECT @YEAR AS Loginyear'
      #9',R.BidSoldFinal'
      
        #9',FORMAT(CASE WHEN K.M1Finalized  * @JANFACTOR <> 0 THEN ((R.Jan' +
        '/(K.M1Finalized * @JANFACTOR))) ELSE 0 END, '#39'0,0%'#39') JanGoal'
      
        #9',FORMAT(CASE WHEN K.M2Finalized  * @FEBFACTOR <> 0 THEN ((R.Feb' +
        '/(K.M2Finalized * @FEBFACTOR))) ELSE 0 END, '#39'0,0%'#39') FebGoal'
      
        #9',FORMAT(CASE WHEN K.M3Finalized  * @MARFACTOR <> 0 THEN ((R.Mar' +
        '/(K.M3Finalized * @MARFACTOR))) ELSE 0 END, '#39'0,0%'#39') MarGoal'
      
        #9',FORMAT(CASE WHEN K.M4Finalized  * @APRFACTOR <> 0 THEN ((R.Apr' +
        '/(K.M4Finalized * @APRFACTOR))) ELSE 0 END, '#39'0,0%'#39') AprGoal'
      
        #9',FORMAT(CASE WHEN K.M5Finalized  * @MAYFACTOR <> 0 THEN ((R.May' +
        '/(K.M5Finalized * @MAYFACTOR))) ELSE 0 END, '#39'0,0%'#39') MayGoal'
      
        #9',FORMAT(CASE WHEN K.M6Finalized  * @JUNFACTOR <> 0 THEN ((R.Jun' +
        '/(K.M6Finalized * @JUNFACTOR))) ELSE 0 END, '#39'0,0%'#39') JunGoal'
      
        #9',FORMAT(CASE WHEN K.M7Finalized  * @JULFACTOR <> 0 THEN ((R.Jul' +
        '/(K.M7Finalized * @JULFACTOR))) ELSE 0 END, '#39'0,0%'#39') JulGoal'
      
        #9',FORMAT(CASE WHEN K.M8Finalized  * @AUGFACTOR <> 0 THEN ((R.Aug' +
        '/(K.M8Finalized * @AUGFACTOR))) ELSE 0 END, '#39'0,0%'#39') AugGoal'
      
        #9',FORMAT(CASE WHEN K.M9Finalized  * @SEPFACTOR <> 0 THEN ((R.Sep' +
        '/(K.M9Finalized * @SEPFACTOR))) ELSE 0 END, '#39'0,0%'#39') SepGoal'
      
        #9',FORMAT(CASE WHEN K.M10Finalized * @OCTFACTOR <> 0 THEN ((R.Oct' +
        '/(K.M10Finalized * @OCTFACTOR))) ELSE 0 END, '#39'0,0%'#39') OctGoal'
      
        #9',FORMAT(CASE WHEN K.M11Finalized * @NOVFACTOR <> 0 THEN ((R.Nov' +
        '/(K.M11Finalized * @NOVFACTOR))) ELSE 0 END, '#39'0,0%'#39') NovGoal'
      
        #9',FORMAT(CASE WHEN K.M12Finalized * @DECFACTOR <> 0 THEN ((R.Dec' +
        '/(K.M12Finalized * @DECFACTOR))) ELSE 0 END, '#39'0,0%'#39') DecGoal'
      
        #9'--,(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Ap' +
        'r,0)+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9'--'#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct' +
        ',0)+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) AS TotalPCT'
      
        #9'--,(ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalized,0)+ISNULL(K.M3' +
        'Finalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5Finalized,0)+ISN' +
        'ULL(K.M6Finalized,0)+'
      
        #9'--'#9'ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M9F' +
        'inalized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+IS' +
        'NULL(K.M12Finalized,0)) AS TotalKPI'
      
        #9',FORMAT(CASE WHEN ((ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalize' +
        'd,0)+ISNULL(K.M3Finalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5' +
        'Finalized,0)+ISNULL(K.M6Finalized,0)+'
      
        #9#9#9#9'  ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M' +
        '9Finalized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+' +
        'ISNULL(K.M12Finalized,0)) * @THISYEARFACTOR) = 0 THEN 0 '
      #9#9'ELSE'
      
        #9'(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,0' +
        ')+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) / '
      
        #9#9#9'((ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalized,0)+ISNULL(K.M3' +
        'Finalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5Finalized,0)+ISN' +
        'ULL(K.M6Finalized,0)+'
      
        #9#9'ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M9Fin' +
        'alized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+ISNU' +
        'LL(K.M12Finalized,0)) * @THISYEARFACTOR) END, '#39'0,0%'#39') AS TotalGo' +
        'al'
      'FROM'
      #9'('
      #9'SELECT '
      #9#9' YEAR(JD.Finalized_Sales) AS LoginYear'
      #9#9','#39'Finalized % of Goal'#39' AS BidSoldFinal'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  1 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Jan'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  2 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Feb'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  3 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Mar'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  4 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Apr'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  5 THEN JD.Finalize' +
        'd_Sales_Amount END) AS May'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  6 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Jun'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  7 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Jul'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  8 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Aug'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  9 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Sep'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) = 10 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Oct'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) = 11 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Nov'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) = 12 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Dec'
      #9#9',SUM(JD.Finalized_Sales_Amount) AS TotalAmount'
      #9'FROM PCJobData JD'
      #9'WHERE Sales_Initial NOT IN ('#39'PD'#39','#39'IT'#39')'
      #9#9'AND YEAR(JD.Finalized_Sales) = @YEAR'
      
        '        AND CONVERT(VARCHAR(10),JD.Finalized_Sales,120) <= CONVE' +
        'RT(VARCHAR(10),CAST(CAST(MONTH(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+CA' +
        'ST(DAY(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+ CAST(@YEAR AS VARCHAR(4))' +
        ' AS DATETIME),120)'
      #9'GROUP BY '
      #9#9'YEAR(JD.Finalized_Sales)) R'
      
        #9'LEFT OUTER JOIN ProductLinesMonthlyKPI K ON K.Year = @YEAR AND ' +
        'K.ProductLineID = 1'
      '')
    Left = 200
    Top = 167
    ParamData = <
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2023
      end>
  end
  object dsCurrentYearFinalized: TDataSource
    DataSet = qryCurrentYearFinalized
    Left = 296
    Top = 167
  end
  object qryLastYearFinalized: TFDQuery
    Connection = dmCustomSalesGoalReport.comMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @YEAR INT = :Year'
      'DECLARE @TOTALMONTHDAYS FLOAT'
      'DECLARE @MONTHDAYSOFAR  FLOAT'
      'DECLARE @JANFACTOR FLOAT = 1'
      'DECLARE @FEBFACTOR FLOAT = 1'
      'DECLARE @MARFACTOR FLOAT = 1'
      'DECLARE @APRFACTOR FLOAT = 1'
      'DECLARE @MAYFACTOR FLOAT = 1'
      'DECLARE @JUNFACTOR FLOAT = 1'
      'DECLARE @JULFACTOR FLOAT = 1'
      'DECLARE @AUGFACTOR FLOAT = 1'
      'DECLARE @SEPFACTOR FLOAT = 1'
      'DECLARE @OCTFACTOR FLOAT = 1'
      'DECLARE @NOVFACTOR FLOAT = 1'
      'DECLARE @DECFACTOR FLOAT = 1'
      'DECLARE @MONTHFACTOR FLOAT'
      ''
      'DECLARE @THISYEARDAYS FLOAT'
      'DECLARE @THISYEARDAYSOFAR  FLOAT'
      'DECLARE @THISYEARFACTOR FLOAT = 1'
      ''
      'SET @TOTALMONTHDAYS = '
      #9'(SELECT COUNT(ID) AS DaysInMonth'
      #9' FROM Calendar'
      #9' WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND MONTH(CalendarDays) = MONTH(GETDATE())'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @MONTHDAYSOFAR ='
      #9'(SELECT COUNT(ID) AS DaysCount'
      #9'FROM Calendar'
      #9'WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND MONTH(CalendarDays) = MONTH(GETDATE())'
      
        #9#9'AND CONVERT(VARCHAR(10),CalendarDays,120) <= CONVERT(VARCHAR(1' +
        '0),GETDATE(),120)'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @THISYEARDAYS = '
      #9'(SELECT COUNT(ID) AS DaysInMonth'
      #9' FROM Calendar'
      #9' WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @THISYEARDAYSOFAR ='
      #9'(SELECT COUNT(ID) AS DaysCount'
      #9'FROM Calendar'
      #9'WHERE YEAR(CalendarDays) = @YEAR'
      
        #9#9'AND CONVERT(VARCHAR(10),CalendarDays,120) <= CONVERT(VARCHAR(1' +
        '0),GETDATE(),120)'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      
        '--SELECT @TOTALMONTHDAYS AS TotalMonthDays, @MONTHDAYSOFAR AS Mo' +
        'nthDaysSoFar, '
      
        '--'#9'@THISYEARDAYS AS ThisYearDays, @THISYEARDAYSOFAR AS DaysThisY' +
        'earSoFar,'
      ''
      
        'SET @MONTHFACTOR = 1 --(CASE WHEN @TOTALMONTHDAYS = 0 THEN 0 ELS' +
        'E @MONTHDAYSOFAR / @TOTALMONTHDAYS END)'
      ''
      
        'SET @THISYEARFACTOR = 1 --(CASE WHEN @THISYEARDAYS = 0 THEN 0 EL' +
        'SE @THISYEARDAYSOFAR / @THISYEARDAYS END)'
      ''
      'IF MONTH(GETDATE()) = 1 '
      #9'SET @JANFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 2 '
      #9'SET @FEBFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 3 '
      #9'SET @MARFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 4'
      #9'SET @APRFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 5 '
      #9'SET @MAYFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 6'
      #9'SET @JUNFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 7'
      #9'SET @JULFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 8 '
      #9'SET @AUGFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 9 '
      #9'SET @SEPFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 10 '
      #9'SET'#9'@OCTFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 11 '
      #9'SET'#9'@NOVFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 12 '
      #9'SET'#9'@DECFACTOR = @MONTHFACTOR '
      ''
      'SELECT @YEAR AS Loginyear'
      #9',R.BidSoldFinal'
      
        #9',FORMAT(CASE WHEN K.M1Finalized  * @JANFACTOR <> 0 THEN ((R.Jan' +
        '/(K.M1Finalized * @JANFACTOR))) ELSE 0 END, '#39'0,0%'#39') AS Jan'
      
        #9',FORMAT(CASE WHEN K.M2Finalized  * @FEBFACTOR <> 0 THEN ((R.Feb' +
        '/(K.M2Finalized * @FEBFACTOR))) ELSE 0 END, '#39'0,0%'#39') AS Feb'
      
        #9',FORMAT(CASE WHEN K.M3Finalized  * @MARFACTOR <> 0 THEN ((R.Mar' +
        '/(K.M3Finalized * @MARFACTOR))) ELSE 0 END, '#39'0,0%'#39') AS Mar'
      
        #9',FORMAT(CASE WHEN K.M4Finalized  * @APRFACTOR <> 0 THEN ((R.Apr' +
        '/(K.M4Finalized * @APRFACTOR))) ELSE 0 END, '#39'0,0%'#39') AS Apr'
      
        #9',FORMAT(CASE WHEN K.M5Finalized  * @MAYFACTOR <> 0 THEN ((R.May' +
        '/(K.M5Finalized * @MAYFACTOR))) ELSE 0 END, '#39'0,0%'#39') AS May'
      
        #9',FORMAT(CASE WHEN K.M6Finalized  * @JUNFACTOR <> 0 THEN ((R.Jun' +
        '/(K.M6Finalized * @JUNFACTOR))) ELSE 0 END, '#39'0,0%'#39') AS Jun'
      
        #9',FORMAT(CASE WHEN K.M7Finalized  * @JULFACTOR <> 0 THEN ((R.Jul' +
        '/(K.M7Finalized * @JULFACTOR))) ELSE 0 END, '#39'0,0%'#39') AS Jul'
      
        #9',FORMAT(CASE WHEN K.M8Finalized  * @AUGFACTOR <> 0 THEN ((R.Aug' +
        '/(K.M8Finalized * @AUGFACTOR))) ELSE 0 END, '#39'0,0%'#39') AS Aug'
      
        #9',FORMAT(CASE WHEN K.M9Finalized  * @SEPFACTOR <> 0 THEN ((R.Sep' +
        '/(K.M9Finalized * @SEPFACTOR))) ELSE 0 END, '#39'0,0%'#39') AS Sep'
      
        #9',FORMAT(CASE WHEN K.M10Finalized * @OCTFACTOR <> 0 THEN ((R.Oct' +
        '/(K.M10Finalized * @OCTFACTOR))) ELSE 0 END, '#39'0,0%'#39') AS Oct'
      
        #9',FORMAT(CASE WHEN K.M11Finalized * @NOVFACTOR <> 0 THEN ((R.Nov' +
        '/(K.M11Finalized * @NOVFACTOR))) ELSE 0 END, '#39'0,0%'#39') AS Nov'
      
        #9',FORMAT(CASE WHEN K.M12Finalized * @DECFACTOR <> 0 THEN ((R.Dec' +
        '/(K.M12Finalized * @DECFACTOR))) ELSE 0 END, '#39'0,0%'#39') AS Dec'
      
        #9',FORMAT(CASE WHEN ((ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalize' +
        'd,0)+ISNULL(K.M3Finalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5' +
        'Finalized,0)+ISNULL(K.M6Finalized,0)+'
      
        #9#9#9#9'  ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M' +
        '9Finalized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+' +
        'ISNULL(K.M12Finalized,0)) * @THISYEARFACTOR) = 0 THEN 0 '
      #9#9'ELSE'
      
        #9'(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,0' +
        ')+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) / '
      
        #9#9#9'((ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalized,0)+ISNULL(K.M3' +
        'Finalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5Finalized,0)+ISN' +
        'ULL(K.M6Finalized,0)+'
      
        #9#9'ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M9Fin' +
        'alized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+ISNU' +
        'LL(K.M12Finalized,0)) * @THISYEARFACTOR) END, '#39',0%'#39') AS TotalGoa' +
        'l'
      'FROM'
      #9'('
      #9'SELECT '
      #9#9' YEAR(JD.Finalized_Sales) AS LoginYear'
      #9#9','#39'Finalized % of Goal'#39' AS BidSoldFinal'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  1 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Jan'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  2 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Feb'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  3 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Mar'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  4 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Apr'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  5 THEN JD.Finalize' +
        'd_Sales_Amount END) AS May'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  6 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Jun'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  7 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Jul'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  8 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Aug'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  9 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Sep'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) = 10 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Oct'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) = 11 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Nov'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) = 12 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Dec'
      #9#9',SUM(JD.Finalized_Sales_Amount) AS TotalAmount'
      #9'FROM PCJobData JD'
      #9'WHERE Sales_Initial NOT IN ('#39'PD'#39','#39'PT'#39')'
      #9#9'AND YEAR(JD.Finalized_Sales) = @YEAR'
      
        '        AND CONVERT(VARCHAR(10),JD.Finalized_Sales,120) <= CONVE' +
        'RT(VARCHAR(10),CAST(CAST(MONTH(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+CA' +
        'ST(DAY(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+ CAST(@YEAR AS VARCHAR(4))' +
        ' AS DATETIME),120)'
      #9'GROUP BY '
      #9#9'YEAR(JD.Finalized_Sales)) R'
      
        #9'LEFT OUTER JOIN ProductLinesMonthlyKPI K ON K.Year = @YEAR AND ' +
        'K.ProductLineID = 1'
      '')
    Left = 200
    Top = 223
    ParamData = <
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2022
      end>
  end
  object dsLastYearFinalized: TDataSource
    DataSet = qryLastYearFinalized
    Left = 296
    Top = 223
  end
  object qryTwoYearsFinalized: TFDQuery
    Connection = dmCustomSalesGoalReport.comMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @YEAR INT = :Year'
      'DECLARE @TOTALMONTHDAYS FLOAT'
      'DECLARE @MONTHDAYSOFAR  FLOAT'
      'DECLARE @JANFACTOR FLOAT = 1'
      'DECLARE @FEBFACTOR FLOAT = 1'
      'DECLARE @MARFACTOR FLOAT = 1'
      'DECLARE @APRFACTOR FLOAT = 1'
      'DECLARE @MAYFACTOR FLOAT = 1'
      'DECLARE @JUNFACTOR FLOAT = 1'
      'DECLARE @JULFACTOR FLOAT = 1'
      'DECLARE @AUGFACTOR FLOAT = 1'
      'DECLARE @SEPFACTOR FLOAT = 1'
      'DECLARE @OCTFACTOR FLOAT = 1'
      'DECLARE @NOVFACTOR FLOAT = 1'
      'DECLARE @DECFACTOR FLOAT = 1'
      'DECLARE @MONTHFACTOR FLOAT'
      ''
      'DECLARE @THISYEARDAYS FLOAT'
      'DECLARE @THISYEARDAYSOFAR  FLOAT'
      'DECLARE @THISYEARFACTOR FLOAT = 1'
      ''
      'SET @TOTALMONTHDAYS = '
      #9'(SELECT COUNT(ID) AS DaysInMonth'
      #9' FROM Calendar'
      #9' WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND MONTH(CalendarDays) = MONTH(GETDATE())'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @MONTHDAYSOFAR ='
      #9'(SELECT COUNT(ID) AS DaysCount'
      #9'FROM Calendar'
      #9'WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND MONTH(CalendarDays) = MONTH(GETDATE())'
      
        #9#9'AND CONVERT(VARCHAR(10),CalendarDays,120) <= CONVERT(VARCHAR(1' +
        '0),GETDATE(),120)'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @THISYEARDAYS = '
      #9'(SELECT COUNT(ID) AS DaysInMonth'
      #9' FROM Calendar'
      #9' WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @THISYEARDAYSOFAR ='
      #9'(SELECT COUNT(ID) AS DaysCount'
      #9'FROM Calendar'
      #9'WHERE YEAR(CalendarDays) = @YEAR'
      
        #9#9'AND CONVERT(VARCHAR(10),CalendarDays,120) <= CONVERT(VARCHAR(1' +
        '0),GETDATE(),120)'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      
        '--SELECT @TOTALMONTHDAYS AS TotalMonthDays, @MONTHDAYSOFAR AS Mo' +
        'nthDaysSoFar, '
      
        '--'#9'@THISYEARDAYS AS ThisYearDays, @THISYEARDAYSOFAR AS DaysThisY' +
        'earSoFar,'
      ''
      
        'SET @MONTHFACTOR = 1 --(CASE WHEN @TOTALMONTHDAYS = 0 THEN 0 ELS' +
        'E @MONTHDAYSOFAR / @TOTALMONTHDAYS END)'
      ''
      
        'SET @THISYEARFACTOR = 1 --(CASE WHEN @THISYEARDAYS = 0 THEN 0 EL' +
        'SE @THISYEARDAYSOFAR / @THISYEARDAYS END)'
      ''
      'IF MONTH(GETDATE()) = 1 '
      #9'SET @JANFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 2 '
      #9'SET @FEBFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 3 '
      #9'SET @MARFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 4'
      #9'SET @APRFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 5 '
      #9'SET @MAYFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 6'
      #9'SET @JUNFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 7'
      #9'SET @JULFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 8 '
      #9'SET @AUGFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 9 '
      #9'SET @SEPFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 10 '
      #9'SET'#9'@OCTFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 11 '
      #9'SET'#9'@NOVFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 12 '
      #9'SET'#9'@DECFACTOR = @MONTHFACTOR '
      ''
      'SELECT @YEAR AS Loginyear'
      #9',R.BidSoldFinal'
      
        #9',FORMAT(CASE WHEN K.M1Finalized  * @JANFACTOR <> 0 THEN ((R.Jan' +
        '/(K.M1Finalized * @JANFACTOR))) ELSE 0 END, '#39'0,0%'#39') AS Jan'
      
        #9',FORMAT(CASE WHEN K.M2Finalized  * @FEBFACTOR <> 0 THEN ((R.Feb' +
        '/(K.M2Finalized * @FEBFACTOR))) ELSE 0 END, '#39'0,0%'#39') AS Feb'
      
        #9',FORMAT(CASE WHEN K.M3Finalized  * @MARFACTOR <> 0 THEN ((R.Mar' +
        '/(K.M3Finalized * @MARFACTOR))) ELSE 0 END, '#39'0,0%'#39') AS Mar'
      
        #9',FORMAT(CASE WHEN K.M4Finalized  * @APRFACTOR <> 0 THEN ((R.Apr' +
        '/(K.M4Finalized * @APRFACTOR))) ELSE 0 END, '#39'0,0%'#39') AS Apr'
      
        #9',FORMAT(CASE WHEN K.M5Finalized  * @MAYFACTOR <> 0 THEN ((R.May' +
        '/(K.M5Finalized * @MAYFACTOR))) ELSE 0 END, '#39'0,0%'#39') AS May'
      
        #9',FORMAT(CASE WHEN K.M6Finalized  * @JUNFACTOR <> 0 THEN ((R.Jun' +
        '/(K.M6Finalized * @JUNFACTOR))) ELSE 0 END, '#39'0,0%'#39') AS Jun'
      
        #9',FORMAT(CASE WHEN K.M7Finalized  * @JULFACTOR <> 0 THEN ((R.Jul' +
        '/(K.M7Finalized * @JULFACTOR))) ELSE 0 END, '#39'0,0%'#39') AS Jul'
      
        #9',FORMAT(CASE WHEN K.M8Finalized  * @AUGFACTOR <> 0 THEN ((R.Aug' +
        '/(K.M8Finalized * @AUGFACTOR))) ELSE 0 END, '#39'0,0%'#39') AS Aug'
      
        #9',FORMAT(CASE WHEN K.M9Finalized  * @SEPFACTOR <> 0 THEN ((R.Sep' +
        '/(K.M9Finalized * @SEPFACTOR))) ELSE 0 END, '#39'0,0%'#39') AS Sep'
      
        #9',FORMAT(CASE WHEN K.M10Finalized * @OCTFACTOR <> 0 THEN ((R.Oct' +
        '/(K.M10Finalized * @OCTFACTOR))) ELSE 0 END, '#39'0,0%'#39') AS Oct'
      
        #9',FORMAT(CASE WHEN K.M11Finalized * @NOVFACTOR <> 0 THEN ((R.Nov' +
        '/(K.M11Finalized * @NOVFACTOR))) ELSE 0 END, '#39'0,0%'#39') AS Nov'
      
        #9',FORMAT(CASE WHEN K.M12Finalized * @DECFACTOR <> 0 THEN ((R.Dec' +
        '/(K.M12Finalized * @DECFACTOR))) ELSE 0 END, '#39'0,0%'#39') AS Dec'
      
        #9',FORMAT(CASE WHEN ((ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalize' +
        'd,0)+ISNULL(K.M3Finalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5' +
        'Finalized,0)+ISNULL(K.M6Finalized,0)+'
      
        #9#9#9#9'  ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M' +
        '9Finalized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+' +
        'ISNULL(K.M12Finalized,0)) * @THISYEARFACTOR) = 0 THEN 0 '
      #9#9'ELSE'
      
        #9'(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,0' +
        ')+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) / '
      
        #9#9#9'((ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalized,0)+ISNULL(K.M3' +
        'Finalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5Finalized,0)+ISN' +
        'ULL(K.M6Finalized,0)+'
      
        #9#9'ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M9Fin' +
        'alized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+ISNU' +
        'LL(K.M12Finalized,0)) * @THISYEARFACTOR) END, '#39'0,0%'#39') AS TotalGo' +
        'al'
      'FROM'
      #9'('
      #9'SELECT '
      #9#9' YEAR(JD.Finalized_Sales) AS LoginYear'
      #9#9','#39'Finalized % of Goal'#39' AS BidSoldFinal'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  1 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Jan'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  2 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Feb'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  3 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Mar'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  4 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Apr'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  5 THEN JD.Finalize' +
        'd_Sales_Amount END) AS May'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  6 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Jun'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  7 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Jul'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  8 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Aug'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) =  9 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Sep'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) = 10 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Oct'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) = 11 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Nov'
      
        #9#9',SUM(CASE WHEN MONTH(JD.Finalized_Sales) = 12 THEN JD.Finalize' +
        'd_Sales_Amount END) AS Dec'
      #9#9',SUM(JD.Finalized_Sales_Amount) AS TotalAmount'
      #9'FROM PCJobData JD'
      #9'WHERE Sales_Initial NOT IN ('#39'PD'#39','#39'PT'#39')'
      #9#9'AND YEAR(JD.Finalized_Sales) = @YEAR'
      
        '        AND CONVERT(VARCHAR(10),JD.Finalized_Sales,120) <= CONVE' +
        'RT(VARCHAR(10),CAST(CAST(MONTH(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+CA' +
        'ST(DAY(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+ CAST(@YEAR AS VARCHAR(4))' +
        ' AS DATETIME),120)'
      #9'GROUP BY '
      #9#9'YEAR(JD.Finalized_Sales)) R'
      
        #9'LEFT OUTER JOIN ProductLinesMonthlyKPI K ON K.Year = @YEAR AND ' +
        'K.ProductLineID = 1'
      '')
    Left = 200
    Top = 303
    ParamData = <
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2021
      end>
  end
  object dsTwoYearsFinalized: TDataSource
    DataSet = qryTwoYearsFinalized
    Left = 296
    Top = 303
  end
  object qryAppliancesFinalized: TFDQuery
    Connection = dmCustomSalesGoalReport.comMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @YEAR INT = :Year'
      'DECLARE @TOTALDAYS FLOAT'
      'DECLARE @DAYSOFAR  FLOAT'
      'DECLARE @JANFACTOR FLOAT = 1'
      'DECLARE @FEBFACTOR FLOAT = 1'
      'DECLARE @MARFACTOR FLOAT = 1'
      'DECLARE @APRFACTOR FLOAT = 1'
      'DECLARE @MAYFACTOR FLOAT = 1'
      'DECLARE @JUNFACTOR FLOAT = 1'
      'DECLARE @JULFACTOR FLOAT = 1'
      'DECLARE @AUGFACTOR FLOAT = 1'
      'DECLARE @SEPFACTOR FLOAT = 1'
      'DECLARE @OCTFACTOR FLOAT = 1'
      'DECLARE @NOVFACTOR FLOAT = 1'
      'DECLARE @DECFACTOR FLOAT = 1'
      'DECLARE @MONTHFACTOR FLOAT'
      ''
      'DECLARE @THISYEARDAYS FLOAT'
      'DECLARE @THISYEARDAYSOFAR  FLOAT'
      'DECLARE @THISYEARFACTOR FLOAT = 1'
      ''
      'SET @TOTALDAYS = '
      #9'(SELECT COUNT(ID) AS DaysInMonth'
      #9' FROM Calendar'
      #9' WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND MONTH(CalendarDays) = MONTH(GETDATE())'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @DAYSOFAR ='
      #9'(SELECT COUNT(ID) AS DaysCount'
      #9'FROM Calendar'
      #9'WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND MONTH(CalendarDays) = MONTH(GETDATE())'
      
        #9#9'AND CONVERT(VARCHAR(10),CalendarDays,120) <= CONVERT(VARCHAR(1' +
        '0),GETDATE(),120)'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @THISYEARDAYS = '
      #9'(SELECT COUNT(ID) AS DaysInMonth'
      #9' FROM Calendar'
      #9' WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @THISYEARDAYSOFAR ='
      #9'(SELECT COUNT(ID) AS DaysCount'
      #9'FROM Calendar'
      #9'WHERE YEAR(CalendarDays) = @YEAR'
      
        #9#9'AND CONVERT(VARCHAR(10),CalendarDays,120) <= CONVERT(VARCHAR(1' +
        '0),GETDATE(),120)'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      
        '--SELECT @TOTALMONTHDAYS AS TotalMonthDays, @MONTHDAYSOFAR AS Mo' +
        'nthDaysSoFar, '
      
        '--'#9'@THISYEARDAYS AS ThisYearDays, @THISYEARDAYSOFAR AS DaysThisY' +
        'earSoFar,'
      ''
      
        'SET @MONTHFACTOR = 1 --(CASE WHEN @TOTALDAYS = 0 THEN 0 ELSE @DA' +
        'YSOFAR / @TOTALDAYS END)'
      
        'SET @THISYEARFACTOR = 1 --(CASE WHEN @THISYEARDAYS = 0 THEN 0 EL' +
        'SE @THISYEARDAYSOFAR / @THISYEARDAYS END)'
      ''
      'IF MONTH(GETDATE()) = 1 '
      #9'SET @JANFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 2 '
      #9'SET @FEBFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 3 '
      #9'SET @MARFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 4'
      #9'SET @APRFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 5 '
      #9'SET @MAYFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 6'
      #9'SET @JUNFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 7'
      #9'SET @JULFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 8 '
      #9'SET @AUGFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 9 '
      #9'SET @SEPFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 10 '
      #9'SET'#9'@OCTFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 11 '
      #9'SET'#9'@NOVFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 12 '
      #9'SET'#9'@DECFACTOR = @MONTHFACTOR '
      ''
      '--SELECT'
      '--'#9' @JANFACTOR AS JanFactor'
      '--'#9',@FEBFACTOR AS FebFactor'
      '--'#9',@MARFACTOR AS MarFactor'
      '--'#9',@APRFACTOR AS AprFactor'
      '--'#9',@MAYFACTOR AS MayFactor'
      '--'#9',@JUNFACTOR AS JunFactor'
      '--'#9',@JULFACTOR AS JulFactor'
      '--'#9',@AUGFACTOR AS AugFactor'
      '--'#9',@SEPFACTOR AS SepFactor'
      '--'#9',@OCTFACTOR AS OctFactor'
      '--'#9',@NOVFACTOR AS NovFactor'
      '--'#9',@DECFACTOR AS DecFactor'
      '--'#9',@THISYEARFACTOR AS ThisYearFactor'
      ''
      'SELECT '
      #9'YEAR(P.Sold_Date) AS LoginYear'
      #9','#39'Sold'#39' AS BidSoldFinal'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Sold_Date) =  1 THEN P.Sold_Amoun' +
        't END),'#39'$0,0.00'#39') AS Jan'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Sold_Date) =  2 THEN P.Sold_Amoun' +
        't END),'#39'$0,0.00'#39') AS Feb'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Sold_Date) =  3 THEN P.Sold_Amoun' +
        't END),'#39'$0,0.00'#39') AS Mar'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Sold_Date) =  4 THEN P.Sold_Amoun' +
        't END),'#39'$0,0.00'#39') AS Apr'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Sold_Date) =  5 THEN P.Sold_Amoun' +
        't END),'#39'$0,0.00'#39') AS May'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Sold_Date) =  6 THEN P.Sold_Amoun' +
        't END),'#39'$0,0.00'#39') AS Jun'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Sold_Date) =  7 THEN P.Sold_Amoun' +
        't END),'#39'$0,0.00'#39') AS Jul'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Sold_Date) =  8 THEN P.Sold_Amoun' +
        't END),'#39'$0,0.00'#39') AS Aug'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Sold_Date) =  9 THEN P.Sold_Amoun' +
        't END),'#39'$0,0.00'#39') AS Sep'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Sold_Date) = 10 THEN P.Sold_Amoun' +
        't END),'#39'$0,0.00'#39') AS Oct'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Sold_Date) = 11 THEN P.Sold_Amoun' +
        't END),'#39'$0,0.00'#39') AS Nov'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Sold_Date) = 12 THEN P.Sold_Amoun' +
        't END),'#39'$0,0.00'#39') AS Dec'
      #9',FORMAT(SUM(P.Sold_Amount),'#39'$0,0.00'#39') AS TotalAmount'
      'FROM Appliance_Jobs P'
      
        #9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON JD.I' +
        'D = P.JobID'
      
        'WHERE YEAR(P.Sold_Date) = @YEAR AND Sales_Initial NOT IN ('#39'PD'#39','#39 +
        'PT'#39') '
      'GROUP BY '
      #9'YEAR(P.Sold_Date)'
      'UNION ALL'
      'SELECT '
      #9'YEAR(P.Finalized_Date) AS LoginYear'
      #9','#39'Finalized'#39' AS BidSoldFinal'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Finalized_Date) =  1 THEN P.Final' +
        'ized_Amount END),'#39'$0,0.00'#39') AS Jan'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Finalized_Date) =  2 THEN P.Final' +
        'ized_Amount END),'#39'$0,0.00'#39') AS Feb'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Finalized_Date) =  3 THEN P.Final' +
        'ized_Amount END),'#39'$0,0.00'#39') AS Mar'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Finalized_Date) =  4 THEN P.Final' +
        'ized_Amount END),'#39'$0,0.00'#39') AS Apr'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Finalized_Date) =  5 THEN P.Final' +
        'ized_Amount END),'#39'$0,0.00'#39') AS May'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Finalized_Date) =  6 THEN P.Final' +
        'ized_Amount END),'#39'$0,0.00'#39') AS Jun'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Finalized_Date) =  7 THEN P.Final' +
        'ized_Amount END),'#39'$0,0.00'#39') AS Jul'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Finalized_Date) =  8 THEN P.Final' +
        'ized_Amount END),'#39'$0,0.00'#39') AS Aug'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Finalized_Date) =  9 THEN P.Final' +
        'ized_Amount END),'#39'$0,0.00'#39') AS Sep'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Finalized_Date) = 10 THEN P.Final' +
        'ized_Amount END),'#39'$0,0.00'#39') AS Oct'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Finalized_Date) = 11 THEN P.Final' +
        'ized_Amount END),'#39'$0,0.00'#39') AS Nov'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Finalized_Date) = 12 THEN P.Final' +
        'ized_Amount END),'#39'$0,0.00'#39') AS Dec'
      #9',FORMAT(SUM(P.Finalized_Amount),'#39'$0,0.00'#39') AS TotalAmount'
      'FROM Appliance_Jobs P'
      
        #9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON JD.I' +
        'D = P.JobID'
      
        'WHERE YEAR(P.Finalized_Date) = @YEAR AND Sales_Initial NOT IN ('#39 +
        'PD'#39','#39'PT'#39') '
      'GROUP BY '
      #9#9'YEAR(P.Finalized_Date)'
      'UNION ALL'
      'SELECT '
      #9'@YEAR AS LoginYear'
      #9',BidSoldFinal'
      
        #9',FORMAT(CASE WHEN K.M1Finalized  * @JANFACTOR <> 0 THEN ((R.Jan' +
        '/(K.M1Finalized * @JANFACTOR)) ) ELSE 0 END,'#39'#,#%'#39') AS JanGoal'
      
        #9',FORMAT(CASE WHEN K.M2Finalized  * @FEBFACTOR <> 0 THEN ((R.Feb' +
        '/(K.M2Finalized * @FEBFACTOR)) ) ELSE 0 END,'#39'#,#%'#39') AS FebGoal'
      
        #9',FORMAT(CASE WHEN K.M3Finalized  * @MARFACTOR <> 0 THEN ((R.Mar' +
        '/(K.M3Finalized * @MARFACTOR)) ) ELSE 0 END,'#39'#,#%'#39') AS MarGoal'
      
        #9',FORMAT(CASE WHEN K.M4Finalized  * @APRFACTOR <> 0 THEN ((R.Apr' +
        '/(K.M4Finalized * @APRFACTOR)) ) ELSE 0 END,'#39'#,#%'#39') AS AprGoal'
      
        #9',FORMAT(CASE WHEN K.M5Finalized  * @MAYFACTOR <> 0 THEN ((R.May' +
        '/(K.M5Finalized * @MAYFACTOR)) ) ELSE 0 END,'#39'#,#%'#39') AS MayGoal'
      
        #9',FORMAT(CASE WHEN K.M6Finalized  * @JUNFACTOR <> 0 THEN ((R.Jun' +
        '/(K.M6Finalized * @JUNFACTOR)) ) ELSE 0 END,'#39'#,#%'#39') AS JunGoal'
      
        #9',FORMAT(CASE WHEN K.M7Finalized  * @JULFACTOR <> 0 THEN ((R.Jul' +
        '/(K.M7Finalized * @JULFACTOR)) ) ELSE 0 END,'#39'#,#%'#39') AS JulGoal'
      
        #9',FORMAT(CASE WHEN K.M8Finalized  * @AUGFACTOR <> 0 THEN ((R.Aug' +
        '/(K.M8Finalized * @AUGFACTOR)) ) ELSE 0 END,'#39'#,#%'#39') AS AugGoal'
      
        #9',FORMAT(CASE WHEN K.M9Finalized  * @SEPFACTOR <> 0 THEN ((R.Sep' +
        '/(K.M9Finalized * @SEPFACTOR)) ) ELSE 0 END,'#39'#,#%'#39') AS SepGoal'
      
        #9',FORMAT(CASE WHEN K.M10Finalized * @OCTFACTOR <> 0 THEN ((R.Oct' +
        '/(K.M10Finalized * @OCTFACTOR)) ) ELSE 0 END,'#39'#,#%'#39') AS OctGoal'
      
        #9',FORMAT(CASE WHEN K.M11Finalized * @NOVFACTOR <> 0 THEN ((R.Nov' +
        '/(K.M11Finalized * @NOVFACTOR)) ) ELSE 0 END,'#39'#,#%'#39') AS NovGoal'
      
        #9',FORMAT(CASE WHEN K.M12Finalized * @DECFACTOR <> 0 THEN ((R.Dec' +
        '/(K.M12Finalized * @DECFACTOR)) ) ELSE 0 END,'#39'#,#%'#39') AS DecGoal'
      
        #9',FORMAT(CASE WHEN ((ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalize' +
        'd,0)+ISNULL(K.M3Finalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5' +
        'Finalized,0)+ISNULL(K.M6Finalized,0)+'
      
        #9#9#9#9'  ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M' +
        '9Finalized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+' +
        'ISNULL(K.M12Finalized,0)) * @THISYEARFACTOR) = 0 THEN 0 '
      #9#9'ELSE'
      
        #9'(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,0' +
        ')+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) / '
      
        #9#9#9'((ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalized,0)+ISNULL(K.M3' +
        'Finalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5Finalized,0)+ISN' +
        'ULL(K.M6Finalized,0)+'
      
        #9#9'ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M9Fin' +
        'alized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+ISNU' +
        'LL(K.M12Finalized,0)) * @THISYEARFACTOR)  END,'#39'#,#%'#39') AS TotalGo' +
        'al'
      'FROM'
      #9'(SELECT '
      #9#9' YEAR(P.Finalized_Date) AS LoginYear'
      #9#9','#39'Finalized % Goal'#39' AS BidSoldFinal'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  1 THEN P.Finalized_A' +
        'mount END) AS Jan'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  2 THEN P.Finalized_A' +
        'mount END) AS Feb'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  3 THEN P.Finalized_A' +
        'mount END) AS Mar'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  4 THEN P.Finalized_A' +
        'mount END) AS Apr'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  5 THEN P.Finalized_A' +
        'mount END) AS May'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  6 THEN P.Finalized_A' +
        'mount END) AS Jun'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  7 THEN P.Finalized_A' +
        'mount END) AS Jul'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  8 THEN P.Finalized_A' +
        'mount END) AS Aug'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  9 THEN P.Finalized_A' +
        'mount END) AS Sep'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 10 THEN P.Finalized_A' +
        'mount END) AS Oct'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 11 THEN P.Finalized_A' +
        'mount END) AS Nov'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 12 THEN P.Finalized_A' +
        'mount END) AS Dec'
      #9#9',SUM(P.Finalized_Amount) AS TotalAmount'
      #9'FROM Appliance_Jobs P'
      
        #9#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON JD.' +
        'ID = P.JobID'
      
        ' '#9'WHERE YEAR(P.Finalized_Date) = @YEAR AND Sales_Initial NOT IN ' +
        '('#39'PD'#39','#39'PT'#39') '
      #9'GROUP BY '
      #9#9'YEAR(P.Finalized_Date)) R '
      
        #9'LEFT OUTER JOIN ProductLinesMonthlyKPI K ON K.Year = @YEAR AND ' +
        'K.ProductLineID = 2')
    Left = 152
    Top = 423
    ParamData = <
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2023
      end>
  end
  object dsAppliancesFinalized: TDataSource
    DataSet = qryAppliancesFinalized
    Left = 328
    Top = 423
  end
  object qryCounterFloorFinalized: TFDQuery
    Connection = dmCustomSalesGoalReport.comMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @YEAR INT = :Year'
      'DECLARE @TOTALDAYS FLOAT'
      'DECLARE @DAYSOFAR  FLOAT'
      'DECLARE @JANFACTOR FLOAT = 1'
      'DECLARE @FEBFACTOR FLOAT = 1'
      'DECLARE @MARFACTOR FLOAT = 1'
      'DECLARE @APRFACTOR FLOAT = 1'
      'DECLARE @MAYFACTOR FLOAT = 1'
      'DECLARE @JUNFACTOR FLOAT = 1'
      'DECLARE @JULFACTOR FLOAT = 1'
      'DECLARE @AUGFACTOR FLOAT = 1'
      'DECLARE @SEPFACTOR FLOAT = 1'
      'DECLARE @OCTFACTOR FLOAT = 1'
      'DECLARE @NOVFACTOR FLOAT = 1'
      'DECLARE @DECFACTOR FLOAT = 1'
      'DECLARE @MONTHFACTOR FLOAT'
      ''
      'DECLARE @THISYEARDAYS FLOAT'
      'DECLARE @THISYEARDAYSOFAR  FLOAT'
      'DECLARE @THISYEARFACTOR FLOAT = 1'
      ''
      'SET @TOTALDAYS = '
      #9'(SELECT COUNT(ID) AS DaysInMonth'
      #9' FROM Calendar'
      #9' WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND MONTH(CalendarDays) = MONTH(GETDATE())'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @DAYSOFAR ='
      #9'(SELECT COUNT(ID) AS DaysCount'
      #9'FROM Calendar'
      #9'WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND MONTH(CalendarDays) = MONTH(GETDATE())'
      
        #9#9'AND CONVERT(VARCHAR(10),CalendarDays,120) <= CONVERT(VARCHAR(1' +
        '0),GETDATE(),120)'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @THISYEARDAYS = '
      #9'(SELECT COUNT(ID) AS DaysInMonth'
      #9' FROM Calendar'
      #9' WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @THISYEARDAYSOFAR ='
      #9'(SELECT COUNT(ID) AS DaysCount'
      #9'FROM Calendar'
      #9'WHERE YEAR(CalendarDays) = @YEAR'
      
        #9#9'AND CONVERT(VARCHAR(10),CalendarDays,120) <= CONVERT(VARCHAR(1' +
        '0),GETDATE(),120)'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      
        '--SELECT @TOTALMONTHDAYS AS TotalMonthDays, @MONTHDAYSOFAR AS Mo' +
        'nthDaysSoFar, '
      
        '--'#9'@THISYEARDAYS AS ThisYearDays, @THISYEARDAYSOFAR AS DaysThisY' +
        'earSoFar,'
      ''
      
        'SET @MONTHFACTOR = 1 --(CASE WHEN @TOTALDAYS = 0 THEN 0 ELSE @DA' +
        'YSOFAR / @TOTALDAYS END)'
      
        'SET @THISYEARFACTOR = 1 --(CASE WHEN @THISYEARDAYS = 0 THEN 0 EL' +
        'SE @THISYEARDAYSOFAR / @THISYEARDAYS END)'
      ''
      'IF MONTH(GETDATE()) = 1 '
      #9'SET @JANFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 2 '
      #9'SET @FEBFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 3 '
      #9'SET @MARFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 4'
      #9'SET @APRFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 5 '
      #9'SET @MAYFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 6'
      #9'SET @JUNFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 7'
      #9'SET @JULFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 8 '
      #9'SET @AUGFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 9 '
      #9'SET @SEPFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 10 '
      #9'SET'#9'@OCTFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 11 '
      #9'SET'#9'@NOVFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 12 '
      #9'SET'#9'@DECFACTOR = @MONTHFACTOR '
      ''
      '--SELECT'
      '--'#9' @JANFACTOR AS JanFactor'
      '--'#9',@FEBFACTOR AS FebFactor'
      '--'#9',@MARFACTOR AS MarFactor'
      '--'#9',@APRFACTOR AS AprFactor'
      '--'#9',@MAYFACTOR AS MayFactor'
      '--'#9',@JUNFACTOR AS JunFactor'
      '--'#9',@JULFACTOR AS JulFactor'
      '--'#9',@AUGFACTOR AS AugFactor'
      '--'#9',@SEPFACTOR AS SepFactor'
      '--'#9',@OCTFACTOR AS OctFactor'
      '--'#9',@NOVFACTOR AS NovFactor'
      '--'#9',@DECFACTOR AS DecFactor'
      '--'#9',@THISYEARFACTOR AS ThisYearFactor'
      ''
      'SELECT CF.LoginYear'
      #9',CF.BidSoldFinal'
      #9',FORMAT(SUM(CF.Jan),'#39'$0,0.00'#39') AS Jan'
      #9',FORMAT(SUM(CF.Feb),'#39'$0,0.00'#39') AS Feb'
      #9',FORMAT(SUM(CF.Mar),'#39'$0,0.00'#39') AS Mar'
      #9',FORMAT(SUM(CF.Apr),'#39'$0,0.00'#39') AS Apr'
      #9',FORMAT(SUM(CF.May),'#39'$0,0.00'#39') AS May'
      #9',FORMAT(SUM(CF.Jun),'#39'$0,0.00'#39') AS Jun'
      #9',FORMAT(SUM(CF.Jul),'#39'$0,0.00'#39') AS Jul'
      #9',FORMAT(SUM(CF.Aug),'#39'$0,0.00'#39') AS Aug'
      #9',FORMAT(SUM(CF.Sep),'#39'$0,0.00'#39') AS Sep'
      #9',FORMAT(SUM(CF.Oct),'#39'$0,0.00'#39') AS Oct'
      #9',FORMAT(SUM(CF.Nov),'#39'$0,0.00'#39') AS Nov'
      #9',FORMAT(SUM(CF.Dec),'#39'$0,0.00'#39') AS Dec'
      #9',FORMAT(SUM(CF.TotalAmount),'#39'$0,0.00'#39') AS TotalAmount'
      'FROM'
      #9'('
      #9'--SELECT '
      #9'--'#9' YEAR(P.Sold_Date) AS LoginYear'
      #9'--'#9','#39'Sold'#39' AS BidSoldFinal'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  1 THEN P.Sold_Amount EN' +
        'D) AS Jan'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  2 THEN P.Sold_Amount EN' +
        'D) AS Feb'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  3 THEN P.Sold_Amount EN' +
        'D) AS Mar'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  4 THEN P.Sold_Amount EN' +
        'D) AS Apr'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  5 THEN P.Sold_Amount EN' +
        'D) AS May'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  6 THEN P.Sold_Amount EN' +
        'D) AS Jun'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  7 THEN P.Sold_Amount EN' +
        'D) AS Jul'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  8 THEN P.Sold_Amount EN' +
        'D) AS Aug'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  9 THEN P.Sold_Amount EN' +
        'D) AS Sep'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) = 10 THEN P.Sold_Amount EN' +
        'D) AS Oct'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) = 11 THEN P.Sold_Amount EN' +
        'D) AS Nov'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) = 12 THEN P.Sold_Amount EN' +
        'D) AS Dec'
      #9'--'#9',SUM(P.Sold_Amount) AS TotalAmount'
      #9'--FROM Tile_Jobs P'
      
        #9'--'#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON J' +
        'D.ID = P.JobID'
      
        #9'--WHERE YEAR(P.Sold_Date) = @YEAR AND Sales_Initial NOT IN ('#39'PD' +
        #39','#39'PT'#39')'
      #9'--GROUP BY '
      #9'--'#9'YEAR(P.Sold_Date)'
      #9'--UNION ALL'
      #9'--SELECT '
      #9'--'#9'YEAR(P.Sold_Date) AS LoginYear'
      #9'--'#9','#39'Sold'#39' AS BidSoldFinal'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  1 THEN P.Sold_Amount EN' +
        'D) AS Jan'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  2 THEN P.Sold_Amount EN' +
        'D) AS Feb'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  3 THEN P.Sold_Amount EN' +
        'D) AS Mar'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  4 THEN P.Sold_Amount EN' +
        'D) AS Apr'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  5 THEN P.Sold_Amount EN' +
        'D) AS May'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  6 THEN P.Sold_Amount EN' +
        'D) AS Jun'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  7 THEN P.Sold_Amount EN' +
        'D) AS Jul'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  8 THEN P.Sold_Amount EN' +
        'D) AS Aug'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  9 THEN P.Sold_Amount EN' +
        'D) AS Sep'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) = 10 THEN P.Sold_Amount EN' +
        'D) AS Oct'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) = 11 THEN P.Sold_Amount EN' +
        'D) AS Nov'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) = 12 THEN P.Sold_Amount EN' +
        'D) AS Dec'
      #9'--'#9',SUM(P.Sold_Amount) AS TotalAmount'
      #9'--FROM Wood_Jobs P'
      
        #9'--'#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON J' +
        'D.ID = P.JobID'
      
        #9'--WHERE YEAR(P.Sold_Date) = @YEAR AND Sales_Initial NOT IN ('#39'PD' +
        #39','#39'PT'#39')'
      #9'--GROUP BY '
      #9'--'#9'YEAR(P.Sold_Date)'
      #9'--UNION ALL'#9
      #9'--SELECT '
      #9'--'#9'YEAR(P.Sold_Date) AS LoginYear'
      #9'--'#9','#39'Sold'#39' AS BidSoldFinal'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  1 THEN P.Sold_Amount EN' +
        'D) AS Jan'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  2 THEN P.Sold_Amount EN' +
        'D) AS Feb'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  3 THEN P.Sold_Amount EN' +
        'D) AS Mar'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  4 THEN P.Sold_Amount EN' +
        'D) AS Apr'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  5 THEN P.Sold_Amount EN' +
        'D) AS May'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  6 THEN P.Sold_Amount EN' +
        'D) AS Jun'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  7 THEN P.Sold_Amount EN' +
        'D) AS Jul'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  8 THEN P.Sold_Amount EN' +
        'D) AS Aug'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  9 THEN P.Sold_Amount EN' +
        'D) AS Sep'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) = 10 THEN P.Sold_Amount EN' +
        'D) AS Oct'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) = 11 THEN P.Sold_Amount EN' +
        'D) AS Nov'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Sold_Date) = 12 THEN P.Sold_Amount EN' +
        'D) AS Dec'
      #9'--'#9',SUM(P.Sold_Amount) AS TotalAmount'
      #9'--FROM Carpet_Jobs P'
      
        #9'--'#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON J' +
        'D.ID = P.JobID'
      
        #9'--WHERE YEAR(P.Sold_Date) = @YEAR AND Sales_Initial NOT IN ('#39'PD' +
        #39','#39'PT'#39')'
      #9'--GROUP BY '
      #9'--'#9'YEAR(P.Sold_Date)'
      #9'--UNION ALL'#9
      #9'SELECT '
      #9#9'YEAR(P.Sold_Date) AS LoginYear'
      #9#9','#39'Sold'#39' AS BidSoldFinal'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  1 THEN P.Sold_Amount END)' +
        ' AS Jan'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  2 THEN P.Sold_Amount END)' +
        ' AS Feb'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  3 THEN P.Sold_Amount END)' +
        ' AS Mar'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  4 THEN P.Sold_Amount END)' +
        ' AS Apr'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  5 THEN P.Sold_Amount END)' +
        ' AS May'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  6 THEN P.Sold_Amount END)' +
        ' AS Jun'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  7 THEN P.Sold_Amount END)' +
        ' AS Jul'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  8 THEN P.Sold_Amount END)' +
        ' AS Aug'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  9 THEN P.Sold_Amount END)' +
        ' AS Sep'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) = 10 THEN P.Sold_Amount END)' +
        ' AS Oct'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) = 11 THEN P.Sold_Amount END)' +
        ' AS Nov'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) = 12 THEN P.Sold_Amount END)' +
        ' AS Dec'
      #9#9',SUM(P.Sold_Amount) AS TotalAmount'
      #9'FROM CounterTop_Jobs P'
      
        #9#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON JD.' +
        'ID = P.JobID'
      
        #9'WHERE YEAR(P.Sold_Date) = @YEAR AND Sales_Initial NOT IN ('#39'PD'#39',' +
        #39'PT'#39')'
      #9'GROUP BY '
      #9#9'YEAR(P.Sold_Date)'
      #9') CF'
      'GROUP BY CF.LoginYear'
      #9',CF.BidSoldFinal'#9#9
      'UNION ALL'#9
      'SELECT CF.LoginYear'
      #9',CF.BidSoldFinal'
      #9',FORMAT(SUM(CF.Jan),'#39'$0,0.00'#39') AS Jan'
      #9',FORMAT(SUM(CF.Feb),'#39'$0,0.00'#39') AS Feb'
      #9',FORMAT(SUM(CF.Mar),'#39'$0,0.00'#39') AS Mar'
      #9',FORMAT(SUM(CF.Apr),'#39'$0,0.00'#39') AS Apr'
      #9',FORMAT(SUM(CF.May),'#39'$0,0.00'#39') AS May'
      #9',FORMAT(SUM(CF.Jun),'#39'$0,0.00'#39') AS Jun'
      #9',FORMAT(SUM(CF.Jul),'#39'$0,0.00'#39') AS Jul'
      #9',FORMAT(SUM(CF.Aug),'#39'$0,0.00'#39') AS Aug'
      #9',FORMAT(SUM(CF.Sep),'#39'$0,0.00'#39') AS Sep'
      #9',FORMAT(SUM(CF.Oct),'#39'$0,0.00'#39') AS Oct'
      #9',FORMAT(SUM(CF.Nov),'#39'$0,0.00'#39') AS Nov'
      #9',FORMAT(SUM(CF.Dec),'#39'$0,0.00'#39') AS Dec'
      #9',FORMAT(SUM(CF.TotalAmount),'#39'$0,0.00'#39') AS TotalAmount'
      'FROM'
      #9'('
      #9'--SELECT '
      #9'--'#9' YEAR(P.Finalized_Date) AS LoginYear'
      #9'--'#9','#39'Finalized'#39' AS BidSoldFinal'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  1 THEN P.Finalized' +
        '_Amount END) AS Jan'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  2 THEN P.Finalized' +
        '_Amount END) AS Feb'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  3 THEN P.Finalized' +
        '_Amount END) AS Mar'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  4 THEN P.Finalized' +
        '_Amount END) AS Apr'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  5 THEN P.Finalized' +
        '_Amount END) AS May'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  6 THEN P.Finalized' +
        '_Amount END) AS Jun'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  7 THEN P.Finalized' +
        '_Amount END) AS Jul'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  8 THEN P.Finalized' +
        '_Amount END) AS Aug'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  9 THEN P.Finalized' +
        '_Amount END) AS Sep'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 10 THEN P.Finalized' +
        '_Amount END) AS Oct'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 11 THEN P.Finalized' +
        '_Amount END) AS Nov'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 12 THEN P.Finalized' +
        '_Amount END) AS Dec'
      #9'--'#9',SUM(P.Finalized_Amount) AS TotalAmount'
      #9'--FROM Tile_Jobs P'
      
        #9'--'#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON J' +
        'D.ID = P.JobID'
      
        #9'--WHERE YEAR(P.Finalized_Date) = @YEAR AND Sales_Initial NOT IN' +
        ' ('#39'PD'#39','#39'PT'#39')'
      #9'--GROUP BY '
      #9'--'#9'YEAR(P.Finalized_Date)'
      #9'--UNION ALL'
      #9'--SELECT '
      #9'--'#9'YEAR(P.Finalized_Date) AS LoginYear'
      #9'--'#9','#39'Finalized'#39' AS BidSoldFinal'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  1 THEN P.Finalized' +
        '_Amount END) AS Jan'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  2 THEN P.Finalized' +
        '_Amount END) AS Feb'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  3 THEN P.Finalized' +
        '_Amount END) AS Mar'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  4 THEN P.Finalized' +
        '_Amount END) AS Apr'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  5 THEN P.Finalized' +
        '_Amount END) AS May'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  6 THEN P.Finalized' +
        '_Amount END) AS Jun'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  7 THEN P.Finalized' +
        '_Amount END) AS Jul'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  8 THEN P.Finalized' +
        '_Amount END) AS Aug'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  9 THEN P.Finalized' +
        '_Amount END) AS Sep'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 10 THEN P.Finalized' +
        '_Amount END) AS Oct'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 11 THEN P.Finalized' +
        '_Amount END) AS Nov'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 12 THEN P.Finalized' +
        '_Amount END) AS Dec'
      #9'--'#9',SUM(P.Finalized_Amount) AS TotalAmount'
      #9'--FROM Wood_Jobs P'
      
        #9'--'#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON J' +
        'D.ID = P.JobID'
      
        #9'--WHERE YEAR(P.Finalized_Date) = @YEAR AND Sales_Initial NOT IN' +
        ' ('#39'PD'#39','#39'PT'#39')'
      #9'--GROUP BY '
      #9'--'#9'YEAR(P.Finalized_Date)'
      #9'--UNION ALL'#9
      #9'--SELECT '
      #9'--'#9'YEAR(P.Finalized_Date) AS LoginYear'
      #9'--'#9','#39'Finalized'#39' AS BidSoldFinal'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  1 THEN P.Finalized' +
        '_Amount END) AS Jan'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  2 THEN P.Finalized' +
        '_Amount END) AS Feb'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  3 THEN P.Finalized' +
        '_Amount END) AS Mar'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  4 THEN P.Finalized' +
        '_Amount END) AS Apr'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  5 THEN P.Finalized' +
        '_Amount END) AS May'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  6 THEN P.Finalized' +
        '_Amount END) AS Jun'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  7 THEN P.Finalized' +
        '_Amount END) AS Jul'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  8 THEN P.Finalized' +
        '_Amount END) AS Aug'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  9 THEN P.Finalized' +
        '_Amount END) AS Sep'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 10 THEN P.Finalized' +
        '_Amount END) AS Oct'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 11 THEN P.Finalized' +
        '_Amount END) AS Nov'
      
        #9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 12 THEN P.Finalized' +
        '_Amount END) AS Dec'
      #9'--'#9',SUM(P.Finalized_Amount) AS TotalAmount'
      #9'--FROM Carpet_Jobs P'
      
        #9'--'#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON J' +
        'D.ID = P.JobID'
      
        #9'--WHERE YEAR(P.Finalized_Date) = @YEAR AND Sales_Initial NOT IN' +
        ' ('#39'PD'#39','#39'PT'#39')'
      #9'--GROUP BY '
      #9'--'#9'YEAR(P.Finalized_Date)'
      #9'--UNION ALL'#9
      #9'SELECT '
      #9#9'YEAR(P.Finalized_Date) AS LoginYear'
      #9#9','#39'Finalized'#39' AS BidSoldFinal'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  1 THEN P.Finalized_A' +
        'mount END) AS Jan'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  2 THEN P.Finalized_A' +
        'mount END) AS Feb'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  3 THEN P.Finalized_A' +
        'mount END) AS Mar'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  4 THEN P.Finalized_A' +
        'mount END) AS Apr'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  5 THEN P.Finalized_A' +
        'mount END) AS May'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  6 THEN P.Finalized_A' +
        'mount END) AS Jun'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  7 THEN P.Finalized_A' +
        'mount END) AS Jul'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  8 THEN P.Finalized_A' +
        'mount END) AS Aug'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  9 THEN P.Finalized_A' +
        'mount END) AS Sep'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 10 THEN P.Finalized_A' +
        'mount END) AS Oct'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 11 THEN P.Finalized_A' +
        'mount END) AS Nov'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 12 THEN P.Finalized_A' +
        'mount END) AS Dec'
      #9#9',SUM(P.Finalized_Amount) AS TotalAmount'
      #9'FROM CounterTop_Jobs P'
      
        #9#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON JD.' +
        'ID = P.JobID'
      
        #9'WHERE YEAR(P.Finalized_Date) = @YEAR AND Sales_Initial NOT IN (' +
        #39'PD'#39','#39'PT'#39')'
      #9'GROUP BY '
      #9#9'YEAR(P.Finalized_Date)'
      #9') CF'
      'GROUP BY CF.LoginYear'
      #9',CF.BidSoldFinal'#9#9
      'UNION ALL'
      ''
      'SELECT '
      #9'@YEAR AS LoginYear'
      #9','#39'Finalized % Goal'#39' AS SoldSoldFinal'
      
        #9',FORMAT(CASE WHEN K.M1Finalized  * @JANFACTOR <> 0 THEN ((R.Jan' +
        '/(K.M1Finalized * @JANFACTOR))) ELSE 0 END,'#39'#,#0%'#39') AS JanGoal'
      
        #9',FORMAT(CASE WHEN K.M2Finalized  * @FEBFACTOR <> 0 THEN ((R.Feb' +
        '/(K.M2Finalized * @FEBFACTOR))) ELSE 0 END,'#39'#,#%'#39') AS FebGoal'
      
        #9',FORMAT(CASE WHEN K.M3Finalized  * @MARFACTOR <> 0 THEN ((R.Mar' +
        '/(K.M3Finalized * @MARFACTOR))) ELSE 0 END,'#39'#,#%'#39') AS MarGoal'
      
        #9',FORMAT(CASE WHEN K.M4Finalized  * @APRFACTOR <> 0 THEN ((R.Apr' +
        '/(K.M4Finalized * @APRFACTOR))) ELSE 0 END,'#39'#,#%'#39') AS AprGoal'
      
        #9',FORMAT(CASE WHEN K.M5Finalized  * @MAYFACTOR <> 0 THEN ((R.May' +
        '/(K.M5Finalized * @MAYFACTOR))) ELSE 0 END,'#39'#,#%'#39') AS MayGoal'
      
        #9',FORMAT(CASE WHEN K.M6Finalized  * @JUNFACTOR <> 0 THEN ((R.Jun' +
        '/(K.M6Finalized * @JUNFACTOR))) ELSE 0 END,'#39'#,#%'#39') AS JunGoal'
      
        #9',FORMAT(CASE WHEN K.M7Finalized  * @JULFACTOR <> 0 THEN ((R.Jul' +
        '/(K.M7Finalized * @JULFACTOR))) ELSE 0 END,'#39'#,#%'#39') AS JulGoal'
      
        #9',FORMAT(CASE WHEN K.M8Finalized  * @AUGFACTOR <> 0 THEN ((R.Aug' +
        '/(K.M8Finalized * @AUGFACTOR))) ELSE 0 END,'#39'#,#%'#39') AS AugGoal'
      
        #9',FORMAT(CASE WHEN K.M9Finalized  * @SEPFACTOR <> 0 THEN ((R.Sep' +
        '/(K.M9Finalized * @SEPFACTOR))) ELSE 0 END,'#39'#,#%'#39') AS SepGoal'
      
        #9',FORMAT(CASE WHEN K.M10Finalized * @OCTFACTOR <> 0 THEN ((R.Oct' +
        '/(K.M10Finalized * @OCTFACTOR))) ELSE 0 END,'#39'#,#%'#39') AS OctGoal'
      
        #9',FORMAT(CASE WHEN K.M11Finalized * @NOVFACTOR <> 0 THEN ((R.Nov' +
        '/(K.M11Finalized * @NOVFACTOR))) ELSE 0 END,'#39'#,#%'#39') AS NovGoal'
      
        #9',FORMAT(CASE WHEN K.M12Finalized * @DECFACTOR <> 0 THEN ((R.Dec' +
        '/(K.M12Finalized * @DECFACTOR))) ELSE 0 END,'#39'#,#%'#39') AS DecGoal'
      
        #9',FORMAT(CASE WHEN ((ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalize' +
        'd,0)+ISNULL(K.M3Finalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5' +
        'Finalized,0)+ISNULL(K.M6Finalized,0)+'
      
        #9#9#9#9'  ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M' +
        '9Finalized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+' +
        'ISNULL(K.M12Finalized,0)) * @THISYEARFACTOR) = 0 THEN 0 '
      #9#9'ELSE'
      
        #9'(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,0' +
        ')+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) / '
      
        #9#9#9'((ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalized,0)+ISNULL(K.M3' +
        'Finalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5Finalized,0)+ISN' +
        'ULL(K.M6Finalized,0)+'
      
        #9#9'ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M9Fin' +
        'alized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+ISNU' +
        'LL(K.M12Finalized,0)) * @THISYEARFACTOR) END,'#39'0,0%'#39') AS TotalGoa' +
        'l'
      'FROM'
      #9'('
      #9'SELECT CF.LoginYear'
      #9#9',CF.FinalizedSoldFinal'
      #9#9',SUM(CF.Jan) AS Jan'
      #9#9',SUM(CF.Feb) AS Feb'
      #9#9',SUM(CF.Mar) AS Mar'
      #9#9',SUM(CF.Apr) AS Apr'
      #9#9',SUM(CF.May) AS May'
      #9#9',SUM(CF.Jun) AS Jun'
      #9#9',SUM(CF.Jul) AS Jul'
      #9#9',SUM(CF.Aug) AS Aug'
      #9#9',SUM(CF.Sep) AS Sep'
      #9#9',SUM(CF.Oct) AS Oct'
      #9#9',SUM(CF.Nov) AS Nov'
      #9#9',SUM(CF.Dec) AS Dec'
      #9#9',SUM(CF.TotalAmount) AS TotalAmount'
      #9'FROM'
      #9#9'('
      #9#9'--SELECT '
      #9#9'--'#9' YEAR(P.Finalized_Date) AS LoginYear'
      #9#9'--'#9','#39'Finalized'#39' AS FinalizedSoldFinal'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  1 THEN P.Finalize' +
        'd_Amount END) AS Jan'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  2 THEN P.Finalize' +
        'd_Amount END) AS Feb'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  3 THEN P.Finalize' +
        'd_Amount END) AS Mar'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  4 THEN P.Finalize' +
        'd_Amount END) AS Apr'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  5 THEN P.Finalize' +
        'd_Amount END) AS May'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  6 THEN P.Finalize' +
        'd_Amount END) AS Jun'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  7 THEN P.Finalize' +
        'd_Amount END) AS Jul'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  8 THEN P.Finalize' +
        'd_Amount END) AS Aug'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  9 THEN P.Finalize' +
        'd_Amount END) AS Sep'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 10 THEN P.Finalize' +
        'd_Amount END) AS Oct'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 11 THEN P.Finalize' +
        'd_Amount END) AS Nov'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 12 THEN P.Finalize' +
        'd_Amount END) AS Dec'
      #9#9'--'#9',SUM(P.Finalized_Amount) AS TotalAmount'
      #9#9'--FROM Tile_Jobs P'
      
        #9#9'--'#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON ' +
        'JD.ID = P.JobID'
      
        #9#9'--WHERE YEAR(P.Finalized_Date) = @YEAR AND Sales_Initial NOT I' +
        'N ('#39'PD'#39','#39'PT'#39')'
      #9#9'--GROUP BY '
      #9#9'--'#9'YEAR(P.Finalized_Date)'
      #9#9'--UNION ALL'
      #9#9'--SELECT '
      #9#9'--'#9' YEAR(P.Finalized_Date) AS LoginYear'
      #9#9'--'#9','#39'Finalized'#39' AS FinalizedSoldFinal'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  1 THEN P.Finalize' +
        'd_Amount END) AS Jan'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  2 THEN P.Finalize' +
        'd_Amount END) AS Feb'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  3 THEN P.Finalize' +
        'd_Amount END) AS Mar'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  4 THEN P.Finalize' +
        'd_Amount END) AS Apr'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  5 THEN P.Finalize' +
        'd_Amount END) AS May'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  6 THEN P.Finalize' +
        'd_Amount END) AS Jun'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  7 THEN P.Finalize' +
        'd_Amount END) AS Jul'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  8 THEN P.Finalize' +
        'd_Amount END) AS Aug'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  9 THEN P.Finalize' +
        'd_Amount END) AS Sep'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 10 THEN P.Finalize' +
        'd_Amount END) AS Oct'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 11 THEN P.Finalize' +
        'd_Amount END) AS Nov'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 12 THEN P.Finalize' +
        'd_Amount END) AS Dec'
      #9#9'--'#9',SUM(P.Finalized_Amount) AS TotalAmount'
      #9#9'--FROM Wood_Jobs P'
      
        #9#9'--'#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON ' +
        'JD.ID = P.JobID'
      
        #9#9'--WHERE YEAR(P.Finalized_Date) = @YEAR AND Sales_Initial NOT I' +
        'N ('#39'PD'#39','#39'PT'#39')'
      #9#9'--GROUP BY '
      #9#9'--'#9'YEAR(P.Finalized_Date)'
      #9#9'--UNION ALL'#9
      #9#9'--SELECT '
      #9#9'--'#9' YEAR(P.Finalized_Date) AS LoginYear'
      #9#9'--'#9','#39'Finalized'#39' AS FinalizedSoldFinal'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  1 THEN P.Finalize' +
        'd_Amount END) AS Jan'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  2 THEN P.Finalize' +
        'd_Amount END) AS Feb'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  3 THEN P.Finalize' +
        'd_Amount END) AS Mar'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  4 THEN P.Finalize' +
        'd_Amount END) AS Apr'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  5 THEN P.Finalize' +
        'd_Amount END) AS May'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  6 THEN P.Finalize' +
        'd_Amount END) AS Jun'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  7 THEN P.Finalize' +
        'd_Amount END) AS Jul'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  8 THEN P.Finalize' +
        'd_Amount END) AS Aug'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  9 THEN P.Finalize' +
        'd_Amount END) AS Sep'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 10 THEN P.Finalize' +
        'd_Amount END) AS Oct'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 11 THEN P.Finalize' +
        'd_Amount END) AS Nov'
      
        #9#9'--'#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 12 THEN P.Finalize' +
        'd_Amount END) AS Dec'
      #9#9'--'#9',SUM(P.Finalized_Amount) AS TotalAmount'
      #9#9'--FROM Carpet_Jobs P'
      
        #9#9'--'#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON ' +
        'JD.ID = P.JobID'
      
        #9#9'--WHERE YEAR(P.Finalized_Date) = @YEAR AND Sales_Initial NOT I' +
        'N ('#39'PD'#39','#39'PT'#39')'
      #9#9'--GROUP BY '
      #9#9'--'#9'YEAR(P.Finalized_Date)'
      #9#9'--UNION ALL'#9
      #9#9'SELECT '
      #9#9#9' YEAR(P.Finalized_Date) AS LoginYear'
      #9#9#9','#39'Finalized'#39' AS FinalizedSoldFinal'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  1 THEN P.Finalized_' +
        'Amount END) AS Jan'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  2 THEN P.Finalized_' +
        'Amount END) AS Feb'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  3 THEN P.Finalized_' +
        'Amount END) AS Mar'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  4 THEN P.Finalized_' +
        'Amount END) AS Apr'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  5 THEN P.Finalized_' +
        'Amount END) AS May'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  6 THEN P.Finalized_' +
        'Amount END) AS Jun'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  7 THEN P.Finalized_' +
        'Amount END) AS Jul'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  8 THEN P.Finalized_' +
        'Amount END) AS Aug'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  9 THEN P.Finalized_' +
        'Amount END) AS Sep'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 10 THEN P.Finalized_' +
        'Amount END) AS Oct'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 11 THEN P.Finalized_' +
        'Amount END) AS Nov'
      
        #9#9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 12 THEN P.Finalized_' +
        'Amount END) AS Dec'
      #9#9#9',SUM(P.Finalized_Amount) AS TotalAmount'
      #9#9'FROM CounterTop_Jobs P'
      
        #9#9#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON JD' +
        '.ID = P.JobID'
      
        #9#9'WHERE YEAR(P.Finalized_Date) = @YEAR AND Sales_Initial NOT IN ' +
        '('#39'PD'#39','#39'PT'#39')'
      #9#9'GROUP BY '
      #9#9#9'YEAR(P.Finalized_Date)'
      #9#9') CF'
      #9'GROUP BY CF.LoginYear'
      #9#9',CF.FinalizedSoldFinal'#9#9
      ''
      #9#9') R '
      #9'LEFT OUTER JOIN '
      #9'(SELECT Year'
      #9#9',SUM(M1Finalized) AS M1Finalized'
      #9#9',SUM(M2Finalized) AS M2Finalized'
      #9#9',SUM(M3Finalized) AS M3Finalized'
      #9#9',SUM(M4Finalized) AS M4Finalized'
      #9#9',SUM(M5Finalized) AS M5Finalized'
      #9#9',SUM(M6Finalized) AS M6Finalized'
      #9#9',SUM(M7Finalized) AS M7Finalized'
      #9#9',SUM(M8Finalized) AS M8Finalized'
      #9#9',SUM(M9Finalized) AS M9Finalized'
      #9#9',SUM(M10Finalized) AS M10Finalized'
      #9#9',SUM(M11Finalized) AS M11Finalized'
      #9#9',SUM(M12Finalized) AS M12Finalized'
      #9'FROM ProductLinesMonthlyKPI '
      #9'WHERE ProductLineID IN (4)'
      #9'GROUP BY Year) K ON K.Year = @YEAR'
      '')
    Left = 176
    Top = 575
    ParamData = <
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2023
      end>
  end
  object dsCounterFloorFinalized: TDataSource
    DataSet = qryCounterFloorFinalized
    Left = 264
    Top = 575
  end
  object qryAppliancesFinalizedLastYear: TFDQuery
    Connection = dmCustomSalesGoalReport.comMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @YEAR INT = :Year'
      'DECLARE @TOTALDAYS FLOAT'
      'DECLARE @DAYSOFAR  FLOAT'
      'DECLARE @JANFACTOR FLOAT = 1'
      'DECLARE @FEBFACTOR FLOAT = 1'
      'DECLARE @MARFACTOR FLOAT = 1'
      'DECLARE @APRFACTOR FLOAT = 1'
      'DECLARE @MAYFACTOR FLOAT = 1'
      'DECLARE @JUNFACTOR FLOAT = 1'
      'DECLARE @JULFACTOR FLOAT = 1'
      'DECLARE @AUGFACTOR FLOAT = 1'
      'DECLARE @SEPFACTOR FLOAT = 1'
      'DECLARE @OCTFACTOR FLOAT = 1'
      'DECLARE @NOVFACTOR FLOAT = 1'
      'DECLARE @DECFACTOR FLOAT = 1'
      'DECLARE @MONTHFACTOR FLOAT'
      ''
      'DECLARE @THISYEARDAYS FLOAT'
      'DECLARE @THISYEARDAYSOFAR  FLOAT'
      'DECLARE @THISYEARFACTOR FLOAT = 1'
      ''
      'SET @TOTALDAYS = '
      #9'(SELECT COUNT(ID) AS DaysInMonth'
      #9' FROM Calendar'
      #9' WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND MONTH(CalendarDays) = MONTH(GETDATE())'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @DAYSOFAR ='
      #9'(SELECT COUNT(ID) AS DaysCount'
      #9'FROM Calendar'
      #9'WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND MONTH(CalendarDays) = MONTH(GETDATE())'
      
        #9#9'AND CONVERT(VARCHAR(10),CalendarDays,120) <= CONVERT(VARCHAR(1' +
        '0),GETDATE(),120)'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @THISYEARDAYS = '
      #9'(SELECT COUNT(ID) AS DaysInMonth'
      #9' FROM Calendar'
      #9' WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @THISYEARDAYSOFAR ='
      #9'(SELECT COUNT(ID) AS DaysCount'
      #9'FROM Calendar'
      #9'WHERE YEAR(CalendarDays) = @YEAR'
      
        #9#9'AND CONVERT(VARCHAR(10),CalendarDays,120) <= CONVERT(VARCHAR(1' +
        '0),GETDATE(),120)'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      
        'SET @MONTHFACTOR = 1 --(CASE WHEN @TOTALDAYS = 0 THEN 0 ELSE @DA' +
        'YSOFAR / @TOTALDAYS END)'
      
        'SET @THISYEARFACTOR = 1 --(CASE WHEN @THISYEARDAYS = 0 THEN 0 EL' +
        'SE @THISYEARDAYSOFAR / @THISYEARDAYS END)'
      ''
      'IF MONTH(GETDATE()) = 1 '
      #9'SET @JANFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 2 '
      #9'SET @FEBFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 3 '
      #9'SET @MARFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 4'
      #9'SET @APRFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 5 '
      #9'SET @MAYFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 6'
      #9'SET @JUNFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 7'
      #9'SET @JULFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 8 '
      #9'SET @AUGFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 9 '
      #9'SET @SEPFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 10 '
      #9'SET'#9'@OCTFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 11 '
      #9'SET'#9'@NOVFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 12 '
      #9'SET'#9'@DECFACTOR = @MONTHFACTOR '
      ''
      'SELECT '
      #9'YEAR(P.Sold_Date) AS LoginYear'
      #9','#39'Sold'#39' AS BidSoldFinal'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Sold_Date) =  1 THEN P.Sold_Amoun' +
        't END),'#39'$0,0.00'#39') AS Jan'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Sold_Date) =  2 THEN P.Sold_Amoun' +
        't END),'#39'$0,0.00'#39') AS Feb'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Sold_Date) =  3 THEN P.Sold_Amoun' +
        't END),'#39'$0,0.00'#39') AS Mar'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Sold_Date) =  4 THEN P.Sold_Amoun' +
        't END),'#39'$0,0.00'#39') AS Apr'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Sold_Date) =  5 THEN P.Sold_Amoun' +
        't END),'#39'$0,0.00'#39') AS May'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Sold_Date) =  6 THEN P.Sold_Amoun' +
        't END),'#39'$0,0.00'#39') AS Jun'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Sold_Date) =  7 THEN P.Sold_Amoun' +
        't END),'#39'$0,0.00'#39') AS Jul'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Sold_Date) =  8 THEN P.Sold_Amoun' +
        't END),'#39'$0,0.00'#39') AS Aug'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Sold_Date) =  9 THEN P.Sold_Amoun' +
        't END),'#39'$0,0.00'#39') AS Sep'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Sold_Date) = 10 THEN P.Sold_Amoun' +
        't END),'#39'$0,0.00'#39') AS Oct'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Sold_Date) = 11 THEN P.Sold_Amoun' +
        't END),'#39'$0,0.00'#39') AS Nov'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Sold_Date) = 12 THEN P.Sold_Amoun' +
        't END),'#39'$0,0.00'#39') AS Dec'
      #9',FORMAT(SUM(P.Sold_Amount),'#39'$0,0.00'#39') AS TotalAmount'
      'FROM Appliance_Jobs P'
      
        #9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON JD.I' +
        'D = P.JobID'
      
        'WHERE YEAR(P.Sold_Date) = @YEAR AND Sales_Initial NOT IN ('#39'PD'#39','#39 +
        'PT'#39') '
      
        '        AND CONVERT(VARCHAR(10),P.Sold_Date,120) <= CONVERT(VARC' +
        'HAR(10),CAST(CAST(MONTH(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+CAST(DAY(' +
        'GETDATE()) AS VARCHAR(20))+'#39'/'#39'+ CAST(@YEAR AS VARCHAR(4)) AS DAT' +
        'ETIME),120)'
      ''
      ''
      'GROUP BY '
      #9'YEAR(P.Sold_Date)'
      'UNION ALL'
      'SELECT '
      #9'YEAR(P.Finalized_Date) AS LoginYear'
      #9','#39'Finalized'#39' AS BidSoldFinal'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Finalized_Date) =  1 THEN P.Final' +
        'ized_Amount END),'#39'$0,0.00'#39') AS Jan'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Finalized_Date) =  2 THEN P.Final' +
        'ized_Amount END),'#39'$0,0.00'#39') AS Feb'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Finalized_Date) =  3 THEN P.Final' +
        'ized_Amount END),'#39'$0,0.00'#39') AS Mar'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Finalized_Date) =  4 THEN P.Final' +
        'ized_Amount END),'#39'$0,0.00'#39') AS Apr'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Finalized_Date) =  5 THEN P.Final' +
        'ized_Amount END),'#39'$0,0.00'#39') AS May'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Finalized_Date) =  6 THEN P.Final' +
        'ized_Amount END),'#39'$0,0.00'#39') AS Jun'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Finalized_Date) =  7 THEN P.Final' +
        'ized_Amount END),'#39'$0,0.00'#39') AS Jul'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Finalized_Date) =  8 THEN P.Final' +
        'ized_Amount END),'#39'$0,0.00'#39') AS Aug'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Finalized_Date) =  9 THEN P.Final' +
        'ized_Amount END),'#39'$0,0.00'#39') AS Sep'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Finalized_Date) = 10 THEN P.Final' +
        'ized_Amount END),'#39'$0,0.00'#39') AS Oct'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Finalized_Date) = 11 THEN P.Final' +
        'ized_Amount END),'#39'$0,0.00'#39') AS Nov'
      
        #9',FORMAT(SUM(CASE WHEN MONTH(P.Finalized_Date) = 12 THEN P.Final' +
        'ized_Amount END),'#39'$0,0.00'#39') AS Dec'
      #9',FORMAT(SUM(P.Finalized_Amount),'#39'$0,0.00'#39') AS TotalAmount'
      'FROM Appliance_Jobs P'
      
        #9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON JD.I' +
        'D = P.JobID'
      
        'WHERE YEAR(P.Finalized_Date) = @YEAR AND Sales_Initial NOT IN ('#39 +
        'PD'#39','#39'PT'#39') '
      
        '        AND CONVERT(VARCHAR(10),P.Finalized_Date,120) <= CONVERT' +
        '(VARCHAR(10),CAST(CAST(MONTH(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+CAST' +
        '(DAY(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+ CAST(@YEAR AS VARCHAR(4)) A' +
        'S DATETIME),120)'
      'GROUP BY '
      #9#9'YEAR(P.Finalized_Date)'
      'UNION ALL'
      'SELECT '
      #9'@YEAR AS LoginYear'
      #9',BidSoldFinal'
      
        #9',FORMAT(CASE WHEN K.M1Finalized  * @JANFACTOR <> 0 THEN ((R.Jan' +
        '/(K.M1Finalized * @JANFACTOR)) ) ELSE 0 END,'#39'#,#%'#39') AS JanGoal'
      
        #9',FORMAT(CASE WHEN K.M2Finalized  * @FEBFACTOR <> 0 THEN ((R.Feb' +
        '/(K.M2Finalized * @FEBFACTOR)) ) ELSE 0 END,'#39'#,#%'#39') AS FebGoal'
      
        #9',FORMAT(CASE WHEN K.M3Finalized  * @MARFACTOR <> 0 THEN ((R.Mar' +
        '/(K.M3Finalized * @MARFACTOR)) ) ELSE 0 END,'#39'#,#%'#39') AS MarGoal'
      
        #9',FORMAT(CASE WHEN K.M4Finalized  * @APRFACTOR <> 0 THEN ((R.Apr' +
        '/(K.M4Finalized * @APRFACTOR)) ) ELSE 0 END,'#39'#,#%'#39') AS AprGoal'
      
        #9',FORMAT(CASE WHEN K.M5Finalized  * @MAYFACTOR <> 0 THEN ((R.May' +
        '/(K.M5Finalized * @MAYFACTOR)) ) ELSE 0 END,'#39'#,#%'#39') AS MayGoal'
      
        #9',FORMAT(CASE WHEN K.M6Finalized  * @JUNFACTOR <> 0 THEN ((R.Jun' +
        '/(K.M6Finalized * @JUNFACTOR)) ) ELSE 0 END,'#39'#,#%'#39') AS JunGoal'
      
        #9',FORMAT(CASE WHEN K.M7Finalized  * @JULFACTOR <> 0 THEN ((R.Jul' +
        '/(K.M7Finalized * @JULFACTOR)) ) ELSE 0 END,'#39'#,#%'#39') AS JulGoal'
      
        #9',FORMAT(CASE WHEN K.M8Finalized  * @AUGFACTOR <> 0 THEN ((R.Aug' +
        '/(K.M8Finalized * @AUGFACTOR)) ) ELSE 0 END,'#39'#,#%'#39') AS AugGoal'
      
        #9',FORMAT(CASE WHEN K.M9Finalized  * @SEPFACTOR <> 0 THEN ((R.Sep' +
        '/(K.M9Finalized * @SEPFACTOR)) ) ELSE 0 END,'#39'#,#%'#39') AS SepGoal'
      
        #9',FORMAT(CASE WHEN K.M10Finalized * @OCTFACTOR <> 0 THEN ((R.Oct' +
        '/(K.M10Finalized * @OCTFACTOR)) ) ELSE 0 END,'#39'#,#%'#39') AS OctGoal'
      
        #9',FORMAT(CASE WHEN K.M11Finalized * @NOVFACTOR <> 0 THEN ((R.Nov' +
        '/(K.M11Finalized * @NOVFACTOR)) ) ELSE 0 END,'#39'#,#%'#39') AS NovGoal'
      
        #9',FORMAT(CASE WHEN K.M12Finalized * @DECFACTOR <> 0 THEN ((R.Dec' +
        '/(K.M12Finalized * @DECFACTOR)) ) ELSE 0 END,'#39'#,#%'#39') AS DecGoal'
      
        #9',FORMAT(CASE WHEN ((ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalize' +
        'd,0)+ISNULL(K.M3Finalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5' +
        'Finalized,0)+ISNULL(K.M6Finalized,0)+'
      
        #9#9#9#9'  ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M' +
        '9Finalized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+' +
        'ISNULL(K.M12Finalized,0)) * @THISYEARFACTOR) = 0 THEN 0 '
      #9#9'ELSE'
      
        #9'(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,0' +
        ')+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) / '
      
        #9#9#9'((ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalized,0)+ISNULL(K.M3' +
        'Finalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5Finalized,0)+ISN' +
        'ULL(K.M6Finalized,0)+'
      
        #9#9'ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M9Fin' +
        'alized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+ISNU' +
        'LL(K.M12Finalized,0)) * @THISYEARFACTOR)  END,'#39'#,#%'#39') AS TotalGo' +
        'al'
      'FROM'
      #9'(SELECT '
      #9#9' YEAR(P.Finalized_Date) AS LoginYear'
      #9#9','#39'Finalized % Goal'#39' AS BidSoldFinal'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  1 THEN P.Finalized_A' +
        'mount END) AS Jan'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  2 THEN P.Finalized_A' +
        'mount END) AS Feb'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  3 THEN P.Finalized_A' +
        'mount END) AS Mar'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  4 THEN P.Finalized_A' +
        'mount END) AS Apr'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  5 THEN P.Finalized_A' +
        'mount END) AS May'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  6 THEN P.Finalized_A' +
        'mount END) AS Jun'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  7 THEN P.Finalized_A' +
        'mount END) AS Jul'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  8 THEN P.Finalized_A' +
        'mount END) AS Aug'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  9 THEN P.Finalized_A' +
        'mount END) AS Sep'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 10 THEN P.Finalized_A' +
        'mount END) AS Oct'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 11 THEN P.Finalized_A' +
        'mount END) AS Nov'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 12 THEN P.Finalized_A' +
        'mount END) AS Dec'
      #9#9',SUM(P.Finalized_Amount) AS TotalAmount'
      #9'FROM Appliance_Jobs P'
      
        #9#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON JD.' +
        'ID = P.JobID'
      
        ' '#9'WHERE YEAR(P.Finalized_Date) = @YEAR AND Sales_Initial NOT IN ' +
        '('#39'PD'#39','#39'PT'#39') '
      
        '        AND CONVERT(VARCHAR(10),P.Finalized_Date,120) <= CONVERT' +
        '(VARCHAR(10),CAST(CAST(MONTH(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+CAST' +
        '(DAY(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+ CAST(@YEAR AS VARCHAR(4)) A' +
        'S DATETIME),120)'
      #9'GROUP BY '
      #9#9'YEAR(P.Finalized_Date)) R '
      
        #9'LEFT OUTER JOIN ProductLinesMonthlyKPI K ON K.Year = @YEAR AND ' +
        'K.ProductLineID = 2')
    Left = 152
    Top = 471
    ParamData = <
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2023
      end>
  end
  object dsAppliancesFinalizedLastYear: TDataSource
    DataSet = qryAppliancesFinalizedLastYear
    Left = 328
    Top = 471
  end
  object qryAppliancesOverallLastYear: TFDQuery
    Connection = dmCustomSalesGoalReport.comMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @YEAR INT = :Year'
      'DECLARE @TOTALDAYS FLOAT'
      'DECLARE @DAYSOFAR  FLOAT'
      'DECLARE @JANFACTOR FLOAT = 1'
      'DECLARE @FEBFACTOR FLOAT = 1'
      'DECLARE @MARFACTOR FLOAT = 1'
      'DECLARE @APRFACTOR FLOAT = 1'
      'DECLARE @MAYFACTOR FLOAT = 1'
      'DECLARE @JUNFACTOR FLOAT = 1'
      'DECLARE @JULFACTOR FLOAT = 1'
      'DECLARE @AUGFACTOR FLOAT = 1'
      'DECLARE @SEPFACTOR FLOAT = 1'
      'DECLARE @OCTFACTOR FLOAT = 1'
      'DECLARE @NOVFACTOR FLOAT = 1'
      'DECLARE @DECFACTOR FLOAT = 1'
      'DECLARE @MONTHFACTOR FLOAT'
      ''
      'DECLARE @THISYEARDAYS FLOAT'
      'DECLARE @THISYEARDAYSOFAR  FLOAT'
      'DECLARE @THISYEARFACTOR FLOAT = 1'
      ''
      'SET @TOTALDAYS = '
      #9'(SELECT COUNT(ID) AS DaysInMonth'
      #9' FROM Calendar'
      #9' WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND MONTH(CalendarDays) = MONTH(GETDATE())'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @DAYSOFAR ='
      #9'(SELECT COUNT(ID) AS DaysCount'
      #9'FROM Calendar'
      #9'WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND MONTH(CalendarDays) = MONTH(GETDATE())'
      
        #9#9'AND CONVERT(VARCHAR(10),CalendarDays,120) <= CONVERT(VARCHAR(1' +
        '0),GETDATE(),120)'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @THISYEARDAYS = '
      #9'(SELECT COUNT(ID) AS DaysInMonth'
      #9' FROM Calendar'
      #9' WHERE YEAR(CalendarDays) = @YEAR'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      'SET @THISYEARDAYSOFAR ='
      #9'(SELECT COUNT(ID) AS DaysCount'
      #9'FROM Calendar'
      #9'WHERE YEAR(CalendarDays) = @YEAR'
      
        #9#9'AND CONVERT(VARCHAR(10),CalendarDays,120) <= CONVERT(VARCHAR(1' +
        '0),GETDATE(),120)'
      #9#9'AND PDSWorkDays ='#39'WorkDay'#39')'
      ''
      
        '--SELECT @TOTALMONTHDAYS AS TotalMonthDays, @MONTHDAYSOFAR AS Mo' +
        'nthDaysSoFar, '
      
        '--'#9'@THISYEARDAYS AS ThisYearDays, @THISYEARDAYSOFAR AS DaysThisY' +
        'earSoFar,'
      ''
      
        'SET @MONTHFACTOR = 1 --(CASE WHEN @TOTALDAYS = 0 THEN 0 ELSE @DA' +
        'YSOFAR / @TOTALDAYS END)'
      
        'SET @THISYEARFACTOR = 1 --(CASE WHEN @THISYEARDAYS = 0 THEN 0 EL' +
        'SE @THISYEARDAYSOFAR / @THISYEARDAYS END)'
      ''
      'IF MONTH(GETDATE()) = 1 '
      #9'SET @JANFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 2 '
      #9'SET @FEBFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 3 '
      #9'SET @MARFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 4'
      #9'SET @APRFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 5 '
      #9'SET @MAYFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 6'
      #9'SET @JUNFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 7'
      #9'SET @JULFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 8 '
      #9'SET @AUGFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 9 '
      #9'SET @SEPFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 10 '
      #9'SET'#9'@OCTFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 11 '
      #9'SET'#9'@NOVFACTOR = @MONTHFACTOR '
      'ELSE'
      'IF MONTH(GETDATE()) = 12 '
      #9'SET'#9'@DECFACTOR = @MONTHFACTOR '
      ''
      '--SELECT'
      '--'#9' @JANFACTOR AS JanFactor'
      '--'#9',@FEBFACTOR AS FebFactor'
      '--'#9',@MARFACTOR AS MarFactor'
      '--'#9',@APRFACTOR AS AprFactor'
      '--'#9',@MAYFACTOR AS MayFactor'
      '--'#9',@JUNFACTOR AS JunFactor'
      '--'#9',@JULFACTOR AS JulFactor'
      '--'#9',@AUGFACTOR AS AugFactor'
      '--'#9',@SEPFACTOR AS SepFactor'
      '--'#9',@OCTFACTOR AS OctFactor'
      '--'#9',@NOVFACTOR AS NovFactor'
      '--'#9',@DECFACTOR AS DecFactor'
      '--'#9',@THISYEARFACTOR AS ThisYearFactor'
      ''
      'SELECT R.*'
      
        #9',CASE WHEN K.M1Bid  * @JANFACTOR <> 0 THEN ((R.Jan/(K.M1Bid  * ' +
        '@JANFACTOR)) * 100) ELSE 0 END JanGoal'
      
        #9',CASE WHEN K.M2Bid  * @FEBFACTOR <> 0 THEN ((R.Feb/(K.M2Bid  * ' +
        '@FEBFACTOR)) * 100) ELSE 0 END FebGoal'
      
        #9',CASE WHEN K.M3Bid  * @MARFACTOR <> 0 THEN ((R.Mar/(K.M3Bid  * ' +
        '@MARFACTOR)) * 100) ELSE 0 END MarGoal'
      
        #9',CASE WHEN K.M4Bid  * @APRFACTOR <> 0 THEN ((R.Apr/(K.M4Bid  * ' +
        '@APRFACTOR)) * 100) ELSE 0 END AprGoal'
      
        #9',CASE WHEN K.M5Bid  * @MAYFACTOR <> 0 THEN ((R.May/(K.M5Bid  * ' +
        '@MAYFACTOR)) * 100) ELSE 0 END MayGoal'
      
        #9',CASE WHEN K.M6Bid  * @JUNFACTOR <> 0 THEN ((R.Jun/(K.M6Bid  * ' +
        '@JUNFACTOR)) * 100) ELSE 0 END JunGoal'
      
        #9',CASE WHEN K.M7Bid  * @JULFACTOR <> 0 THEN ((R.Jul/(K.M7Bid  * ' +
        '@JULFACTOR)) * 100) ELSE 0 END JulGoal'
      
        #9',CASE WHEN K.M8Bid  * @AUGFACTOR <> 0 THEN ((R.Aug/(K.M8Bid  * ' +
        '@AUGFACTOR)) * 100) ELSE 0 END AugGoal'
      
        #9',CASE WHEN K.M9Bid  * @SEPFACTOR <> 0 THEN ((R.Sep/(K.M9Bid  * ' +
        '@SEPFACTOR)) * 100) ELSE 0 END SepGoal'
      
        #9',CASE WHEN K.M10Bid * @OCTFACTOR <> 0 THEN ((R.Oct/(K.M10Bid * ' +
        '@OCTFACTOR)) * 100) ELSE 0 END OctGoal'
      
        #9',CASE WHEN K.M11Bid * @NOVFACTOR <> 0 THEN ((R.Nov/(K.M11Bid * ' +
        '@NOVFACTOR)) * 100) ELSE 0 END NovGoal'
      
        #9',CASE WHEN K.M12Bid * @DECFACTOR <> 0 THEN ((R.Dec/(K.M12Bid * ' +
        '@DECFACTOR)) * 100) ELSE 0 END DecGoal'
      
        #9',(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,' +
        '0)+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) AS TotalPCT'
      
        #9',(ISNULL(K.M1Bid,0)+ISNULL(K.M2Bid,0)+ISNULL(K.M3Bid,0)+ISNULL(' +
        'K.M4Bid,0)+ISNULL(K.M5Bid,0)+ISNULL(K.M6Bid,0)+'
      
        #9#9'ISNULL(K.M7Bid,0)+ISNULL(K.M8Bid,0)+ISNULL(K.M9Bid,0)+ISNULL(K' +
        '.M10Bid,0)+ISNULL(K.M11Bid,0)+ISNULL(K.M12Bid,0)) AS TotalKPI'
      
        #9',CASE WHEN ((ISNULL(K.M1Bid,0)+ISNULL(K.M2Bid,0)+ISNULL(K.M3Bid' +
        ',0)+ISNULL(K.M4Bid,0)+ISNULL(K.M5Bid,0)+ISNULL(K.M6Bid,0)+'
      
        #9#9#9#9'  ISNULL(K.M7Bid,0)+ISNULL(K.M8Bid,0)+ISNULL(K.M9Bid,0)+ISNU' +
        'LL(K.M10Bid,0)+ISNULL(K.M11Bid,0)+ISNULL(K.M12Bid,0)) * @THISYEA' +
        'RFACTOR) = 0 THEN 0 '
      #9#9'ELSE'
      
        #9'(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,0' +
        ')+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) / '
      
        #9#9#9'((ISNULL(K.M1Bid,0)+ISNULL(K.M2Bid,0)+ISNULL(K.M3Bid,0)+ISNUL' +
        'L(K.M4Bid,0)+ISNULL(K.M5Bid,0)+ISNULL(K.M6Bid,0)+'
      
        #9#9'ISNULL(K.M7Bid,0)+ISNULL(K.M8Bid,0)+ISNULL(K.M9Bid,0)+ISNULL(K' +
        '.M10Bid,0)+ISNULL(K.M11Bid,0)+ISNULL(K.M12Bid,0)) * @THISYEARFAC' +
        'TOR) * 100 END AS TotalGoal'
      'FROM'
      #9'(SELECT '
      #9#9' YEAR(P.BidSent_Date) AS LoginYear'
      #9#9','#39'Bid'#39' AS BidSoldFinal'
      
        #9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  1 THEN P.BidSent_Amoun' +
        't END) AS Jan'
      
        #9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  2 THEN P.BidSent_Amoun' +
        't END) AS Feb'
      
        #9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  3 THEN P.BidSent_Amoun' +
        't END) AS Mar'
      
        #9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  4 THEN P.BidSent_Amoun' +
        't END) AS Apr'
      
        #9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  5 THEN P.BidSent_Amoun' +
        't END) AS May'
      
        #9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  6 THEN P.BidSent_Amoun' +
        't END) AS Jun'
      
        #9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  7 THEN P.BidSent_Amoun' +
        't END) AS Jul'
      
        #9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  8 THEN P.BidSent_Amoun' +
        't END) AS Aug'
      
        #9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) =  9 THEN P.BidSent_Amoun' +
        't END) AS Sep'
      
        #9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) = 10 THEN P.BidSent_Amoun' +
        't END) AS Oct'
      
        #9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) = 11 THEN P.BidSent_Amoun' +
        't END) AS Nov'
      
        #9#9',SUM(CASE WHEN MONTH(P.BidSent_Date) = 12 THEN P.BidSent_Amoun' +
        't END) AS Dec'
      #9#9',SUM(P.BidSent_Amount) AS TotalAmount'
      #9'FROM Appliance_Jobs P'
      
        #9#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON JD.' +
        'ID = P.JobID'
      
        ' '#9'WHERE  YEAR(P.BidSent_Date) = @YEAR AND Sales_Initial NOT IN (' +
        #39'PD'#39','#39'PT'#39','#39'EB'#39') '
      
        '          AND CONVERT(VARCHAR(10),P.BidSent_Date,120) <= CONVERT' +
        '(VARCHAR(10),CAST(CAST(MONTH(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+CAST' +
        '(DAY(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+ CAST(@YEAR AS VARCHAR(4)) A' +
        'S DATETIME),120)'
      ''
      #9'GROUP BY '
      #9#9'YEAR(P.BidSent_Date)) R '
      
        #9'LEFT OUTER JOIN ProductLinesMonthlyKPI K ON K.Year = @YEAR AND ' +
        'K.ProductLineID = 2'
      'UNION ALL'
      'SELECT R.*'
      
        #9',CASE WHEN K.M1Sold  * @JANFACTOR <> 0 THEN ((R.Jan/(K.M1Sold  ' +
        '* @JANFACTOR)) * 100) ELSE 0 END JanGoal'
      
        #9',CASE WHEN K.M2Sold  * @FEBFACTOR <> 0 THEN ((R.Feb/(K.M2Sold  ' +
        '* @FEBFACTOR)) * 100) ELSE 0 END FebGoal'
      
        #9',CASE WHEN K.M3Sold  * @MARFACTOR <> 0 THEN ((R.Mar/(K.M3Sold  ' +
        '* @MARFACTOR)) * 100) ELSE 0 END MarGoal'
      
        #9',CASE WHEN K.M4Sold  * @APRFACTOR <> 0 THEN ((R.Apr/(K.M4Sold  ' +
        '* @APRFACTOR)) * 100) ELSE 0 END AprGoal'
      
        #9',CASE WHEN K.M5Sold  * @MAYFACTOR <> 0 THEN ((R.May/(K.M5Sold  ' +
        '* @MAYFACTOR)) * 100) ELSE 0 END MayGoal'
      
        #9',CASE WHEN K.M6Sold  * @JUNFACTOR <> 0 THEN ((R.Jun/(K.M6Sold  ' +
        '* @JUNFACTOR)) * 100) ELSE 0 END JunGoal'
      
        #9',CASE WHEN K.M7Sold  * @JULFACTOR <> 0 THEN ((R.Jul/(K.M7Sold  ' +
        '* @JULFACTOR)) * 100) ELSE 0 END JulGoal'
      
        #9',CASE WHEN K.M8Sold  * @AUGFACTOR <> 0 THEN ((R.Aug/(K.M8Sold  ' +
        '* @AUGFACTOR)) * 100) ELSE 0 END AugGoal'
      
        #9',CASE WHEN K.M9Sold  * @SEPFACTOR <> 0 THEN ((R.Sep/(K.M9Sold  ' +
        '* @SEPFACTOR)) * 100) ELSE 0 END SepGoal'
      
        #9',CASE WHEN K.M10Sold * @OCTFACTOR <> 0 THEN ((R.Oct/(K.M10Sold ' +
        '* @OCTFACTOR)) * 100) ELSE 0 END OctGoal'
      
        #9',CASE WHEN K.M11Sold * @NOVFACTOR <> 0 THEN ((R.Nov/(K.M11Sold ' +
        '* @NOVFACTOR)) * 100) ELSE 0 END NovGoal'
      
        #9',CASE WHEN K.M12Sold * @DECFACTOR <> 0 THEN ((R.Dec/(K.M12Sold ' +
        '* @DECFACTOR)) * 100) ELSE 0 END DecGoal'
      
        #9',(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,' +
        '0)+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) AS TotalPCT'
      
        #9',(ISNULL(K.M1Sold,0)+ISNULL(K.M2Sold,0)+ISNULL(K.M3Sold,0)+ISNU' +
        'LL(K.M4Sold,0)+ISNULL(K.M5Sold,0)+ISNULL(K.M6Sold,0)+'
      
        #9#9'ISNULL(K.M7Sold,0)+ISNULL(K.M8Sold,0)+ISNULL(K.M9Sold,0)+ISNUL' +
        'L(K.M10Sold,0)+ISNULL(K.M11Sold,0)+ISNULL(K.M12Sold,0)) AS Total' +
        'KPI'
      
        #9',CASE WHEN ((ISNULL(K.M1Sold,0)+ISNULL(K.M2Sold,0)+ISNULL(K.M3S' +
        'old,0)+ISNULL(K.M4Sold,0)+ISNULL(K.M5Sold,0)+ISNULL(K.M6Sold,0)+'
      
        #9#9#9#9'  ISNULL(K.M7Sold,0)+ISNULL(K.M8Sold,0)+ISNULL(K.M9Sold,0)+I' +
        'SNULL(K.M10Sold,0)+ISNULL(K.M11Sold,0)+ISNULL(K.M12Sold,0)) * @T' +
        'HISYEARFACTOR) = 0 THEN 0 '
      #9#9'ELSE'
      
        #9'(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,0' +
        ')+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) / '
      
        #9#9#9'((ISNULL(K.M1Sold,0)+ISNULL(K.M2Sold,0)+ISNULL(K.M3Sold,0)+IS' +
        'NULL(K.M4Sold,0)+ISNULL(K.M5Sold,0)+ISNULL(K.M6Sold,0)+'
      
        #9#9'ISNULL(K.M7Sold,0)+ISNULL(K.M8Sold,0)+ISNULL(K.M9Sold,0)+ISNUL' +
        'L(K.M10Sold,0)+ISNULL(K.M11Sold,0)+ISNULL(K.M12Sold,0)) * @THISY' +
        'EARFACTOR) * 100 END AS TotalGoal'
      'FROM'
      #9'(SELECT '
      #9#9' YEAR(P.Sold_Date) AS LoginYear'
      #9#9','#39'Sold'#39' AS SoldSoldFinal'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  1 THEN P.Sold_Amount END)' +
        ' AS Jan'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  2 THEN P.Sold_Amount END)' +
        ' AS Feb'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  3 THEN P.Sold_Amount END)' +
        ' AS Mar'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  4 THEN P.Sold_Amount END)' +
        ' AS Apr'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  5 THEN P.Sold_Amount END)' +
        ' AS May'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  6 THEN P.Sold_Amount END)' +
        ' AS Jun'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  7 THEN P.Sold_Amount END)' +
        ' AS Jul'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  8 THEN P.Sold_Amount END)' +
        ' AS Aug'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) =  9 THEN P.Sold_Amount END)' +
        ' AS Sep'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) = 10 THEN P.Sold_Amount END)' +
        ' AS Oct'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) = 11 THEN P.Sold_Amount END)' +
        ' AS Nov'
      
        #9#9',SUM(CASE WHEN MONTH(P.Sold_Date) = 12 THEN P.Sold_Amount END)' +
        ' AS Dec'
      #9#9',SUM(P.Sold_Amount) AS TotalAmount'
      #9'FROM Appliance_Jobs P'
      
        #9#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON JD.' +
        'ID = P.JobID'
      
        ' '#9'WHERE YEAR(P.Sold_Date) = @YEAR AND Sales_Initial NOT IN ('#39'PD'#39 +
        ','#39'PT'#39','#39'EB'#39') '
      
        '            AND CONVERT(VARCHAR(10),P.Sold_Date,120) <= CONVERT(' +
        'VARCHAR(10),CAST(CAST(MONTH(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+CAST(' +
        'DAY(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+ CAST(@YEAR AS VARCHAR(4)) AS' +
        ' DATETIME),120)'
      #9'GROUP BY '
      #9#9'YEAR(P.Sold_Date)) R '
      
        #9'LEFT OUTER JOIN ProductLinesMonthlyKPI K ON K.Year = @YEAR AND ' +
        'K.ProductLineID = 2'
      'UNION ALL'
      'SELECT R.*'
      
        #9',CASE WHEN K.M1Finalized  * @JANFACTOR <> 0 THEN ((R.Jan/(K.M1F' +
        'inalized * @JANFACTOR)) * 100) ELSE 0 END JanGoal'
      
        #9',CASE WHEN K.M2Finalized  * @FEBFACTOR <> 0 THEN ((R.Feb/(K.M2F' +
        'inalized * @FEBFACTOR)) * 100) ELSE 0 END FebGoal'
      
        #9',CASE WHEN K.M3Finalized  * @MARFACTOR <> 0 THEN ((R.Mar/(K.M3F' +
        'inalized * @MARFACTOR)) * 100) ELSE 0 END MarGoal'
      
        #9',CASE WHEN K.M4Finalized  * @APRFACTOR <> 0 THEN ((R.Apr/(K.M4F' +
        'inalized * @APRFACTOR)) * 100) ELSE 0 END AprGoal'
      
        #9',CASE WHEN K.M5Finalized  * @MAYFACTOR <> 0 THEN ((R.May/(K.M5F' +
        'inalized * @MAYFACTOR)) * 100) ELSE 0 END MayGoal'
      
        #9',CASE WHEN K.M6Finalized  * @JUNFACTOR <> 0 THEN ((R.Jun/(K.M6F' +
        'inalized * @JUNFACTOR)) * 100) ELSE 0 END JunGoal'
      
        #9',CASE WHEN K.M7Finalized  * @JULFACTOR <> 0 THEN ((R.Jul/(K.M7F' +
        'inalized * @JULFACTOR)) * 100) ELSE 0 END JulGoal'
      
        #9',CASE WHEN K.M8Finalized  * @AUGFACTOR <> 0 THEN ((R.Aug/(K.M8F' +
        'inalized * @AUGFACTOR)) * 100) ELSE 0 END AugGoal'
      
        #9',CASE WHEN K.M9Finalized  * @SEPFACTOR <> 0 THEN ((R.Sep/(K.M9F' +
        'inalized * @SEPFACTOR)) * 100) ELSE 0 END SepGoal'
      
        #9',CASE WHEN K.M10Finalized * @OCTFACTOR <> 0 THEN ((R.Oct/(K.M10' +
        'Finalized * @OCTFACTOR)) * 100) ELSE 0 END OctGoal'
      
        #9',CASE WHEN K.M11Finalized * @NOVFACTOR <> 0 THEN ((R.Nov/(K.M11' +
        'Finalized * @NOVFACTOR)) * 100) ELSE 0 END NovGoal'
      
        #9',CASE WHEN K.M12Finalized * @DECFACTOR <> 0 THEN ((R.Dec/(K.M12' +
        'Finalized * @DECFACTOR)) * 100) ELSE 0 END DecGoal'
      
        #9',(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,' +
        '0)+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) AS TotalPCT'
      
        #9',(ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalized,0)+ISNULL(K.M3Fi' +
        'nalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5Finalized,0)+ISNUL' +
        'L(K.M6Finalized,0)+'
      
        #9#9'ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M9Fin' +
        'alized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+ISNU' +
        'LL(K.M12Finalized,0)) AS TotalKPI'
      
        #9',CASE WHEN ((ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalized,0)+IS' +
        'NULL(K.M3Finalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5Finaliz' +
        'ed,0)+ISNULL(K.M6Finalized,0)+'
      
        #9#9#9#9'  ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M' +
        '9Finalized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+' +
        'ISNULL(K.M12Finalized,0)) * @THISYEARFACTOR) = 0 THEN 0 '
      #9#9'ELSE'
      
        #9'(ISNULL(R.Jan,0)+ISNULL(R.Feb,0)+ISNULL(R.Mar,0)+ISNULL(R.Apr,0' +
        ')+ISNULL(R.May,0)+ISNULL(R.Jun,0)+'
      
        #9#9'ISNULL(R.Jul,0)+ISNULL(R.Aug,0)+ISNULL(R.Sep,0)+ISNULL(R.Oct,0' +
        ')+ISNULL(R.Nov,0)+ISNULL(R.Dec,0)) / '
      
        #9#9#9'((ISNULL(K.M1Finalized,0)+ISNULL(K.M2Finalized,0)+ISNULL(K.M3' +
        'Finalized,0)+ISNULL(K.M4Finalized,0)+ISNULL(K.M5Finalized,0)+ISN' +
        'ULL(K.M6Finalized,0)+'
      
        #9#9'ISNULL(K.M7Finalized,0)+ISNULL(K.M8Finalized,0)+ISNULL(K.M9Fin' +
        'alized,0)+ISNULL(K.M10Finalized,0)+ISNULL(K.M11Finalized,0)+ISNU' +
        'LL(K.M12Finalized,0)) * @THISYEARFACTOR) * 100 END AS TotalGoal'
      'FROM'
      #9'(SELECT '
      #9#9' YEAR(P.Finalized_Date) AS LoginYear'
      #9#9','#39'Finalized'#39' AS FinalizedFinalizedFinal'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  1 THEN P.Finalized_A' +
        'mount END) AS Jan'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  2 THEN P.Finalized_A' +
        'mount END) AS Feb'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  3 THEN P.Finalized_A' +
        'mount END) AS Mar'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  4 THEN P.Finalized_A' +
        'mount END) AS Apr'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  5 THEN P.Finalized_A' +
        'mount END) AS May'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  6 THEN P.Finalized_A' +
        'mount END) AS Jun'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  7 THEN P.Finalized_A' +
        'mount END) AS Jul'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  8 THEN P.Finalized_A' +
        'mount END) AS Aug'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) =  9 THEN P.Finalized_A' +
        'mount END) AS Sep'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 10 THEN P.Finalized_A' +
        'mount END) AS Oct'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 11 THEN P.Finalized_A' +
        'mount END) AS Nov'
      
        #9#9',SUM(CASE WHEN MONTH(P.Finalized_Date) = 12 THEN P.Finalized_A' +
        'mount END) AS Dec'
      #9#9',SUM(P.Finalized_Amount) AS TotalAmount'
      #9'FROM Appliance_Jobs P'
      
        #9#9'INNER JOIN (SELECT ID, Sales_Initial FROM PCJobData) JD ON JD.' +
        'ID = P.JobID'
      
        ' '#9'WHERE YEAR(P.Finalized_Date) = @YEAR AND Sales_Initial NOT IN ' +
        '('#39'PD'#39','#39'PT'#39','#39'EB'#39') '
      
        '              AND CONVERT(VARCHAR(10),P.Finalized_Date,120) <= C' +
        'ONVERT(VARCHAR(10),CAST(CAST(MONTH(GETDATE()) AS VARCHAR(20))+'#39'/' +
        #39'+CAST(DAY(GETDATE()) AS VARCHAR(20))+'#39'/'#39'+ CAST(@YEAR AS VARCHAR' +
        '(4)) AS DATETIME),120)'
      ''
      #9'GROUP BY '
      #9#9'YEAR(P.Finalized_Date)) R '
      
        #9'LEFT OUTER JOIN ProductLinesMonthlyKPI K ON K.Year = @YEAR AND ' +
        'K.ProductLineID = 2')
    Left = 672
    Top = 487
    ParamData = <
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2023
      end>
  end
  object dsAppliancesOverallLastYear: TDataSource
    DataSet = qryAppliancesOverallLastYear
    Left = 768
    Top = 487
  end
end
