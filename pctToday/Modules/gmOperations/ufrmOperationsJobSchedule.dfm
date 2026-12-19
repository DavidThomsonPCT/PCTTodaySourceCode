object frmOperationsJobSchedule: TfrmOperationsJobSchedule
  Left = 2104
  Top = 53
  Caption = 'Job Schedule'
  ClientHeight = 459
  ClientWidth = 1432
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1432
    Height = 193
    Align = alTop
    Buttons = []
    Caption = 'Job Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object lbljobnum: TLabel
      Left = 50
      Top = 25
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job #'
    end
    object lblpart: TLabel
      Left = 218
      Top = 25
      Width = 20
      Height = 13
      Alignment = taRightJustify
      Caption = 'Part'
    end
    object lblcity: TLabel
      Left = 355
      Top = 79
      Width = 19
      Height = 13
      Alignment = taRightJustify
      Caption = 'City'
    end
    object lblstate: TLabel
      Left = 348
      Top = 103
      Width = 26
      Height = 13
      Alignment = taRightJustify
      Caption = 'State'
    end
    object lblzip: TLabel
      Left = 510
      Top = 106
      Width = 14
      Height = 13
      Alignment = taRightJustify
      Caption = 'Zip'
    end
    object lblcontractor: TLabel
      Left = 26
      Top = 52
      Width = 52
      Height = 13
      Alignment = taRightJustify
      Caption = 'Contractor'
    end
    object Label2: TLabel
      Left = 14
      Top = 79
      Width = 64
      Height = 13
      Alignment = taRightJustify
      Caption = 'Project Name'
    end
    object Label1: TLabel
      Left = 333
      Top = 25
      Width = 41
      Height = 13
      Alignment = taRightJustify
      Caption = 'Street #'
    end
    object Label3: TLabel
      Left = 314
      Top = 52
      Width = 60
      Height = 13
      Alignment = taRightJustify
      Caption = 'Street Name'
    end
    object Label4: TLabel
      Left = 664
      Top = 25
      Width = 92
      Height = 13
      Alignment = taRightJustify
      Caption = 'Delivery Comments'
    end
    object Label5: TLabel
      Left = 31
      Top = 106
      Width = 47
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Name'
    end
    object Label6: TLabel
      Left = 47
      Top = 133
      Width = 31
      Height = 13
      Alignment = taRightJustify
      Caption = 'Plan #'
    end
    object edtPart: TcxDBTextEdit
      Left = 244
      Top = 22
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 40
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 380
      Top = 76
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 200
    end
    object edState: TcxDBTextEdit
      Left = 380
      Top = 103
      DataBinding.DataField = 'State'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 35
    end
    object edZip: TcxDBTextEdit
      Left = 530
      Top = 103
      DataBinding.DataField = 'Zip'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 50
    end
    object edContractor: TcxDBTextEdit
      Left = 84
      Top = 49
      DataBinding.DataField = 'ContractorName'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 200
    end
    object edtJobNum: TcxDBTextEdit
      Left = 84
      Top = 22
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 69
    end
    object edtStreetNum: TcxDBTextEdit
      Left = 380
      Top = 22
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 61
    end
    object edtStreetName: TcxDBTextEdit
      Left = 380
      Top = 49
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 200
    end
    object mDeliveryNotes: TcxDBMemo
      Left = 664
      Top = 44
      DataBinding.DataField = 'DeliveryNotes'
      DataBinding.DataSource = dsDelivery
      Properties.ScrollBars = ssVertical
      TabOrder = 8
      Height = 110
      Width = 425
    end
    object edtJobName: TcxDBTextEdit
      Left = 84
      Top = 103
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 200
    end
    object edtProjectID: TcxDBLookupComboBox
      Left = 84
      Top = 76
      DataBinding.DataField = 'ProjectID'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'ProjectName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsProjects
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 200
    end
    object edtpdPlan: TcxDBTextEdit
      Left = 84
      Top = 130
      DataBinding.DataField = 'pd_Plan'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 200
    end
    object GroupBox1: TGroupBox
      Left = 314
      Top = 135
      Width = 309
      Height = 45
      Caption = 'Cabinet Delivery Date'
      TabOrder = 12
      object Label7: TLabel
        Left = 10
        Top = 18
        Width = 51
        Height = 13
        Alignment = taCenter
        Caption = 'Committed'
        WordWrap = True
      end
      object Label68: TLabel
        Left = 168
        Top = 18
        Width = 45
        Height = 13
        Alignment = taCenter
        Caption = 'Expected'
        WordWrap = True
      end
      object edtCommitted_Delivery_Date: TcxDBDateEdit
        Left = 67
        Top = 15
        DataBinding.DataField = 'Committed_Delivery_Date'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        OnEnter = edtCustomerExpectedDeliveryEnter
        Width = 85
      end
      object edtCustomerExpectedDelivery: TcxDBDateEdit
        Left = 219
        Top = 15
        DataBinding.DataField = 'Customer_Expected_Delivery'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        TabOrder = 1
        OnEnter = edtCustomerExpectedDeliveryEnter
        Width = 85
      end
    end
    object btnCalendarView: TButton
      Left = 1128
      Top = 59
      Width = 75
      Height = 55
      ImageIndex = 0
      Images = cxImageList1
      TabOrder = 13
      Visible = False
      OnClick = btnCalendarViewClick
    end
    object Button1: TButton
      Left = 1288
      Top = 59
      Width = 75
      Height = 55
      ImageIndex = 0
      Images = cxImageList1
      TabOrder = 14
      Visible = False
      OnClick = Button1Click
    end
  end
  object pnlJobSchedule: TJvCaptionPanel
    Left = 0
    Top = 234
    Width = 1432
    Height = 225
    Align = alClient
    Buttons = []
    Caption = 'Schedule Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdSchedule: TcxGrid
      Left = 1
      Top = 24
      Width = 1424
      Height = 194
      Align = alClient
      TabOrder = 0
      object btvSchedule: TcxGridDBBandedTableView
        OnDblClick = btvScheduleDblClick
        OnMouseMove = btvScheduleMouseMove
        OnEditing = btvScheduleEditing
        DataController.DataSource = dsJobSchedule
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'KeyField'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoImmediatePost]
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnMoving = False
        OptionsCustomize.ColumnSorting = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsCustomize.BandMoving = False
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsSelection.HideSelection = True
        OptionsSelection.InvertSelect = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmOperations.styOddRow
        Bands = <
          item
            Caption = 'Product Line Info'
          end
          item
            Caption = 'Material Received Schedule from Cabinet Delivery'
          end
          item
            Caption = 'Material Delivery Schedule from Material Received'
          end
          item
            Caption = 'Install Start after Schedule Material Delivery'
          end
          item
            Caption = 'Install Complete after Schedule Install Start (Duration)'
            Width = 276
          end>
        object btvScheduleKeyField: TcxGridDBBandedColumn
          DataBinding.FieldName = 'KeyField'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 55
          Position.BandIndex = 0
          Position.ColIndex = 3
          Position.RowIndex = 0
        end
        object btvScheduleJobID: TcxGridDBBandedColumn
          DataBinding.FieldName = 'JobID'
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
        object btvScheduleProjectID: TcxGridDBBandedColumn
          DataBinding.FieldName = 'ProjectID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
          Position.BandIndex = 0
          Position.ColIndex = 1
          Position.RowIndex = 0
        end
        object btvScheduleProductLineID: TcxGridDBBandedColumn
          Caption = 'Product LineID'
          DataBinding.FieldName = 'ProductLineID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
          Position.BandIndex = 0
          Position.ColIndex = 2
          Position.RowIndex = 0
        end
        object btvScheduleProductLine: TcxGridDBBandedColumn
          Caption = 'Product Line'
          DataBinding.FieldName = 'ProductLine'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvScheduleProductLineStylesGetContentStyle
          Width = 110
          Position.BandIndex = 0
          Position.ColIndex = 4
          Position.RowIndex = 0
        end
        object btvScheduleStage: TcxGridDBBandedColumn
          DataBinding.FieldName = 'Stage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
          Position.BandIndex = 0
          Position.ColIndex = 6
          Position.RowIndex = 0
        end
        object btvScheduleStageDate: TcxGridDBBandedColumn
          Caption = 'Stage Date'
          DataBinding.FieldName = 'StageDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 65
          Position.BandIndex = 0
          Position.ColIndex = 5
          Position.RowIndex = 0
        end
        object btvScheduleMaterialReceived: TcxGridDBBandedColumn
          Caption = 'Project Schedule'
          DataBinding.FieldName = 'MaterialReceived'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;-,0'
          HeaderAlignmentHorz = taCenter
          Width = 65
          Position.BandIndex = 1
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object btvScheduleMaterialReceivedDate: TcxGridDBBandedColumn
          Caption = 'Scheduled Date'
          DataBinding.FieldName = 'MaterialReceivedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
          Position.BandIndex = 1
          Position.ColIndex = 1
          Position.RowIndex = 0
        end
        object btvScheduleReceivedDate: TcxGridDBBandedColumn
          Caption = 'Scheduled Date'
          DataBinding.FieldName = 'MaterialReceivedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = btvScheduleReceivedDateStylesGetContentStyle
          Width = 68
          Position.BandIndex = 1
          Position.ColIndex = 3
          Position.RowIndex = 0
        end
        object btvScheduleMaterialReceivedAdj: TcxGridDBBandedColumn
          Caption = 'Job Schedule Adjustment'
          DataBinding.FieldName = 'MaterialReceivedAdj'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;-,0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
          Position.BandIndex = 1
          Position.ColIndex = 4
          Position.RowIndex = 0
        end
        object btvScheduleMaterialRecAdj: TcxGridDBBandedColumn
          Caption = 'Job Schedule Adjustment'
          DataBinding.FieldName = 'MaterialReceivedAdj'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',#;-,#'
          Properties.ReadOnly = False
          HeaderAlignmentHorz = taCenter
          Width = 65
          Position.BandIndex = 1
          Position.ColIndex = 2
          Position.RowIndex = 0
        end
        object btvScheduleMaterialReceivedActual: TcxGridDBBandedColumn
          Caption = 'Actual Date'
          DataBinding.FieldName = 'MaterialReceivedActual'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 68
          Position.BandIndex = 1
          Position.ColIndex = 5
          Position.RowIndex = 0
        end
        object btvScheduleMaterialDelivery: TcxGridDBBandedColumn
          Caption = 'Project Schedule'
          DataBinding.FieldName = 'MaterialDelivery'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;-,0'
          HeaderAlignmentHorz = taCenter
          Width = 65
          Position.BandIndex = 2
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object btvScheduleMaterialDeliveryDate: TcxGridDBBandedColumn
          Caption = 'Scheduled Date'
          DataBinding.FieldName = 'MaterialDeliveryDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
          Position.BandIndex = 2
          Position.ColIndex = 3
          Position.RowIndex = 0
        end
        object btvScheduleMaterialDate: TcxGridDBBandedColumn
          Caption = 'Scheduled Date'
          DataBinding.FieldName = 'MaterialDeliveryDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = btvScheduleMaterialDateStylesGetContentStyle
          Width = 68
          Position.BandIndex = 2
          Position.ColIndex = 4
          Position.RowIndex = 0
        end
        object btvScheduleMaterialDeliveryAdj: TcxGridDBBandedColumn
          Caption = 'Job Schedule Adjustment'
          DataBinding.FieldName = 'MaterialDeliveryAdj'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;-,0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
          Position.BandIndex = 2
          Position.ColIndex = 1
          Position.RowIndex = 0
        end
        object btvScheduleMaterialAdj: TcxGridDBBandedColumn
          Caption = 'Job Schedule Adjustment'
          DataBinding.FieldName = 'MaterialDeliveryAdj'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',#;-,#'
          HeaderAlignmentHorz = taCenter
          Width = 65
          Position.BandIndex = 2
          Position.ColIndex = 2
          Position.RowIndex = 0
        end
        object btvScheduleMaterialDeliveryActual: TcxGridDBBandedColumn
          Caption = 'Actual Date'
          DataBinding.FieldName = 'MaterialDeliveryActual'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 68
          Position.BandIndex = 2
          Position.ColIndex = 5
          Position.RowIndex = 0
        end
        object btvScheduleInstallStart: TcxGridDBBandedColumn
          Caption = 'Project Schedule'
          DataBinding.FieldName = 'InstallStart'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;-,0'
          HeaderAlignmentHorz = taCenter
          Width = 65
          Position.BandIndex = 3
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object btvScheduleInstallStartDate: TcxGridDBBandedColumn
          Caption = 'Scheduled Date'
          DataBinding.FieldName = 'InstallStartDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
          Position.BandIndex = 3
          Position.ColIndex = 3
          Position.RowIndex = 0
        end
        object btvScheduleStartDate: TcxGridDBBandedColumn
          Caption = 'Scheduled Date'
          DataBinding.FieldName = 'InstallStartDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = btvScheduleStartDateStylesGetContentStyle
          Width = 68
          Position.BandIndex = 3
          Position.ColIndex = 4
          Position.RowIndex = 0
        end
        object btvScheduleInstallStartAdj: TcxGridDBBandedColumn
          Caption = 'Job Schedule Adjustment'
          DataBinding.FieldName = 'InstallStartAdj'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;-,0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
          Position.BandIndex = 3
          Position.ColIndex = 1
          Position.RowIndex = 0
        end
        object btvScheduleStartAdj: TcxGridDBBandedColumn
          Caption = 'Job Schedule Adjustment'
          DataBinding.FieldName = 'InstallStartAdj'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',#;-,#'
          HeaderAlignmentHorz = taCenter
          Width = 65
          Position.BandIndex = 3
          Position.ColIndex = 2
          Position.RowIndex = 0
        end
        object btvScheduleInstallStartActual: TcxGridDBBandedColumn
          Caption = 'Actual Date'
          DataBinding.FieldName = 'InstallStartActual'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 68
          Position.BandIndex = 3
          Position.ColIndex = 5
          Position.RowIndex = 0
        end
        object btvScheduleInstallComplete: TcxGridDBBandedColumn
          Caption = 'Project Schedule'
          DataBinding.FieldName = 'InstallComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;-,0'
          HeaderAlignmentHorz = taCenter
          Width = 65
          Position.BandIndex = 4
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object btvScheduleInstallCompleteDate: TcxGridDBBandedColumn
          Caption = 'Scheduled Date'
          DataBinding.FieldName = 'InstallCompleteDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
          Position.BandIndex = 4
          Position.ColIndex = 3
          Position.RowIndex = 0
        end
        object btvScheduleCompleteDate: TcxGridDBBandedColumn
          Caption = 'Scheduled Date'
          DataBinding.FieldName = 'InstallCompleteDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = btvScheduleCompleteDateStylesGetContentStyle
          Width = 69
          Position.BandIndex = 4
          Position.ColIndex = 4
          Position.RowIndex = 0
        end
        object btvScheduleInstallCompleteAdj: TcxGridDBBandedColumn
          Caption = 'Job Schedule Adjustment'
          DataBinding.FieldName = 'InstallCompleteAdj'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;-,0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
          Position.BandIndex = 4
          Position.ColIndex = 1
          Position.RowIndex = 0
        end
        object btvScheduleCompleteAdj: TcxGridDBBandedColumn
          Caption = 'Job Schedule Adjustment'
          DataBinding.FieldName = 'InstallCompleteAdj'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',#;-,#'
          HeaderAlignmentHorz = taCenter
          Width = 65
          Position.BandIndex = 4
          Position.ColIndex = 2
          Position.RowIndex = 0
        end
        object btvScheduleInstallCompleteActual: TcxGridDBBandedColumn
          Caption = 'Install Scorecard'
          DataBinding.FieldName = 'InstallCompleteActual'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 76
          Position.BandIndex = 4
          Position.ColIndex = 5
          Position.RowIndex = 0
        end
        object btvSchedulecMaterialReceivedDate: TcxGridDBBandedColumn
          Caption = 'Material Received Date (ReCalc)'
          DataBinding.FieldName = 'cMaterialReceivedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
          Position.BandIndex = 0
          Position.ColIndex = 7
          Position.RowIndex = 0
        end
        object btvSchedulecMaterialDeliveryDate: TcxGridDBBandedColumn
          Caption = 'Material Delivery Date (ReCalc)'
          DataBinding.FieldName = 'cMaterialDeliveryDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
          Position.BandIndex = 0
          Position.ColIndex = 8
          Position.RowIndex = 0
        end
        object btvSchedulecInstallStartDate: TcxGridDBBandedColumn
          Caption = 'Install Start Date (ReCalc)'
          DataBinding.FieldName = 'cInstallStartDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
          Position.BandIndex = 0
          Position.ColIndex = 9
          Position.RowIndex = 0
        end
        object btvSchedulecInstallCompleteDate: TcxGridDBBandedColumn
          Caption = 'Install Complete Date (ReCalc)'
          DataBinding.FieldName = 'cInstallCompleteDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
          Position.BandIndex = 0
          Position.ColIndex = 10
          Position.RowIndex = 0
        end
      end
      object lvSchedule: TcxGridLevel
        GridView = btvSchedule
      end
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1432
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmOperations.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnSave: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 94
        Top = 0
        Caption = 'Admin'
        ImageIndex = 11
        Style = tbsCheck
        OnClick = btnAdminClick
      end
    end
  end
  object dsJobSchedule: TDataSource
    DataSet = qryJobSchedule
    Left = 200
    Top = 384
  end
  object qryJobSchedule: TFDQuery
    Connection = dmOperations.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @PROJECTID INT = :ProjectID'
      ''
      'SELECT JS.*'
      #9',JSD.MaterialReceivedDate AS cMaterialReceivedDate'
      #9',JSD.MaterialDeliveryDate AS cMaterialDeliveryDate'
      #9',JSD.InstallStartDate AS cInstallStartDate'
      #9',JSD.InstallCompleteDate AS cInstallCompleteDate'
      'FROM'
      #9'(SELECT '
      #9#9' AJ.ID AS JobID'
      #9#9',PPL.ProjectID'
      #9#9',PPL.ProductLineID'
      
        #9#9',CAST(AJ.ID AS VARCHAR(10))+CAST(PPL.ProjectID AS VARCHAR(10))' +
        '+CAST(PPL.ProductLineID AS VARCHAR(10)) AS KeyField'
      #9
      #9#9',PPL.MaterialReceived'
      #9#9',DATEADD(dd,7,AJ.Mfg_Start) AS MaterialReceivedDate'
      #9#9',NULL AS MaterialReceivedAdj'
      #9#9',Aj.Closed_by_Mfg AS MaterialReceivedActual'
      ''
      #9#9',PPL.MaterialDelivery'
      
        #9#9',ISNULL(AJ.Committed_Delivery_Date, AJ.Customer_Expected_Deliv' +
        'ery) AS MaterialDeliveryDate'
      #9#9',NULL AS MaterialDeliveryAdj'
      #9#9',AJ.Shipped AS MaterialDeliveryActual'
      ''
      #9#9',PPL.InstallStart'
      #9#9',AJ.Planned_Install_Date AS InstallStartDate'
      #9#9',NULL AS InstallStartAdj'
      #9#9',NULL AS InstallStartActual'
      ''
      #9#9',PPL.InstallComplete'
      #9#9',AJ.Committed_CabInstall AS InstallCompleteDate'
      #9#9',NULL AS InstallCompleteAdj'
      #9#9',AJ.InstallScorecardDate AS InstallCompleteActual '
      ''
      #9#9',PL.ProductLine'
      #9#9',AJ.CabinetJobStage AS Stage'
      #9#9',AJ.CabinetJobStageDate AS StageDate'
      #9#9',PL.SortOrder'
      #9'FROM ProductProjectProductLines PPL '
      #9#9'INNER JOIN ProductLine PL ON PL.ID = PPL.ProductLineID'
      #9#9'INNER JOIN '
      
        #9#9#9'(SELECT JD.ID, ST.CabinetJobStage, ST.CabinetJobStageDate, JD' +
        '.Mfg_Start, JD.Customer_Expected_Delivery, JD.Committed_Delivery' +
        '_Date, JD.Planned_Install_Date, JD.Shipped, JD.Committed_CabInst' +
        'all, JD.InstallScorecardDate, JD.Closed_by_Mfg'
      #9' '#9#9' FROM PCJobData JD'
      #9#9#9#9'INNER JOIN vCabinetStagewithIdx ST ON ST.ID = JD.ID'
      #9#9#9' WHERE JD.ID = @JOBID'
      #9#9') AJ on AJ.ID = @JOBID'
      #9'WHERE PPL.ProductLineID = 1 AND PPL.ProjectID = @PROJECTID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9'PJS.JobID'
      #9#9',PJS.ProjectID'
      #9#9',PJS.ProductLineID'
      
        #9#9',CAST(PJS.JobID AS VARCHAR(10))+CAST(PJS.ProjectID AS VARCHAR(' +
        '10))+CAST(PJS.ProductLineID AS VARCHAR(10)) AS KeyField'
      ''
      #9#9',PPL.MaterialReceived'
      #9#9',PJS.MaterialReceivedDate'
      #9#9',PJS.MaterialReceivedAdj'
      #9#9',AJ.Materials_Received_Date AS MaterialReceivedActual'
      ''
      #9#9',PPL.MaterialDelivery'
      #9#9',PJS.MaterialDeliveryDate'
      #9#9',PJS.MaterialDeliveryAdj'
      #9#9',AJ.DeliveryInstall_Complete AS MaterialDeliveryActual'
      ''
      #9#9',PPL.InstallStart'
      #9#9',PJS.InstallStartDate'
      #9#9',PJS.InstallStartAdj'
      #9#9',AJ.InstallStart_Date AS InstallStartActual'
      ''
      #9#9',PPL.InstallComplete'
      #9#9',PJS.InstallCompleteDate'
      #9#9',PJS.InstallCompleteAdj'
      #9#9',AJ.InstallInspected_Complete AS InstallCompleteActual '
      ''
      #9#9',PL.ProductLine'
      #9#9',AJ.TileStage AS Stage'
      #9#9',AJ.TileStageDate AS StageDate'
      #9#9',PL.SortOrder'
      #9'FROM ProductJobSchedule PJS'
      #9#9'INNER JOIN ProductLine PL ON PL.ID = PJS.ProductLineID'
      
        #9#9'INNER JOIN ProductProjectProductLines PPL ON PPL.ProjectID = P' +
        'JS.ProjectID AND PPL.ProductLineID = PJS.ProductLineID'
      #9#9'INNER JOIN '
      
        #9#9#9'(SELECT AJ.JobID, ST.TileStage, ST.TileStageDate, AJ.Delivery' +
        'Install_Complete, AJ.InstallStart_Date, AJ.InstallInspected_Comp' +
        'lete, AJ.Materials_Received_Date'
      #9' '#9#9' FROM Tile_Jobs AJ'
      #9#9#9#9'INNER JOIN vTileStage ST ON ST.ID = AJ.ID'
      #9#9') AJ on AJ.JobID = PJS.JobID'
      
        #9'WHERE PJS.ProductLineID = 5 AND PJS.JobID =  @JOBID AND PJS.Pro' +
        'jectID = @PROJECTID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9'PJS.JobID'
      #9#9',PJS.ProjectID'
      #9#9',PJS.ProductLineID'
      
        #9#9',CAST(PJS.JobID AS VARCHAR(10))+CAST(PJS.ProjectID AS VARCHAR(' +
        '10))+CAST(PJS.ProductLineID AS VARCHAR(10)) AS KeyField'
      ''
      #9#9',PPL.MaterialReceived'
      #9#9',PJS.MaterialReceivedDate'
      #9#9',PJS.MaterialReceivedAdj'
      #9#9',AJ.Materials_Received_Date AS MaterialReceivedActual'
      ''
      #9#9',PPL.MaterialDelivery'
      #9#9',PJS.MaterialDeliveryDate'
      #9#9',PJS.MaterialDeliveryAdj'
      #9#9',AJ.DeliveryInstall_Complete AS MaterialDeliveryActual'
      ''
      #9#9',PPL.InstallStart'
      #9#9',PJS.InstallStartDate'
      #9#9',PJS.InstallStartAdj'
      #9#9',AJ.InstallStart_Date AS InstallStartActual'
      ''
      #9#9',PPL.InstallComplete'
      #9#9',PJS.InstallCompleteDate'
      #9#9',PJS.InstallCompleteAdj'
      #9#9',AJ.InstallInspected_Complete AS InstallCompleteActual '
      ''
      #9#9',PL.ProductLine'
      #9#9',AJ.WoodStage AS Stage'
      #9#9',AJ.WoodStageDate AS StageDate'
      #9#9',PL.SortOrder'
      #9'FROM ProductJobSchedule PJS'
      #9#9'INNER JOIN ProductLine PL ON PL.ID = PJS.ProductLineID'
      
        #9#9'INNER JOIN ProductProjectProductLines PPL ON PPL.ProjectID = P' +
        'JS.ProjectID AND PPL.ProductLineID = PJS.ProductLineID'
      #9#9'INNER JOIN '
      
        #9#9#9'(SELECT AJ.JobID, ST.WoodStage, ST.WoodStageDate, AJ.Delivery' +
        'Install_Complete, AJ.InstallStart_Date, AJ.InstallInspected_Comp' +
        'lete, AJ.Materials_Received_Date'
      #9' '#9#9' FROM Wood_Jobs AJ'
      #9#9#9#9'INNER JOIN vWoodStage ST ON ST.ID = AJ.ID'
      #9#9') AJ on AJ.JobID = PJS.JobID'
      
        #9'WHERE PJS.ProductLineID = 6 AND PJS.JobID =  @JOBID AND PJS.Pro' +
        'jectID = @PROJECTID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9'PJS.JobID'
      #9#9',PJS.ProjectID'
      #9#9',PJS.ProductLineID'
      
        #9#9',CAST(PJS.JobID AS VARCHAR(10))+CAST(PJS.ProjectID AS VARCHAR(' +
        '10))+CAST(PJS.ProductLineID AS VARCHAR(10)) AS KeyField'
      ''
      #9#9',PPL.MaterialReceived'
      #9#9',PJS.MaterialReceivedDate'
      #9#9',PJS.MaterialReceivedAdj'
      #9#9',AJ.Materials_Received_Date AS MaterialReceivedActual'
      ''
      #9#9',PPL.MaterialDelivery'
      #9#9',PJS.MaterialDeliveryDate'
      #9#9',PJS.MaterialDeliveryAdj'
      #9#9',AJ.DeliveryInstall_Complete AS MaterialDeliveryActual'
      ''
      #9#9',PPL.InstallStart'
      #9#9',PJS.InstallStartDate'
      #9#9',PJS.InstallStartAdj'
      #9#9',AJ.InstallStart_Date AS InstallStartActual'
      ''
      #9#9',PPL.InstallComplete'
      #9#9',PJS.InstallCompleteDate'
      #9#9',PJS.InstallCompleteAdj'
      #9#9',AJ.InstallInspected_Complete AS InstallCompleteActual '
      ''
      #9#9',PL.ProductLine'
      #9#9',AJ.CarpetStage AS Stage'
      #9#9',AJ.CarpetStageDate AS StageDate'
      #9#9',PL.SortOrder'
      #9'FROM ProductJobSchedule PJS'
      #9#9'INNER JOIN ProductLine PL ON PL.ID = PJS.ProductLineID'
      
        #9#9'INNER JOIN ProductProjectProductLines PPL ON PPL.ProjectID = P' +
        'JS.ProjectID AND PPL.ProductLineID = PJS.ProductLineID'
      #9#9'INNER JOIN '
      
        #9#9#9'(SELECT AJ.JobID, ST.CarpetStage, ST.CarpetStageDate, AJ.Deli' +
        'veryInstall_Complete, AJ.InstallStart_Date, AJ.InstallInspected_' +
        'Complete, AJ.Materials_Received_Date'
      #9' '#9#9' FROM Carpet_Jobs AJ'
      #9#9#9#9'INNER JOIN vCarpetStage ST ON ST.ID = AJ.ID'
      #9#9') AJ on AJ.JobID = PJS.JobID'
      
        #9'WHERE PJS.ProductLineID = 7 AND PJS.JobID =  @JOBID AND PJS.Pro' +
        'jectID = @PROJECTID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9'PJS.JobID'
      #9#9',PJS.ProjectID'
      #9#9',PJS.ProductLineID'
      
        #9#9',CAST(PJS.JobID AS VARCHAR(10))+CAST(PJS.ProjectID AS VARCHAR(' +
        '10))+CAST(PJS.ProductLineID AS VARCHAR(10)) AS KeyField'
      #9#9',PPL.MaterialReceived'
      #9#9',PJS.MaterialReceivedDate'
      #9#9',PJS.MaterialReceivedAdj'
      #9#9',AJ.Materials_Received_Date AS MaterialReceivedActual'
      ''
      #9#9',PPL.MaterialDelivery'
      #9#9',PJS.MaterialDeliveryDate'
      #9#9',PJS.MaterialDeliveryAdj'
      #9#9',AJ.DeliveryInstall_Complete AS MaterialDeliveryActual'
      ''
      #9#9',PPL.InstallStart'
      #9#9',PJS.InstallStartDate'
      #9#9',PJS.InstallStartAdj'
      #9#9',AJ.InstallStart_Date AS InstallStartActual'
      ''
      #9#9',PPL.InstallComplete'
      #9#9',PJS.InstallCompleteDate'
      #9#9',PJS.InstallCompleteAdj'
      #9#9',AJ.InstallInspected_Complete AS InstallCompleteActual '
      ''
      #9#9',PL.ProductLine'
      #9#9',AJ.CounterTopStage AS Stage'
      #9#9',AJ.CounterTopStageDate AS StageDate'
      #9#9',PL.SortOrder'
      #9'FROM ProductJobSchedule PJS'
      #9#9'INNER JOIN ProductLine PL ON PL.ID = PJS.ProductLineID'
      
        #9#9'INNER JOIN ProductProjectProductLines PPL ON PPL.ProjectID = P' +
        'JS.ProjectID AND PPL.ProductLineID = PJS.ProductLineID'
      #9#9'INNER JOIN '
      
        #9#9#9'(SELECT AJ.JobID, ST.CounterTopStage, ST.CounterTopStageDate,' +
        ' AJ.DeliveryInstall_Complete, AJ.InstallStart_Date, AJ.InstallIn' +
        'spected_Complete, AJ.Materials_Received_Date'
      #9' '#9#9' FROM CounterTop_Jobs AJ'
      #9#9#9#9'INNER JOIN vCounterTopStage ST ON ST.ID = AJ.ID'
      #9#9') AJ on AJ.JobID = PJS.JobID'
      
        #9'WHERE PJS.ProductLineID = 3 AND PJS.JobID =  @JOBID AND PJS.Pro' +
        'jectID = @PROJECTID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9'PJS.JobID'
      #9#9',PJS.ProjectID'
      #9#9',PJS.ProductLineID'
      
        #9#9',CAST(PJS.JobID AS VARCHAR(10))+CAST(PJS.ProjectID AS VARCHAR(' +
        '10))+CAST(PJS.ProductLineID AS VARCHAR(10)) AS KeyField'
      #9#9',PPL.MaterialReceived'
      #9#9',PJS.MaterialReceivedDate'
      #9#9',PJS.MaterialReceivedAdj'
      #9#9',AJ.Materials_Received_Date AS MaterialReceivedActual'
      ''
      #9#9',PPL.MaterialDelivery'
      #9#9',PJS.MaterialDeliveryDate'
      #9#9',PJS.MaterialDeliveryAdj'
      #9#9',AJ.DeliveryInstall_Complete AS MaterialDeliveryActual'
      ''
      #9#9',PPL.InstallStart'
      #9#9',PJS.InstallStartDate'
      #9#9',PJS.InstallStartAdj'
      #9#9',AJ.InstallStart_Date AS InstallStartActual'
      ''
      #9#9',PPL.InstallComplete'
      #9#9',PJS.InstallCompleteDate'
      #9#9',PJS.InstallCompleteAdj'
      #9#9',AJ.InstallInspected_Complete AS InstallCompleteActual '
      ''
      #9#9',PL.ProductLine'
      #9#9',AJ.ApplianceStage AS Stage'
      #9#9',AJ.ApplianceStageDate AS StageDate'
      #9#9',PL.SortOrder'
      #9'FROM ProductJobSchedule PJS'
      #9#9'INNER JOIN ProductLine PL ON PL.ID = PJS.ProductLineID'
      
        #9#9'INNER JOIN ProductProjectProductLines PPL ON PPL.ProjectID = P' +
        'JS.ProjectID AND PPL.ProductLineID = PJS.ProductLineID'
      #9#9'INNER JOIN '
      
        #9#9#9'(SELECT AJ.JobID, ST.ApplianceStage, St.ApplianceStageDate, A' +
        'J.DeliveryInstall_Complete, AJ.InstallStart_Date, AJ.InstallInsp' +
        'ected_Complete, AJ.Materials_Received_Date'
      #9' '#9#9' FROM Appliance_Jobs AJ'
      #9#9#9#9'INNER JOIN vApplianceStage ST ON ST.ID = AJ.ID'
      #9#9') AJ on AJ.JobID = PJS.JobID'
      
        #9'WHERE PJS.ProductLineID = 2 AND PJS.JobID =  @JOBID AND PJS.Pro' +
        'jectID = @PROJECTID'
      #9'UNION ALL'
      #9'SELECT '
      #9#9'PJS.JobID'
      #9#9',PJS.ProjectID'
      #9#9',PJS.ProductLineID'
      
        #9#9',CAST(PJS.JobID AS VARCHAR(10))+CAST(PJS.ProjectID AS VARCHAR(' +
        '10))+CAST(PJS.ProductLineID AS VARCHAR(10)) AS KeyField'
      #9#9',PPL.MaterialReceived'
      #9#9',PJS.MaterialReceivedDate'
      #9#9',PJS.MaterialReceivedAdj'
      #9#9',AJ.Materials_Received_Date AS MaterialReceivedActual'
      ''
      #9#9',PPL.MaterialDelivery'
      #9#9',PJS.MaterialDeliveryDate'
      #9#9',PJS.MaterialDeliveryAdj'
      #9#9',AJ.DeliveryInstall_Complete AS MaterialDeliveryActual'
      ''
      #9#9',PPL.InstallStart'
      #9#9',PJS.InstallStartDate'
      #9#9',PJS.InstallStartAdj'
      #9#9',AJ.InstallStart_Date AS InstallStartActual'
      ''
      #9#9',PPL.InstallComplete'
      #9#9',PJS.InstallCompleteDate'
      #9#9',PJS.InstallCompleteAdj'
      #9#9',AJ.InstallInspected_Complete AS InstallCompleteActual '
      ''
      #9#9',PL.ProductLine'
      #9#9',AJ.WindowStage AS Stage'
      #9#9',AJ.WindowStageDate AS StageDate'
      #9#9',PL.SortOrder'
      #9'FROM ProductJobSchedule PJS'
      #9#9'INNER JOIN ProductLine PL ON PL.ID = PJS.ProductLineID'
      
        #9#9'INNER JOIN ProductProjectProductLines PPL ON PPL.ProjectID = P' +
        'JS.ProjectID AND PPL.ProductLineID = PJS.ProductLineID'
      #9#9'INNER JOIN '
      
        #9#9#9'(SELECT AJ.JobID, ST.WindowStage, St.WindowStageDate, AJ.Deli' +
        'veryInstall_Complete, AJ.InstallStart_Date, AJ.InstallInspected_' +
        'Complete, AJ.Materials_Received_Date'
      #9' '#9#9' FROM Window_Jobs AJ'
      #9#9#9#9'INNER JOIN vWindowStage ST ON ST.ID = AJ.ID'
      #9#9') AJ on AJ.JobID = PJS.JobID'
      
        #9'WHERE PJS.ProductLineID = 8 AND PJS.JobID =  @JOBID AND PJS.Pro' +
        'jectID = @PROJECTID'
      #9') JS'
      
        #9'LEFT OUTER JOIN vJobScheduleDates JSD ON JSD.JobID = JS.JobID A' +
        'ND JSD.ProductLineID = JS.ProductLineID'
      'ORDER BY SortOrder')
    Left = 200
    Top = 329
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datJobInfo: TFDQuery
    AfterPost = datJobInfoAfterPost
    Connection = dmOperations.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Sales_Initial'
      #9',JD.Job_Name'
      #9',JD.Buyer'
      #9',JD.Owner'
      #9',JD.ProjectID'
      #9',CTL.Street_Num'
      #9',CTL.Street_Name'
      #9',CTL.SuitePOBox'
      #9',JD.Job_Location'
      #9',CTL.State'
      #9',CTL.Zip'
      #9',JD.ContractorID'
      #9',JD.pd_Plan'
      #9',C.Name AS ContractorName'
      #9',JD.JobStatus'
      #9',JD.Committed_Delivery_Date'
      #9',JD.Customer_Expected_Delivery'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPa' +
        'rt'
      #9',PP.ProjectName'
      'FROM PCJobData JD'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      'WHERE JD.ID = :JobID')
    Left = 606
    Top = 81
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 402563
      end>
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 642
    Top = 81
  end
  object alDB: TActionList
    Images = dmOperations.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 328
    Top = 8
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object updJobSchedule: TFDCommand
    Connection = dmOperations.conMPCS
    CommandText.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @PRODUCTLINEID INT = :ProductLineID'
      'DECLARE @MATERIALDATE DATETIME = :MaterialDate'
      'DECLARE @RECEIVEDDATE DATETIME = :ReceivedDate'
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @COMPLETEDATE DATETIME = :CompleteDate'
      'DECLARE @MATERIALADJ INT = :MaterialAdj'
      'DECLARE @RECEIVEDADJ INT = :ReceivedAdj'
      'DECLARE @STARTADJ INT = :StartAdj'
      'DECLARE @COMPLETEADJ INT = :CompleteAdj'
      ''
      'DECLARE @FOUND INT'
      ''
      
        'SET @FOUND = (SELECT COUNT(*) FROM ProductJobSchedule WHERE JobI' +
        'D = @JOBID AND ProjectID = @PROJECTID AND ProductLineID = @PRODU' +
        'CTLINEID)'
      ''
      'IF @FOUND > 0'
      'BEGIN'
      #9'UPDATE ProductJobSchedule SET'
      ''
      '      MaterialReceivedDate = @RECEIVEDDATE'
      '      ,MaterialReceivedAdj = @RECEIVEDADJ'
      '      ,MaterialDeliveryDate = @MATERIALDATE'
      '      ,MaterialDeliveryAdj = @MATERIALADJ'
      '      ,InstallStartDate = @STARTDATE'
      '      ,InstallStartAdj = @STARTADJ'
      '      ,InstallCompleteDate = @COMPLETEDATE'
      '      ,InstallCompleteAdj = @COMPLETEADJ'
      
        #9'WHERE JobID = @JOBID AND ProjectID = @PROJECTID AND ProductLine' +
        'ID = @PRODUCTLINEID'
      'END'
      'ELSE'
      'BEGIN'
      #9'INSERT INTO ProductJobSchedule VALUES ('
      #9#9'@JOBID'
      #9#9',@PROJECTID'
      #9#9',@PRODUCTLINEID'
      #9#9',@RECEIVEDDATE'
      #9#9',@RECEIVEDADJ'
      #9#9',@MATERIALDATE'
      #9#9',@MATERIALADJ'
      #9#9',@STARTDATE'
      #9#9',@STARTADJ'
      #9#9',@COMPLETEDATE'
      #9#9',@COMPLETEADJ)'
      'END')
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRODUCTLINEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MATERIALDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RECEIVEDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COMPLETEDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MATERIALADJ'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RECEIVEDADJ'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'STARTADJ'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COMPLETEADJ'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 776
    Top = 80
  end
  object datDelivery: TFDQuery
    OnNewRecord = datDeliveryNewRecord
    Connection = dmOperations.conMPCS
    SQL.Strings = (
      'SELECT JobID'
      #9',ProjectID'
      #9',DeliveryNotes'
      'FROM ProductJobDelivery'
      'WHERE JobID = :JobID'
      #9'AND ProjectID = :ProjectID')
    Left = 888
    Top = 105
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsDelivery: TDataSource
    DataSet = datDelivery
    Left = 920
    Top = 105
  end
  object cxHintStyleController1: TcxHintStyleController
    HintStyleClassName = 'TcxHintStyle'
    HintStyle.CaptionFont.Charset = DEFAULT_CHARSET
    HintStyle.CaptionFont.Color = clWindowText
    HintStyle.CaptionFont.Height = -11
    HintStyle.CaptionFont.Name = 'Tahoma'
    HintStyle.CaptionFont.Style = []
    HintStyle.Font.Charset = DEFAULT_CHARSET
    HintStyle.Font.Color = clWindowText
    HintStyle.Font.Height = -11
    HintStyle.Font.Name = 'Tahoma'
    HintStyle.Font.Style = []
    Left = 344
    Top = 385
  end
  object qryProjects: TFDQuery
    Connection = dmOperations.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM ProductProjects'
      'ORDER BY ProjectName')
    Left = 104
    Top = 329
  end
  object dsProjects: TDataSource
    DataSet = qryProjects
    Left = 104
    Top = 385
  end
  object cmdChangeProject: TFDCommand
    Connection = dmOperations.conMPCS
    CommandText.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @PROJECTID INT = :ProjectID'
      ''
      
        'DELETE FROM ProductJobSchedule WHERE JobID = @JOBID AND ProjectI' +
        'D <> @PROJECTID'
      ''
      'EXEC spUpdateProductJobSchedulebyJobID @JOBID'
      '')
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 344
    Top = 329
  end
  object cxImageList1: TcxImageList
    SourceDPI = 96
    Height = 64
    Width = 64
    FormatVersion = 1
    DesignInfo = 590184
    ImageInfo = <
      item
        Image.Data = {
          36400000424D3640000000000000360000002800000040000000400000000100
          2000000000000040000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0001000000020000000400000005000000050000000500000005000000050000
          0005000000060000000600000006000000060000000600000006000000060000
          0006000000060000000600000006000000060000000600000006000000070000
          0007000000070000000600000005000000030000000100000001000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000010000
          0003000000090000000F00000013000000140000001400000014000000150000
          0015000000150000001600000016000000160000001600000017000000170000
          0017000000180000001800000018000000180000001900000019000000190000
          001A0000001A00000019000000140000000D0000000500000001000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000020000
          00092F211D57956B5DEAA47565FFA47565FFA37463FFA17363FFA17262FFA071
          62FFA17161FFA07161FFA07060FF9F7060FF9E6F60FF9E6E5FFF9E6E5EFF9D6D
          5EFF9D6D5EFF9C6C5DFF9C6C5CFF9C6C5CFF9B6B5CFF9C6B5BFF9B6A5BFF9B6A
          5BFF9B695BFF9A695AFF8C5F52EB2B1D195E0000000C00000003000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000030000
          000D9F7464F6DCC4B0FFE1CCB8FFE1CCB8FFE1CCB7FFE1CCB8FFE1C9B7FFE1CC
          B7FFDEC9B4FFE1C9B7FFDEC9B4FFDEC9B4FFDEC9B4FFDDC7B1FFDDC7B1FFDEC9
          B4FFDEC8B4FFDDC7B1FFDDC7B1FFDDC7B1FFDDC7B1FFDDC7B1FFDDC7B1FFDDC7
          B1FFDDC7B1FFDDC7B1FFD7BEA9FF946556F70000001400000005000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000040000
          0010AA7B6CFFCCA390FFCA9E8BFFC99E8CFFC99D8AFFC99C8AFFC89B89FFC79B
          88FFC69887FFC69787FFC59785FFC49684FFC49683FFC49482FFC49382FFC393
          80FFC29280FFC1917EFFC1907DFFC08E7CFFC08E7BFFBF8C7AFFBE8C7AFFBE8B
          79FFBD8B79FFBD8A76FFC08F7CFF9D6C5CFF0000001800000006000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000040000
          0010B08272FFEFE3D8FFFCFDF5FFFCFDF5FFFCFDF5FFFCFCF4FFFCFCF4FFFBFC
          F3FFFCFBF3FFFBFBF3FFFBFAF2FFFAFAF1FFFAF9F1FFFBF9F1FFFAF9F0FFF9F8
          EFFFF9F8EFFFF9F7EEFFF9F6EEFFF8F6EDFFF8F5ECFFF7F5ECFFF7F4EBFFF8F3
          EBFFF8F3EAFFF6F2EAFFE6D4C9FFA37262FF0000001800000006000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000040000
          000FB18474FFF6F0E9FFF1E7DFFFF2E7DFFFF1E7DEFFF1E7DEFFF1E7DEFFF1E6
          DDFFF1E6DEFFF0E6DEFFF0E6DDFFF1E6DDFFF0E6DDFFF0E6DCFFF0E6DCFFF0E6
          DCFFF0E6DBFFEFE6DBFFF0E5DBFFF0E6DBFFF0E5DAFFF0E5DAFFEFE5DAFFEFE4
          DAFFEFE5DAFFEFE3D9FFF2E8E0FFA47363FF0000001700000006000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000040000
          000EB28575FFF6EFE9FFF4ECE5FFF5ECE4FFF4EBE4FFF5EBE3FFF4EBE3FFF4EB
          E3FFF4EBE2FFF4EBE2FFF4EAE1FFF3EAE2FFF4EAE2FFF4EAE1FFF3EAE1FFF3EA
          E0FFF4EAE0FFF3EAE0FFF3EAE0FFF2EADFFFF3E9DFFFF3E9DFFFF3E9DFFFF2E9
          DFFFF3E9DEFFF2E8DEFFF2E8DFFFA57463FF0000001700000006000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000030000
          000EB38676FFF8F2ECFFF6EEE7FFF6EFE7FFF6EEE6FFF6EEE6FFF6EEE6FFF5EE
          E6FFF5EEE5FFF5EEE5FFF5EDE4FFF5EDE4FFF5ECE4FFF4EDE3FFF5ECE3FFF4EC
          E3FFF5ECE3FFF4EBE2FFF4EBE3FFF4ECE2FFF4EBE2FFF4EBE1FFF4EBE1FFF4EA
          E1FFF4EAE1FFF3E9E0FFF4EBE2FFA67565FF0000001600000006000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000030000
          000DB58878FFF9F4EEFFF7EFE8FFF6F0E8FFC19B8BFFC09A8AFFF1E6DEFFC099
          89FFBF9788FFF1E5DDFFBF9687FFBE9585FFF0E4DCFFBC9584FFBC9483FFEFE3
          DAFFBB9182FFBA9182FFEFE3D9FF5867DBFF5865DAFFE5DEE2FF5664DAFF5664
          DAFFF4EAE1FFF4EAE2FFF5EDE4FFA67566FF0000001500000005000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000030000
          000CB68A7AFFFAF5EFFFF7F0E9FFF7F1E9FFC39E8DFFC29C8CFFF1E7DFFFC09B
          8AFFC09A8AFFF1E6DEFFBF9889FFBF9988FFF1E5DDFFBE9587FFBE9585FFF0E5
          DCFFBB9584FFBB9482FFEFE4DBFF5A69DCFF5A69DCFFE5DFE2FF5967DBFF5866
          DAFFF4EBE3FFF4ECE2FFF5EDE5FFA87767FF0000001400000005000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000030000
          000CB88C7CFFF9F5F0FFF8F1EAFFF7F0EAFFF2E8E1FFF2E9E0FFF6EFE8FFF2EB
          E4FFEFE8E1FFEEE7E0FFEEE7DFFFEDE5DEFFECE6DEFFECE6DEFFEFE7E1FFF3EC
          E4FFF0E4DCFFF0E4DCFFEFE4DBFFE7E0E3FFE6E0E4FFE6DFE3FFE5DFE2FFE5DF
          E3FFF5ECE3FFF5ECE3FFF6EEE6FFA87869FF0000001400000005000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000030000
          000BB88E7EFFFAF6F1FFF7F2EBFFF8F1EBFFC6A192FFC5A091FFF3EDE6FFC6A1
          92FFC5A091FFF3EDE6FFC6A192FFC5A091FFF3EDE6FFBF9789FFBF9788FFEFE8
          E1FFBF9789FFBF9788FFF1E5DDFF6070DFFF5F6FDFFFE7E0E4FF5E6DDEFF5D6C
          DDFFF5EDE4FFF5ECE4FFF6EEE6FFA97969FF0000001300000005000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000030000
          000ABA8F80FFFAF7F2FFF8F2ECFFF8F3ECFFC7A495FFC7A393FFF3EDE6FFC7A4
          95FFC7A393FFF3EDE6FFC7A495FFC7A393FFF3EDE6FFC09A8BFFC09A8AFFECE6
          DFFFC09A8BFFC09A8AFFF1E6DEFF6273E0FF6173E0FFE7E1E6FF6071DFFF6070
          DEFFF5EDE5FFF5EDE5FFF6EFE8FFAA7A6BFF0000001200000005000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000020000
          000ABB9181FFFAF7F2FFF8F3EDFFF8F3EDFFF4EBE4FFF3EBE4FFF3EDE7FFF4EB
          E4FFF3EBE4FFF3EDE7FFF4EBE4FFF3EBE4FFF3EDE7FFF1E7E0FFF1E7DFFFEDE7
          E0FFF1E7E0FFF1E7DFFFF1E8DFFFE7E4E7FFE8E3E6FFE7E3E6FFE7E2E6FFE7E2
          E6FFF6EEE6FFF5EEE6FFF7F0E8FFAC7D6CFF0000001200000004000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000020000
          0009BD9282FFFBF8F4FFF9F4EEFFF9F4EEFFC9A89AFFC9A899FFF5EFE9FFC9A8
          9AFFC9A899FFF5EFE9FFC9A89AFFC9A899FFF5EFE9FFC49F8EFFC39E8EFFEEE8
          E1FFC49F8EFFC39E8EFFF2E8DFFF687AE3FF6879E3FFE8E4E8FF6678E1FF6577
          E1FFF6EEE7FFF6EFE7FFF7F1E9FFAD7E6EFF0000001100000004000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000020000
          0008BE9484FFFBF8F4FFF9F5F0FFFAF5EFFFCBAA9BFFCAAA9BFFF5F0EAFFCBAA
          9BFFCAAA9BFFF5F0EAFFCBAA9BFFCAAA9BFFF5F0EAFFC5A091FFC4A090FFEFE9
          E4FFC5A091FFC4A090FFF2E8E1FF6B7EE4FF6B7EE4FFE8E5E9FF697BE3FF687A
          E2FFF6EFE8FFF6EFE8FFF7F1EAFFAE7F6FFF0000001000000004000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000020000
          0008BF9685FFFCF8F5FFFAF5F1FFFAF5F0FFF6EEE8FFF6EEE7FFF6F1ECFFF6EE
          E8FFF6EEE7FFF6F1ECFFF6EEE8FFF6EEE7FFF6F1ECFFF3EAE2FFF3E9E2FFF1EB
          E6FFF3EAE2FFF3E9E2FFF3E9E2FFEAE5EAFFEAE5EAFFEAE5EAFFE9E5E9FFE9E5
          E9FFF7F0E9FFF7F0E8FFF8F1EBFFAF8170FF0000000F00000004000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000020000
          0007C09888FFFCFAF6FFFAF7F2FFFAF6F1FFCEAFA0FFCEAEA0FFF8F3EEFFCEAF
          A0FFCEAEA0FFF8F3EEFFCEAFA0FFCEAEA0FFF8F3EEFFC9A596FFC7A595FFF2ED
          E7FFC9A596FFC7A595FFF3EAE3FF7085E7FF6F84E6FFEAE6EBFF6E82E6FF6D81
          E5FFF7F0EAFFF7F0E9FFF8F3ECFFB08272FF0000000F00000004000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000020000
          0006C19989FFFCFAF7FFFAF7F2FFFAF6F2FFD0B1A3FFD0B1A1FFF9F5F0FFD0B1
          A3FFD0B1A1FFF9F5F0FFD0B1A3FFD0B1A1FFF9F5F0FFCAA89AFFC9A699FFF6F1
          EBFFCAA89AFFC9A699FFF3EBE5FF7388E8FF7287E7FFEBE8EBFF7185E7FF7184
          E6FFF8F2EBFFF7F1EBFFF8F3EEFFB18474FF0000000E00000004000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000010000
          0006C39B8AFFFCFAF8FFFBF8F3FFFBF8F3FFFBF7F3FFFAF7F2FFFBF6F2FFFAF5
          F1FFF8F4EFFFF8F4EFFFF7F3EEFFF7F3EDFFF6F2ECFFF5F1EBFFF7F2EDFFF8F3
          EEFFFAF4EFFFF9F4EEFFF9F4EEFFF9F4EEFFF8F3EDFFF8F3EDFFF8F3ECFFF8F2
          ECFFF8F2ECFFF8F2ECFFF9F4EEFFB28576FF0000000D00000003000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000010000
          0005C39C8CFFFCFAF9FFFBF8F4FFFBF8F4FFFBF8F4FFFBF8F4FFFBF7F4FFFAF7
          F3FFFAF7F2FFFBF7F2FFFAF6F2FFFAF6F1FFFAF6F1FFFAF5F1FFFAF5F0FFFAF5
          F0FFFAF5F0FFFAF5EFFFF9F5EFFFF9F4EEFFF9F4EFFFF9F4EEFFF9F4EEFFF9F3
          EDFFF8F3EDFFF8F3EDFFF9F4EFFFB48778FF0000000D00000003000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000010000
          0005C49D8DFFFDFCFBFFFDFBF8FFFDFBF8FFFCFAF8FFFDFAF7FFFDFBF7FFFDF9
          F7FFFCFAF7FFFCFAF6FFFBF9F6FFFCF9F6FFFCF8F5FFFBF9F5FFFCF9F5FFFBF8
          F5FFFBF8F5FFFBF8F4FFFBF8F5FFFBF8F4FFFBF8F3FFFBF8F3FFFBF7F3FFFBF7
          F2FFFBF6F2FFFBF6F2FFFBF8F4FFB58979FF0000000C00000003000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000010000
          0004444BBBFF9EADF0FF6B81E6FF6B80E6FF6A7FE5FF687CE4FF677BE4FF677A
          E3FF6578E2FF6476E2FF6375E1FF6274E1FF6172E0FF6070DFFF5E6FDFFF5D6D
          DEFF5C6BDEFF5B69DDFF5968DCFF5967DBFF5765DAFF5663DAFF5561DAFF5460
          D8FF525FD8FF515DD7FF6872DEFF3336A9FF0000000B00000003000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000010000
          0004474EBDFFA0AFF1FF6D83E8FF6C82E7FF6B80E6FF8093EAFF8799EBFF7E91
          E9FF677AE4FF6679E3FF6577E3FF6376E1FF6274E1FF6173E0FF6171E0FF5F6F
          DFFF5E6EDEFF5D6CDDFF5B6BDDFF5B69DCFF717DE1FF7783E4FF6E7BE1FF5563
          D9FF5460D9FF5360D8FF6B76DFFF3639ACFF0000000B00000003000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000010000
          00034951C0FFA0B2F2FF6F85E8FF6E84E7FF5F73D7FF3E3D7BFF29234EFF2B2B
          61FF596DD1FF677BE4FF667AE4FF6578E2FF6476E2FF6375E2FF6273E1FF6172
          E0FF6070DFFF5E6FDEFF5E6DDEFF505ECFFF3C3879FF29234EFF28275EFF4B57
          C8FF5663DAFF5562D9FF6D78E0FF383CAEFF0000000A00000003000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000010000
          00034C54C3FFA3B4F2FF778DEAFF7086E8FF5B6FD3FF5D558CFFB7A194FF3F37
          6CFF5667CCFF697DE5FF687CE4FF677AE4FF6679E3FF6478E3FF6375E1FF6274
          E1FF6273E0FF6071DFFF5F6FDFFF4C5BC9FF5D558CFFB7A194FF3F376CFF4753
          C1FF5866DBFF5663DAFF6F7BE1FF3A3FB0FF0000000900000002000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00024B53B6ED8E9DE7FFA4B5F2FFA3B3F2FF8D9DE1FF645B91FFAA9284FF473F
          74FF8795D9FF9DADF0FF9CACF0FF9BAAEFFF9BA9EEFF9AA7EEFF98A6EEFF97A5
          EDFF96A4EDFF94A2ECFF93A1ECFF7D8AD9FF645B91FFAA9284FF473F74FF7681
          D2FF8C97E9FF8C97E8FF7680DBFF3C3FA5EE0000000600000002000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0001141631413F479ECA4F58C7FF4F58C7FF4048B4FF6A6399FFFFFEF3FF5048
          7FFF3D44ADFF4B54C2FF4A52C2FF4A52C1FF4951C0FF4950C0FF484FBFFF474F
          BEFF464EBEFF464DBDFF464CBCFF383DA9FF6A6399FFFFFEF3FF50487FFF3539
          A3FF4248B8FF4147B7FF32368FCC10112D450000000400000001000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000001000000010000000200000002000000088A7368FFDACEC5FF735A
          50FF0000000D0000000300000003000000040000000400000004000000040000
          00040000000500000005000000050000000B8A7368FFDACEC5FF735A50FF0000
          0010000000060000000600000005000000030000000100000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000026C5B54C090796FFF6655
          4EC2000000060000000100000001000000010000000100000001000000010000
          0001000000010000000100000001000000036C5B54C090796FFF66554EC20000
          0006000000010000000100000001000000010000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000002000000030000
          0003000000010000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000200000003000000030000
          0001000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
        FileName = 'Images\Scheduling\Calendar_32x32.png'
        Keywords = 'Scheduling;Calendar'
      end>
  end
  object PopupMenu1: TPopupMenu
    Left = 856
    Top = 16
    object UpdateJobSchedule1: TMenuItem
      Caption = 'Update Job Schedule'
      OnClick = UpdateJobSchedule1Click
    end
  end
end
