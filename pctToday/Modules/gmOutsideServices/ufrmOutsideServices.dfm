inherited frmOutsideServices: TfrmOutsideServices
  Left = 2104
  Top = 53
  Caption = 'Outside Services Employees'
  ClientHeight = 625
  ClientWidth = 1227
  Position = poOwnerFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 606
    Width = 1227
  end
  object pnlTop: TPanel [1]
    Left = 0
    Top = 0
    Width = 1227
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 485
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clMenuBar
      GradientEndColor = clBtnFace
      Images = dmOutsideServices.imgList
      ParentColor = False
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
        Caption = 'Refresh'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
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
        Caption = 'Print'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
      end
      object ToolButton3: TToolButton
        Left = 250
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grd
      end
      object ToolButton4: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnAddEmp: TToolButton
        Left = 305
        Top = 0
        Hint = 'Add Employee'
        Caption = 'Add New Employee'
        ImageIndex = 16
        ParentShowHint = False
        ShowHint = True
        OnClick = btnAddEmpClick
      end
      object ToolButton5: TToolButton
        Left = 344
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 20
        Style = tbsSeparator
      end
      object btnCrews: TToolButton
        Left = 352
        Top = 0
        Hint = 'Crews'
        Caption = 'Crews'
        ImageIndex = 19
        ParentShowHint = False
        ShowHint = True
        OnClick = btnCrewsClick
      end
      object ToolButton6: TToolButton
        Left = 391
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 20
        Style = tbsSeparator
      end
      object ToolButton7: TToolButton
        Left = 399
        Top = 0
        Caption = 'ToolButton7'
        ImageIndex = 21
        OnClick = ToolButton7Click
      end
      object ToolButton8: TToolButton
        Left = 438
        Top = 0
        Width = 8
        Caption = 'ToolButton8'
        ImageIndex = 22
        Style = tbsSeparator
      end
      object btnExporttoExcel: TToolButton
        Left = 446
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 22
        OnClick = btnExporttoExcelClick
      end
    end
  end
  object pnlMain: TPanel [2]
    Left = 0
    Top = 41
    Width = 1227
    Height = 565
    Align = alClient
    ParentBackground = False
    TabOrder = 2
    object grd: TcxGrid
      Left = 1
      Top = 1
      Width = 1225
      Height = 563
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvInstallers: TcxGridDBTableView
        OnDblClick = tvInstallersDblClick
        DataController.DataSource = dsOutsideServices
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        Styles.ContentOdd = dmOutsideServices.styOddRow
        Styles.OnGetContentStyle = tvInstallersStylesGetContentStyle
        Styles.Header = dmOutsideServices.styBold
        OnCustomDrawColumnHeader = tvInstallersCustomDrawColumnHeader
        object tvInstallersID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 61
        end
        object tvInstallersLegalFirstName: TcxGridDBColumn
          Caption = 'First Name (Legal)'
          DataBinding.FieldName = 'LegalFirstName'
          HeaderAlignmentHorz = taCenter
          Width = 131
        end
        object tvInstallersLegalLastName: TcxGridDBColumn
          Caption = 'Last Name (Legal)'
          DataBinding.FieldName = 'LegalLastName'
          HeaderAlignmentHorz = taCenter
          Width = 153
        end
        object tvInstallersContactName: TcxGridDBColumn
          Caption = 'Name (Preferred)'
          DataBinding.FieldName = 'ContactName'
          HeaderAlignmentHorz = taCenter
          Width = 131
        end
        object tvInstallersMainDept: TcxGridDBColumn
          Caption = 'Main Dept'
          DataBinding.FieldName = 'MainDept'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 123
        end
        object tvInstallersSubDept: TcxGridDBColumn
          Caption = 'Sub Dept'
          DataBinding.FieldName = 'SubDept'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 127
        end
        object tvInstallersPosition: TcxGridDBColumn
          DataBinding.FieldName = 'Position'
          Width = 160
        end
        object tvInstallersHireDate: TcxGridDBColumn
          Caption = 'Hire Date'
          DataBinding.FieldName = 'HireDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 97
        end
        object tvInstallersFullName: TcxGridDBColumn
          Caption = 'Full Name'
          DataBinding.FieldName = 'FullName'
          Width = 172
        end
        object tvInstallersEmployeeBadgeNum: TcxGridDBColumn
          Caption = 'Badge #'
          DataBinding.FieldName = 'EmployeeBadgeNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 83
        end
        object tvInstallersStatus: TcxGridDBColumn
          DataBinding.FieldName = 'Status'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvInstallersIsCrew: TcxGridDBColumn
          DataBinding.FieldName = 'IsCrew'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          Visible = False
        end
        object tvInstallersTermDate: TcxGridDBColumn
          Caption = 'Term Date'
          DataBinding.FieldName = 'TermDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.SaveTime = False
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
        end
        object tvInstallersEmail: TcxGridDBColumn
          DataBinding.FieldName = 'Email'
          Width = 250
        end
        object tvInstallersPhoneNumber: TcxGridDBColumn
          Caption = 'Phone'
          DataBinding.FieldName = 'PhoneNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
      end
      object lvInstallers: TcxGridLevel
        GridView = tvInstallers
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 62
    Top = 88
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 62
    Top = 126
  end
  inherited tmrCheckUpdate: TTimer
    Left = 62
    Top = 52
  end
  object qryOutsideServices: TADODataSet
    Connection = dmOutsideServices.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9' ID'#13#10#9',Image'#13#10#9',[Group]'#13#10#9',Sort'#13#10#9',LegalFirstName'#13#10#9',Le' +
      'galLastName'#13#10#9',ContactName'#13#10#9',MainDept'#13#10#9',SubDept'#13#10#9',LastTransfe' +
      'rDate'#13#10#9',Position'#13#10#9',HireDate'#13#10#9',Wage_Group'#13#10#9',Wage_Hourly'#13#10#9',Ne' +
      'xtFollowUp'#13#10#9',FullName'#13#10#9',EmployeeBadgeNum'#13#10#9',Status'#13#10#9',TermDate' +
      #13#10#9',EvalDate'#13#10#9',EvalType'#13#10#9',EvalStage'#13#10#9',EvalComplete'#13#10#9',Commit_' +
      'Notes'#13#10#9',Days_Company'#13#10#9',Absence'#13#10#9',Tardies'#13#10#9',Days_Dept'#13#10#9',Trai' +
      'ning_For_Dept'#13#10#9',Total_ActualHrs'#13#10#9',Total_InstrHrs'#13#10#9',Training_T' +
      'ask'#13#10#9',Training_Start'#13#10#9',Task_Level'#13#10#9',Skill_Level'#13#10#9',Skill_Stat' +
      'us'#13#10#9',Skill_Comments'#13#10#9',Delivery'#13#10#9',Email'#13#10#9',PhoneNumber'#13#10#9',Term' +
      'Date'#13#10#9',(SELECT DISTINCT CrewID FROM InstallEmployeeCrew WHERE E' +
      'mployeeID = ID AND Lead = 1) AS IsCrew'#13#10'FROM Training_Employees'#13 +
      #10#13#10
    Parameters = <>
    Left = 392
    Top = 160
  end
  object dsOutsideServices: TDataSource
    DataSet = qryOutsideServices
    Left = 424
    Top = 160
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link2
    Version = 0
    Left = 62
    Top = 156
    PixelsPerInch = 96
    object dxComponentPrinter1Link2: TdxGridReportLink
      Active = True
      Component = grd
      PrinterPage.DMPaper = 5
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageHeader.Font.Charset = DEFAULT_CHARSET
      PrinterPage.PageHeader.Font.Color = clBlack
      PrinterPage.PageHeader.Font.Height = -13
      PrinterPage.PageHeader.Font.Name = 'Tahoma'
      PrinterPage.PageHeader.Font.Style = []
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 14000
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 44742.431583807870000000
      ReportTitle.TextAlignX = taLeft
      OptionsFormatting.UseNativeStyles = True
      OptionsOnEveryPage.FilterBar = False
      OptionsView.FilterBar = False
      OptionsView.GroupFooters = False
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 60
    Top = 191
  end
end
