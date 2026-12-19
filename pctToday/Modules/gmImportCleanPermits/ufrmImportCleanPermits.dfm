inherited frmImportCleanPermits: TfrmImportCleanPermits
  Left = 2104
  Top = 53
  Caption = 'Import and Clean Permit Files'
  ClientHeight = 453
  ClientWidth = 922
  Menu = MainMenu1
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  OnDestroy = FormDestroy
  ExplicitWidth = 940
  ExplicitHeight = 514
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 434
    Width = 922
    ExplicitTop = 434
    ExplicitWidth = 922
  end
  object pnlOneFile: TPanel [1]
    Left = 0
    Top = 0
    Width = 922
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    Visible = False
    object Label1: TLabel
      Left = 256
      Top = 13
      Width = 63
      Height = 13
      Caption = 'Report Date:'
    end
    object deReportDate: TcxDateEdit
      Left = 325
      Top = 10
      TabOrder = 0
      Width = 92
    end
    object btnGetFiles: TButton
      Left = 40
      Top = 8
      Width = 175
      Height = 25
      Caption = '1. Get CSV File'
      TabOrder = 1
      OnClick = btnGetFilesClick
    end
    object btnFilterGrid: TButton
      Left = 456
      Top = 8
      Width = 175
      Height = 25
      Caption = '2. Filter'
      TabOrder = 2
      OnClick = btnFilterGridClick
    end
    object btnCleanUpdate: TButton
      Left = 664
      Top = 8
      Width = 175
      Height = 25
      Caption = '3. Clean/Update Permits Table'
      TabOrder = 3
      OnClick = btnCleanUpdateClick
    end
  end
  object pnlPageControl: TPanel [2]
    Left = 0
    Top = 41
    Width = 922
    Height = 393
    Align = alClient
    ParentBackground = False
    TabOrder = 2
    object cxPageControl1: TcxPageControl
      Left = 1
      Top = 1
      Width = 920
      Height = 391
      Align = alClient
      TabOrder = 0
      Properties.ActivePage = tsDragDrop
      Properties.CustomButtons.Buttons = <>
      ClientRectBottom = 387
      ClientRectLeft = 4
      ClientRectRight = 916
      ClientRectTop = 24
      object tsDragDrop: TcxTabSheet
        Caption = 'Drag/Drop Files'
        ImageIndex = 0
        object pnlFiles: TPanel
          Left = 0
          Top = 0
          Width = 912
          Height = 363
          Align = alClient
          TabOrder = 0
          object lbFileList: TListBox
            Left = 1
            Top = 1
            Width = 910
            Height = 281
            Align = alClient
            ItemHeight = 13
            Sorted = True
            TabOrder = 1
          end
          object pnlProcessFiles: TPanel
            Left = 1
            Top = 282
            Width = 910
            Height = 80
            Align = alBottom
            TabOrder = 0
            object btnProcessFiles: TButton
              Left = 375
              Top = 28
              Width = 200
              Height = 25
              Caption = 'Import Files'
              TabOrder = 0
              OnClick = btnProcessFilesClick
            end
            object GroupBox1: TGroupBox
              Left = 0
              Top = 3
              Width = 322
              Height = 69
              Caption = 'Last Import'
              TabOrder = 1
              object Label2: TLabel
                Left = 12
                Top = 16
                Width = 35
                Height = 13
                Caption = 'Logged'
              end
              object Label4: TLabel
                Left = 24
                Top = 43
                Width = 16
                Height = 13
                Caption = 'File'
              end
              object cxDBTextEdit1: TcxDBTextEdit
                Left = 53
                Top = 13
                DataBinding.DataField = 'LoginBy'
                DataBinding.DataSource = dsLastImport
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 0
                Width = 172
              end
              object cxDBDateEdit1: TcxDBDateEdit
                Left = 231
                Top = 13
                DataBinding.DataField = 'LoginDate'
                DataBinding.DataSource = dsLastImport
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.ShowTime = False
                StyleDisabled.TextColor = clWindowText
                TabOrder = 1
                Width = 81
              end
              object cxDBTextEdit2: TcxDBTextEdit
                Left = 53
                Top = 40
                DataBinding.DataField = 'OriginalFileName'
                DataBinding.DataSource = dsLastImport
                Enabled = False
                Properties.Alignment.Horz = taCenter
                StyleDisabled.TextColor = clWindowText
                TabOrder = 2
                Width = 172
              end
              object cxDBDateEdit2: TcxDBDateEdit
                Left = 231
                Top = 40
                DataBinding.DataField = 'ReportDate'
                DataBinding.DataSource = dsLastImport
                Enabled = False
                Properties.Alignment.Horz = taCenter
                Properties.ShowTime = False
                StyleDisabled.TextColor = clWindowText
                TabOrder = 3
                Width = 81
              end
            end
          end
        end
      end
      object tsImportData: TcxTabSheet
        Caption = 'Imported Data'
        ImageIndex = 1
        object pnlGrid: TPanel
          Left = 0
          Top = 0
          Width = 912
          Height = 363
          Align = alClient
          TabOrder = 0
          object grd: TcxGrid
            Left = 1
            Top = 1
            Width = 910
            Height = 361
            Align = alClient
            TabOrder = 0
            object tv: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = dsMem
              DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                end>
              DataController.Summary.SummaryGroups = <>
              OptionsCustomize.ColumnsQuickCustomization = True
            end
            object lv: TcxGridLevel
              GridView = tv
            end
          end
        end
      end
      object tsSummary: TcxTabSheet
        Caption = 'Summary'
        ImageIndex = 2
        object Splitter1: TSplitter
          Left = 0
          Top = 177
          Width = 912
          Height = 3
          Cursor = crVSplit
          Align = alTop
          ExplicitWidth = 273
        end
        object JvCaptionPanel1: TJvCaptionPanel
          Left = 0
          Top = 0
          Width = 912
          Height = 177
          Align = alTop
          Buttons = []
          Caption = 'Import Summary'
          CaptionPosition = dpTop
          CaptionFont.Charset = DEFAULT_CHARSET
          CaptionFont.Color = clWhite
          CaptionFont.Height = -13
          CaptionFont.Name = 'Tahoma'
          CaptionFont.Style = [fsBold]
          OutlookLook = True
          Resizable = False
          TabOrder = 0
          object grdSummary: TcxGrid
            Left = 1
            Top = 24
            Width = 904
            Height = 146
            Align = alClient
            TabOrder = 0
            object tvSummary: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = dsSummary
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skSum
                  Column = tvSummaryCustomer
                end
                item
                  Format = ',0'
                  Kind = skSum
                  Column = tvSummaryNonCustomer
                end
                item
                  Format = ',0'
                  Kind = skSum
                  Column = tvSummaryTotal
                end>
              DataController.Summary.SummaryGroups = <>
              OptionsBehavior.CellHints = True
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              Styles.ContentOdd = dmImportCleanPermits.styOddRow
              object tvSummaryRank: TcxGridDBColumn
                DataBinding.FieldName = 'Rank'
                DataBinding.IsNullValueType = True
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 0
                Properties.DisplayFormat = ',0'
                FooterAlignmentHorz = taCenter
                GroupSummaryAlignment = taCenter
                HeaderAlignmentHorz = taCenter
                Width = 90
              end
              object tvSummaryCustomer: TcxGridDBColumn
                DataBinding.FieldName = 'Customer'
                DataBinding.IsNullValueType = True
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 0
                Properties.DisplayFormat = ',0'
                FooterAlignmentHorz = taCenter
                GroupSummaryAlignment = taCenter
                HeaderAlignmentHorz = taCenter
                Width = 90
              end
              object tvSummaryNonCustomer: TcxGridDBColumn
                DataBinding.FieldName = 'NonCustomer'
                DataBinding.IsNullValueType = True
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 0
                Properties.DisplayFormat = ',0'
                FooterAlignmentHorz = taCenter
                GroupSummaryAlignment = taCenter
                HeaderAlignmentHorz = taCenter
                Width = 90
              end
              object tvSummaryTotal: TcxGridDBColumn
                DataBinding.FieldName = 'Total'
                DataBinding.IsNullValueType = True
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 0
                Properties.DisplayFormat = ',0'
                FooterAlignmentHorz = taCenter
                GroupSummaryAlignment = taCenter
                HeaderAlignmentHorz = taCenter
                Width = 90
              end
            end
            object lvSummary: TcxGridLevel
              GridView = tvSummary
            end
          end
        end
        object JvCaptionPanel2: TJvCaptionPanel
          Left = 0
          Top = 180
          Width = 912
          Height = 183
          Align = alClient
          Buttons = []
          Caption = 'Closed Summary'
          CaptionPosition = dpTop
          CaptionFont.Charset = DEFAULT_CHARSET
          CaptionFont.Color = clWhite
          CaptionFont.Height = -13
          CaptionFont.Name = 'Tahoma'
          CaptionFont.Style = [fsBold]
          OutlookLook = True
          Resizable = False
          TabOrder = 1
          object grdClosed: TcxGrid
            Left = 1
            Top = 24
            Width = 904
            Height = 152
            Align = alClient
            TabOrder = 0
            object tvClosed: TcxGridDBTableView
              Navigator.Buttons.CustomButtons = <>
              ScrollbarAnnotations.CustomAnnotations = <>
              DataController.DataSource = dsClosed
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = ',0'
                  Kind = skSum
                  Column = cxGridDBColumn2
                end
                item
                  Format = ',0'
                  Kind = skSum
                  Column = cxGridDBColumn3
                end
                item
                  Format = ',0'
                  Kind = skSum
                  Column = cxGridDBColumn4
                end>
              DataController.Summary.SummaryGroups = <>
              OptionsBehavior.CellHints = True
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              Styles.ContentOdd = dmImportCleanPermits.styOddRow
              object cxGridDBColumn1: TcxGridDBColumn
                DataBinding.FieldName = 'Rank'
                DataBinding.IsNullValueType = True
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 0
                Properties.DisplayFormat = ',0'
                FooterAlignmentHorz = taCenter
                GroupSummaryAlignment = taCenter
                HeaderAlignmentHorz = taCenter
                Width = 90
              end
              object cxGridDBColumn2: TcxGridDBColumn
                DataBinding.FieldName = 'Customer'
                DataBinding.IsNullValueType = True
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 0
                Properties.DisplayFormat = ',0'
                FooterAlignmentHorz = taCenter
                GroupSummaryAlignment = taCenter
                HeaderAlignmentHorz = taCenter
                Width = 90
              end
              object cxGridDBColumn3: TcxGridDBColumn
                DataBinding.FieldName = 'NonCustomer'
                DataBinding.IsNullValueType = True
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 0
                Properties.DisplayFormat = ',0'
                FooterAlignmentHorz = taCenter
                GroupSummaryAlignment = taCenter
                HeaderAlignmentHorz = taCenter
                Width = 90
              end
              object cxGridDBColumn4: TcxGridDBColumn
                DataBinding.FieldName = 'Total'
                DataBinding.IsNullValueType = True
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.Alignment.Horz = taCenter
                Properties.DecimalPlaces = 0
                Properties.DisplayFormat = ',0'
                FooterAlignmentHorz = taCenter
                GroupSummaryAlignment = taCenter
                HeaderAlignmentHorz = taCenter
                Width = 90
              end
            end
            object lvClosed: TcxGridLevel
              GridView = tvClosed
            end
          end
        end
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 70
    Top = 208
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 70
    Top = 262
  end
  inherited tmrCheckUpdate: TTimer
    Left = 70
    Top = 156
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 68
    Top = 312
  end
  object qryReportDate: TADODataSet
    Connection = dmImportCleanPermits.conJobLeads
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @WeekNum INT'#13#10'      , @YearNum char(4);'#13#10#13#10'SELECT @WeekN' +
      'um = :WeekNumber'#13#10'     , @YearNum = :Year;'#13#10#13#10'SELECT DATEADD(wk,' +
      ' DATEDIFF(wk, 7, '#39'1/1/'#39' + @YearNum) + (@WeekNum-1), 7) AS StartO' +
      'fWeek'
    Parameters = <
      item
        Name = 'WeekNumber'
        DataType = ftInteger
        Size = -1
        Value = 42
      end
      item
        Name = 'Year'
        DataType = ftInteger
        Size = -1
        Value = 2018
      end>
    Left = 512
    Top = 80
  end
  object qryPermitColumns: TADODataSet
    Connection = dmImportCleanPermits.conJobLeads
    LockType = ltReadOnly
    CommandText = 'SELECT CSVField , DBField FROM CSVColumnDefs'
    Parameters = <>
    Left = 512
    Top = 136
  end
  object qryInsertColumns: TADODataSet
    Connection = dmImportCleanPermits.conJobLeads
    LockType = ltReadOnly
    CommandText = 'SELECT CSVField , DBField'#13#10'FROM CSVColumnDefs'
    Parameters = <>
    Left = 512
    Top = 184
  end
  object dsReportDate: TDataSource
    DataSet = qryReportDate
    Left = 544
    Top = 80
  end
  object OpenDialog1: TOpenDialog
    Filter = 'Comma Delimited|*.csv|All Files|*.*'
    Left = 360
    Top = 80
  end
  object memTbl: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 168
    Top = 80
  end
  object dsMem: TDataSource
    DataSet = memTbl
    Left = 200
    Top = 80
  end
  object cmdCreateTempTable: TADOCommand
    CommandText = 
      'IF (OBJECT_ID('#39'tmpPermits'#39') IS NOT NULL)'#13#10'DROP TABLE tmpPermits'#13 +
      #10#13#10#13#10'DECLARE @SQL VARCHAR(MAX)'#13#10#13#10'SET @SQL = '#39'CREATE TABLE [dbo]' +
      '.[tmpPermits] ('#39#13#10#13#10'DECLARE @COLUMNLIST varchar(8000)'#13#10#13#10#9'SELECT' +
      ' @COLUMNLIST = '#39#39#13#10#9'SELECT @COLUMNLIST ='#13#10#9#9'CASE @COLUMNLIST'#13#10#9#9 +
      #9'WHEN '#39#39' THEN ISNULL(CASE WHEN CI.CHARACTER_MAXIMUM_LENGTH IS NO' +
      'T NULL THEN  CI.COLUMN_NAME+'#39' '#39'+CI.[Data_Type]+'#39'('#39'+CAST(CI.CHARA' +
      'CTER_MAXIMUM_LENGTH AS VARCHAR(5))+'#39') NULL'#39'+CHAR(13)+CHAR(10) EL' +
      'SE CI.COLUMN_NAME+'#39' '#39'+CI.[Data_Type]+'#39' NULL'#39'+CHAR(13)+CHAR(10) E' +
      'ND, '#39#39')'#13#10#9#9'ELSE @COLUMNLIST + '#39', '#39' + ISNULL(CASE WHEN CI.CHARACT' +
      'ER_MAXIMUM_LENGTH IS NOT NULL THEN  CI.COLUMN_NAME+'#39' '#39'+CI.[Data_' +
      'Type]+'#39'('#39'+CAST(CI.CHARACTER_MAXIMUM_LENGTH AS VARCHAR(5))+'#39') NUL' +
      'L'#39'+CHAR(13)+CHAR(10) ELSE CI.COLUMN_NAME+'#39' '#39'+CI.[Data_Type]+'#39' NU' +
      'LL'#39'+CHAR(13)+CHAR(10) END, '#39#39')'#13#10#9#9'END'#13#10#9'FROM INFORMATION_SCHEMA.' +
      'COLUMNS CI'#13#10#9#9'INNER JOIN CSVColumnDefs CD ON CD.DBField = CI.COL' +
      'UMN_NAME'#13#10#9'WHERE CI.TABLE_NAME = '#39'permits'#39' '#13#10#9'ORDER BY CI.ORDINA' +
      'L_POSITION'#13#10#13#10'SET @SQL = @SQL + @COLUMNLIST+'#39', OriginalFileName ' +
      'nvarchar(50) NULL)'#39#13#10#13#10'EXEC (@SQL)'#13#10#13#10
    Connection = dmImportCleanPermits.conJobLeads
    Parameters = <>
    Left = 272
    Top = 120
  end
  object cmdInsertData: TADOCommand
    Connection = dmImportCleanPermits.conJobLeads
    Parameters = <>
    Left = 272
    Top = 168
  end
  object cmdInsertPermits: TADOCommand
    CommandText = 
      'INSERT INTO Permits'#13#10#9' (ReportDate,County,BuildingDept,ProposedW' +
      'ork,WorkIncludes,WorkValuation'#13#10#9' ,PermitStatus,DateApplied,Date' +
      'PermitIssued,SiteStreetNumber,SiteStreetName'#13#10#9' ,SiteCity,SiteSt' +
      'ate,SiteZip,OwnerFirstName,OwnerLastName,OwnerStreetNumber'#13#10#9' ,O' +
      'wnerStreetName,OwnerCity,OwnerState,OwnerZip,OwnerPhone,Contract' +
      'orName'#13#10#9' ,ContractorStreetNumber,ContractorStreetName,Contracto' +
      'rCity,ContractorState'#13#10#9' ,ContractorZip,ContractorPhone,License,' +
      'Class ,OriginalFileName,WebSite,Email'#13#10#9' ,DesignerType,DesignerC' +
      'ompany,DesignerCompanyPhone,DesignerFax,DesignerFirstName'#13#10'     ' +
      ',DesignerLastName,DesignerPrivatePhone,DesignerStreet,DesignerPO' +
      'Box'#13#10#9' ,DesignerCity,DesignerState,DesignerZip,DesignerEmail,Des' +
      'ignerWebSite'#13#10#9' ,LoginBy,LoginDate)'#13#10'SELECT '#13#10#9'ReportDate,County' +
      ',BuildingDept,ProposedWork,WorkIncludes,WorkValuation'#13#10#9',PermitS' +
      'tatus,DateApplied,DatePermitIssued,SiteStreetNumber,SiteStreetNa' +
      'me'#13#10#9',SiteCity,SiteState,SiteZip,OwnerFirstName,OwnerLastName,Ow' +
      'nerStreetNumber'#13#10#9',OwnerStreetName,OwnerCity,OwnerState,OwnerZip' +
      ',OwnerPhone,ContractorName'#13#10#9',ContractorStreetNumber,ContractorS' +
      'treetName,ContractorCity,ContractorState'#13#10#9',ContractorZip,Contra' +
      'ctorPhone,License,Class,OriginalFileName,WebSite,Email'#13#10#9',Design' +
      'erType,DesignerCompany,DesignerCompanyPhone,DesignerFax,Designer' +
      'FirstName'#13#10'    ,DesignerLastName,DesignerPrivatePhone,DesignerSt' +
      'reet,DesignerPOBox'#13#10#9',DesignerCity,DesignerState,DesignerZip,Des' +
      'ignerEmail,DesignerWebSite'#13#10#9',SUSER_NAME() AS LoginBy,GETDATE() ' +
      'AS LoginDate'#13#10'FROM JobLeads.dbo.tmpPermits'#13#10'WHERE ContractorName' +
      ' NOT IN ('#39'to be determined'#39', '#39'owner'#39')'
    Connection = dmImportCleanPermits.conJobLeads
    Parameters = <>
    Left = 272
    Top = 216
  end
  object spCleanPermitData: TADOStoredProc
    Connection = dmImportCleanPermits.conJobLeads
    ProcedureName = 'spCleanPermitData;1'
    Parameters = <>
    Left = 272
    Top = 264
  end
  object MainMenu1: TMainMenu
    Left = 160
    Top = 152
    object Files1: TMenuItem
      Caption = 'Files'
      object OneFileImport1: TMenuItem
        Caption = 'One File Import'
        OnClick = OneFileImport1Click
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object ImportHistory1: TMenuItem
        Caption = 'Import History'
        OnClick = ImportHistory1Click
      end
    end
  end
  object qryFileImported: TADODataSet
    Connection = dmImportCleanPermits.conJobLeads
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT OriginalFileName '#13#10'FROM Permits '#13#10'WHERE Original' +
      'FileName = :Filename'
    Parameters = <
      item
        Name = 'Filename'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 392
    Top = 136
  end
  object qryRecordsImported: TADODataSet
    Connection = dmImportCleanPermits.conJobLeads
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(*) AS RecordsImported '#13#10'FROM Permits '#13#10'WHERE CONVER' +
      'T(VARCHAR(10),ReportDate,120) = :Date'
    Parameters = <
      item
        Name = 'Date'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 10
        Value = Null
      end>
    Left = 392
    Top = 184
  end
  object cmdupdLeadsFollowUp: TADOCommand
    CommandText = 
      'DECLARE @NEXTFOLLOWUP'#9'DATETIME'#9' '#13#10'SET @NEXTFOLLOWUP = (SELECT TO' +
      'P 1 CalendarDays FROM mpcs.dbo.Calendar WHERE PDSWorkdays = '#39'Wor' +
      'kDay'#39' AND CalendarDays > GETDATE())'#13#10#13#10#13#10'INSERT INTO mpcs.dbo.Le' +
      'ads_FollowUP '#13#10#9'(Contractor,EntryDate,UserName,Contact,Comments,' +
      'ActionTaken,NextFollowUp,Priority,ContractorID,FollowUpSource) '#13 +
      #10#13#10'SELECT TP.ContractorName'#13#10#9',GETDATE()'#13#10#9','#39'System'#39#13#10#9','#39'Permit ' +
      'Grid'#39#13#10#9','#39'Permit Pulled for Construction Type: '#39'+WorkIncludes+'#39' ' +
      #39'+'#39'Valued: '#39'+FORMAT(WorkValuation, '#39'$#,#,#0.#'#39')'#13#10#9',18'#13#10#9',@NEXTFO' +
      'LLOWUP'#13#10#9','#39'High'#39#13#10#9',C.ID'#13#10#9','#39'Admin'#39#13#10'FROM JobLeads.dbo.tmpPermit' +
      's TP'#13#10#9'INNER JOIN mpcs.dbo.Contractor C ON C.Name = TP.Contracto' +
      'rName '#13#10'WHERE C.Sales_Person <> '#39'PD'#39' '#13#10#9'AND ContractorName NOT I' +
      'N ('#39'to be determined'#39', '#39'owner'#39') '#13#10#9'AND TP.WorkValuation >= 40000' +
      #13#10'UNION ALL'#13#10'SELECT TP.ContractorName'#13#10#9',GETDATE()'#13#10#9','#39'System'#39#13#10 +
      #9','#39'Permit Grid'#39#13#10#9','#39'Permit Pulled for Construction Type: '#39'+WorkI' +
      'ncludes+'#39' '#39'+'#39'Valued: '#39'+FORMAT(WorkValuation, '#39'$#,#,#0.#'#39')'#13#10#9',18'#13 +
      #10#9',@NEXTFOLLOWUP'#13#10#9','#39'High'#39#13#10#9',C.ID'#13#10#9','#39'Admin'#39#13#10'FROM JobLeads.dbo' +
      '.tmpPermits TP'#13#10#9'INNER JOIN JobLeads.dbo.vPermitPCTContractor PC' +
      'T ON PCT.PermitContractor = TP.ContractorName'#13#10#9'INNER JOIN mpcs.' +
      'dbo.Contractor C ON C.Name = PCT.PCTContractor'#13#10'WHERE C.Sales_Pe' +
      'rson <> '#39'PD'#39' '#13#10#9'AND ContractorName NOT IN ('#39'to be determined'#39', '#39 +
      'owner'#39') '#13#10#9'AND TP.WorkValuation >= 40000'#13#10
    Connection = dmImportCleanPermits.conJobLeads
    Parameters = <>
    Left = 392
    Top = 234
  end
  object cmdUpdContractorID: TADOCommand
    CommandText = 
      'UPDATE Permits SET ContractorID =  C.ID, ContractorLinkedMethod ' +
      '= '#39'License Match'#39', ContractorLinkedBy = '#39'System'#39', ContractorLink' +
      'edDate = GETDATE()'#13#10'FROM Permits P'#13#10#9'INNER JOIN (SELECT ID, Lice' +
      'nseNumber FROM mpcs.dbo.Contractor) C ON CAST(C.LicenseNumber AS' +
      ' VARCHAR(10)) = P.License'#13#10'WHERE LEN(P.License) BETWEEN 5 AND 7 ' +
      'AND P.ContractorID IS NULL'#13#10#13#10'UPDATE Permits SET ContractorID = ' +
      'C.ID, ContractorLinkedMethod = '#39'Name Match'#39', ContractorLinkedBy ' +
      '= '#39'System'#39', ContractorLinkedDate = GETDATE()'#13#10'FROM Permits P'#13#10#9'I' +
      'NNER JOIN mpcs.dbo.Contractor C ON C.Name = P.ContractorName '#13#10'W' +
      'HERE P.ContractorID IS NULL'#13#10#13#10'UPDATE Permits SET ContractorID =' +
      ' C.ID, ContractorLinkedMethod = '#39'Alias Name Match'#39', ContractorLi' +
      'nkedBy = '#39'System'#39', ContractorLinkedDate = GETDATE()'#13#10'FROM Permit' +
      's P'#13#10#9'INNER JOIN vPermitPCTContractor PCT ON PCT.PermitContracto' +
      'r = P.ContractorName'#13#10#9'INNER JOIN mpcs.dbo.Contractor C ON C.Nam' +
      'e = PCT.PCTContractor'#13#10'WHERE P.ContractorID IS NULL'#13#10
    Connection = dmImportCleanPermits.conJobLeads
    Parameters = <>
    Left = 685
    Top = 218
  end
  object cmdUpdNewRemodel: TADOCommand
    CommandText = 
      'UPDATE Permits'#13#10'SET NewRemodel = '#13#10#9'CASE '#13#10#9#9'WHEN ProposedWork I' +
      'N ('#39'SFD'#39','#39'Single Family Homes'#39') AND  WorkValuation >= 40000 THEN' +
      ' '#39'New'#39#13#10#9#9'WHEN ProposedWork IN ('#39'Add/Reml'#39','#39'Remodel'#39','#39'Res Rmdl A' +
      'ddn Int Fin'#39','#39'Res Rmdl, Addn, Int Fin'#39')  AND  WorkValuation >= 4' +
      '0000 THEN '#39'Remodel'#39' '#13#10#9#9'ELSE '#39'Ignore'#39' END'#13#10'WHERE NewRemodel IS N' +
      'ULL'
    Connection = dmImportCleanPermits.conJobLeads
    Parameters = <>
    Left = 685
    Top = 170
  end
  object cmdArchive: TADOCommand
    CommandText = 'INSERT INTO PermitsCSV'#13#10'SELECT * FROM tmpPermits'
    Connection = dmImportCleanPermits.conJobLeads
    Parameters = <>
    Left = 685
    Top = 122
  end
  object qryLastImport: TADODataSet
    Connection = dmImportCleanPermits.conJobLeads
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT TOP 1'#13#10#9'LoginDate'#13#10'    ,LoginBy'#13#10'    ,OriginalFileName'#13#10' ' +
      '   ,ReportDate'#13#10'FROM Permits'#13#10'ORDER BY ReportDate DESC'
    Parameters = <>
    Left = 789
    Top = 146
  end
  object dsLastImport: TDataSource
    DataSet = qryLastImport
    Left = 789
    Top = 186
  end
  object updAssignAccountManager: TADOCommand
    CommandText = 
      'DECLARE @LASTASIGNEDID INT '#13#10'DECLARE @ODDASSIGNEDID INT'#13#10'DECLARE' +
      ' @EVENASSIGNEDID INT'#13#10'DECLARE @LASTREPORTDATE DATETIME'#13#10'DECLARE ' +
      '@MODULUS INT'#13#10'DECLARE @TABLE TABLE (AccountManagerID int, Modulu' +
      'sValue int)'#13#10'DECLARE @PERMITS TABLE (ID INT, AssignedAccountMana' +
      'gerID INT)'#13#10#13#10'SET @LASTASIGNEDID = (SELECT TOP 1 AccountManagerI' +
      'D FROM PermitAssignedTo ORDER BY ID DESC)'#13#10'SET @MODULUS = (SELEC' +
      'T COUNT(*) FROM mpcs.dbo.AccountManagers WHERE ISNULL(AssignPerm' +
      'its,0) = 1)'#13#10#13#10'INSERT INTO @TABLE'#13#10#9'SELECT ID, (ROW_NUMBER() OVE' +
      'R(ORDER BY ID)) - 1 FROM mpcs.dbo.AccountManagers WHERE ISNULL(A' +
      'ssignPermits,0) = 1'#13#10#13#10'SET @EVENASSIGNEDID = @LASTASIGNEDID'#13#10'SET' +
      ' @ODDASSIGNEDID = (SELECT TOP 1 ID FROM mpcs.dbo.AccountManagers' +
      ' WHERE ID <> @LASTASIGNEDID)'#13#10'SET @LASTREPORTDATE = (SELECT TOP ' +
      '1 LoginDate FROM Permits ORDER BY ID DESC)'#13#10#13#10'INSERT INTO @PERMI' +
      'TS'#13#10#9' SELECT P.ID, (ROW_NUMBER() OVER(ORDER BY P.Rank_Test,P.ID)' +
      ' % @MODULUS) AS AssignedAccountManagerID'#13#10#9' FROM Permits P'#13#10#9#9'LE' +
      'FT OUTER JOIN mpcs.dbo.Contractor C ON C.ID = P.ContractorID'#13#10#9' ' +
      'WHERE P.LoginDate >= CONVERT(VARCHAR(10), @LASTREPORTDATE, 120)'#13 +
      #10#9#9'AND P.Rank_Test IS NOT NULL'#13#10#9#9'AND C.ID IS NULL'#13#10#13#10'UPDATE @PE' +
      'RMITS SET AssignedAccountManagerID = T.AccountManagerID'#13#10'FROM @P' +
      'ERMITS PS '#13#10#9'INNER JOIN @TABLE T ON T.ModulusValue = PS.Assigned' +
      'AccountManagerID'#13#10#13#10';WITH periodsales AS (SELECT ID, AssignedAcc' +
      'ountManagerID FROM @PERMITS)'#13#10#13#10#13#10' MERGE PermitAssignedTo su'#13#10' U' +
      'SING periodsales sa'#13#10#9'ON su.PermitID = sa.ID'#13#10' WHEN MATCHED '#13#10#9'T' +
      'HEN'#13#10#9#9'UPDATE'#13#10#9#9'SET su.AccountManagerID = sa.AssignedAccountMan' +
      'agerID'#13#10#9#9#9',su.AssignedDate = GETDATE()'#13#10#9#9#9',AssignedBy = SUSER_' +
      'NAME()'#13#10' '#13#10' WHEN NOT MATCHED BY TARGET THEN'#13#10#9'INSERT (PermitID, ' +
      'AccountManagerID, AssignedDate, AssignedBy)'#13#10#9'VALUES (sa.ID, sa.' +
      'AssignedAccountManagerID, GETDATE(), SUSER_NAME());'#13#10#13#10
    Connection = dmImportCleanPermits.conJobLeads
    Parameters = <>
    Left = 685
    Top = 74
  end
  object qrySummary: TADODataSet
    Connection = dmImportCleanPermits.conJobLeads
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'Rank_Test AS Rank'#13#10#9',SUM(CASE WHEN ContractorID IS NOT' +
      ' NULL THEN 1 ELSE 0 END) AS Customer'#13#10#9',SUM(CASE WHEN Contractor' +
      'ID IS NULL THEN 1 ELSE 0 END) AS NonCustomer'#13#10#9',COUNT(*) AS Tota' +
      'l'#13#10'FROM Permits '#13#10'WHERE ReportDate = (SELECT TOP 1 ReportDate FR' +
      'OM Permits ORDER BY ReportDate DESC)'#13#10'GROUP BY Rank_Test'#13#10
    Parameters = <>
    Left = 165
    Top = 218
  end
  object dsSummary: TDataSource
    DataSet = qrySummary
    Left = 165
    Top = 266
  end
  object cmdCreateFollowUps: TADOCommand
    CommandText = 
      'DECLARE @REPORTDATE DATETIME'#13#10'DECLARE @NEXTFOLLOWUP'#9'DATETIME'#9' '#13#10 +
      #13#10'SET @REPORTDATE = (SELECT TOP 1 ReportDate FROM JobLeads.dbo.P' +
      'ermits ORDER BY ReportDate DESC)'#13#10'SET @NEXTFOLLOWUP = (SELECT TO' +
      'P 1 CalendarDays FROM mpcs.dbo.Calendar WHERE PDSWorkdays = '#39'Wor' +
      'kDay'#39' AND CalendarDays > GETDATE())'#13#10#13#10'INSERT INTO mpcs.dbo.Lead' +
      's_FollowUP '#13#10#9'(Contractor,EntryDate,UserName,Contact,Comments,Ac' +
      'tionTaken,NextFollowUp,Priority,ContractorID,FollowUpSource, Per' +
      'mitID, PurposeID) '#13#10'SELECT TP.ContractorName'#13#10#9',GETDATE()'#13#10#9','#39'Sy' +
      'stem'#39#13#10#9','#39'Permit Grid'#39#13#10#9','#39'Permit Pulled for Construction Type: ' +
      #39'+WorkIncludes+'#39' '#39'+'#39'Valued: '#39'+FORMAT(WorkValuation, '#39'$#,#,#0.#'#39')' +
      #13#10#9',18'#13#10#9',@NEXTFOLLOWUP'#13#10#9','#39'High'#39#13#10#9',C.ID'#13#10#9','#39'Admin'#39#13#10#9',TP.ID'#13#10#9 +
      ',2'#13#10'FROM JobLeads.dbo.Permits TP'#13#10#9'INNER JOIN mpcs.dbo.Contracto' +
      'r C ON C.ID = TP.ContractorID '#13#10#9'LEFT OUTER JOIN mpcs.dbo.Leads_' +
      'FollowUP F ON F.PermitID = TP.ID'#13#10'WHERE C.Sales_Person <> '#39'PD'#39' A' +
      'ND'#13#10#9'TP.ReportDate = @REPORTDATE AND '#13#10#9'TP.Rank_Test IN (1,2) AN' +
      'D'#13#10#9'F.PermitID IS NULL'#13#10'ORDER BY TP.ContractorName'
    Connection = dmImportCleanPermits.conJobLeads
    Parameters = <>
    Left = 392
    Top = 282
  end
  object updClosed2YersOld: TADOCommand
    CommandText = 
      'UPDATE Permits'#13#10#9'SET  ClosedBy = '#39'SYSTEM'#39#13#10#9#9',ClosedComments = '#39 +
      'Closed by System - Old Permits'#39#13#10#9#9',ClosedDate = GETDATE()'#13#10#9#9',C' +
      'losedReasonID = 3 '#13#10'WHERE ReportDate < DATEADD(yy, -2, GETDATE()' +
      ')'#13#10#9'AND ClosedDate IS NULL'#13#10#9'AND Rank_Test NOT IN (1,2)'
    Connection = dmImportCleanPermits.conJobLeads
    Parameters = <>
    Left = 685
    Top = 266
  end
  object qryClosed: TADODataSet
    Connection = dmImportCleanPermits.conJobLeads
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'Rank_Test AS Rank'#13#10#9',SUM(CASE WHEN ContractorID IS NOT' +
      ' NULL THEN 1 ELSE 0 END) AS Customer'#13#10#9',SUM(CASE WHEN Contractor' +
      'ID IS NULL THEN 1 ELSE 0 END) AS NonCustomer'#13#10#9',COUNT(*) AS Tota' +
      'l'#13#10'FROM Permits'#13#10'WHERE CONVERT(VARCHAR(10),ClosedDate,120) = CON' +
      'VERT(VARCHAR(10),(SELECT TOP 1 ReportDate FROM Permits ORDER BY ' +
      'ReportDate DESC),120)'#13#10#9'AND ClosedReasonID = 3 AND ClosedBy = '#39'S' +
      'YSTEM'#39#9#13#10'GROUP BY Rank_Test'
    Parameters = <>
    Left = 525
    Top = 282
  end
  object dsClosed: TDataSource
    DataSet = qryClosed
    Left = 525
    Top = 330
  end
  object spContractorAnalysis: TADOStoredProc
    Connection = dmImportCleanPermits.conMPCS
    ProcedureName = 'spContractorAnalysis;1'
    Parameters = <>
    Left = 638
    Top = 364
  end
end
