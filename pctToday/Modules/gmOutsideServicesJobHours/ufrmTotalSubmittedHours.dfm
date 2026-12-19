object frmTotalSubmittedHours: TfrmTotalSubmittedHours
  Left = 0
  Top = 0
  Caption = 'Total Submitted Hours'
  ClientHeight = 674
  ClientWidth = 570
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 570
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 425
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 520
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmJobHours.ButtonImageList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object ToolButton2: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object ToolButton3: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton7: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton7'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnRefreshData: TPCTRefreshButton
        Left = 94
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Data'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
      end
      object btnResetGrid: TPCTResetGrid
        Left = 133
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
      end
      object ToolButton4: TToolButton
        Left = 172
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 180
        Top = 0
        Hint = 'Print'
        Caption = 'btnPrint'
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPrintPreview: TPCTPrintPreview
        Left = 219
        Top = 0
        Hint = 'Print Preview'
        Caption = 'btnPrintPreview'
        ImageIndex = 11
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton5: TToolButton
        Left = 258
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnCollapse: TPCTCollapseAll
        Left = 266
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'btnCollapse'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
      end
      object btnExpand: TPCTExpandAll
        Left = 305
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'btnExpand'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
      end
      object ToolButton6: TToolButton
        Left = 344
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 0
        Style = tbsSeparator
      end
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 41
    Width = 570
    Height = 633
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 425
    object grd: TcxGrid
      Left = 1
      Top = 1
      Width = 568
      Height = 631
      Align = alClient
      TabOrder = 0
      LookAndFeel.NativeStyle = False
      ExplicitWidth = 423
      object tv: TcxGridDBTableView
        OnDblClick = tvDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvEditing
        DataController.DataSource = dsNeedsReview
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'InstallerName'
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            FieldName = 'InstallerName'
          end
          item
            Format = ',0.00'
            Kind = skSum
            Position = spFooter
            FieldName = 'TotalHours'
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
          end
          item
            Format = ',0.00'
            Kind = skCount
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Inserting = False
        OptionsView.Footer = True
        Styles.ContentOdd = dmJobHours.styOddRow
        Styles.Header = dmJobHours.styBold
        OnCustomDrawColumnHeader = tvCustomDrawColumnHeader
        object tvDateStartTime: TcxGridDBColumn
          Caption = 'Work Date'
          DataBinding.FieldName = 'DateStartTime'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.SaveTime = False
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 87
        end
        object tvsubmittingUser: TcxGridDBColumn
          Caption = 'Submitted By'
          DataBinding.FieldName = 'submittingUser'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 140
        end
        object tvInstallerName: TcxGridDBColumn
          Caption = 'Installer Name'
          DataBinding.FieldName = 'InstallerName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 140
        end
        object tvTotalHours: TcxGridDBColumn
          Caption = 'Total Hours'
          DataBinding.FieldName = 'TotalHours'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;(,0.00)'
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvReviewed: TcxGridDBColumn
          DataBinding.FieldName = 'Reviewed'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 78
        end
        object tvReviewedBy: TcxGridDBColumn
          Caption = 'Reviewed By'
          DataBinding.FieldName = 'ReviewedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 108
        end
        object tvReviewedDate: TcxGridDBColumn
          Caption = 'Reviewed Date'
          DataBinding.FieldName = 'ReviewedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ReadOnly = True
          Properties.ShowTime = False
          Visible = False
          Width = 100
        end
      end
      object lv: TcxGridLevel
        GridView = tv
      end
    end
  end
  object datNeedsReview: TADODataSet
    Connection = dmJobHours.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9' H.submittingUser'#13#10#9',R.InstallerName'#13#10#9',R.Reviewed'#13#10#9',R' +
      '.ReviewedBy'#13#10#9',R.ReviewedDate'#13#10#9',R.DateStartTime'#13#10#9',SUM(D.Instal' +
      'lHours+D.FixInstallHours+D.WorkorderHours) AS TotalHours'#13#10'FROM _' +
      'dmReviewNeededTC R'#13#10#9'INNER JOIN _dmJobHoursHeader H ON R.Install' +
      'erName = H.InstallerName AND CONVERT(VARCHAR(10),R.DateStartTime' +
      ',120) = CONVERT(VARCHAR(10),H.DateStartTime,120)'#13#10#9'INNER JOIN _d' +
      'mJobHoursDetail D ON D.HeaderID = H.ID'#13#10'GROUP BY '#13#10#9' H.submittin' +
      'gUser'#13#10#9',R.InstallerName'#13#10#9',R.Reviewed'#13#10#9',R.ReviewedBy'#13#10#9',R.Revi' +
      'ewedDate'#13#10#9',R.DateStartTime'#13#10'HAVING SUM(D.InstallHours+D.FixInst' +
      'allHours+D.WorkorderHours) > 10'#13#10'ORDER BY'#13#10#9' R.DateStartTime DES' +
      'C'#13#10#9',H.submittingUser'#13#10#9',R.InstallerName'
    Parameters = <>
    Left = 336
    Top = 127
    object datNeedsReviewsubmittingUser: TStringField
      FieldName = 'submittingUser'
      Size = 50
    end
    object datNeedsReviewInstallerName: TWideStringField
      FieldName = 'InstallerName'
      ProviderFlags = [pfInKey]
      Size = 100
    end
    object datNeedsReviewDateStartTime: TDateTimeField
      FieldName = 'DateStartTime'
      ProviderFlags = [pfInKey]
    end
    object datNeedsReviewReviewed: TBooleanField
      FieldName = 'Reviewed'
      ProviderFlags = [pfInUpdate]
    end
    object datNeedsReviewReviewedBy: TWideStringField
      FieldName = 'ReviewedBy'
      ProviderFlags = [pfInUpdate]
      Size = 50
    end
    object datNeedsReviewReviewedDate: TDateTimeField
      FieldName = 'ReviewedDate'
      ProviderFlags = [pfInUpdate]
    end
    object datNeedsReviewTotalHours: TFMTBCDField
      FieldName = 'TotalHours'
      ProviderFlags = []
      ReadOnly = True
      Precision = 38
      Size = 2
    end
  end
  object dsNeedsReview: TDataSource
    DataSet = cdsNeedsReview
    Left = 336
    Top = 319
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 168
    Top = 285
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grd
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
        '[Date & Time Printed]'
        '')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Total Submitted Hours')
      PrinterPage.PageHeader.Font.Charset = DEFAULT_CHARSET
      PrinterPage.PageHeader.Font.Color = clBlack
      PrinterPage.PageHeader.Font.Height = -13
      PrinterPage.PageHeader.Font.Name = 'Tahoma'
      PrinterPage.PageHeader.Font.Style = [fsBold]
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44517.299379988430000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cdsNeedsReview: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspNeedsReview'
    BeforePost = cdsNeedsReviewBeforePost
    Left = 336
    Top = 249
  end
  object dspNeedsReview: TDataSetProvider
    DataSet = datNeedsReview
    UpdateMode = upWhereKeyOnly
    Left = 336
    Top = 185
  end
  object alDB: TActionList
    Images = dmJobHours.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 120
    Top = 192
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 5
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 6
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object updNeedsReview: TADOCommand
    CommandText = 
      'INSERT INTO _dmReviewNeededTC  (InstallerName, DateStartTime)'#13#10'S' +
      'ELECT'#13#10#9' H.InstallerName'#13#10#9',CONVERT(VARCHAR(10),H.DateStartTime,' +
      '120) AS DateStartTime'#13#10'FROM _dmJobHoursHeader H'#13#10#9'INNER JOIN _dm' +
      'JobHoursDetail D ON D.HeaderID = H.ID'#13#10#9'LEFT OUTER JOIN _dmRevie' +
      'wNeededTC R ON R.InstallerName = H.InstallerName AND CONVERT(VAR' +
      'CHAR(10),R.DateStartTime,120) = CONVERT(VARCHAR(10),H.DateStartT' +
      'ime,120)'#13#10'WHERE R.InstallerName IS NULL AND H.submissionIdentifi' +
      'er IS NULL'#13#10'GROUP BY '#13#10#9'H.InstallerName, CONVERT(VARCHAR(10),H.D' +
      'ateStartTime,120), H.InstallerName'#13#10#9',CONVERT(VARCHAR(10),H.Date' +
      'StartTime,101)'#13#10'HAVING SUM(InstallHours+FixInstallHours+Workorde' +
      'rHours) > 10'
    Connection = dmJobHours.conMPCS
    Parameters = <>
    Left = 112
    Top = 417
  end
end
