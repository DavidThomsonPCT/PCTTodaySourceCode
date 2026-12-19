object frmPartsCheckList: TfrmPartsCheckList
  Left = 0
  Top = 0
  Caption = 'Parts Check List'
  ClientHeight = 619
  ClientWidth = 970
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 970
    Height = 41
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 14
      Width = 92
      Height = 13
      Caption = 'Construction Type:'
    end
    object Label2: TLabel
      Left = 296
      Top = 14
      Width = 35
      Height = 13
      Caption = 'Job ID:'
    end
    object cbConstructionType: TcxImageComboBox
      Left = 114
      Top = 11
      Properties.Items = <
        item
          ImageIndex = 0
        end>
      Properties.OnCloseUp = cbConstructionTypePropertiesCloseUp
      TabOrder = 0
      Width = 151
    end
    object edtJobID: TEdit
      Left = 337
      Top = 11
      Width = 64
      Height = 21
      TabOrder = 1
      OnKeyDown = edtJobIDKeyDown
    end
    object tbPrint: TToolBar
      Left = 891
      Top = 1
      Width = 78
      Height = 39
      Align = alRight
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'Print'
      Images = dmPartsQtyDataEntry.imgList
      TabOrder = 2
      object PCTPrint1: TPCTPrint
        Left = 0
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = prtPartsCheckList
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 39
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = prtPartsCheckList
      end
    end
    object Button1: TButton
      Left = 584
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Button1'
      TabOrder = 3
      OnClick = Button1Click
    end
  end
  object pnlPrintMessage: TPanel
    Left = 0
    Top = 41
    Width = 970
    Height = 578
    Align = alClient
    Caption = 'Printing....'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    object pnlGrid: TPanel
      Left = 1
      Top = 1
      Width = 968
      Height = 576
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      object grdSections: TcxGrid
        Left = 15
        Top = 5
        Width = 714
        Height = 276
        TabOrder = 0
        LookAndFeel.ScrollbarMode = sbmClassic
        object tvSections: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsSections
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsView.ColumnAutoWidth = True
          Styles.Header = dmPartsQtyDataEntry.styBold
          object tvSectionsPartType: TcxGridDBColumn
            Caption = 'Section'
            DataBinding.FieldName = 'PartType'
            Visible = False
            GroupIndex = 0
            SortIndex = 0
            SortOrder = soAscending
            Width = 136
          end
          object tvSectionsColumns: TcxGridDBColumn
            DataBinding.FieldName = 'Columns'
            Visible = False
            GroupIndex = 1
            SortIndex = 1
            SortOrder = soAscending
          end
          object tvSectionsPart: TcxGridDBColumn
            DataBinding.FieldName = 'Part'
            Width = 217
          end
          object tvSectionsQuantity: TcxGridDBColumn
            DataBinding.FieldName = 'Quantity'
            HeaderAlignmentHorz = taCenter
            Width = 74
          end
          object tvSectionsComments: TcxGridDBColumn
            DataBinding.FieldName = 'Comments'
            Width = 324
          end
        end
        object lvSections: TcxGridLevel
          GridView = tvSections
        end
      end
      object grd: TcxGrid
        Left = 15
        Top = 287
        Width = 930
        Height = 281
        TabOrder = 1
        LookAndFeel.ScrollbarMode = sbmClassic
        object tv: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          DataController.DataSource = dsSection2A
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsView.HeaderAutoHeight = True
          Styles.Header = dmPartsQtyDataEntry.styBold
        end
        object lv: TcxGridLevel
          GridView = tv
        end
      end
    end
  end
  object qryConstructionType: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9' ConstructionTypeID'#13#10#9',Description'#13#10'FROM _MfgConstructi' +
      'onType'#13#10'ORDER BY Description'
    Parameters = <>
    Left = 96
    Top = 104
  end
  object dsConstructionType: TDataSource
    DataSet = qryConstructionType
    Left = 128
    Top = 104
  end
  object qrySections: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @CONSTRUCTIONTYPEID'#9'INT = :ConstructionTypeID'#13#10#13#10'SELECT ' +
      #13#10#9' PartType'#13#10#9',Part'#13#10#9',DisplaySequence'#13#10#9',Comments'#13#10#9',CASE'#13#10#9#9'W' +
      'HEN PartTypeID = 6 THEN'#13#10#9#9'CASE '#13#10#9#9#9'WHEN DisplaySequence BETWEE' +
      'N 00 AND 14 THEN '#39'Left'#39#13#10#9#9#9'WHEN DisplaySequence BETWEEN 15 AND ' +
      '26 THEN '#39'Right'#39#13#10#9#9#9'WHEN DisplaySequence BETWEEN 26 AND 99 THEN ' +
      #39'Stock'#39#13#10#9#9'END'#13#10#9#9'WHEN PartTypeID = 5 THEN'#13#10#9#9'CASE '#13#10#9#9#9'WHEN Dis' +
      'playSequence BETWEEN 00 AND 08 THEN '#39'Left'#39#13#10#9#9#9'WHEN DisplaySeque' +
      'nce BETWEEN 09 AND 17 THEN '#39'Right'#39#13#10#9#9'END'#13#10#9#9'WHEN PartTypeID = 4' +
      ' THEN'#13#10#9#9'CASE '#13#10#9#9#9'WHEN DisplaySequence BETWEEN 00 AND 14 THEN '#39 +
      'Left'#39#13#10#9#9#9'WHEN DisplaySequence BETWEEN 15 AND 26 THEN '#39'Right'#39#13#10#9 +
      #9'END'#13#10#9' ELSE '#39'Left'#39#13#10#9' END AS [Columns]'#13#10'FROM _vMfgConstructionP' +
      'arts'#13#10'WHERE ConstructionTypeID = @CONSTRUCTIONTYPEID'#13#10#9'AND Activ' +
      'e = 1 '#13#10#9'AND Calculated = 0'#13#10#9'AND NOT(PartTypeID in (7,8))'#13#10'ORDE' +
      'R BY PartType, DisplaySequence, Part'
    IndexFieldNames = 'PartType'
    Parameters = <
      item
        Name = 'ConstructionTypeID'
        DataType = ftString
        Size = 1
        Value = '1'
      end>
    Left = 96
    Top = 168
    object StringField17: TStringField
      FieldName = 'PartType'
      Size = 150
    end
    object StringField18: TStringField
      FieldName = 'Part'
      Size = 150
    end
    object FloatField6: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Quantity'
      Calculated = True
    end
    object qrySectionsComments: TMemoField
      FieldName = 'Comments'
      BlobType = ftMemo
    end
    object qrySectionsColumns: TStringField
      FieldName = 'Columns'
      ReadOnly = True
      Size = 5
    end
  end
  object dsSections: TDataSource
    DataSet = qrySections
    Left = 128
    Top = 168
  end
  object prtPartsCheckList: TdxComponentPrinter
    CurrentLink = prtPartsCheckListlinkAllSections
    Version = 0
    OnStartGenerateReport = prtPartsCheckListStartGenerateReport
    Left = 168
    Top = 136
    PixelsPerInch = 96
    object prtPartsCheckListlinkAllSections: TdxGridReportLink
      Active = True
      Component = grdSections
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.RightTitle.Strings = (
        'Page [Page #] of [Total Pages]')
      PrinterPage.PageHeader.Font.Charset = DEFAULT_CHARSET
      PrinterPage.PageHeader.Font.Color = clBlack
      PrinterPage.PageHeader.Font.Height = -13
      PrinterPage.PageHeader.Font.Name = 'Tahoma'
      PrinterPage.PageHeader.Font.Style = [fsBold]
      PrinterPage.PageHeader.LeftTitle.Strings = (
        '  Job Num:        Part: ')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Parts Check List'
      ReportDocument.CreationDate = 43887.445290173610000000
      OptionsOnEveryPage.Footers = False
      OptionsOnEveryPage.FilterBar = False
      OptionsPagination.OneGroupPerPage = True
      OptionsPagination.TopLevelGroup = True
      OptionsView.Footers = False
      OptionsView.Caption = False
      OptionsView.ExpandButtons = False
      OptionsView.FilterBar = False
      OptionsView.GroupFooters = False
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
    object prtPartsCheckListlinkFinishesHorz: TdxGridReportLink
      Active = True
      Component = grd
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.RightTitle.Strings = (
        'Page [Page #] of [Total Pages]')
      PrinterPage.PageHeader.LeftTitle.Strings = (
        '  Job Num:        Part: ')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 43887.445290173610000000
      OptionsOnEveryPage.BandHeaders = False
      OptionsOnEveryPage.Footers = False
      OptionsOnEveryPage.Caption = False
      OptionsOnEveryPage.FilterBar = False
      OptionsView.Footers = False
      OptionsView.BandHeaders = False
      OptionsView.Caption = False
      OptionsView.ExpandButtons = False
      OptionsView.FilterBar = False
      OptionsView.GroupFooters = False
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object dsJobData: TDataSource
    DataSet = qryJobData
    Left = 128
    Top = 136
  end
  object qryJobData: TADODataSet
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9' ID'#13#10#9',JobNum'#13#10#9',Part'#13#10#9',Job_Name'#13#10#9',LongLeadMaterial'#13#10 +
      #9',LongLeadComments'#13#10#9',LF_Size_Final'#13#10#9',Construction_Type'#13#10#9',Cont' +
      'ractor'#13#10#9',Job_Location '#13#10#9',Closed_by_Mfg'#13#10#9',Mfg_Start'#13#10#9',Sales_I' +
      'nitial'#13#10#9',Finalized_Sales'#13#10#9',Finalized_Sales_Amount'#13#10'FROM PCJobD' +
      'ata'#13#10'WHERE ID = :JobID '
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 3881360000c
      end>
    Left = 96
    Top = 136
  end
  object dsSection2A: TDataSource
    DataSet = qrySectionFinishes
    Left = 184
    Top = 408
  end
  object qrySectionFinishes: TADOQuery
    Connection = dmPartsQtyDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <
      item
        Name = 'ConstructionTypeID'
        Size = -1
        Value = Null
      end>
    Prepared = True
    SQL.Strings = (
      'DECLARE @TABLE TABLE (Part VARCHAR(150))'
      'DECLARE @COLLIST varchar(MAX);'
      ''
      'WITH columnList(PartType, Part, DisplaySequence) AS '
      #9'('
      #9'SELECT DISTINCT'
      #9#9' PartType'
      #9#9',Part'
      #9#9',DisplaySequence'
      #9'FROM _vMfgConstructionParts'
      #9'WHERE Active = 1 AND Calculated = 0 AND PartTypeID = 8'
      #9#9'AND ConstructionTypeID = :ConstructionTypeID'
      #9')'
      #9'INSERT INTO @TABLE'
      #9'SELECT Part'
      #9'FROM columnList'
      #9'ORDER BY PartType, DisplaySequence, Part'
      ''
      ''
      #9'SELECT @COLLIST = '#39#39
      #9'SELECT @COLLIST = '
      #9#9'CASE @COLLIST'
      #9#9#9'WHEN '#39#39' THEN ISNULL('#39#39#39#39#39' AS ['#39'+Part+'#39']'#39', '#39#39')'
      #9#9'ELSE @COLLIST + '#39', '#39' + ISNULL('#39#39#39#39#39' AS ['#39'+Part+'#39']'#39', '#39#39')'
      #9#9'END'
      #9'FROM @TABLE'
      ''
      #9'DECLARE @SQL VARCHAR(MAX)'
      ''
      #9'SET @SQL = '#39'SELECT '#39#39#39#39' AS Finish, '#39'+@COLLIST '
      #9'SET @SQL = @SQL + '#39'UNION ALL SELECT '#39#39#39#39' AS Finish, '#39'+@COLLIST '
      #9'SET @SQL = @SQL + '#39'UNION ALL SELECT '#39#39#39#39' AS Finish, '#39'+@COLLIST '
      #9'SET @SQL = @SQL + '#39'UNION ALL SELECT '#39#39#39#39' AS Finish, '#39'+@COLLIST '
      #9'SET @SQL = @SQL + '#39'UNION ALL SELECT '#39#39#39#39' AS Finish, '#39'+@COLLIST '
      #9'SET @SQL = @SQL + '#39'UNION ALL SELECT '#39#39#39#39' AS Finish, '#39'+@COLLIST '
      #9'SET @SQL = @SQL + '#39'UNION ALL SELECT '#39#39#39#39' AS Finish, '#39'+@COLLIST '
      #9
      #9'EXEC (@SQL)')
    Left = 144
    Top = 408
  end
end
