object frameCompetitorDataEntry: TframeCompetitorDataEntry
  Left = 0
  Top = 0
  Width = 451
  Height = 304
  Align = alClient
  TabOrder = 0
  object pnlGeneralInfo: TPanel
    Left = 0
    Top = 0
    Width = 451
    Height = 238
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object gbGeneralInfo: TcxGroupBox
      Left = 0
      Top = 0
      Align = alClient
      Caption = 'General Information'
      TabOrder = 0
      Height = 238
      Width = 451
      object edCompanyName: TcxDBTextEdit
        Left = 96
        Top = 16
        DataBinding.DataField = 'CompanyName'
        DataBinding.DataSource = dmLeads.dsCompetitors
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 0
        Width = 153
      end
      object edStreetAddress: TcxDBTextEdit
        Left = 96
        Top = 88
        DataBinding.DataField = 'Address'
        DataBinding.DataSource = dmLeads.dsCompetitors
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 3
        Width = 153
      end
      object lblCompanyName: TcxLabel
        Left = 8
        Top = 16
        Caption = 'Company Name:'
      end
      object lblStreetName: TcxLabel
        Left = 24
        Top = 88
        Caption = 'Street Name:'
      end
      object lblCity: TcxLabel
        Left = 64
        Top = 112
        Caption = 'City:'
      end
      object lblState: TcxLabel
        Left = 57
        Top = 136
        Caption = 'State:'
      end
      object lblZip: TcxLabel
        Left = 69
        Top = 160
        Caption = 'Zip:'
      end
      object lblPhone: TcxLabel
        Left = 13
        Top = 184
        Caption = 'Phone Number:'
      end
      object lblFaxNumber: TcxLabel
        Left = 25
        Top = 208
        Caption = 'Fax Number:'
      end
      object lblWebSite: TcxLabel
        Left = 344
        Top = 16
        Caption = 'Web Site:'
      end
      object cbCity: TcxDBLookupComboBox
        Left = 96
        Top = 112
        DataBinding.DataField = 'City'
        DataBinding.DataSource = dmLeads.dsCompetitors
        Properties.DropDownAutoSize = True
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            SortOrder = soAscending
            FieldName = 'City'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dmLeads.dsCities
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 4
        Width = 153
      end
      object cbState: TcxDBLookupComboBox
        Left = 96
        Top = 136
        DataBinding.DataField = 'State'
        DataBinding.DataSource = dmLeads.dsCompetitors
        Properties.KeyFieldNames = 'Abbreviation'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListOptions.AnsiSort = True
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dmLeads.dsStates
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 5
        Width = 153
      end
      object edZip: TcxDBMaskEdit
        Left = 96
        Top = 160
        DataBinding.DataField = 'Zip'
        DataBinding.DataSource = dmLeads.dsCompetitors
        Properties.MaskKind = emkRegExpr
        Properties.EditMask = '\d\d\d\d\d (- \d\d\d\d)?'
        Properties.MaxLength = 0
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 6
        Width = 153
      end
      object edWebSite: TcxDBHyperLinkEdit
        Left = 400
        Top = 16
        DataBinding.DataField = 'WebSiteURL'
        DataBinding.DataSource = dmLeads.dsCompetitors
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 9
        Width = 153
      end
      object edOwnerName: TcxDBTextEdit
        Left = 400
        Top = 40
        DataBinding.DataField = 'OwnerName'
        DataBinding.DataSource = dmLeads.dsCompetitors
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 10
        Width = 153
      end
      object lblOwnerName: TcxLabel
        Left = 318
        Top = 40
        Caption = 'Owner'#39's Name:'
      end
      object lblYearsInBusiness: TcxLabel
        Left = 294
        Top = 64
        Caption = '# Years in Business:'
        ParentColor = False
        Style.Color = clBtnFace
      end
      object edYearsInBusiness: TcxDBMaskEdit
        Left = 400
        Top = 64
        DataBinding.DataField = 'YearsInBusiness'
        DataBinding.DataSource = dmLeads.dsCompetitors
        Properties.MaskKind = emkRegExpr
        Properties.EditMask = '\d+'
        Properties.MaxLength = 0
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 11
        Width = 153
      end
      object lblNumberOfEmployees: TcxLabel
        Left = 310
        Top = 112
        Caption = '# Of Employees:'
        ParentColor = False
        Style.Color = clBtnFace
      end
      object edNumberOfEmployees: TcxDBMaskEdit
        Left = 400
        Top = 112
        DataBinding.DataField = 'NumberOfEmployees'
        DataBinding.DataSource = dmLeads.dsCompetitors
        Properties.MaskKind = emkRegExpr
        Properties.EditMask = '\d+'
        Properties.MaxLength = 0
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 13
        Width = 153
      end
      object lblPlantSquareFootage: TcxLabel
        Left = 282
        Top = 136
        Caption = 'Total SF of Mfg Plants:'
        ParentColor = False
        Style.Color = clBtnFace
      end
      object lblNumberOfPlants: TcxLabel
        Left = 334
        Top = 160
        Caption = '# Of Plants:'
        ParentColor = False
        Style.Color = clBtnFace
      end
      object edNumberOfPlants: TcxDBMaskEdit
        Left = 400
        Top = 160
        DataBinding.DataField = 'NumberOfPlants'
        DataBinding.DataSource = dmLeads.dsCompetitors
        Properties.MaskKind = emkRegExpr
        Properties.EditMask = '\d+'
        Properties.MaxLength = 0
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 15
        Width = 153
      end
      object lblYearlyRevenue: TcxLabel
        Left = 311
        Top = 88
        Caption = 'Yearly Revenue:'
        ParentColor = False
        Style.Color = clBtnFace
      end
      object edYearlyRevenue: TcxDBCurrencyEdit
        Left = 400
        Top = 88
        DataBinding.DataField = 'YearlyRevenue'
        DataBinding.DataSource = dmLeads.dsCompetitors
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 12
        Width = 153
      end
      object lblPlantLocations: TcxLabel
        Left = 295
        Top = 184
        Caption = 'Locations Of Plants:'
        ParentColor = False
        Style.Color = clBtnFace
      end
      object memoPlantLocations: TcxDBMemo
        Left = 400
        Top = 184
        DataBinding.DataField = 'PlantLocations'
        DataBinding.DataSource = dmLeads.dsCompetitors
        Properties.ScrollBars = ssVertical
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 16
        Height = 49
        Width = 153
      end
      object lblWarrantyType: TcxLabel
        Left = 603
        Top = 16
        Caption = 'Type of Warranty:'
        ParentColor = False
        Style.Color = clBtnFace
      end
      object memoWarrantyType: TcxDBMemo
        Left = 698
        Top = 16
        DataBinding.DataField = 'WarrantyType'
        DataBinding.DataSource = dmLeads.dsCompetitors
        Properties.ScrollBars = ssVertical
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 17
        Height = 49
        Width = 153
      end
      object lblLeadTime: TcxLabel
        Left = 635
        Top = 69
        Caption = 'Lead Time:'
      end
      object edLeadTime: TcxDBTextEdit
        Left = 698
        Top = 69
        DataBinding.DataField = 'LeadTime'
        DataBinding.DataSource = dmLeads.dsCompetitors
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 18
        Width = 153
      end
      object ckbxAcceptCreditCards: TcxDBCheckBox
        Left = 694
        Top = 93
        DataBinding.DataField = 'AcceptCreditCards'
        DataBinding.DataSource = dmLeads.dsCompetitors
        Properties.NullStyle = nssInactive
        Properties.ValueChecked = '1'
        Properties.ValueUnchecked = '0'
        TabOrder = 19
      end
      object lblAcceptCreditCards: TcxLabel
        Left = 586
        Top = 93
        Caption = 'Accepts Credit Cards:'
      end
      object lblPaymentTerms: TcxLabel
        Left = 612
        Top = 118
        Caption = 'Payment Terms:'
      end
      object lblCertifications: TcxLabel
        Left = 625
        Top = 165
        Caption = 'Certifications:'
        ParentColor = False
        Style.Color = clBtnFace
      end
      object memoCertifications: TcxDBMemo
        Left = 698
        Top = 165
        DataBinding.DataField = 'Certifications'
        DataBinding.DataSource = dmLeads.dsCompetitors
        Properties.ScrollBars = ssVertical
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 21
        Height = 49
        Width = 153
      end
      object memoPaymentTerms: TcxDBMemo
        Left = 698
        Top = 115
        DataBinding.DataField = 'PaymentTerms'
        DataBinding.DataSource = dmLeads.dsCompetitors
        Properties.ScrollBars = ssVertical
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 20
        Height = 49
        Width = 153
      end
      object edPhoneNumber: TcxDBMaskEdit
        Left = 96
        Top = 184
        DataBinding.DataField = 'PhoneNumber'
        DataBinding.DataSource = dmLeads.dsCompetitors
        Properties.EditMask = '!\(999\)000-0000;1;_'
        Properties.MaxLength = 0
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 7
        Width = 153
      end
      object edFaxNumber: TcxDBMaskEdit
        Left = 96
        Top = 208
        DataBinding.DataField = 'FaxNumber'
        DataBinding.DataSource = dmLeads.dsCompetitors
        Properties.EditMask = '!\(999\)000-0000;1;_'
        Properties.MaxLength = 0
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 8
        Width = 153
      end
      object lblStreet_Number: TcxLabel
        Left = 15
        Top = 64
        Caption = 'Street Number:'
      end
      object edStreet_Number: TcxDBTextEdit
        Left = 96
        Top = 64
        DataBinding.DataField = 'Street_Number'
        DataBinding.DataSource = dmLeads.dsCompetitors
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 2
        Width = 153
      end
      object cbBusiness_Type: TcxDBLookupComboBox
        Left = 96
        Top = 40
        DataBinding.DataField = 'Business_Type'
        DataBinding.DataSource = dmLeads.dsCompetitors
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.AnsiSort = True
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dmLeads.dsBusiness_Types
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 1
        Width = 153
      end
      object lblBusiness_Type: TcxLabel
        Left = 14
        Top = 40
        Caption = 'Business Type:'
      end
      object edPlantSquareFootage: TcxDBCurrencyEdit
        Left = 400
        Top = 136
        DataBinding.DataField = 'PlantSquareFootage'
        DataBinding.DataSource = dmLeads.dsCompetitors
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        Properties.EditFormat = ',0;(,0)'
        Properties.UseDisplayFormatWhenEditing = True
        Properties.UseThousandSeparator = True
        Style.StyleController = cxEditStyleControllerNormal
        TabOrder = 14
        Width = 153
      end
    end
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 238
    Width = 451
    Height = 66
    VertScrollBar.Smooth = True
    VertScrollBar.Tracking = True
    Align = alClient
    BevelInner = bvNone
    BevelOuter = bvNone
    BorderStyle = bsNone
    TabOrder = 1
    object pnlMarkets: TPanel
      Left = 0
      Top = 0
      Width = 434
      Height = 69
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 0
      object gbMarkets: TcxGroupBox
        Left = 0
        Top = 0
        Align = alClient
        Caption = 'Markets'
        TabOrder = 0
        Height = 69
        Width = 434
        object spedPcntProduction: TcxDBSpinEdit
          Left = 96
          Top = 16
          DataBinding.DataField = 'PcntProduction'
          DataBinding.DataSource = dmLeads.dsCompetitors
          Properties.MaxValue = 100.000000000000000000
          Style.StyleController = cxEditStyleControllerNormal
          TabOrder = 0
          Width = 65
        end
        object lblPcntProduction: TcxLabel
          Left = 16
          Top = 18
          Caption = '% Production:'
        end
        object lblPcntCustom: TcxLabel
          Left = 31
          Top = 42
          Caption = '% Custom:'
        end
        object spedPcntCustom: TcxDBSpinEdit
          Left = 96
          Top = 40
          DataBinding.DataField = 'PcntCustom'
          DataBinding.DataSource = dmLeads.dsCompetitors
          Properties.MaxValue = 100.000000000000000000
          Style.StyleController = cxEditStyleControllerNormal
          TabOrder = 3
          Width = 65
        end
        object lblPctnRemodel: TcxLabel
          Left = 181
          Top = 18
          Caption = '% Remodel:'
        end
        object spedPctnRemodel: TcxDBSpinEdit
          Left = 256
          Top = 16
          DataBinding.DataField = 'PctnRemodel'
          DataBinding.DataSource = dmLeads.dsCompetitors
          Properties.MaxValue = 100.000000000000000000
          Style.StyleController = cxEditStyleControllerNormal
          TabOrder = 5
          Width = 65
        end
        object lblPctnCommercial: TcxLabel
          Left = 168
          Top = 42
          Caption = '% Commercial:'
        end
        object cpedPctnCommercial: TcxDBSpinEdit
          Left = 256
          Top = 40
          DataBinding.DataField = 'PctnCommercial'
          DataBinding.DataSource = dmLeads.dsCompetitors
          Properties.MaxValue = 100.000000000000000000
          Style.StyleController = cxEditStyleControllerNormal
          TabOrder = 7
          Width = 65
        end
        object lblShowroomDescription: TcxLabel
          Left = 327
          Top = 16
          Caption = 'Showroom Description:'
          ParentColor = False
          Style.Color = clBtnFace
        end
        object memoShowroomDescription: TcxDBMemo
          Left = 448
          Top = 16
          DataBinding.DataField = 'ShowroomDescription'
          DataBinding.DataSource = dmLeads.dsCompetitors
          Properties.ScrollBars = ssVertical
          Style.StyleController = cxEditStyleControllerNormal
          TabOrder = 9
          Height = 49
          Width = 153
        end
        object lblTargetTerritory: TcxLabel
          Left = 608
          Top = 16
          Caption = 'Target Territory:'
        end
        object cbTargetTerritory: TcxDBLookupComboBox
          Left = 696
          Top = 16
          DataBinding.DataField = 'TargetTerritory'
          DataBinding.DataSource = dmLeads.dsCompetitors
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Name'
            end>
          Properties.ListOptions.AnsiSort = True
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dmLeads.dsTerritories
          Style.StyleController = cxEditStyleControllerNormal
          TabOrder = 11
          Width = 153
        end
        object lblRegionName: TcxLabel
          Left = 609
          Top = 40
          Caption = 'Region/Country:'
        end
        object edRegionName: TcxDBTextEdit
          Left = 696
          Top = 40
          DataBinding.DataField = 'RegionName'
          DataBinding.DataSource = dmLeads.dsCompetitors
          Style.StyleController = cxEditStyleControllerNormal
          TabOrder = 13
          Width = 153
        end
      end
    end
    object pnlSalesProcess: TPanel
      Left = 0
      Top = 69
      Width = 434
      Height = 70
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 1
      object gbSalesProcess: TcxGroupBox
        Left = 0
        Top = 0
        Align = alClient
        Caption = 'Sales Process'
        TabOrder = 0
        Height = 70
        Width = 434
        object lblBidIncludes: TcxLabel
          Left = 25
          Top = 16
          Caption = 'Bid Includes:'
          ParentColor = False
          Style.Color = clBtnFace
        end
        object memoBidIncludes: TcxDBMemo
          Left = 96
          Top = 16
          DataBinding.DataField = 'BidIncludes'
          DataBinding.DataSource = dmLeads.dsCompetitors
          Properties.ScrollBars = ssVertical
          Style.StyleController = cxEditStyleControllerNormal
          TabOrder = 1
          Height = 49
          Width = 153
        end
        object ckbxDesignServiceOffered: TcxDBCheckBox
          Left = 320
          Top = 14
          Caption = 'Design Service Offered?'
          DataBinding.DataField = 'DesignServiceOffered'
          DataBinding.DataSource = dmLeads.dsCompetitors
          Properties.DisplayGrayed = 'NULL'
          Properties.NullStyle = nssInactive
          Properties.ValueChecked = '1'
          Properties.ValueUnchecked = '0'
          TabOrder = 2
        end
        object ckbxChargeForDesign: TcxDBCheckBox
          Left = 320
          Top = 38
          Caption = 'Charge for Design?'
          DataBinding.DataField = 'ChargeForDesign'
          DataBinding.DataSource = dmLeads.dsCompetitors
          Properties.DisplayGrayed = '(Null)'
          Properties.NullStyle = nssInactive
          Properties.ValueChecked = '1'
          Properties.ValueUnchecked = '0'
          TabOrder = 3
        end
      end
    end
    object pnlProductInfo: TPanel
      Left = 0
      Top = 139
      Width = 434
      Height = 281
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 2
      object gbProductInfo: TcxGroupBox
        Left = 0
        Top = 0
        Align = alClient
        Caption = 'Product Information'
        TabOrder = 0
        Height = 281
        Width = 434
        object gbCabinets: TcxGroupBox
          Left = 7
          Top = 13
          Caption = 'Cabinets:'
          TabOrder = 0
          Height = 171
          Width = 253
          object edCabinetLines: TcxDBTextEdit
            Left = 96
            Top = 43
            DataBinding.DataField = 'CabinetLines'
            DataBinding.DataSource = dmLeads.dsCompetitors
            Style.StyleController = cxEditStyleControllerNormal
            TabOrder = 1
            Width = 153
          end
          object lblCabinetSource: TcxLabel
            Left = 6
            Top = 13
            AutoSize = False
            Caption = 'Make/Distribute Cabinets:'
            Properties.Alignment.Horz = taRightJustify
            Properties.WordWrap = True
            Height = 31
            Width = 83
            AnchorX = 89
          end
          object cbCabinetSource: TcxDBLookupComboBox
            Left = 96
            Top = 19
            DataBinding.DataField = 'CabinetSource'
            DataBinding.DataSource = dmLeads.dsCompetitors
            Properties.KeyFieldNames = 'ID'
            Properties.ListColumns = <
              item
                FieldName = 'Name'
              end>
            Properties.ListOptions.AnsiSort = True
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dmLeads.dsCabinet_Sources
            Style.StyleController = cxEditStyleControllerNormal
            TabOrder = 0
            Width = 153
          end
          object lblCabinetLines: TcxLabel
            Left = 18
            Top = 43
            Caption = 'Cabinet Lines:'
          end
          object gbConstructionTypes: TcxGroupBox
            Left = 8
            Top = 65
            Caption = 'Construction Types Offered:'
            TabOrder = 2
            Height = 99
            Width = 238
            object ckbxHalfOverLayOffered: TcxDBCheckBox
              Left = 24
              Top = 14
              Caption = '1/2" Over Lay'
              DataBinding.DataField = 'HalfOverLayOffered'
              DataBinding.DataSource = dmLeads.dsCompetitors
              Properties.DisplayGrayed = '(Null)'
              Properties.NullStyle = nssInactive
              Properties.ValueChecked = '1'
              Properties.ValueUnchecked = '0'
              TabOrder = 0
            end
            object ckbxFullOverLayOffered: TcxDBCheckBox
              Left = 24
              Top = 29
              Caption = 'Full Over Lay'
              DataBinding.DataField = 'FullOverLayOffered'
              DataBinding.DataSource = dmLeads.dsCompetitors
              Properties.DisplayGrayed = '(Null)'
              Properties.NullStyle = nssInactive
              Properties.ValueChecked = '1'
              Properties.ValueUnchecked = '0'
              TabOrder = 1
            end
            object ckbxInsetOffered: TcxDBCheckBox
              Left = 24
              Top = 45
              Caption = 'Inset'
              DataBinding.DataField = 'InsetOffered'
              DataBinding.DataSource = dmLeads.dsCompetitors
              Properties.DisplayGrayed = '(Null)'
              Properties.NullStyle = nssInactive
              Properties.ValueChecked = '1'
              Properties.ValueUnchecked = '0'
              TabOrder = 2
            end
            object ckbxBeadedInsetOffered: TcxDBCheckBox
              Left = 24
              Top = 61
              Caption = 'Beaded Inset'
              DataBinding.DataField = 'BeadedInsetOffered'
              DataBinding.DataSource = dmLeads.dsCompetitors
              Properties.DisplayGrayed = '(Null)'
              Properties.NullStyle = nssInactive
              Properties.ValueChecked = '1'
              Properties.ValueUnchecked = '0'
              TabOrder = 3
            end
            object ckbxFramlessOffered: TcxDBCheckBox
              Left = 24
              Top = 77
              Caption = 'Frameless'
              DataBinding.DataField = 'FramlessOffered'
              DataBinding.DataSource = dmLeads.dsCompetitors
              Properties.DisplayGrayed = '(Null)'
              Properties.NullStyle = nssInactive
              Properties.ValueChecked = '1'
              Properties.ValueUnchecked = '0'
              TabOrder = 4
            end
          end
        end
        object gbDoors: TcxGroupBox
          Left = 7
          Top = 183
          Caption = 'Doors:'
          TabOrder = 1
          Height = 93
          Width = 253
          object lblDoorMaker: TcxLabel
            Left = 9
            Top = 16
            Caption = 'Doors Made By:'
          end
          object edDoorMaker: TcxDBTextEdit
            Left = 96
            Top = 16
            DataBinding.DataField = 'DoorMaker'
            DataBinding.DataSource = dmLeads.dsCompetitors
            Style.StyleController = cxEditStyleControllerNormal
            TabOrder = 0
            Width = 153
          end
          object memoDoorStyles: TcxDBMemo
            Left = 96
            Top = 40
            DataBinding.DataField = 'DoorStyles'
            DataBinding.DataSource = dmLeads.dsCompetitors
            Properties.ScrollBars = ssVertical
            Style.StyleController = cxEditStyleControllerNormal
            TabOrder = 1
            Height = 49
            Width = 153
          end
          object lblDoorStyles: TcxLabel
            Left = 25
            Top = 38
            AutoSize = False
            Caption = 'Door Styles Offered:'
            ParentColor = False
            Style.Color = clBtnFace
            Properties.Alignment.Horz = taRightJustify
            Properties.WordWrap = True
            Height = 31
            Width = 64
            AnchorX = 89
          end
        end
        object gbFinishing: TcxGroupBox
          Left = 263
          Top = 13
          Caption = 'Finish:'
          TabOrder = 2
          Height = 170
          Width = 247
          object lblWhoFinishes: TcxLabel
            Left = 8
            Top = 16
            Caption = 'Who Finishes:'
          end
          object edWhoFinishes: TcxDBTextEdit
            Left = 86
            Top = 16
            DataBinding.DataField = 'WhoFinishes'
            DataBinding.DataSource = dmLeads.dsCompetitors
            Style.StyleController = cxEditStyleControllerNormal
            TabOrder = 0
            Width = 153
          end
          object gbFinishesOffered: TcxGroupBox
            Left = 14
            Top = 38
            Caption = 'Types of Finishes Offered:'
            TabOrder = 1
            Height = 68
            Width = 225
            object ckbxClearFinishOffered: TcxDBCheckBox
              Left = 24
              Top = 14
              Caption = 'Clear'
              DataBinding.DataField = 'ClearFinishOffered'
              DataBinding.DataSource = dmLeads.dsCompetitors
              Properties.DisplayGrayed = '(Null)'
              Properties.NullStyle = nssInactive
              Properties.ValueChecked = '1'
              Properties.ValueUnchecked = '0'
              TabOrder = 0
            end
            object ckbxStainedFinishOffered: TcxDBCheckBox
              Left = 24
              Top = 29
              Caption = 'Stained'
              DataBinding.DataField = 'StainedFinishOffered'
              DataBinding.DataSource = dmLeads.dsCompetitors
              Properties.DisplayGrayed = '(Null)'
              Properties.NullStyle = nssInactive
              Properties.ValueChecked = '1'
              Properties.ValueUnchecked = '0'
              TabOrder = 1
            end
            object ckbxPaintedFinishoffered: TcxDBCheckBox
              Left = 24
              Top = 45
              Caption = 'Painted'
              DataBinding.DataField = 'PaintedFinishoffered'
              DataBinding.DataSource = dmLeads.dsCompetitors
              Properties.DisplayGrayed = '(Null)'
              Properties.NullStyle = nssInactive
              Properties.ValueChecked = '1'
              Properties.ValueUnchecked = '0'
              TabOrder = 2
            end
            object ckbxGlazedFinishOffered: TcxDBCheckBox
              Left = 122
              Top = 13
              Caption = 'Glazed'
              DataBinding.DataField = 'GlazedFinishOffered'
              DataBinding.DataSource = dmLeads.dsCompetitors
              Properties.DisplayGrayed = '(Null)'
              Properties.NullStyle = nssInactive
              Properties.ValueChecked = '1'
              Properties.ValueUnchecked = '0'
              TabOrder = 3
            end
            object ckbxFauxFinishOffered: TcxDBCheckBox
              Left = 122
              Top = 29
              Caption = 'Faux'
              DataBinding.DataField = 'FauxFinishOffered'
              DataBinding.DataSource = dmLeads.dsCompetitors
              Properties.DisplayGrayed = '(Null)'
              Properties.NullStyle = nssInactive
              Properties.ValueChecked = '1'
              Properties.ValueUnchecked = '0'
              TabOrder = 4
            end
            object ckbxDistressedFinishOffered: TcxDBCheckBox
              Left = 122
              Top = 45
              Caption = 'Distressed'
              DataBinding.DataField = 'DistressedFinishOffered'
              DataBinding.DataSource = dmLeads.dsCompetitors
              Properties.DisplayGrayed = '(Null)'
              Properties.NullStyle = nssInactive
              Properties.ValueChecked = '1'
              Properties.ValueUnchecked = '0'
              TabOrder = 5
            end
          end
          object gbTopCoats: TcxGroupBox
            Left = 14
            Top = 110
            Caption = 'Top Coats Offered:'
            TabOrder = 2
            Height = 51
            Width = 225
            object ckbxLaqTopCoatOffered: TcxDBCheckBox
              Left = 24
              Top = 14
              Caption = 'Lacquer'
              DataBinding.DataField = 'LaqTopCoatOffered'
              DataBinding.DataSource = dmLeads.dsCompetitors
              Properties.DisplayGrayed = '(Null)'
              Properties.NullStyle = nssInactive
              Properties.ValueChecked = '1'
              Properties.ValueUnchecked = '0'
              TabOrder = 0
            end
            object ckbxCatLaqTopCoatOffered: TcxDBCheckBox
              Left = 122
              Top = 13
              Caption = 'Cat. Lacquer'
              DataBinding.DataField = 'CatLaqTopCoatOffered'
              DataBinding.DataSource = dmLeads.dsCompetitors
              Properties.DisplayGrayed = '(Null)'
              Properties.NullStyle = nssInactive
              Properties.ValueChecked = '1'
              Properties.ValueUnchecked = '0'
              TabOrder = 2
            end
            object ckbxConvVarTopCoatOffered: TcxDBCheckBox
              Left = 24
              Top = 29
              Caption = 'Conversion Varnish'
              DataBinding.DataField = 'ConvVarTopCoatOffered'
              DataBinding.DataSource = dmLeads.dsCompetitors
              Properties.DisplayGrayed = '(Null)'
              Properties.NullStyle = nssInactive
              Properties.ValueChecked = '1'
              Properties.ValueUnchecked = '0'
              TabOrder = 1
            end
          end
        end
        object gbOther: TcxGroupBox
          Left = 513
          Top = 13
          Caption = 'Other:'
          TabOrder = 3
          Height = 170
          Width = 247
          object ckbxReface: TcxDBCheckBox
            Left = 24
            Top = 15
            Caption = 'Reface'
            DataBinding.DataField = 'Reface'
            DataBinding.DataSource = dmLeads.dsCompetitors
            Properties.DisplayGrayed = '(Null)'
            Properties.NullStyle = nssInactive
            Properties.ValueChecked = '1'
            Properties.ValueUnchecked = '0'
            TabOrder = 0
          end
          object ckbxGarageCabinets: TcxDBCheckBox
            Left = 24
            Top = 31
            Caption = 'Garage Cabinets'
            DataBinding.DataField = 'GarageCabinets'
            DataBinding.DataSource = dmLeads.dsCompetitors
            Properties.DisplayGrayed = '(Null)'
            Properties.NullStyle = nssInactive
            Properties.ValueChecked = '1'
            Properties.ValueUnchecked = '0'
            TabOrder = 1
          end
          object ckbxClosetSystems: TcxDBCheckBox
            Left = 24
            Top = 47
            Caption = 'Closet Systems'
            DataBinding.DataField = 'ClosetSystems'
            DataBinding.DataSource = dmLeads.dsCompetitors
            Properties.DisplayGrayed = '(Null)'
            Properties.NullStyle = nssInactive
            Properties.ValueChecked = '1'
            Properties.ValueUnchecked = '0'
            TabOrder = 2
          end
          object ckbxMillwork: TcxDBCheckBox
            Left = 24
            Top = 139
            Caption = 'Millwork'
            DataBinding.DataField = 'Millwork'
            DataBinding.DataSource = dmLeads.dsCompetitors
            Properties.DisplayGrayed = '(Null)'
            Properties.NullStyle = nssInactive
            Properties.ValueChecked = '1'
            Properties.ValueUnchecked = '0'
            TabOrder = 4
          end
          object ckbxGlassWork: TcxDBCheckBox
            Left = 136
            Top = 139
            Caption = 'Glass'
            DataBinding.DataField = 'GlassWork'
            DataBinding.DataSource = dmLeads.dsCompetitors
            Properties.DisplayGrayed = '(Null)'
            Properties.NullStyle = nssInactive
            Properties.ValueChecked = '1'
            Properties.ValueUnchecked = '0'
            TabOrder = 5
          end
          object gbCounterTops: TcxGroupBox
            Left = 28
            Top = 83
            Caption = 'Types of Counter Tops Offered:'
            TabOrder = 3
            Height = 53
            Width = 208
            object ckbxLamCountertops: TcxDBCheckBox
              Left = 24
              Top = 14
              Caption = 'Laminate'
              DataBinding.DataField = 'LamCountertops'
              DataBinding.DataSource = dmLeads.dsCompetitors
              Properties.DisplayGrayed = '(Null)'
              Properties.NullStyle = nssInactive
              Properties.ValueChecked = '1'
              Properties.ValueUnchecked = '0'
              TabOrder = 0
            end
            object ckbxCorionCountertops: TcxDBCheckBox
              Left = 24
              Top = 29
              Caption = 'Corion'
              DataBinding.DataField = 'CorionCountertops'
              DataBinding.DataSource = dmLeads.dsCompetitors
              Properties.DisplayGrayed = '(Null)'
              Properties.NullStyle = nssInactive
              Properties.ValueChecked = '1'
              Properties.ValueUnchecked = '0'
              TabOrder = 1
            end
            object ckbxStilestoneCountertops: TcxDBCheckBox
              Left = 122
              Top = 13
              Caption = 'Stilestone'
              DataBinding.DataField = 'StilestoneCountertops'
              DataBinding.DataSource = dmLeads.dsCompetitors
              Properties.DisplayGrayed = '(Null)'
              Properties.NullStyle = nssInactive
              Properties.ValueChecked = '1'
              Properties.ValueUnchecked = '0'
              TabOrder = 2
            end
            object ckbxGraniteCountertops: TcxDBCheckBox
              Left = 122
              Top = 29
              Caption = 'Granite'
              DataBinding.DataField = 'GraniteCountertops'
              DataBinding.DataSource = dmLeads.dsCompetitors
              Properties.DisplayGrayed = '(Null)'
              Properties.NullStyle = nssInactive
              Properties.ValueChecked = '1'
              Properties.ValueUnchecked = '0'
              TabOrder = 3
            end
          end
          object cxDBCheckBox1: TcxDBCheckBox
            Left = 24
            Top = 63
            Caption = 'Solid Surface'
            DataBinding.DataField = 'Countertops'
            DataBinding.DataSource = dmLeads.dsCompetitors
            Properties.DisplayGrayed = '(Null)'
            Properties.NullStyle = nssInactive
            Properties.ValueChecked = '1'
            Properties.ValueUnchecked = '0'
            TabOrder = 6
          end
        end
      end
    end
    object pnlServiceInfo: TPanel
      Left = 0
      Top = 420
      Width = 434
      Height = 86
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 3
      object gbServiceInfo: TcxGroupBox
        Left = 0
        Top = 0
        Align = alClient
        Caption = 'Service Information'
        TabOrder = 0
        Height = 86
        Width = 434
        object gbDelivery: TcxGroupBox
          Left = 7
          Top = 13
          Caption = 'Delivery:'
          TabOrder = 0
          Height = 67
          Width = 253
          object ckbxSpreadCabinets: TcxDBCheckBox
            Left = 8
            Top = 43
            Caption = 'Spread Cabinets'
            DataBinding.DataField = 'SpreadCabinets'
            DataBinding.DataSource = dmLeads.dsCompetitors
            Properties.DisplayGrayed = '(Null)'
            Properties.NullStyle = nssInactive
            Properties.ValueChecked = '1'
            Properties.ValueUnchecked = '0'
            TabOrder = 0
          end
          object cbDeliveryTruckType: TcxDBLookupComboBox
            Left = 87
            Top = 19
            DataBinding.DataField = 'DeliveryTruckType'
            DataBinding.DataSource = dmLeads.dsCompetitors
            Properties.KeyFieldNames = 'ID'
            Properties.ListColumns = <
              item
                FieldName = 'Name'
              end>
            Properties.ListOptions.AnsiSort = True
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dmLeads.dsTrucks
            Style.StyleController = cxEditStyleControllerNormal
            TabOrder = 1
            Width = 154
          end
          object lblDeliveryTruckType: TcxLabel
            Left = 6
            Top = 13
            AutoSize = False
            Caption = 'Delivery Truck Type:'
            Properties.Alignment.Horz = taRightJustify
            Properties.WordWrap = True
            Height = 31
            Width = 75
            AnchorX = 81
          end
        end
        object gbInstall: TcxGroupBox
          Left = 263
          Top = 13
          Caption = 'Install:'
          TabOrder = 1
          Height = 33
          Width = 247
          object ckbxInstallOffered: TcxDBCheckBox
            Left = 49
            Top = 8
            Caption = 'Install Offered'
            DataBinding.DataField = 'InstallOffered'
            DataBinding.DataSource = dmLeads.dsCompetitors
            Properties.DisplayGrayed = '(Null)'
            Properties.NullStyle = nssInactive
            Properties.ValueChecked = '1'
            Properties.ValueUnchecked = '0'
            TabOrder = 0
          end
        end
        object gbStorage: TcxGroupBox
          Left = 263
          Top = 47
          Caption = 'Storage:'
          TabOrder = 2
          Height = 33
          Width = 247
          object ckbxStorageOffered: TcxDBCheckBox
            Left = 49
            Top = 8
            Caption = 'Storage Offered'
            DataBinding.DataField = 'StorageOffered'
            DataBinding.DataSource = dmLeads.dsCompetitors
            Properties.DisplayGrayed = '(Null)'
            Properties.NullStyle = nssInactive
            Properties.ValueChecked = '1'
            Properties.ValueUnchecked = '0'
            TabOrder = 0
          end
        end
        object cxGroupBox1: TcxGroupBox
          Left = 513
          Top = 13
          Caption = 'Delivery:'
          TabOrder = 3
          Height = 67
          Width = 247
          object ckbxCustSvcDept: TcxDBCheckBox
            Left = 17
            Top = 14
            Caption = 'Customer Service Dept.'
            DataBinding.DataField = 'CustSvcDept'
            DataBinding.DataSource = dmLeads.dsCompetitors
            Properties.DisplayGrayed = '(Null)'
            Properties.NullStyle = nssInactive
            Properties.ValueChecked = '1'
            Properties.ValueUnchecked = '0'
            TabOrder = 0
          end
          object lblRepairLeadTime: TcxLabel
            Left = 6
            Top = 32
            AutoSize = False
            Caption = 'Repair Parts Lead Time:'
            Properties.Alignment.Horz = taRightJustify
            Properties.WordWrap = True
            Height = 31
            Width = 75
            AnchorX = 81
          end
          object edRepairLeadTime: TcxDBTextEdit
            Left = 86
            Top = 35
            DataBinding.DataField = 'RepairLeadTime'
            DataBinding.DataSource = dmLeads.dsCompetitors
            Style.StyleController = cxEditStyleControllerNormal
            TabOrder = 2
            Width = 153
          end
        end
      end
    end
    object pnlPriceQuality: TPanel
      Left = 0
      Top = 506
      Width = 434
      Height = 50
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 4
      object gbPriceQuality: TcxGroupBox
        Left = 0
        Top = 0
        Align = alClient
        Caption = 'Pricing && Quality'
        TabOrder = 0
        Height = 50
        Width = 434
        object lblPriceComparison: TcxLabel
          Left = 8
          Top = 17
          Caption = 'Pricing as compared to ours:'
        end
        object cbPriceComparison: TcxDBLookupComboBox
          Left = 149
          Top = 16
          DataBinding.DataField = 'PriceComparison'
          DataBinding.DataSource = dmLeads.dsCompetitors
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Name'
            end>
          Properties.ListOptions.AnsiSort = True
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dmLeads.dsComparisons
          Style.StyleController = cxEditStyleControllerNormal
          TabOrder = 1
          Width = 153
        end
        object cbQualityComparison: TcxDBLookupComboBox
          Left = 462
          Top = 16
          DataBinding.DataField = 'QualityComparison'
          DataBinding.DataSource = dmLeads.dsCompetitors
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Name'
            end>
          Properties.ListOptions.AnsiSort = True
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dmLeads.dsComparisons
          Style.StyleController = cxEditStyleControllerNormal
          TabOrder = 2
          Width = 153
        end
        object lblQualityComparison: TcxLabel
          Left = 320
          Top = 17
          Caption = 'Quality as compared to ours:'
        end
      end
    end
  end
  object cxEditStyleControllerNormal: TcxEditStyleController
    StyleDisabled.BorderColor = clDefault
    StyleDisabled.TextColor = clBtnText
    StyleFocused.Color = clCream
    StyleHot.Color = clSkyBlue
    Left = 880
    Top = 15
    PixelsPerInch = 96
  end
end
