inherited frmProductionJobsDataEntry: TfrmProductionJobsDataEntry
  Left = 2104
  Top = 53
  Caption = 'Create Production Jobs'
  Menu = MainMenu1
  Position = poOwnerFormCenter
  TextHeight = 13
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 658
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 1351
    object lbMode: TLabel
      Left = 103
      Top = 6
      Width = 342
      Height = 29
      Caption = 'Import New Production Lots'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -24
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 96
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmProductionJobsDataEntry.ButtonImageList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton2: TToolButton
        Left = 39
        Top = 0
        Action = acCancel
      end
    end
    object btnImport: TButton
      Left = 899
      Top = 10
      Width = 102
      Height = 25
      Caption = 'Import'
      Enabled = False
      TabOrder = 1
      OnClick = btnImportClick
    end
  end
  object pnlImport: TJvCaptionPanel [2]
    Left = 0
    Top = 273
    Width = 658
    Height = 66
    Align = alClient
    Buttons = []
    Caption = 'New Jobs'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 1351
    ExplicitHeight = 501
    object pcImport: TcxPageControl
      Left = 1
      Top = 24
      Width = 650
      Height = 35
      Align = alClient
      TabOrder = 0
      Properties.ActivePage = tsGrid
      Properties.CustomButtons.Buttons = <>
      ExplicitWidth = 1343
      ExplicitHeight = 470
      ClientRectBottom = 35
      ClientRectRight = 650
      ClientRectTop = 24
      object tsGrid: TcxTabSheet
        Caption = 'Create'
        ImageIndex = 0
        ExplicitWidth = 1343
        ExplicitHeight = 446
        object grd: TcxGrid
          Left = 0
          Top = 0
          Width = 650
          Height = 11
          Align = alClient
          TabOrder = 0
          ExplicitWidth = 1343
          ExplicitHeight = 446
          object tvCreateJobs: TcxGridDBTableView
            DataController.DataSource = dsJobData
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                FieldName = 'JobNum'
                Column = tvCreateJobsJobNum
              end
              item
                Format = '$,0;($,0)'
                Kind = skSum
                Column = tvCreateJobsSalesAmount
              end>
            OptionsBehavior.FocusCellOnTab = True
            OptionsBehavior.GoToNextCellOnEnter = True
            OptionsBehavior.FocusCellOnCycle = True
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsData.Deleting = False
            OptionsSelection.HideSelection = True
            OptionsSelection.InvertSelect = False
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.HeaderAutoHeight = True
            Styles.ContentOdd = dmProductionJobsDataEntry.styOddRow
            object tvCreateJobsJobName: TcxGridDBColumn
              Caption = 'Job Name'
              DataBinding.FieldName = 'Job_Name'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Width = 150
            end
            object tvCreateJobsJobNum: TcxGridDBColumn
              Caption = 'Job#'
              DataBinding.FieldName = 'JobNum'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              FooterAlignmentHorz = taCenter
              GroupSummaryAlignment = taCenter
              HeaderAlignmentHorz = taCenter
              Styles.OnGetContentStyle = tvCreateJobsJobNumStylesGetContentStyle
            end
            object tvCreateJobsBuildingNumber: TcxGridDBColumn
              Caption = 'BLD #'
              DataBinding.FieldName = 'BuildingNumber'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Styles.OnGetContentStyle = tvCreateJobsBuildingNumberStylesGetContentStyle
              Width = 45
            end
            object tvCreateJobsLot_Num: TcxGridDBColumn
              Caption = 'Lot#'
              DataBinding.FieldName = 'Lot_Num'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Styles.OnGetContentStyle = tvCreateJobsLot_NumStylesGetContentStyle
              Width = 45
            end
            object tvCreateJobsPlan: TcxGridDBColumn
              Caption = 'Plan'
              DataBinding.FieldName = 'pd_Plan'
              PropertiesClassName = 'TcxTextEditProperties'
              HeaderAlignmentHorz = taCenter
              Styles.OnGetContentStyle = tvCreateJobsPlanStylesGetContentStyle
              Width = 45
            end
            object tvCreateJobsElevation: TcxGridDBColumn
              Caption = 'Elev'
              DataBinding.FieldName = 'Elevation'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Styles.OnGetContentStyle = tvCreateJobsElevationStylesGetContentStyle
              Width = 45
            end
            object tvCreateJobsLayout: TcxGridDBColumn
              Caption = 'Arch. Layout'
              DataBinding.FieldName = 'Layout'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Styles.OnGetContentStyle = tvCreateJobsLayoutStylesGetContentStyle
              Width = 65
            end
            object tvCreateJobsRelease: TcxGridDBColumn
              Caption = 'Release'
              DataBinding.FieldName = 'pd_Release'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Styles.OnGetContentStyle = tvCreateJobsReleaseStylesGetContentStyle
              Width = 55
            end
            object tvCreateJobsStreet_Num: TcxGridDBColumn
              Caption = 'Street Number'
              DataBinding.FieldName = 'Street_Num'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Styles.OnGetContentStyle = tvCreateJobsStreet_NumStylesGetContentStyle
              Width = 67
            end
            object tvCreateJobsStreet_Name: TcxGridDBColumn
              Caption = 'Street Name'
              DataBinding.FieldName = 'Street_Name'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Styles.OnGetContentStyle = tvCreateJobsStreet_NameStylesGetContentStyle
              Width = 143
            end
            object tvCreateJobsLF_Size: TcxGridDBColumn
              Caption = 'LF Size'
              DataBinding.FieldName = 'LF_Size'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Styles.OnGetContentStyle = tvCreateJobsLF_SizeStylesGetContentStyle
              Width = 55
            end
            object tvCreateJobsSalesAmount: TcxGridDBColumn
              Caption = 'Sales Amount'
              DataBinding.FieldName = 'Sales_Amount'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DisplayFormat = '$,0;($,0)'
              FooterAlignmentHorz = taCenter
              HeaderAlignmentHorz = taCenter
              Styles.OnGetContentStyle = tvCreateJobsSalesAmountStylesGetContentStyle
              Width = 72
            end
            object tvCreateJobsFinalizedSalesAmount: TcxGridDBColumn
              Caption = 'Target Finalized Amount'
              DataBinding.FieldName = 'Target_Finalized_Amount'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              HeaderAlignmentHorz = taCenter
              Styles.OnGetContentStyle = tvCreateJobsFinalizedSalesAmountStylesGetContentStyle
              Width = 72
            end
            object tvCreateJobspd_ConstructionReleaseDate: TcxGridDBColumn
              Caption = 'Release Date'
              DataBinding.FieldName = 'pd_ConstructionReleaseDate'
              PropertiesClassName = 'TcxDateEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Styles.OnGetContentStyle = tvCreateJobspd_ConstructionReleaseDateStylesGetContentStyle
              Width = 70
            end
            object tvCreateJobspd_BuildSequence: TcxGridDBColumn
              Caption = 'Build Sequence'
              DataBinding.FieldName = 'pd_BuildSequence'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taCenter
              HeaderAlignmentHorz = taCenter
              Styles.OnGetContentStyle = tvCreateJobspd_BuildSequenceStylesGetContentStyle
              Width = 65
            end
            object tvCreateJobsExists: TcxGridDBColumn
              Caption = 'Job # Exists'
              DataBinding.FieldName = 'Exists'
              Visible = False
              HeaderAlignmentHorz = taCenter
            end
          end
          object lvCreateJobs: TcxGridLevel
            Caption = 'Create'
            GridView = tvCreateJobs
          end
        end
      end
      object tsImport: TcxTabSheet
        Caption = 'Import from Excel'
        ImageIndex = 1
        ExplicitWidth = 1343
        ExplicitHeight = 446
        object mDetails: TMemo
          Left = 0
          Top = 201
          Width = 650
          Height = 245
          Align = alClient
          Lines.Strings = (
            
              'Job#'#9'BLD'#9'Lot#'#9'Plan'#9'Elev'#9'Arch Layout'#9'Release'#9'Build Sequence'#9'Stree' +
              't Number'#9'Street Name'#9'LF Sold'#9'Sold Amount'#9'Finalized Amount'#9'Releas' +
              'e Date'#9'Build Sequence')
          TabOrder = 0
          WordWrap = False
          OnChange = mDetailsChange
          ExplicitWidth = 1343
        end
        object mHeader: TMemo
          Left = 0
          Top = 0
          Width = 650
          Height = 201
          Align = alTop
          Lines.Strings = (
            'mHeader')
          TabOrder = 1
          Visible = False
          ExplicitWidth = 1343
        end
      end
    end
  end
  object pcMode: TcxPageControl [3]
    Left = 0
    Top = 41
    Width = 658
    Height = 232
    Align = alTop
    TabOrder = 3
    Properties.ActivePage = tsInsert
    Properties.CustomButtons.Buttons = <>
    ExplicitWidth = 1351
    ClientRectBottom = 232
    ClientRectRight = 658
    ClientRectTop = 24
    object tsInsert: TcxTabSheet
      Caption = 'tsInsert'
      ImageIndex = 0
      ExplicitWidth = 1351
      object pnlInsert: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 658
        Height = 208
        Align = alClient
        Buttons = []
        Caption = 'Project Information'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        ExplicitWidth = 1351
        object Label2: TLabel
          Left = 22
          Top = 32
          Width = 52
          Height = 13
          Alignment = taRightJustify
          Caption = 'Contractor'
        end
        object Label6: TLabel
          Left = 289
          Top = 59
          Width = 60
          Height = 13
          Alignment = taRightJustify
          Caption = 'Job Location'
        end
        object Label7: TLabel
          Left = 637
          Top = 32
          Width = 28
          Height = 13
          Alignment = taRightJustify
          Caption = 'Buyer'
          FocusControl = edtBuyer
        end
        object Label8: TLabel
          Left = 633
          Top = 59
          Width = 32
          Height = 13
          Alignment = taRightJustify
          Caption = 'Owner'
          FocusControl = edtOwner
        end
        object Label9: TLabel
          Left = 614
          Top = 86
          Width = 51
          Height = 13
          Alignment = taRightJustify
          Caption = 'Sales Date'
          FocusControl = edtSalesDate
        end
        object Label11: TLabel
          Left = 13
          Top = 59
          Width = 61
          Height = 13
          Alignment = taRightJustify
          Caption = 'Project Type'
        end
        object Label16: TLabel
          Left = 323
          Top = 32
          Width = 26
          Height = 13
          Alignment = taRightJustify
          Caption = 'State'
          FocusControl = edtState
        end
        object Label17: TLabel
          Left = 428
          Top = 32
          Width = 14
          Height = 13
          Alignment = taRightJustify
          Caption = 'Zip'
          FocusControl = edtZip
        end
        object Label10: TLabel
          Left = 601
          Top = 113
          Width = 64
          Height = 13
          Alignment = taRightJustify
          Caption = 'PCT Designer'
          FocusControl = edtDesigner
        end
        object Label18: TLabel
          Left = 582
          Top = 140
          Width = 83
          Height = 13
          Alignment = taRightJustify
          Caption = 'PCT Project Man.'
          FocusControl = edtProjectManager
        end
        object Label4: TLabel
          Left = 10
          Top = 86
          Width = 64
          Height = 13
          Alignment = taRightJustify
          Caption = 'Project Name'
        end
        object Label19: TLabel
          Left = 612
          Top = 167
          Width = 52
          Height = 13
          Alignment = taRightJustify
          Caption = 'Sales Reps'
        end
        object Label20: TLabel
          Left = 321
          Top = 86
          Width = 29
          Height = 13
          Alignment = taRightJustify
          Caption = 'Install'
        end
        object Label5: TLabel
          Left = 26
          Top = 113
          Width = 48
          Height = 13
          Alignment = taRightJustify
          Caption = '# of Units'
        end
        object lblHasPCO: TLabel
          Left = 22
          Top = 140
          Width = 52
          Height = 13
          Alignment = taRightJustify
          Caption = 'PCO Exists'
        end
        object edtBuyer: TcxDBTextEdit
          Left = 671
          Top = 29
          DataBinding.DataField = 'Buyer'
          DataBinding.DataSource = dsJobData
          Properties.Alignment.Horz = taCenter
          TabOrder = 7
          Width = 165
        end
        object edtOwner: TcxDBTextEdit
          Left = 671
          Top = 56
          DataBinding.DataField = 'Owner'
          DataBinding.DataSource = dsJobData
          Properties.Alignment.Horz = taCenter
          TabOrder = 8
          Width = 165
        end
        object edtSalesDate: TcxDBDateEdit
          Left = 671
          Top = 83
          DataBinding.DataField = 'Approved_Sales'
          DataBinding.DataSource = dsJobData
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Style.Color = clWindow
          TabOrder = 9
          Width = 83
        end
        object edtState: TcxDBTextEdit
          Left = 356
          Top = 29
          DataBinding.DataField = 'State'
          DataBinding.DataSource = dsJobData
          Properties.Alignment.Horz = taCenter
          TabOrder = 3
          Width = 33
        end
        object edtZip: TcxDBTextEdit
          Left = 450
          Top = 29
          DataBinding.DataField = 'Zip'
          DataBinding.DataSource = dsJobData
          Properties.Alignment.Horz = taCenter
          TabOrder = 4
          Width = 71
        end
        object cbContractor: TcxDBLookupComboBox
          Left = 80
          Top = 29
          DataBinding.DataField = 'ContractorID'
          DataBinding.DataSource = dsJobData
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Name'
            end>
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsContractor
          Properties.OnChange = cbContractorPropertiesChange
          Style.Color = 11777023
          TabOrder = 0
          Width = 165
        end
        object edtDesigner: TcxDBTextEdit
          Left = 671
          Top = 110
          DataBinding.DataField = 'Pd_pctDES'
          DataBinding.DataSource = dsJobData
          Properties.Alignment.Horz = taCenter
          TabOrder = 10
          Width = 165
        end
        object edtProjectManager: TcxDBTextEdit
          Left = 671
          Top = 137
          DataBinding.DataField = 'Pd_pctPM'
          DataBinding.DataSource = dsJobData
          Properties.Alignment.Horz = taCenter
          TabOrder = 11
          Width = 165
        end
        object gbProductLines: TGroupBox
          Left = 872
          Top = 29
          Width = 169
          Height = 156
          Caption = 'Create Product Lines'
          TabOrder = 13
          object cbAppliances: TcxCheckBox
            Left = 24
            Top = 17
            AutoSize = False
            Caption = 'Appliances'
            ParentBackground = False
            ParentColor = False
            Style.Color = clMoneyGreen
            Style.TransparentBorder = False
            TabOrder = 0
            Height = 17
            Width = 125
          end
          object cbFlooring: TcxCheckBox
            Left = 24
            Top = 72
            AutoSize = False
            Caption = 'Floor'
            ParentBackground = False
            ParentColor = False
            Style.Color = 553319357
            Style.TransparentBorder = False
            TabOrder = 2
            Height = 17
            Width = 125
          end
          object cbDesign: TcxCheckBox
            Left = 24
            Top = 100
            AutoSize = False
            Caption = 'Design Services'
            ParentBackground = False
            ParentColor = False
            Style.Color = 12106214
            Style.TransparentBorder = False
            TabOrder = 3
            Height = 17
            Width = 125
          end
          object cbWindows: TcxCheckBox
            Left = 24
            Top = 128
            AutoSize = False
            Caption = 'Window Coverings'
            ParentBackground = False
            ParentColor = False
            Style.Color = 546815685
            Style.TransparentBorder = False
            TabOrder = 4
            Height = 22
            Width = 125
          end
          object cbSolidSurface: TcxCheckBox
            Left = 24
            Top = 44
            AutoSize = False
            Caption = 'Solid Surface'
            ParentBackground = False
            ParentColor = False
            Style.Color = clYellow
            Style.TransparentBorder = False
            TabOrder = 1
            Height = 17
            Width = 125
          end
        end
        object cbCity: TcxDBLookupComboBox
          Left = 356
          Top = 56
          DataBinding.DataField = 'Job_Location'
          DataBinding.DataSource = dsJobData
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'City'
          Properties.ListColumns = <
            item
              FieldName = 'City'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsCities
          Style.Color = clWindow
          TabOrder = 5
          Width = 165
        end
        object cbProjectID: TcxDBLookupComboBox
          Left = 80
          Top = 83
          DataBinding.DataField = 'ProjectID'
          DataBinding.DataSource = dsJobData
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'ProjectName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsProjects
          Properties.OnChange = cbProjectIDPropertiesChange
          Properties.OnCloseUp = cbProjectIDPropertiesCloseUp
          Style.Color = 11777023
          TabOrder = 1
          Width = 165
        end
        object cbSalesReps: TcxDBLookupComboBox
          Left = 753
          Top = 164
          DataBinding.DataField = 'Sales_Initial'
          DataBinding.DataSource = dsJobData
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'SalesRep'
          Properties.ListColumns = <
            item
              FieldName = 'SalesRep'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsSalesRep
          TabOrder = 12
          Visible = False
          Width = 83
        end
        object cbInstall: TcxDBImageComboBox
          Left = 356
          Top = 83
          DataBinding.DataField = 'Install'
          DataBinding.DataSource = dsJobData
          Properties.Alignment.Horz = taCenter
          Properties.Items = <
            item
              Description = 'Yes'
              ImageIndex = 0
              Value = 'Y'
            end
            item
              Description = 'No'
              Value = 'N'
            end
            item
              Value = ''
            end>
          TabOrder = 6
          Width = 121
        end
        object edtSalesRep: TcxTextEdit
          Left = 671
          Top = 164
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 14
          Text = 'PD'
          Width = 65
        end
        object edtProjectType: TcxTextEdit
          Left = 80
          Top = 56
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 15
          Text = 'Production'
          Width = 165
        end
        object edtNumberOfUnits: TcxDBCurrencyEdit
          Left = 80
          Top = 110
          DataBinding.DataField = 'Number_Of_Units'
          DataBinding.DataSource = dsJobData
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          TabOrder = 2
          Width = 165
        end
        object edtHasPCO: TcxTextEdit
          Left = 80
          Top = 137
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 16
          Width = 81
        end
      end
    end
    object tsUpdate: TcxTabSheet
      Caption = 'tsUpdate'
      ImageIndex = 1
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object JvCaptionPanel1: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 1351
        Height = 208
        Align = alClient
        Buttons = []
        Caption = 'Project Information'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Tahoma'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        object Label1: TLabel
          Left = 22
          Top = 32
          Width = 52
          Height = 13
          Alignment = taRightJustify
          Caption = 'Contractor'
        end
        object Label3: TLabel
          Left = 265
          Top = 59
          Width = 60
          Height = 13
          Alignment = taRightJustify
          Caption = 'Job Location'
        end
        object Label12: TLabel
          Left = 637
          Top = 32
          Width = 28
          Height = 13
          Alignment = taRightJustify
          Caption = 'Buyer'
        end
        object Label13: TLabel
          Left = 633
          Top = 59
          Width = 32
          Height = 13
          Alignment = taRightJustify
          Caption = 'Owner'
        end
        object Label14: TLabel
          Left = 614
          Top = 86
          Width = 51
          Height = 13
          Alignment = taRightJustify
          Caption = 'Sales Date'
          FocusControl = cxDBDateEdit1
        end
        object Label15: TLabel
          Left = 13
          Top = 59
          Width = 61
          Height = 13
          Alignment = taRightJustify
          Caption = 'Project Type'
        end
        object Label21: TLabel
          Left = 299
          Top = 32
          Width = 26
          Height = 13
          Alignment = taRightJustify
          Caption = 'State'
          FocusControl = cxDBTextEdit3
        end
        object Label22: TLabel
          Left = 404
          Top = 32
          Width = 14
          Height = 13
          Alignment = taRightJustify
          Caption = 'Zip'
          FocusControl = cxDBTextEdit4
        end
        object Label23: TLabel
          Left = 601
          Top = 113
          Width = 64
          Height = 13
          Alignment = taRightJustify
          Caption = 'PCT Designer'
          FocusControl = cxDBTextEdit5
        end
        object Label24: TLabel
          Left = 582
          Top = 140
          Width = 83
          Height = 13
          Alignment = taRightJustify
          Caption = 'PCT Project Man.'
          FocusControl = cxDBTextEdit6
        end
        object Label25: TLabel
          Left = 10
          Top = 86
          Width = 64
          Height = 13
          Alignment = taRightJustify
          Caption = 'Project Name'
        end
        object Label26: TLabel
          Left = 612
          Top = 167
          Width = 52
          Height = 13
          Alignment = taRightJustify
          Caption = 'Sales Reps'
        end
        object Label27: TLabel
          Left = 296
          Top = 86
          Width = 29
          Height = 13
          Alignment = taRightJustify
          Caption = 'Install'
        end
        object Label28: TLabel
          Left = 26
          Top = 116
          Width = 48
          Height = 13
          Alignment = taRightJustify
          Caption = '# of Units'
        end
        object cxDBDateEdit1: TcxDBDateEdit
          Left = 671
          Top = 83
          DataBinding.DataField = 'Approved_Sales'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Style.Color = clWindow
          StyleDisabled.TextColor = clWindowText
          TabOrder = 3
          Width = 83
        end
        object cxDBTextEdit3: TcxDBTextEdit
          Left = 332
          Top = 29
          DataBinding.DataField = 'State'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          Width = 33
        end
        object cxDBTextEdit4: TcxDBTextEdit
          Left = 426
          Top = 29
          DataBinding.DataField = 'Zip'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Width = 71
        end
        object cxDBTextEdit5: TcxDBTextEdit
          Left = 671
          Top = 110
          DataBinding.DataField = 'pd_pctDES'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 4
          Width = 165
        end
        object cxDBTextEdit6: TcxDBTextEdit
          Left = 671
          Top = 137
          DataBinding.DataField = 'pd_pctPM'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 5
          Width = 165
        end
        object edtupdNumberOfUnits: TcxDBCurrencyEdit
          Left = 80
          Top = 113
          DataBinding.DataField = 'Number_Of_Units'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 165
        end
        object edtContractor: TcxDBTextEdit
          Left = 80
          Top = 29
          DataBinding.DataField = 'Contractor'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 6
          Width = 165
        end
        object edtBidType: TcxDBTextEdit
          Left = 80
          Top = 56
          DataBinding.DataField = 'bidtype'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 7
          Width = 165
        end
        object edtProjectName: TcxDBTextEdit
          Left = 80
          Top = 83
          DataBinding.DataField = 'ProjectName'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 8
          Width = 165
        end
        object cxDBTextEdit7: TcxDBTextEdit
          Left = 332
          Top = 56
          DataBinding.DataField = 'Job_Location'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 9
          Width = 165
        end
        object cxDBTextEdit8: TcxDBTextEdit
          Left = 332
          Top = 83
          DataBinding.DataField = 'Install'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 10
          Width = 165
        end
        object cxDBTextEdit1: TcxDBTextEdit
          Left = 671
          Top = 29
          DataBinding.DataField = 'Buyer'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 11
          Width = 165
        end
        object cxDBTextEdit2: TcxDBTextEdit
          Left = 671
          Top = 56
          DataBinding.DataField = 'Owner'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 12
          Width = 165
        end
        object cxDBTextEdit9: TcxDBTextEdit
          Left = 671
          Top = 164
          DataBinding.DataField = 'Sales_Initial'
          DataBinding.DataSource = dsJobInfo
          Enabled = False
          Properties.Alignment.Horz = taCenter
          StyleDisabled.TextColor = clWindowText
          TabOrder = 13
          Width = 50
        end
      end
    end
    object tsCustom: TcxTabSheet
      Caption = 'Custom Update'
      ImageIndex = 2
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object JvCaptionPanel2: TJvCaptionPanel
        Left = 0
        Top = 0
        Width = 1351
        Height = 208
        Align = alClient
        AutoDrag = False
        Buttons = []
        Caption = 'Column Selection'
        CaptionPosition = dpTop
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clDefault
        CaptionFont.Height = -13
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = [fsBold]
        OutlookLook = True
        Resizable = False
        TabOrder = 0
        object grdColumns: TcxGrid
          Left = 53
          Top = 64
          Width = 932
          Height = 73
          TabOrder = 0
          object tvColumns: TcxGridDBTableView
            OnEditing = tvColumnsEditing
            DataController.DataSource = dsColumns
            DataController.KeyFieldNames = 'RecId'
            OptionsCustomize.ColumnFiltering = False
            OptionsCustomize.ColumnGrouping = False
            OptionsCustomize.ColumnHorzSizing = False
            OptionsCustomize.ColumnMoving = False
            OptionsCustomize.ColumnSorting = False
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Inserting = False
            OptionsSelection.HideSelection = True
            OptionsSelection.InvertSelect = False
            OptionsView.GroupByBox = False
            OptionsView.HeaderAutoHeight = True
            object tvColumnsRecId: TcxGridDBColumn
              DataBinding.FieldName = 'RecId'
              Visible = False
            end
            object tvColumnsJobNum: TcxGridDBColumn
              Caption = 'Job #'
              DataBinding.FieldName = 'JobNum'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.Alignment = taCenter
              Properties.NullStyle = nssUnchecked
              Properties.ReadOnly = True
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvColumnsBuildingNumber: TcxGridDBColumn
              Caption = 'BLD #'
              DataBinding.FieldName = 'BuildingNumber'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.Alignment = taCenter
              Properties.NullStyle = nssUnchecked
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvColumnsLotNumber: TcxGridDBColumn
              Caption = 'Lot #'
              DataBinding.FieldName = 'Lot_Num'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.Alignment = taCenter
              Properties.NullStyle = nssUnchecked
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvColumnsPlan: TcxGridDBColumn
              Caption = 'Plan'
              DataBinding.FieldName = 'pd_Plan'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.Alignment = taCenter
              Properties.NullStyle = nssUnchecked
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvColumnsElevation: TcxGridDBColumn
              Caption = 'Elev'
              DataBinding.FieldName = 'Elevation'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.Alignment = taCenter
              Properties.NullStyle = nssUnchecked
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvColumnsArchLayout: TcxGridDBColumn
              Caption = 'Arch Layout'
              DataBinding.FieldName = 'Layout'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.Alignment = taCenter
              Properties.NullStyle = nssUnchecked
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvColumnsRelease: TcxGridDBColumn
              Caption = 'Release'
              DataBinding.FieldName = 'pd_Release'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.Alignment = taCenter
              Properties.NullStyle = nssUnchecked
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvColumnsStreetNumber: TcxGridDBColumn
              Caption = 'Street Number'
              DataBinding.FieldName = 'Street_Num'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.Alignment = taCenter
              Properties.NullStyle = nssUnchecked
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvColumnsStreetName: TcxGridDBColumn
              Caption = 'Street Name'
              DataBinding.FieldName = 'Street_Name'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.Alignment = taCenter
              Properties.NullStyle = nssUnchecked
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvColumnsLFSold: TcxGridDBColumn
              Caption = 'LF Sold'
              DataBinding.FieldName = 'LF_Size'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.Alignment = taCenter
              Properties.NullStyle = nssUnchecked
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvColumnsSalesAmount: TcxGridDBColumn
              Caption = 'Sales Amount'
              DataBinding.FieldName = 'Sales_Amount'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.Alignment = taCenter
              Properties.NullStyle = nssUnchecked
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvColumnsFinalizedAmount: TcxGridDBColumn
              Caption = 'Finalized Amount'
              DataBinding.FieldName = 'Finalized_Sales_Amount'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.Alignment = taCenter
              Properties.NullStyle = nssUnchecked
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvColumnsReleaseDate: TcxGridDBColumn
              Caption = 'Release Date'
              DataBinding.FieldName = 'pd_ConstructionReleaseDate'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.Alignment = taCenter
              Properties.NullStyle = nssUnchecked
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
            object tvColumnsBuildSequence: TcxGridDBColumn
              Caption = 'Build Sequence'
              DataBinding.FieldName = 'pd_BuildSequence'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Properties.Alignment = taCenter
              Properties.NullStyle = nssUnchecked
              HeaderAlignmentHorz = taCenter
              Width = 65
            end
          end
          object lvColumns: TcxGridLevel
            GridView = tvColumns
          end
        end
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 436
    Top = 1
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 408
    Top = 1
  end
  inherited tmrCheckUpdate: TTimer
    Left = 380
    Top = 1
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 492
    Top = 1
  end
  object datJobData: TADODataSet
    Connection = dmProductionJobsDataEntry.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT '#13#10#9' JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Lot_Num'#13#10#9',JD.Con' +
      'tractorID'#13#10#9',JD.ProjectID'#13#10#9',JD.Sales_Initial'#13#10#9',JD.Job_Name'#13#10#9',' +
      'JD.Job_Location'#13#10#9',JD.Buyer'#13#10#9',JD.Owner'#13#10#9',JD.Approved_Sales'#13#10#9',' +
      'JD.Finalized_Sales_Amount'#13#10#9',JD.Committed_Delivery_Qualifier'#13#10#9',' +
      'JD.pd_pctPM'#13#10#9',JD.pd_pctDES'#13#10#9',JD.pd_Plan'#13#10#9',JD.Elevation'#13#10#9',JD.' +
      'pd_BuildSequence'#13#10#9',JD.pd_Release'#13#10#9',JD.Layout'#13#10#9',JD.LF_Size'#13#10#9',' +
      'JD.Sales_Amount'#13#10#9',JD.Install'#13#10#9',CTL.ID AS CustomTeamLogID'#13#10#9',CT' +
      'L.jobnum AS CustomTeamLogJobID'#13#10#9',CTL.loggedin'#13#10#9',CTL.bidtype'#13#10#9 +
      ',CTL.SuitePOBox'#13#10#9',CTL.Street_Num'#13#10#9',CTL.Street_Name'#13#10#9',CTL.Stat' +
      'e'#13#10#9',CTL.Zip'#13#10#9',CTL.Number_Of_Units'#13#10#9',PD.BuildingNumber'#13#10#9',JD.p' +
      'd_ConstructionReleaseDate'#13#10#9',JD.pd_PricingRev'#13#10#9',PD.CabOptionsVe' +
      'rsion'#13#10#9',PD.AppSinkCTVersion'#13#10#9',JD.Target_Finalized_Amount'#13#10'FROM' +
      ' PCJobData JD'#13#10#9'INNER JOIN customteamlog CTL On CTL.jobnum = JD.' +
      'ID'#9#13#10#9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'#13#10'W' +
      'HERE JD.ID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = -10000c
      end>
    Prepared = True
    Left = 36
    Top = 383
  end
  object dspJobData: TDataSetProvider
    DataSet = datJobData
    Left = 112
    Top = 383
  end
  object cdsJobData: TClientDataSet
    Aggregates = <>
    FieldDefs = <
      item
        Name = 'ID'
        Attributes = [faReadonly]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = 'JobNum'
        DataType = ftFloat
      end
      item
        Name = 'Part'
        DataType = ftWideString
        Size = 10
      end
      item
        Name = 'Lot_Num'
        DataType = ftWideString
        Size = 50
      end
      item
        Name = 'ContractorID'
        DataType = ftInteger
      end
      item
        Name = 'ProjectID'
        DataType = ftInteger
      end
      item
        Name = 'Sales_Initial'
        DataType = ftWideString
        Size = 10
      end
      item
        Name = 'Job_Name'
        DataType = ftWideString
        Size = 125
      end
      item
        Name = 'Job_Location'
        DataType = ftWideString
        Size = 125
      end
      item
        Name = 'Buyer'
        DataType = ftWideString
        Size = 125
      end
      item
        Name = 'Owner'
        DataType = ftWideString
        Size = 125
      end
      item
        Name = 'Approved_Sales'
        DataType = ftDateTime
      end
      item
        Name = 'Finalized_Sales_Amount'
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = 'Committed_Delivery_Qualifier'
        DataType = ftWideString
        Size = 150
      end
      item
        Name = 'pd_pctPM'
        DataType = ftWideString
        Size = 50
      end
      item
        Name = 'pd_pctDES'
        DataType = ftWideString
        Size = 50
      end
      item
        Name = 'pd_Plan'
        DataType = ftWideString
        Size = 50
      end
      item
        Name = 'Elevation'
        DataType = ftWideString
        Size = 100
      end
      item
        Name = 'pd_BuildSequence'
        DataType = ftFloat
      end
      item
        Name = 'pd_Release'
        DataType = ftInteger
      end
      item
        Name = 'Layout'
        DataType = ftWideString
        Size = 150
      end
      item
        Name = 'LF_Size'
        DataType = ftFloat
      end
      item
        Name = 'Sales_Amount'
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = 'Install'
        DataType = ftWideString
        Size = 10
      end
      item
        Name = 'CustomTeamLogID'
        Attributes = [faReadonly]
        DataType = ftBCD
        Precision = 18
        Size = 4
      end
      item
        Name = 'CustomTeamLogJobID'
        DataType = ftBCD
        Precision = 18
        Size = 4
      end
      item
        Name = 'loggedin'
        DataType = ftDateTime
      end
      item
        Name = 'bidtype'
        DataType = ftWideString
        Size = 50
      end
      item
        Name = 'SuitePOBox'
        DataType = ftWideString
        Size = 50
      end
      item
        Name = 'Street_Num'
        DataType = ftWideString
        Size = 50
      end
      item
        Name = 'Street_Name'
        DataType = ftWideString
        Size = 80
      end
      item
        Name = 'State'
        DataType = ftWideString
        Size = 50
      end
      item
        Name = 'Zip'
        DataType = ftWideString
        Size = 50
      end
      item
        Name = 'Number_Of_Units'
        DataType = ftFloat
      end
      item
        Name = 'BuildingNumber'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'pd_ConstructionReleaseDate'
        DataType = ftDateTime
      end
      item
        Name = 'pd_PricingRev'
        DataType = ftWideString
        Size = 50
      end
      item
        Name = 'CabOptionsVersion'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'AppSinkCTVersion'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'Target_Finalized_Amount'
        DataType = ftBCD
        Precision = 19
        Size = 4
      end>
    IndexDefs = <
      item
        Name = 'cdsJobDataIndex1'
        Fields = 'JobNum'
        Options = [ixPrimary]
      end>
    IndexName = 'cdsJobDataIndex1'
    Params = <>
    ProviderName = 'dspJobData'
    StoreDefs = True
    OnCalcFields = cdsJobDataCalcFields
    OnNewRecord = cdsJobDataNewRecord
    Left = 148
    Top = 383
    object cdsJobDataID: TBCDField
      FieldName = 'ID'
      ReadOnly = True
      Precision = 19
      Size = 0
    end
    object cdsJobDataJobNum: TFloatField
      FieldName = 'JobNum'
    end
    object cdsJobDataPart: TWideStringField
      FieldName = 'Part'
      Size = 10
    end
    object cdsJobDataLot_Num: TWideStringField
      FieldName = 'Lot_Num'
      Size = 50
    end
    object cdsJobDataContractorID: TIntegerField
      FieldName = 'ContractorID'
    end
    object cdsJobDataProjectID: TIntegerField
      FieldName = 'ProjectID'
    end
    object cdsJobDataSales_Initial: TWideStringField
      FieldName = 'Sales_Initial'
      Size = 10
    end
    object cdsJobDataJob_Name: TWideStringField
      FieldName = 'Job_Name'
      Size = 125
    end
    object cdsJobDataJob_Location: TWideStringField
      FieldName = 'Job_Location'
      Size = 125
    end
    object cdsJobDataBuyer: TWideStringField
      FieldName = 'Buyer'
      Size = 125
    end
    object cdsJobDataOwner: TWideStringField
      FieldName = 'Owner'
      Size = 125
    end
    object cdsJobDataApproved_Sales: TDateTimeField
      FieldName = 'Approved_Sales'
    end
    object cdsJobDataFinalized_Sales_Amount: TBCDField
      FieldName = 'Finalized_Sales_Amount'
      Precision = 19
    end
    object cdsJobDataCommitted_Delivery_Qualifier: TWideStringField
      FieldName = 'Committed_Delivery_Qualifier'
      Size = 150
    end
    object cdsJobDatapd_pctPM: TWideStringField
      FieldName = 'pd_pctPM'
      Size = 50
    end
    object cdsJobDatapd_pctDES: TWideStringField
      FieldName = 'pd_pctDES'
      Size = 50
    end
    object cdsJobDatapd_Plan: TWideStringField
      FieldName = 'pd_Plan'
      Size = 50
    end
    object cdsJobDataElevation: TWideStringField
      FieldName = 'Elevation'
      Size = 100
    end
    object cdsJobDatapd_BuildSequence: TFloatField
      FieldName = 'pd_BuildSequence'
    end
    object cdsJobDatapd_Release: TIntegerField
      FieldName = 'pd_Release'
    end
    object cdsJobDataLayout: TWideStringField
      FieldName = 'Layout'
      Size = 150
    end
    object cdsJobDataLF_Size: TFloatField
      FieldName = 'LF_Size'
    end
    object cdsJobDataSales_Amount: TBCDField
      FieldName = 'Sales_Amount'
      Precision = 19
    end
    object cdsJobDataInstall: TWideStringField
      FieldName = 'Install'
      Size = 10
    end
    object cdsJobDataCustomTeamLogID: TBCDField
      FieldName = 'CustomTeamLogID'
      ReadOnly = True
      Precision = 18
      Size = 0
    end
    object cdsJobDataCustomTeamLogJobID: TBCDField
      FieldName = 'CustomTeamLogJobID'
      Precision = 18
      Size = 0
    end
    object cdsJobDataloggedin: TDateTimeField
      FieldName = 'loggedin'
    end
    object cdsJobDatabidtype: TWideStringField
      FieldName = 'bidtype'
      Size = 50
    end
    object cdsJobDataSuitePOBox: TWideStringField
      FieldName = 'SuitePOBox'
      Size = 50
    end
    object cdsJobDataStreet_Num: TWideStringField
      FieldName = 'Street_Num'
      Size = 50
    end
    object cdsJobDataStreet_Name: TWideStringField
      FieldName = 'Street_Name'
      Size = 80
    end
    object cdsJobDataState: TWideStringField
      FieldName = 'State'
      Size = 50
    end
    object cdsJobDataZip: TWideStringField
      FieldName = 'Zip'
      Size = 50
    end
    object cdsJobDataNumber_Of_Units: TFloatField
      FieldName = 'Number_Of_Units'
    end
    object cdsJobDataBuildingNumber: TStringField
      FieldName = 'BuildingNumber'
      Size = 50
    end
    object cdsJobDatapd_ConstructionReleaseDate: TDateTimeField
      FieldName = 'pd_ConstructionReleaseDate'
    end
    object cdsJobDatapd_PricingRev: TWideStringField
      FieldName = 'pd_PricingRev'
      Size = 50
    end
    object cdsJobDataCabOptionsVersion: TStringField
      FieldName = 'CabOptionsVersion'
      Size = 50
    end
    object cdsJobDataAppSinkCTVersion: TStringField
      FieldName = 'AppSinkCTVersion'
      Size = 50
    end
    object cdsJobDataExists: TBooleanField
      FieldKind = fkInternalCalc
      FieldName = 'Exists'
    end
    object cdsJobDataTarget_Finalized_Amount: TBCDField
      FieldName = 'Target_Finalized_Amount'
      Precision = 19
    end
  end
  object dsJobData: TDataSource
    DataSet = cdsJobData
    Left = 184
    Top = 383
  end
  object alDB: TActionList
    Images = dmProductionJobsDataEntry.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 472
    Top = 383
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
  object qryContractor: TADODataSet
    Connection = dmProductionJobsDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT ID, Name FROM Contractor ORDER BY Name'
    Parameters = <>
    Left = 664
    Top = 455
  end
  object dsContractor: TDataSource
    DataSet = qryContractor
    Left = 696
    Top = 455
  end
  object qrySalesRep: TADODataSet
    Connection = dmProductionJobsDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' SalesRep'#13#10#9',Name'#13#10#9',SalesRep+'#39' - '#39'+ Name AS DisplayNa' +
      'me'#13#10'FROM [mpcs].[dbo].[SalesReps]'#13#10'WHERE Active = 1'
    Parameters = <>
    Left = 840
    Top = 439
  end
  object dsSalesRep: TDataSource
    DataSet = qrySalesRep
    Left = 872
    Top = 439
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 88
    Top = 447
  end
  object cxEditRepository1: TcxEditRepository
    Left = 464
    Top = 1
    PixelsPerInch = 96
    object repoDeliveryQualifier: TcxEditRepositoryComboBoxItem
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Best Guess'
        'Make Call'
        'Place Holder'
        'Verified')
    end
  end
  object qryJobExists: TADODataSet
    Connection = dmProductionJobsDataEntry.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT  JD.ID'#13#10'FROM PCJobData JD'#13#10'WHERE JD.JobNum = :JobNum AND ' +
      'LEN(JD.Part) = 0'
    Parameters = <
      item
        Name = 'JobNum'
        Attributes = [paSigned]
        DataType = ftFloat
        NumericScale = 255
        Precision = 15
        Size = 8
        Value = Null
      end>
    Left = 136
    Top = 507
  end
  object qryCities: TADODataSet
    Connection = dmProductionJobsDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * FROM Cities'
    Parameters = <>
    Left = 408
    Top = 443
  end
  object dsCities: TDataSource
    DataSet = qryCities
    Left = 440
    Top = 443
  end
  object qryProjectTypes: TADODataSet
    Connection = dmProductionJobsDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT * '#13#10'FROM ProjectType'
    Parameters = <>
    Left = 240
    Top = 443
  end
  object dsProjectTypes: TDataSource
    DataSet = qryProjectTypes
    Left = 272
    Top = 443
  end
  object qryProjects: TADODataSet
    Connection = dmProductionJobsDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT PP.*'#13#10#9',C.Name AS Contractor'#13#10'FROM ProductProjects PP'#13#10#9'I' +
      'NNER JOIN Contractor C ON C.ID = PP.BuilderID'#13#10'WHERE C.Name = :C' +
      'ontractor'
    Parameters = <
      item
        Name = 'Contractor'
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 265
    Top = 389
  end
  object dsProjects: TDataSource
    DataSet = qryProjects
    Left = 297
    Top = 389
  end
  object MainMenu1: TMainMenu
    Left = 385
    Top = 547
    object Modules1: TMenuItem
      Caption = 'Modules'
      object Projects1: TMenuItem
        Caption = 'Projects'
        OnClick = Projects1Click
      end
    end
  end
  object qryPlans: TADODataSet
    Connection = dmProductionJobsDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT PL.*'#13#10'FROM ProjectPlans PL'#13#10#9'INNER JOIN ProductProjects P' +
      'P ON PP.ID = PL.ProjectID'#13#10'WHERE PP.ProjectName = :ProjectName'
    Parameters = <
      item
        Name = 'ProjectName'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 150
        Value = 'Twin Oaks'
      end>
    Left = 137
    Top = 561
  end
  object qryPlanAmendments: TADODataSet
    Connection = dmProductionJobsDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT *'#13#10'FROM ProjectPlansContractAddendum'#13#10'WHERE ProjectID =  ' +
      ':ProjectID AND PlanID = :PlanID'
    DataSource = dsPlans
    IndexFieldNames = 'ProjectID;PlanID'
    MasterFields = 'ProjectID'
    Parameters = <
      item
        Name = 'ProjectID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 22
      end
      item
        Name = 'PlanID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 152
      end>
    Left = 137
    Top = 617
  end
  object cmdInsertJobs: TADOCommand
    CommandText = 
      'DECLARE @JOBNUM INT = :JobNum'#13#10'DECLARE @BUILDINGNUMBER VARCHAR(5' +
      '0) = :BuildingNumber'#13#10'DECLARE @LOTNUMBER VARCHAR(50) = :LotNum'#13#10 +
      'DECLARE @PLAN VARCHAR(50) = :Plan'#13#10'DECLARE @ELEVATION VARCHAR(50' +
      ') = :Elevation'#13#10'DECLARE @ARCHLAYOUT VARCHAR(150) = :Layout'#13#10'DECL' +
      'ARE @GARAGELOCATION VARCHAR(150) = :GarageLocation'#13#10'DECLARE @REL' +
      'EASE VARCHAR(50) = :Release'#13#10'DECLARE @BUILDSEQ VARCHAR(50) = :Bu' +
      'ildSeq'#13#10'DECLARE @VERSION INT = :Version'#13#10'DECLARE @STREET_NUM VAR' +
      'CHAR (50) = :StreetNum'#13#10'DECLARE @STREET_NAME VARCHAR(80) = :Stre' +
      'etName'#13#10'DECLARE @LFSIZE FLOAT = :LFSize'#13#10'DECLARE @SALESAMOUNT FL' +
      'OAT = :SalesAmount'#13#10'DECLARE @FINALAMOUNT FLOAT = :FinalAmount'#13#10'D' +
      'ECLARE @RELEASEDATE DateTime = :ReleaseDate'#13#10#13#10'DECLARE @CONTRACT' +
      'ORID INT = :ContractorID'#13#10'DECLARE @SALESINITIAL VARCHAR(10) = :S' +
      'alesInitial'#13#10'DECLARE @JOBNAME VARCHAR(125) = :JobName'#13#10'DECLARE @' +
      'JOBLOCATION VARCHAR(125) = :JobLocation'#13#10'DECLARE @BUYER VARCHAR(' +
      '125) = :Buyer'#13#10'DECLARE @OWNER VARCHAR(125) = :Owner'#13#10'DECLARE @AP' +
      'PROVEDSALES DATETIME = :ApprovedSales'#13#10'DECLARE @COMMITTEDDELIVER' +
      'YQUALIFIER VARCHAR(150) = :CommittedDeliveryQualifier'#13#10'DECLARE @' +
      'PCTDES VARCHAR(50) = :pctDES'#13#10'DECLARE @PCTPM VARCHAR(50) = :pctP' +
      'M'#13#10'DECLARE @USERID VARCHAR(25) = :UserID'#13#10'DECLARE @BIDTYPE VARCH' +
      'AR(50) = :BidType'#13#10'DECLARE @SUITEPOBOX VARCHAR(50) = :SuitePOBox' +
      #13#10'DECLARE @STATE VARCHAR(50) = :State'#13#10'DECLARE @ZIP VARCHAR(50) ' +
      '= :Zip'#13#10'DECLARE @INSTALL VARCHAR(20) = :Install'#13#10'DECLARE @NUMBER' +
      'OFUNITS FLOAT = :NumberOfunits'#13#10'DECLARE @PROJECTID INT = :Projec' +
      'tID'#13#10#13#10'DECLARE @CREATEAPPLIANCE BIT = :Appliance'#13#10'DECLARE @CREAT' +
      'ESOLIDSURFACE BIT = :SolidSurface'#13#10'DECLARE @CREATEFLOOR BIT = :F' +
      'looring'#13#10'DECLARE @CREATEDESIGN BIT = :DesignServices'#13#10'DECLARE @C' +
      'REATEWINDOW BIT = :WindowCovering'#13#10'DECLARE @PCOID INT = :PCOID'#13#10 +
      #13#10'DECLARE @JOBID INT'#13#10'DECLARE @LOGGEDIN DATETIME '#13#10'DECLARE @HASA' +
      'PPLIANCE BIT'#13#10'DECLARE @HASSOLIDSURFACE BIT'#13#10'DECLARE @HASFLOOR BI' +
      'T'#13#10'DECLARE @HASDESIGN BIT'#13#10'DECLARE @HASWINDOW BIT'#13#10'DECLARE @ACCO' +
      'UNTMANAGERID INT'#13#10'DECLARE @JOBNUMFOUND INT'#13#10'DECLARE @CONTRACTOR ' +
      'VARCHAR(150)'#13#10'DECLARE @SALESCLASS VARCHAR(10) = '#39'Cont'#39#13#10'DECLARE ' +
      '@PRODUCTSALESREP VARCHAR(10)'#13#10'DECLARE @PLANID INT'#13#10'DECLARE @FINA' +
      'LAMOUNTUPD FLOAT'#13#10#13#10'SET @JOBNUMFOUND = (SELECT COUNT(ID) FROM PC' +
      'JobData WHERE JobNum = @JOBNUM AND LEN(Part) = 0)'#13#10'SET @CONTRACT' +
      'OR = (SELECT Name FROM Contractor WHERE ID = @CONTRACTORID)'#13#10'SET' +
      ' @PLANID = (SELECT ID FROM ProjectPlans WHERE [Plan] = @PLAN AND' +
      ' ProjectID = @PROJECTID)'#13#10#13#10'IF @JOBNUMFOUND = 0'#13#10'BEGIN'#13#10#9'INSERT ' +
      'INTO PCJobData '#13#10#9#9'(JobNum,Part,Lot_Num,ContractorID,Sales_Initi' +
      'al,Job_Name,Job_Location,Buyer,Owner'#13#10#9#9',Approved_Sales,Committe' +
      'd_Delivery_Qualifier,pd_pctDES,pd_pctPM, pd_Plan, Elevation'#13#10#9#9',' +
      'pd_BuildSequence,pd_Release,Target_Finalized_Amount, Sales_Amoun' +
      't,Install,LF_SIZE,Department'#13#10#9#9',ProjectID, Contractor, Sales_Cl' +
      'ass, Layout, pd_ConstructionReleaseDate, PCProjectTypeID'#13#10#9#9',Fin' +
      'alized_Sales_Amount)'#13#10#9'VALUES (@JOBNUM,'#39#39',@LOTNUMBER,@CONTRACTOR' +
      'ID,@SALESINITIAL,@JOBNAME,@JOBLOCATION,@BUYER,@OWNER'#13#10#9#9',@APPROV' +
      'EDSALES,@COMMITTEDDELIVERYQUALIFIER,@PCTDES,@PCTPM,@PLAN, @ELEVA' +
      'TION'#13#10#9#9',@BUILDSEQ,@RELEASE,@FINALAMOUNT,@SALESAMOUNT,@INSTALL,@' +
      'LFSIZE,'#39'Production'#39#13#10#9#9',@PROJECTID,@CONTRACTOR,@SALESCLASS,@ARCH' +
      'LAYOUT,@RELEASEDATE, 2'#13#10#9#9',@FINALAMOUNT)'#13#10#13#10#9'SET @JOBID = (SELEC' +
      'T TOP 1 ID FROm PCJobData ORDER BY ID DESC) --  @@IDENTITY'#13#10#9'SET' +
      ' @LOGGEDIN = GETDATE()'#13#10#13#10#9'INSERT INTO customteamlog '#13#10#9#9'(jobnum' +
      ',bidtype,SuitePOBox,Street_Num,Street_Name,State,Zip,loggedin,Lo' +
      'ggedInBy,Number_Of_Units)'#13#10#9'VALUES (@JOBID,@BIDTYPE,@SUITEPOBOX,' +
      '@STREET_NUM,@STREET_NAME,@STATE,@ZIP,@LOGGEDIN,@USERID, @NUMBERO' +
      'FUNITS)'#13#10#13#10#9'INSERT INTO PCProductionData'#13#10#9#9'(JobID, BuildingNumb' +
      'er, ArchitecturalLayout, GarageLocation, PlanID, PCOID)'#13#10#9'VALUES' +
      ' (@JOBID,@BUILDINGNUMBER,@ARCHLAYOUT, @GARAGELOCATION , @PLANID,' +
      ' @PCOID)'#13#10#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10#9'SET @JOBID = (SELECT ID FROM PCJo' +
      'bData WHERE JobNum = @JOBNUM AND LEN(Part) = 0)'#13#10#9'SET @FINALAMOU' +
      'NTUPD = (SELECT Target_Finalized_Amount FROM PCJobData WHERE ID ' +
      '= @JOBID)'#13#10#13#10#9'UPDATE PCJobData '#13#10#9#9'SET Lot_Num = @LOTNUMBER'#13#10#9#9#9 +
      ',pd_Plan = @PLAN'#13#10#9#9#9',Elevation = @ELEVATION'#13#10#9#9#9',pd_BuildSequen' +
      'ce = @BUILDSEQ'#13#10#9#9#9',pd_Release = @RELEASE'#13#10#9#9#9',Target_Finalized_' +
      'Amount = ISNULL(@FINALAMOUNT,@FINALAMOUNTUPD)'#13#10#9#9#9',Finalized_Sal' +
      'es_Amount = ISNULL(@FINALAMOUNT,@FINALAMOUNTUPD)'#13#10#9#9#9',Sales_Amou' +
      'nt = @SALESAMOUNT '#13#10#9#9#9',LF_SIZE = @LFSIZE'#13#10#9#9#9',Layout = @ARCHLAY' +
      'OUT'#13#10#9#9#9',pd_ConstructionReleaseDate = @RELEASEDATE'#13#10#9'WHERE ID = ' +
      '@JOBID'#13#10#13#10#9'UPDATE customteamlog '#13#10#9#9'SET Street_Num = @STREET_NUM' +
      #13#10#9#9#9',Street_Name = @STREET_NAME'#13#10#9'WHERE jobnum = @JOBID'#13#10#13#10#9'UPD' +
      'ATE PCProductionData '#13#10#9#9'SET BuildingNumber = @BUILDINGNUMBER'#13#10#9 +
      #9#9',PlanID = @PLANID'#13#10#9#9#9',PCOID = @PCOID'#13#10#9'WHERE JobID = @JOBID'#13#10 +
      #13#10'END'#13#10#13#10'SET @ACCOUNTMANAGERID = '#13#10#9'(SELECT C.AccountManagerID'#13#10 +
      #9' FROM PCJobData JD'#13#10#9#9'LEFT OUTER JOIN (SELECT ID, AccountManage' +
      'rID FROM Contractor) C ON C.ID = JD.ContractorID'#13#10#9' WHERE JD.ID ' +
      '= @JOBID)'#13#10#13#10'IF @CREATEAPPLIANCE = 1'#13#10'BEGIN'#13#10#9'SET @PRODUCTSALESR' +
      'EP = (SELECT ApplianceRep FROM AssignedProductReps WHERE SalesRe' +
      'p = @SALESINITIAL)'#13#10#9'SET @HASAPPLIANCE = ISNULL((SELECT 1 FROM A' +
      'ppliance_Jobs WHERE JobID = @JOBID),0)'#13#10#9'IF @HASAPPLIANCE = 0'#13#10#9 +
      'BEGIN'#13#10#9#9'INSERT INTO Appliance_Jobs (JobID, LoggedIn_By, LoggedI' +
      'n_Date, AccountManagerID, SalesRep)'#13#10#9#9'VALUES (@JOBID, @USERID, ' +
      'GETDATE(), @ACCOUNTMANAGERID, @PRODUCTSALESREP)'#13#10#9'END'#13#10'END'#13#10#13#10'IF' +
      ' @CREATESOLIDSURFACE = 1'#13#10'BEGIN'#13#10#9'SET @PRODUCTSALESREP = (SELECT' +
      ' CounterTopRep FROM AssignedProductReps WHERE SalesRep = @SALESI' +
      'NITIAL)'#13#10#9'SET @HASSolidSurface = ISNULL((SELECT 1 FROM CounterTo' +
      'p_Jobs WHERE JobID = @JOBID),0)'#13#10#9'IF @HASSolidSurface = 0'#13#10#9'BEGI' +
      'N'#13#10#9#9'INSERT INTO CounterTop_Jobs (JobID, LoggedIn_By, LoggedIn_D' +
      'ate, AccountManagerID, SalesRep)'#13#10#9#9'VALUES (@JOBID, @USERID, GET' +
      'DATE(), @ACCOUNTMANAGERID, @PRODUCTSALESREP)'#13#10#9'END'#13#10'END'#13#10#13#10'IF @C' +
      'REATEFLOOR = 1'#13#10'BEGIN'#13#10#9'SET @PRODUCTSALESREP = (SELECT FloorRep ' +
      'FROM AssignedProductReps WHERE SalesRep = @SALESINITIAL)'#13#10#9'SET @' +
      'HASFloor = ISNULL((SELECT 1 FROM Floor_Jobs WHERE JobID = @JOBID' +
      '),0)'#13#10#9'IF @HASFloor = 0'#13#10#9'BEGIN'#13#10#9#9'INSERT INTO Floor_Jobs (JobID' +
      ', LoggedIn_By, LoggedIn_Date, AccountManagerID, SalesRep)'#13#10#9#9'VAL' +
      'UES (@JOBID, @USERID, GETDATE(), @ACCOUNTMANAGERID, @PRODUCTSALE' +
      'SREP)'#13#10#9'END'#13#10'END'#13#10#13#10'IF @CREATEDESIGN = 1'#13#10'BEGIN'#13#10#9'SET @PRODUCTSA' +
      'LESREP = (SELECT DesignRep FROM AssignedProductReps WHERE SalesR' +
      'ep = @SALESINITIAL)'#13#10#9'SET @HASDesign = ISNULL((SELECT 1 FROM Des' +
      'ign_Jobs WHERE JobID = @JOBID),0)'#13#10#9'IF @HASDesign = 0'#13#10#9'BEGIN'#13#10#9 +
      #9'INSERT INTO Design_Jobs (JobID, LoggedIn_By, LoggedIn_Date, Acc' +
      'ountManagerID, SalesRep)'#13#10#9#9'VALUES (@JOBID, @USERID, GETDATE(),@' +
      'ACCOUNTMANAGERID, @PRODUCTSALESREP)'#13#10#9'END'#13#10'END'#13#10#13#10'IF @CREATEWIND' +
      'OW = 1'#13#10'BEGIN'#13#10#9'SET @PRODUCTSALESREP = (SELECT WindowRep FROM As' +
      'signedProductReps WHERE SalesRep = @SALESINITIAL)'#13#10#9'SET @HASWind' +
      'ow = ISNULL((SELECT 1 FROM Window_Jobs WHERE JobID = @JOBID),0)'#13 +
      #10#9'IF @HASWindow = 0'#13#10#9'BEGIN'#13#10#9#9'INSERT INTO Window_Jobs (JobID, L' +
      'oggedIn_By, LoggedIn_Date,AccountManagerID, SalesRep)'#13#10#9#9'VALUES ' +
      '(@JOBID, @USERID, GETDATE(), @ACCOUNTMANAGERID, @PRODUCTSALESREP' +
      ')'#13#10#9'END'#13#10'END'#13#10
    Connection = dmProductionJobsDataEntry.conMPCS
    Parameters = <
      item
        Name = 'JobNum'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'BuildingNumber'
        DataType = ftString
        Size = 50
        Value = Null
      end
      item
        Name = 'LotNum'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Plan'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Elevation'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Layout'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'GarageLocation'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Release'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'BuildSeq'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Version'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'StreetNum'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'StreetName'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'LFSize'
        DataType = ftFloat
        Size = -1
        Value = Null
      end
      item
        Name = 'SalesAmount'
        DataType = ftFloat
        Size = -1
        Value = Null
      end
      item
        Name = 'FinalAmount'
        DataType = ftFloat
        Size = -1
        Value = Null
      end
      item
        Name = 'ReleaseDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end
      item
        Name = 'ContractorID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'SalesInitial'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'JobName'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'JobLocation'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Buyer'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Owner'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'ApprovedSales'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end
      item
        Name = 'CommittedDeliveryQualifier'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'pctDES'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'pctPM'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'BidType'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'SuitePOBox'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'State'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Zip'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Install'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'NumberOfunits'
        DataType = ftFloat
        Size = -1
        Value = Null
      end
      item
        Name = 'ProjectID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'Appliance'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end
      item
        Name = 'SolidSurface'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end
      item
        Name = 'Flooring'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end
      item
        Name = 'DesignServices'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end
      item
        Name = 'WindowCovering'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end
      item
        Name = 'PCOID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 569
    Top = 377
  end
  object qryJobInfo: TADODataSet
    Connection = dmProductionJobsDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT TOP 1'#13#10#9' JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Lot_Num'#13#10#9',J' +
      'D.ContractorID'#13#10#9',C.Name AS Contractor'#13#10#9',JD.ProjectID'#13#10#9',JD.Sal' +
      'es_Initial'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.Buyer'#13#10#9',JD.O' +
      'wner'#13#10#9',JD.Approved_Sales'#13#10#9',JD.Finalized_Sales_Amount'#13#10#9',JD.Com' +
      'mitted_Delivery_Qualifier'#13#10#9',JD.pd_pctPM'#13#10#9',JD.pd_pctDES'#13#10#9',JD.p' +
      'd_Plan'#13#10#9',JD.Elevation'#13#10#9',JD.pd_BuildSequence'#13#10#9',JD.pd_Release'#13#10 +
      #9',JD.Layout'#13#10#9',JD.LF_Size'#13#10#9',JD.Sales_Amount'#13#10#9',JD.Install'#13#10#9',CT' +
      'L.ID AS CustomTeamLogID'#13#10#9',CTL.jobnum AS CustomTeamLogJobID'#13#10#9',C' +
      'TL.loggedin'#13#10#9',CTL.bidtype'#13#10#9',CTL.SuitePOBox'#13#10#9',CTL.Street_Num'#13#10 +
      #9',CTL.Street_Name'#13#10#9',CTL.State'#13#10#9',CTL.Zip'#13#10#9',CTL.Number_Of_Units' +
      #13#10#9',PD.BuildingNumber'#13#10#9',PD.GarageLocation'#13#10#9',JD.pd_Construction' +
      'ReleaseDate'#13#10#9',PPA.Addendum'#13#10#9',JD.pd_PricingRev'#13#10#9',PD.CabOptions' +
      'Version'#13#10#9',PD.AppSinkCTVersion'#13#10#9',PP.ProjectName'#13#10'FROM PCJobData' +
      ' JD'#13#10#9'INNER JOIN customteamlog CTL On CTL.jobnum = JD.ID'#9#13#10#9'LEFT' +
      ' OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'#13#10#9'LEFT OUTER' +
      ' JOIN ProjectPlansContractAddendum PPA ON PPA.ID = PD.PlanAmendm' +
      'entID'#13#10#9'LEFT OUTER JOIN Contractor C On C.ID = JD.ContractorID'#13#10 +
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'#13#10'WHE' +
      'RE JD.JobNum = :JobNum --10'
    Parameters = <
      item
        Name = 'JobNum'
        Attributes = [paSigned]
        DataType = ftFloat
        NumericScale = 255
        Precision = 15
        Size = 8
        Value = 10.000000000000000000
      end>
    Left = 336
    Top = 209
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 400
    Top = 209
  end
  object qryUpdateJobs: TADODataSet
    Connection = dmProductionJobsDataEntry.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBS VARCHAR(MAX) = :JobList '#13#10#13#10'DECLARE @TABLE TABLE (' +
      'JobNum INT)'#13#10#13#10'INSERT INTO @TABLE'#13#10'SELECT * FROM dbo.fnParseStri' +
      'ng(@JOBS,'#39','#39')'#13#10#13#10'SELECT '#13#10#9' JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.' +
      'Lot_Num'#13#10#9',JD.ContractorID'#13#10#9',C.Name AS Contractor'#13#10#9',JD.Project' +
      'ID'#13#10#9',JD.Sales_Initial'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.B' +
      'uyer'#13#10#9',JD.Owner'#13#10#9',JD.Approved_Sales'#13#10#9',JD.Finalized_Sales_Amou' +
      'nt'#13#10#9',JD.Committed_Delivery_Qualifier'#13#10#9',JD.pd_pctPM'#13#10#9',JD.pd_pc' +
      'tDES'#13#10#9',JD.pd_Plan'#13#10#9',JD.Elevation'#13#10#9',JD.pd_BuildSequence'#13#10#9',JD.' +
      'pd_Release'#13#10#9',JD.Layout'#13#10#9',JD.LF_Size'#13#10#9',JD.Sales_Amount'#13#10#9',JD.I' +
      'nstall'#13#10#9',CTL.ID AS CustomTeamLogID'#13#10#9',CTL.jobnum AS CustomTeamL' +
      'ogJobID'#13#10#9',CTL.loggedin'#13#10#9',CTL.bidtype'#13#10#9',CTL.SuitePOBox'#13#10#9',CTL.' +
      'Street_Num'#13#10#9',CTL.Street_Name'#13#10#9',CTL.State'#13#10#9',CTL.Zip'#13#10#9',CTL.Num' +
      'ber_Of_Units'#13#10#9',PD.BuildingNumber'#13#10#9',PD.GarageLocation'#13#10#9',JD.pd_' +
      'ConstructionReleaseDate'#13#10#9',JD.pd_PricingRev'#13#10#9',PD.CabOptionsVers' +
      'ion'#13#10#9',PD.AppSinkCTVersion'#13#10#9',PP.ProjectName'#13#10'FROM PCJobData JD'#13 +
      #10#9'INNER JOIN @TABLE T ON T.JobNum = JD.JobNum'#13#10#9'INNER JOIN custo' +
      'mteamlog CTL On CTL.jobnum = JD.ID'#9#13#10#9'LEFT OUTER JOIN PCProducti' +
      'onData PD ON PD.JobID = JD.ID'#13#10#9'LEFT OUTER JOIN Contractor C On ' +
      'C.ID = JD.ContractorID'#13#10#9'LEFT OUTER JOIN ProductProjects PP ON P' +
      'P.ID = JD.ProjectID'#13#10#13#10#13#10
    Parameters = <
      item
        Name = 'JobList'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 673
    Top = 593
  end
  object dspUpdateJobs: TDataSetProvider
    DataSet = qryUpdateJobs
    Left = 769
    Top = 593
  end
  object cdsUpdateJobs: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspUpdateJobs'
    Left = 873
    Top = 593
  end
  object dsPlans: TDataSource
    DataSet = qryPlans
    Left = 209
    Top = 561
  end
  object dsPlanAmendments: TDataSource
    DataSet = qryPlanAmendments
    Left = 209
    Top = 617
  end
  object mColumns: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 680
    Top = 145
    object mColumnsJobNum: TBooleanField
      FieldName = 'JobNum'
    end
    object mColumnsBuildingNumber: TBooleanField
      FieldName = 'BuildingNumber'
    end
    object mColumnsLotNumber: TBooleanField
      FieldName = 'Lot_Num'
    end
    object mColumnsPlan: TBooleanField
      FieldName = 'pd_Plan'
    end
    object mColumnsElevation: TBooleanField
      FieldName = 'Elevation'
    end
    object mColumnsArchLayout: TBooleanField
      FieldName = 'Layout'
    end
    object mColumnsRelease: TBooleanField
      FieldName = 'pd_Release'
    end
    object mColumnsStreetNumber: TBooleanField
      FieldName = 'Street_Num'
    end
    object mColumnsStreetName: TBooleanField
      FieldName = 'Street_Name'
    end
    object mColumnsLFSold: TBooleanField
      FieldName = 'LF_Size'
    end
    object mColumnsSalesAmount: TBooleanField
      FieldName = 'Sales_Amount'
    end
    object mColumnsFinalizedAmount: TBooleanField
      FieldName = 'Finalized_Sales_Amount'
    end
    object mColumnsReleaseDate: TBooleanField
      FieldName = 'pd_ConstructionReleaseDate'
    end
    object mColumnsBuildSequence: TBooleanField
      FieldName = 'pd_BuildSequence'
    end
    object mColumnsContractAmendment: TBooleanField
      FieldName = 'Version'
    end
    object mColumnsCabinetDrawing: TBooleanField
      FieldName = 'pd_PricingRev'
    end
    object mColumnsCabOptionsVer: TBooleanField
      FieldName = 'CabOptionsVersion'
    end
    object mColumnsAppSinkCTVer: TBooleanField
      FieldName = 'AppSinkCTVersion'
    end
  end
  object dsColumns: TDataSource
    DataSet = mColumns
    Left = 712
    Top = 145
  end
  object cmdUpdateCustom: TADOCommand
    CommandText = 
      'DECLARE @JOBNUM INT = :JobNum'#13#10'DECLARE @BUILDINGNUMBER VARCHAR(5' +
      '0) = :BuildingNumber'#13#10'DECLARE @LOTNUMBER VARCHAR(50) = :LotNum'#13#10 +
      'DECLARE @PLAN VARCHAR(50) = :Plan'#13#10'DECLARE @ELEVATION VARCHAR(50' +
      ') = :Elevation'#13#10'DECLARE @ARCHLAYOUT VARCHAR(150) = :Layout'#13#10'DECL' +
      'ARE @GARAGELOCATION VARCHAR(150) = :GarageLocation'#13#10'DECLARE @REL' +
      'EASE VARCHAR(50) = :Release'#13#10'DECLARE @BUILDSEQ VARCHAR(50) = :Bu' +
      'ildSeq'#13#10'DECLARE @STREET_NUM VARCHAR (50) = :StreetNum'#13#10'DECLARE @' +
      'STREET_NAME VARCHAR(80) = :StreetName'#13#10'DECLARE @LFSIZE FLOAT = :' +
      'LFSize'#13#10'DECLARE @SALESAMOUNT FLOAT = :SalesAmount'#13#10'DECLARE @FINA' +
      'LAMOUNT FLOAT = :FinalAmount'#13#10'DECLARE @RELEASEDATE VARCHAR(50) =' +
      ' :ReleaseDate'#13#10'DECLARE @PCOID INT = :PCOID'#13#10#13#10'DECLARE @JOBNUMFOU' +
      'ND INT'#13#10'SET @JOBNUMFOUND = (SELECT COUNT(ID) FROM PCJobData WHER' +
      'E JobNum = @JOBNUM AND LEN(Part) = 0)'#13#10#13#10'IF @JOBNUMFOUND = 1'#13#10'BE' +
      'GIN'#13#10#9'DECLARE @JOBID INT'#13#10#9'DECLARE @PROJECTID INT'#13#10#9'DECLARE @FIN' +
      'ALIZEDDATE DATETIME'#13#10#9'DECLARE @SQL VARCHAR(MAX)'#13#10#13#10#9'DECLARE @PCJ' +
      'OBDATA TABLE (FieldValue VARCHAR(250))'#13#10#9'DECLARE @CUSTOMTEAMLOG ' +
      'TABLE (FieldValue VARCHAR(250))'#13#10#9'DECLARE @PCPRODUCTIONDATA TABL' +
      'E (FieldValue VARCHAR(250))'#13#10#13#10#9'SELECT @JOBID = ID'#13#10#9#9',@PROJECTI' +
      'D = ProjectID '#13#10#9#9',@FINALIZEDDATE = Finalized_Sales'#13#10#9'FROM PCJob' +
      'Data '#13#10#9'WHERE JobNum = @JOBNUM AND LEN(Part) = 0'#13#10#13#10#9'IF LEN(@LOT' +
      'NUMBER) > 0'#13#10#9#9'INSERT INTO @PCJOBDATA VALUES ('#39'Lot_Num = '#39#39#39'+@LO' +
      'TNUMBER+'#39#39#39#39')'#13#10#9'IF LEN(@PLAN) > 0'#13#10#9#9'INSERT INTO @PCJOBDATA VALU' +
      'ES ('#39'pd_Plan = '#39#39#39'+@PLAN+'#39#39#39#39')'#13#10#9'IF LEN(@ELEVATION) > 0'#13#10#9#9'INSER' +
      'T INTO @PCJOBDATA VALUES ('#39'Elevation = '#39#39#39'+@ELEVATION+'#39#39#39#39')'#13#10#9'IF' +
      ' LEN(@BUILDSEQ) > 0'#13#10#9#9'INSERT INTO @PCJOBDATA VALUES ('#39'pd_BuildS' +
      'equence = '#39#39#39'+@BUILDSEQ+'#39#39#39#39')'#13#10#9'IF LEN(@RELEASE) > 0'#13#10#9#9'INSERT I' +
      'NTO @PCJOBDATA VALUES ('#39'pd_Release = '#39#39#39'+@RELEASE+'#39#39#39#39')'#13#10#9'IF (LE' +
      'N(@FINALAMOUNT) > 0) AND LEN(@FINALIZEDDATE) = 0'#13#10#9#9'INSERT INTO ' +
      '@PCJOBDATA VALUES ('#39'Target_Finalized_Amount = '#39'+CAST(@FINALAMOUN' +
      'T AS VARCHAR(20)))'#13#10#9'IF LEN(@SALESAMOUNT) > 0'#13#10#9#9'INSERT INTO @PC' +
      'JOBDATA VALUES ('#39'Sales_Amount = '#39'+CAST(@SALESAMOUNT AS VARCHAR(2' +
      '0))) '#13#10#9'IF LEN(@LFSIZE) > 0'#13#10#9#9'INSERT INTO @PCJOBDATA VALUES ('#39'L' +
      'F_SIZE = '#39'+CAST(@LFSIZE AS VARCHAR(20)))'#13#10#9'IF LEN(@ARCHLAYOUT) >' +
      ' 0'#13#10#9#9'INSERT INTO @PCJOBDATA VALUES ('#39'Layout = '#39#39#39'+@ARCHLAYOUT+'#39 +
      #39#39#39')'#13#10#9'IF LEN(@RELEASEDATE) > 0'#13#10#9#9'INSERT INTO @PCJOBDATA VALUES' +
      ' ('#39'pd_ConstructionReleaseDate = '#39#39#39'+@RELEASEDATE+'#39#39#39#39')'#13#10#13#10#9'DECLA' +
      'RE @PLANID INT'#13#10#13#10#9'SET @PLANID = (SELECT ID FROM ProjectPlans WH' +
      'ERE [Plan] = @PLAN AND ProjectID = @PROJECTID)'#13#10#13#10#9'IF LEN(@ARCHL' +
      'AYOUT) > 0'#13#10#9#9'INSERT INTO @PCPRODUCTIONDATA VALUES ('#39'Architectur' +
      'alLayout = '#39#39#39'+@ARCHLAYOUT+'#39#39#39#39')'#13#10#9'IF LEN(@GARAGELOCATION) > 0'#13#10 +
      #9#9'INSERT INTO @PCPRODUCTIONDATA VALUES ('#39'GarageLocation = '#39#39#39'+@G' +
      'ARAGELOCATION+'#39#39#39#39')'#13#10#9'IF LEN(@BUILDINGNUMBER) > 0 '#13#10#9#9'INSERT INT' +
      'O @PCPRODUCTIONDATA VALUES ('#39'BuildingNumber = '#39#39#39'+@BUILDINGNUMBE' +
      'R+'#39#39#39#39')'#13#10#9'IF LEN(@PLANID) > 0'#13#10#9'BEGIN'#13#10#9#9'INSERT INTO @PCPRODUCTI' +
      'ONDATA VALUES ('#39'PlanID = '#39'+CAST(@PLANID AS VARCHAR(10)))'#13#10#9'END'#13#10 +
      #9'IF LEN(@PCOID) > 0'#13#10#9#9'INSERT INTO @PCPRODUCTIONDATA VALUES ('#39'PC' +
      'OID = '#39#39#39'+@PCOID+'#39#39#39#39')'#13#10#13#10#9'IF LEN(@STREET_NUM) > 0'#13#10#9#9' INSERT IN' +
      'TO @CUSTOMTEAMLOG VALUES ('#39'Street_Num = '#39#39#39'+@STREET_NUM+'#39#39#39#39')'#13#10#9 +
      'IF LEN(@STREET_NAME) > 0'#13#10#9#9'INSERT INTO @CUSTOMTEAMLOG VALUES ('#39 +
      'Street_Name = '#39#39#39'+@STREET_NAME+'#39#39#39#39')'#13#10'END'#13#10#13#10'DECLARE @HASRECORDS' +
      ' INT'#13#10'DECLARE @SETLIST VARCHAR(MAX)'#13#10#13#10'SET @HASRECORDS = (SELECT' +
      ' COUNT(*) FROM @PCJOBDATA)'#13#10'IF @HASRECORDS > 0 '#13#10'BEGIN'#13#10#13#10#9'SELEC' +
      'T @SETLIST = '#39#39#13#10#9'SELECT @SETLIST = CASE @SETLIST'#13#10#9#9'WHEN '#39#39' THE' +
      'N ISNULL(FieldValue, '#39#39')'#13#10#9#9'ELSE @SETLIST + '#39', '#39' + ISNULL(FieldV' +
      'alue, '#39#39')'#13#10#9#9'END'#13#10#9'FROM @PCJOBDATA'#13#10#13#10#9'SET @SQL = '#39'UPDATE PCJobD' +
      'ata SET '#39' '#13#10#9'SET @SQL = @SQL+CHAR(10)+CHAR(09)+@SETLIST'#13#10#9'SET @S' +
      'QL = @SQL+CHAR(10)+'#39'WHERE ID = '#39'+CAST(@JOBID AS VARCHAR(10))'#13#10#13#10 +
      '--'#9'PRINT @SQL'#13#10#9'EXEC (@SQL)'#13#10'END'#13#10#13#10#13#10'SET @HASRECORDS = (SELECT ' +
      'COUNT(*) FROM @CUSTOMTEAMLOG)'#13#10'IF @HASRECORDS > 0 '#13#10'BEGIN'#13#10#9'SELE' +
      'CT @SETLIST = '#39#39#13#10#9'SELECT @SETLIST = CASE @SETLIST'#13#10#9#9'WHEN '#39#39' TH' +
      'EN ISNULL(FieldValue, '#39#39')'#13#10#9#9'ELSE @SETLIST + '#39', '#39' + ISNULL(Field' +
      'Value, '#39#39')'#13#10#9#9'END'#13#10#9'FROM @CUSTOMTEAMLOG'#13#10#13#10#9'SET @SQL = '#39'UPDATE C' +
      'ustomTeamLog SET '#39' '#13#10#9'SET @SQL = @SQL+CHAR(10)+CHAR(09)+@SETLIST' +
      #13#10#9'SET @SQL = @SQL+CHAR(10)+'#39'WHERE JobNum = '#39'+CAST(@JOBID AS VAR' +
      'CHAR(10))'#13#10#13#10'--'#9'PRINT @SQL'#13#10#9'EXEC (@SQL)'#13#10'END'#13#10#13#10#13#10'SET @HASRECOR' +
      'DS = (SELECT COUNT(*) FROM @PCPRODUCTIONDATA)'#13#10'IF @HASRECORDS > ' +
      '0 '#13#10'BEGIN'#13#10#9'SELECT @SETLIST = '#39#39#13#10#9'SELECT @SETLIST = CASE @SETLI' +
      'ST'#13#10#9#9'WHEN '#39#39' THEN ISNULL(FieldValue, '#39#39')'#13#10#9#9'ELSE @SETLIST + '#39', ' +
      #39' + ISNULL(FieldValue, '#39#39')'#13#10#9#9'END'#13#10#9'FROM @PCPRODUCTIONDATA'#13#10#13#10#9'S' +
      'ET @SQL = '#39'UPDATE PCProductionData SET '#39' '#13#10#9'SET @SQL = @SQL+CHAR' +
      '(10)+CHAR(09)+@SETLIST'#13#10#9'SET @SQL = @SQL+CHAR(10)+'#39'WHERE JobID =' +
      ' '#39'+CAST(@JOBID AS VARCHAR(10))'#13#10#13#10'--'#9'PRINT @SQL'#13#10#9'EXEC (@SQL)'#13#10'E' +
      'ND'#13#10
    Connection = dmProductionJobsDataEntry.conMPCS
    Parameters = <
      item
        Name = 'JobNum'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'BuildingNumber'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'LotNum'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Plan'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Elevation'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Layout'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'GarageLocation'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'Release'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'BuildSeq'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'StreetNum'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'StreetName'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'LFSize'
        DataType = ftFloat
        Size = -1
        Value = Null
      end
      item
        Name = 'SalesAmount'
        DataType = ftFloat
        Size = -1
        Value = Null
      end
      item
        Name = 'FinalAmount'
        DataType = ftFloat
        Size = -1
        Value = Null
      end
      item
        Name = 'ReleaseDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end
      item
        Name = 'PCOID'
        Size = -1
        Value = Null
      end>
    Left = 569
    Top = 433
  end
  object qryGarageLayOut: TADODataSet
    Connection = dmProductionJobsDataEntry.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @ARCLAYOUT VARCHAR(10) = :Layout'#13#10#13#10'SELECT CASE '#13#10#9#9'WHEN' +
      ' @ARCLAYOUT = '#39'Standard'#39' THEN StandardGarageLocation '#13#10#9#9'WHEN @A' +
      'RCLAYOUT = '#39'Reverse'#39' THEN ReverseGarageLocation '#13#10#9'END AS Garage' +
      'Location'#13#10'FROM ProjectPlans'#13#10'WHERE ProjectID = :ProjectID AND ID' +
      ' = :PlanID'#13#10
    Parameters = <
      item
        Name = 'Layout'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'ProjectID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'PlanID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 392
    Top = 617
  end
  object qryHasPCO: TADODataSet
    Connection = dmProductionJobsDataEntry.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(PCO.ID) AS PCOCount'#13#10'FROM PCOS PCO'#13#10#9'INNER JOIN Pro' +
      'ductProjects P ON P.ID = PCO.ProjectID'#13#10'WHERE P.ProjectName = :P' +
      'rojectName'
    Parameters = <
      item
        Name = 'ProjectName'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 150
        Value = Null
      end>
    Left = 200
    Top = 201
  end
  object qryGetPCOID: TADODataSet
    Connection = dmProductionJobsDataEntry.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT MIN(PCO.ID) AS PCOID'#13#10'FROM ProductProjects P '#13#10#9'LEFT OUTE' +
      'R JOIN PCOS PCO ON P.ID = PCO.ProjectID'#13#10'WHERE P.ProjectName = :' +
      'ProjectName'
    Parameters = <
      item
        Name = 'ProjectName'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 150
        Value = Null
      end>
    Left = 232
    Top = 201
  end
end
