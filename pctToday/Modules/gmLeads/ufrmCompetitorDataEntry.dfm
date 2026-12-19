object frmCompetitorDataEntry: TfrmCompetitorDataEntry
  Left = 2306
  Top = 0
  Caption = 'Competitor Data Entry'
  ClientHeight = 912
  ClientWidth = 873
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object ToolBarTopButtons: TToolBar
    Left = 0
    Top = 0
    Width = 873
    Height = 47
    ButtonHeight = 41
    ButtonWidth = 41
    Color = clBtnFace
    Images = dmLeads.imgLstNavButtons
    ParentColor = False
    TabOrder = 1
    object Separator1: TToolButton
      Left = 0
      Top = 0
      Width = 9
      Caption = 'Separator1'
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 9
      Top = 0
      Hint = 'Post Data to the Database'
      ImageIndex = 19
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPostClick
    end
    object Separator2: TToolButton
      Left = 50
      Top = 0
      Width = 7
      Caption = 'Separator2'
      ImageIndex = 2
      Style = tbsSeparator
    end
    object btnCancel: TToolButton
      Left = 57
      Top = 0
      Hint = 'Cancel Changes'
      ImageIndex = 18
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCancelClick
    end
    object Separator3: TToolButton
      Left = 98
      Top = 0
      Width = 8
      Caption = 'Separator3'
      ImageIndex = 3
      Style = tbsSeparator
    end
    object btnRefresh: TPCTRefreshButton
      Left = 106
      Top = 0
      Hint = 'Refresh Grid'
      Caption = 'btnRefresh'
      ImageIndex = 1
      ParentShowHint = False
      ShowHint = True
      GridLink = frameLostJobs1.grdLostJobs
    end
    object btnReset: TPCTResetGrid
      Left = 147
      Top = 0
      Hint = 'Reset Grid to Default View'
      Caption = 'btnReset'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      GridLink = frameLostJobs1.grdLostJobs
    end
    object Separator4: TToolButton
      Left = 188
      Top = 0
      Width = 8
      Caption = 'Separator4'
      ImageIndex = 9
      Style = tbsSeparator
    end
    object btnCollapseAll: TToolButton
      Left = 196
      Top = 0
      Hint = 'Collapse all record groupings'
      Caption = 'btnCollapseAll'
      ImageIndex = 7
      OnClick = btnCollapseAllClick
    end
    object btnExpandAll: TToolButton
      Left = 237
      Top = 0
      Hint = 'Expand all record groupings'
      ImageIndex = 8
      OnClick = btnExpandAllClick
    end
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 47
    Width = 873
    Height = 865
    Align = alClient
    TabOrder = 0
    Properties.ActivePage = tabInfo
    Properties.CustomButtons.Buttons = <>
    Properties.HotTrack = True
    LookAndFeel.Kind = lfOffice11
    OnChange = cxPageControl1Change
    ClientRectBottom = 865
    ClientRectRight = 873
    ClientRectTop = 24
    object tabInfo: TcxTabSheet
      Caption = 'Competitor Information'
      Color = clBtnFace
      ImageIndex = 0
      ParentColor = False
      object pnlBackground: TPanel
        Left = 0
        Top = 0
        Width = 873
        Height = 841
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 0
        object Label1: TLabel
          Left = 352
          Top = 26
          Width = 31
          Height = 13
          Caption = 'Label1'
        end
        object Label2: TLabel
          Left = 564
          Top = 344
          Width = 31
          Height = 13
          Caption = 'Label2'
        end
        object Label3: TLabel
          Left = 668
          Top = 592
          Width = 31
          Height = 13
          Caption = 'Label3'
        end
        inline frameCompetitorDataEntry1: TframeCompetitorDataEntry
          Left = 0
          Top = 0
          Width = 873
          Height = 806
          Align = alClient
          TabOrder = 0
          ExplicitWidth = 873
          ExplicitHeight = 806
          inherited pnlGeneralInfo: TPanel
            Width = 873
            StyleElements = [seFont, seClient, seBorder]
            ExplicitWidth = 873
            inherited gbGeneralInfo: TcxGroupBox
              ExplicitWidth = 873
              Width = 873
              inherited edCompanyName: TcxDBTextEdit
                ExplicitHeight = 21
              end
              inherited edStreetAddress: TcxDBTextEdit
                ExplicitHeight = 21
              end
              inherited lblCompanyName: TcxLabel
                ExplicitWidth = 83
                ExplicitHeight = 17
              end
              inherited lblStreetName: TcxLabel
                ExplicitWidth = 68
                ExplicitHeight = 17
              end
              inherited lblCity: TcxLabel
                ExplicitWidth = 27
                ExplicitHeight = 17
              end
              inherited lblState: TcxLabel
                ExplicitWidth = 34
                ExplicitHeight = 17
              end
              inherited lblZip: TcxLabel
                ExplicitWidth = 22
                ExplicitHeight = 17
              end
              inherited lblPhone: TcxLabel
                ExplicitWidth = 78
                ExplicitHeight = 17
              end
              inherited lblFaxNumber: TcxLabel
                ExplicitWidth = 66
                ExplicitHeight = 17
              end
              inherited lblWebSite: TcxLabel
                Left = 642
                ExplicitLeft = 642
                ExplicitWidth = 51
                ExplicitHeight = 17
              end
              inherited cbCity: TcxDBLookupComboBox
                Properties.DropDownAutoSize = False
                Properties.DropDownListStyle = lsEditList
                ExplicitHeight = 21
              end
              inherited cbState: TcxDBLookupComboBox
                Properties.DropDownListStyle = lsEditList
                ExplicitHeight = 21
              end
              inherited edZip: TcxDBMaskEdit
                Properties.EditMask = ''
                ExplicitHeight = 21
              end
              inherited edWebSite: TcxDBHyperLinkEdit
                Left = 698
                Properties.SingleClick = True
                ExplicitLeft = 698
                ExplicitHeight = 21
              end
              inherited edOwnerName: TcxDBTextEdit
                ExplicitHeight = 21
              end
              inherited lblOwnerName: TcxLabel
                ExplicitWidth = 77
                ExplicitHeight = 17
              end
              inherited lblYearsInBusiness: TcxLabel
                ExplicitWidth = 101
                ExplicitHeight = 17
              end
              inherited edYearsInBusiness: TcxDBMaskEdit
                ExplicitHeight = 21
              end
              inherited lblNumberOfEmployees: TcxLabel
                ExplicitWidth = 85
                ExplicitHeight = 17
              end
              inherited edNumberOfEmployees: TcxDBMaskEdit
                ExplicitHeight = 21
              end
              inherited lblPlantSquareFootage: TcxLabel
                ExplicitWidth = 113
                ExplicitHeight = 17
              end
              inherited lblNumberOfPlants: TcxLabel
                ExplicitWidth = 63
                ExplicitHeight = 17
              end
              inherited edNumberOfPlants: TcxDBMaskEdit
                ExplicitHeight = 21
              end
              inherited lblYearlyRevenue: TcxLabel
                ExplicitWidth = 84
                ExplicitHeight = 17
              end
              inherited edYearlyRevenue: TcxDBCurrencyEdit
                ExplicitHeight = 21
              end
              inherited lblPlantLocations: TcxLabel
                ExplicitWidth = 100
                ExplicitHeight = 17
              end
              inherited lblWarrantyType: TcxLabel
                Top = 40
                ExplicitTop = 40
                ExplicitWidth = 94
                ExplicitHeight = 17
              end
              inherited memoWarrantyType: TcxDBMemo
                Top = 40
                ExplicitTop = 40
                ExplicitHeight = 41
                Height = 41
              end
              inherited lblLeadTime: TcxLabel
                Left = 637
                Top = 88
                ExplicitLeft = 637
                ExplicitTop = 88
                ExplicitWidth = 56
                ExplicitHeight = 17
              end
              inherited edLeadTime: TcxDBTextEdit
                Top = 88
                ExplicitTop = 88
                ExplicitHeight = 21
              end
              inherited ckbxAcceptCreditCards: TcxDBCheckBox
                Top = 112
                Properties.DisplayGrayed = '(Null)'
                ExplicitTop = 112
              end
              inherited lblAcceptCreditCards: TcxLabel
                Top = 112
                ExplicitTop = 112
                ExplicitWidth = 109
                ExplicitHeight = 17
              end
              inherited lblPaymentTerms: TcxLabel
                Top = 137
                ExplicitTop = 137
                ExplicitWidth = 82
                ExplicitHeight = 17
              end
              inherited lblCertifications: TcxLabel
                Top = 184
                ExplicitTop = 184
                ExplicitWidth = 71
                ExplicitHeight = 17
              end
              inherited memoCertifications: TcxDBMemo
                Top = 184
                ExplicitTop = 184
              end
              inherited memoPaymentTerms: TcxDBMemo
                Top = 134
                ExplicitTop = 134
              end
              inherited edPhoneNumber: TcxDBMaskEdit
                ExplicitHeight = 21
              end
              inherited edFaxNumber: TcxDBMaskEdit
                ExplicitHeight = 21
              end
              inherited lblStreet_Number: TcxLabel
                ExplicitWidth = 78
                ExplicitHeight = 17
              end
              inherited edStreet_Number: TcxDBTextEdit
                ExplicitHeight = 21
              end
              inherited cbBusiness_Type: TcxDBLookupComboBox
                ExplicitHeight = 21
              end
              inherited lblBusiness_Type: TcxLabel
                ExplicitWidth = 76
                ExplicitHeight = 17
              end
              inherited edPlantSquareFootage: TcxDBCurrencyEdit
                ExplicitHeight = 21
              end
            end
          end
          inherited ScrollBox1: TScrollBox
            Width = 873
            Height = 568
            ExplicitWidth = 873
            ExplicitHeight = 568
            inherited pnlMarkets: TPanel
              Width = 873
              StyleElements = [seFont, seClient, seBorder]
              ExplicitWidth = 873
              inherited gbMarkets: TcxGroupBox
                ExplicitWidth = 873
                Width = 873
                inherited spedPcntProduction: TcxDBSpinEdit
                  ExplicitHeight = 21
                end
                inherited lblPcntProduction: TcxLabel
                  ExplicitWidth = 73
                  ExplicitHeight = 17
                end
                inherited lblPcntCustom: TcxLabel
                  ExplicitWidth = 58
                  ExplicitHeight = 17
                end
                inherited spedPcntCustom: TcxDBSpinEdit
                  ExplicitHeight = 21
                end
                inherited lblPctnRemodel: TcxLabel
                  ExplicitWidth = 63
                  ExplicitHeight = 17
                end
                inherited spedPctnRemodel: TcxDBSpinEdit
                  ExplicitHeight = 21
                end
                inherited lblPctnCommercial: TcxLabel
                  ExplicitWidth = 76
                  ExplicitHeight = 17
                end
                inherited cpedPctnCommercial: TcxDBSpinEdit
                  ExplicitHeight = 21
                end
                inherited lblShowroomDescription: TcxLabel
                  ExplicitWidth = 114
                  ExplicitHeight = 17
                end
                inherited lblTargetTerritory: TcxLabel
                  ExplicitHeight = 17
                end
                inherited cbTargetTerritory: TcxDBLookupComboBox
                  ExplicitHeight = 21
                end
                inherited lblRegionName: TcxLabel
                  ExplicitWidth = 84
                  ExplicitHeight = 17
                end
                inherited edRegionName: TcxDBTextEdit
                  ExplicitHeight = 21
                end
              end
            end
            inherited pnlSalesProcess: TPanel
              Width = 873
              StyleElements = [seFont, seClient, seBorder]
              ExplicitWidth = 873
              inherited gbSalesProcess: TcxGroupBox
                ExplicitWidth = 873
                Width = 873
                inherited lblBidIncludes: TcxLabel
                  ExplicitWidth = 65
                  ExplicitHeight = 17
                end
                inherited ckbxDesignServiceOffered: TcxDBCheckBox
                  ExplicitWidth = 140
                  ExplicitHeight = 21
                end
                inherited ckbxChargeForDesign: TcxDBCheckBox
                  ExplicitWidth = 116
                  ExplicitHeight = 21
                end
              end
            end
            inherited pnlProductInfo: TPanel
              Width = 873
              StyleElements = [seFont, seClient, seBorder]
              ExplicitWidth = 873
              inherited gbProductInfo: TcxGroupBox
                ExplicitWidth = 873
                Width = 873
                inherited gbCabinets: TcxGroupBox
                  inherited edCabinetLines: TcxDBTextEdit
                    ExplicitHeight = 21
                  end
                  inherited lblCabinetSource: TcxLabel
                    AnchorX = 89
                  end
                  inherited cbCabinetSource: TcxDBLookupComboBox
                    ExplicitHeight = 21
                  end
                  inherited lblCabinetLines: TcxLabel
                    ExplicitWidth = 72
                    ExplicitHeight = 17
                  end
                  inherited gbConstructionTypes: TcxGroupBox
                    inherited ckbxHalfOverLayOffered: TcxDBCheckBox
                      ExplicitWidth = 91
                      ExplicitHeight = 21
                    end
                    inherited ckbxFullOverLayOffered: TcxDBCheckBox
                      ExplicitWidth = 87
                      ExplicitHeight = 21
                    end
                    inherited ckbxInsetOffered: TcxDBCheckBox
                      ExplicitHeight = 21
                    end
                    inherited ckbxBeadedInsetOffered: TcxDBCheckBox
                      ExplicitWidth = 88
                      ExplicitHeight = 21
                    end
                    inherited ckbxFramlessOffered: TcxDBCheckBox
                      ExplicitWidth = 72
                      ExplicitHeight = 21
                    end
                  end
                end
                inherited gbDoors: TcxGroupBox
                  inherited lblDoorMaker: TcxLabel
                    ExplicitWidth = 80
                    ExplicitHeight = 17
                  end
                  inherited edDoorMaker: TcxDBTextEdit
                    ExplicitHeight = 21
                  end
                  inherited lblDoorStyles: TcxLabel
                    AnchorX = 89
                  end
                end
                inherited gbFinishing: TcxGroupBox
                  inherited lblWhoFinishes: TcxLabel
                    ExplicitWidth = 71
                    ExplicitHeight = 17
                  end
                  inherited edWhoFinishes: TcxDBTextEdit
                    ExplicitHeight = 21
                  end
                  inherited gbFinishesOffered: TcxGroupBox
                    inherited ckbxClearFinishOffered: TcxDBCheckBox
                      ExplicitWidth = 49
                      ExplicitHeight = 21
                    end
                    inherited ckbxStainedFinishOffered: TcxDBCheckBox
                      ExplicitWidth = 60
                      ExplicitHeight = 21
                    end
                    inherited ckbxPaintedFinishoffered: TcxDBCheckBox
                      ExplicitWidth = 60
                      ExplicitHeight = 21
                    end
                    inherited ckbxGlazedFinishOffered: TcxDBCheckBox
                      ExplicitWidth = 56
                      ExplicitHeight = 21
                    end
                    inherited ckbxFauxFinishOffered: TcxDBCheckBox
                      ExplicitWidth = 48
                      ExplicitHeight = 21
                    end
                    inherited ckbxDistressedFinishOffered: TcxDBCheckBox
                      ExplicitWidth = 74
                      ExplicitHeight = 21
                    end
                  end
                  inherited gbTopCoats: TcxGroupBox
                    inherited ckbxLaqTopCoatOffered: TcxDBCheckBox
                      ExplicitWidth = 62
                      ExplicitHeight = 21
                    end
                    inherited ckbxCatLaqTopCoatOffered: TcxDBCheckBox
                      ExplicitWidth = 86
                      ExplicitHeight = 21
                    end
                    inherited ckbxConvVarTopCoatOffered: TcxDBCheckBox
                      ExplicitWidth = 116
                      ExplicitHeight = 21
                    end
                  end
                end
                inherited gbOther: TcxGroupBox
                  inherited ckbxReface: TcxDBCheckBox
                    ExplicitWidth = 58
                    ExplicitHeight = 21
                  end
                  inherited ckbxGarageCabinets: TcxDBCheckBox
                    ExplicitWidth = 104
                    ExplicitHeight = 21
                  end
                  inherited ckbxClosetSystems: TcxDBCheckBox
                    ExplicitWidth = 97
                    ExplicitHeight = 21
                  end
                  inherited ckbxMillwork: TcxDBCheckBox
                    ExplicitWidth = 61
                    ExplicitHeight = 21
                  end
                  inherited ckbxGlassWork: TcxDBCheckBox
                    ExplicitWidth = 49
                    ExplicitHeight = 21
                  end
                  inherited gbCounterTops: TcxGroupBox
                    inherited ckbxLamCountertops: TcxDBCheckBox
                      ExplicitWidth = 67
                      ExplicitHeight = 21
                    end
                    inherited ckbxCorionCountertops: TcxDBCheckBox
                      ExplicitWidth = 55
                      ExplicitHeight = 21
                    end
                    inherited ckbxStilestoneCountertops: TcxDBCheckBox
                      ExplicitWidth = 71
                      ExplicitHeight = 21
                    end
                    inherited ckbxGraniteCountertops: TcxDBCheckBox
                      ExplicitWidth = 59
                      ExplicitHeight = 21
                    end
                  end
                  inherited cxDBCheckBox1: TcxDBCheckBox
                    ExplicitWidth = 86
                    ExplicitHeight = 21
                  end
                end
              end
            end
            inherited pnlServiceInfo: TPanel
              Width = 873
              StyleElements = [seFont, seClient, seBorder]
              ExplicitWidth = 873
              inherited gbServiceInfo: TcxGroupBox
                ExplicitWidth = 873
                Width = 873
                inherited gbDelivery: TcxGroupBox
                  inherited ckbxSpreadCabinets: TcxDBCheckBox
                    ExplicitWidth = 103
                    ExplicitHeight = 21
                  end
                  inherited cbDeliveryTruckType: TcxDBLookupComboBox
                    ExplicitHeight = 21
                  end
                  inherited lblDeliveryTruckType: TcxLabel
                    AnchorX = 81
                  end
                end
                inherited gbInstall: TcxGroupBox
                  inherited ckbxInstallOffered: TcxDBCheckBox
                    ExplicitWidth = 94
                    ExplicitHeight = 21
                  end
                end
                inherited gbStorage: TcxGroupBox
                  inherited ckbxStorageOffered: TcxDBCheckBox
                    ExplicitWidth = 103
                    ExplicitHeight = 21
                  end
                end
                inherited cxGroupBox1: TcxGroupBox
                  inherited ckbxCustSvcDept: TcxDBCheckBox
                    ExplicitWidth = 138
                    ExplicitHeight = 21
                  end
                  inherited lblRepairLeadTime: TcxLabel
                    AnchorX = 81
                  end
                  inherited edRepairLeadTime: TcxDBTextEdit
                    ExplicitHeight = 21
                  end
                end
              end
            end
            inherited pnlPriceQuality: TPanel
              Width = 873
              StyleElements = [seFont, seClient, seBorder]
              ExplicitWidth = 873
              inherited gbPriceQuality: TcxGroupBox
                ExplicitWidth = 873
                Width = 873
                inherited lblPriceComparison: TcxLabel
                  ExplicitWidth = 140
                  ExplicitHeight = 17
                end
                inherited cbPriceComparison: TcxDBLookupComboBox
                  ExplicitHeight = 21
                end
                inherited cbQualityComparison: TcxDBLookupComboBox
                  ExplicitHeight = 21
                end
                inherited lblQualityComparison: TcxLabel
                  ExplicitWidth = 143
                  ExplicitHeight = 17
                end
              end
            end
          end
          inherited cxEditStyleControllerNormal: TcxEditStyleController
            Left = 966
            Top = 51
            PixelsPerInch = 96
          end
        end
        object pnlComments: TPanel
          Left = 0
          Top = 806
          Width = 873
          Height = 35
          Align = alBottom
          BevelOuter = bvNone
          TabOrder = 1
          object xpBarComments: TJvXPBar
            Left = 0
            Top = 0
            Width = 873
            Height = 35
            Hint = 'Click to Show/Hide Comments Grid'
            Caption = 'Comments'
            Collapsed = True
            Colors.GradientFrom = 15116940
            Colors.GradientTo = 14452580
            Colors.SeparatorColor = 14215660
            Items = <>
            OwnerDraw = False
            ShowItemFrame = False
            RoundedItemFrame = 0
            OnCollapsedChange = xpBarCommentsCollapsedChange
            Align = alTop
            ParentShowHint = False
            ShowHint = True
          end
          object grdComments: TcxGrid
            Left = 0
            Top = 35
            Width = 873
            Height = 0
            Align = alClient
            TabOrder = 1
            object grdCommentsDBTableViewComments: TcxGridDBTableView
              OnKeyDown = grdCommentsDBTableViewCommentsKeyDown
              OnCanFocusRecord = grdCommentsDBTableViewCommentsCanFocusRecord
              OnEditing = grdCommentsDBTableViewCommentsEditing
              OnEditKeyDown = grdCommentsDBTableViewCommentsEditKeyDown
              DataController.DataSource = dmLeads.dsComments
              NewItemRow.InfoText = 'Click here to add new comments'
              NewItemRow.Visible = True
              OptionsView.CellAutoHeight = True
              OptionsView.GroupByBox = False
              OnColumnHeaderClick = grdCommentsDBTableViewCommentsColumnHeaderClick
              OnCustomDrawColumnHeader = grdCommentsDBTableViewCommentsCustomDrawColumnHeader
              object grdCommentsDBTableViewCommentsID: TcxGridDBColumn
                DataBinding.FieldName = 'ID'
                Visible = False
              end
              object grdCommentsDBTableViewCommentsCompetitorID: TcxGridDBColumn
                DataBinding.FieldName = 'CompetitorID'
                Visible = False
                Width = 100
              end
              object grdCommentsDBTableViewCommentsDate: TcxGridDBColumn
                DataBinding.FieldName = 'Date'
                Options.Editing = False
                Width = 127
              end
              object grdCommentsDBTableViewCommentsUserID: TcxGridDBColumn
                DataBinding.FieldName = 'UserID'
                Options.Editing = False
                Width = 136
              end
              object grdCommentsDBTableViewCommentsCategory: TcxGridDBColumn
                DataBinding.FieldName = 'Category'
                PropertiesClassName = 'TcxLookupComboBoxProperties'
                Properties.KeyFieldNames = 'ID'
                Properties.ListColumns = <
                  item
                    FieldName = 'Name'
                  end>
                Properties.ListSource = dmLeads.dsComment_Options
                Width = 142
              end
              object grdCommentsDBTableViewCommentsComments: TcxGridDBColumn
                DataBinding.FieldName = 'Comments'
                PropertiesClassName = 'TcxMemoProperties'
                Width = 150
              end
            end
            object grdCommentsLevel1: TcxGridLevel
              GridView = grdCommentsDBTableViewComments
            end
          end
        end
        object cbCompanyStatus: TcxDBComboBox
          Left = 400
          Top = 15
          DataBinding.DataField = 'CompanyStatus'
          DataBinding.DataSource = dmLeads.dsCompetitors
          Properties.DropDownListStyle = lsFixedList
          Properties.Items.Strings = (
            'Active'
            'Closed')
          TabOrder = 2
          Width = 153
        end
        object lblCompanyStatus: TcxLabel
          Left = 307
          Top = 17
          Caption = 'Company Status:'
          TabOrder = 3
        end
      end
    end
    object tabAnalytics: TcxTabSheet
      Caption = 'Analytics'
      Color = clBtnFace
      ImageIndex = 1
      ParentColor = False
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
    end
    object tabLostJobHistory: TcxTabSheet
      Caption = 'Lost Job History'
      ImageIndex = 2
      inline frameLostJobs1: TframeLostJobs
        Left = 0
        Top = 0
        Width = 873
        Height = 841
        Align = alClient
        TabOrder = 0
        ExplicitWidth = 873
        ExplicitHeight = 841
        inherited grdLostJobs: TcxGrid
          Width = 873
          Height = 841
          ExplicitWidth = 873
          ExplicitHeight = 841
          inherited grdLostJobsDBTableViewLostJobHistory: TcxGridDBTableView
            DataController.Summary.DefaultGroupSummaryItems = <
              item
                Format = '$,0;($,0)'
                Kind = skSum
                Position = spFooter
                Column = frameLostJobs1.grdLostJobsDBTableViewLostJobHistorybidamount
              end
              item
                Format = '0,;(0,)'
                Kind = skCount
                Position = spFooter
                Column = frameLostJobs1.grdLostJobsDBTableViewLostJobHistorySales_Initial
              end>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = '0,;(0,)'
                Kind = skCount
                Column = frameLostJobs1.grdLostJobsDBTableViewLostJobHistorySales_Initial
              end
              item
                Format = '$,0;($,0)'
                Kind = skSum
                Column = frameLostJobs1.grdLostJobsDBTableViewLostJobHistorybidamount
              end>
          end
        end
        inherited imgLstSortGlyphs: TcxImageList
          FormatVersion = 1
        end
      end
    end
  end
end
