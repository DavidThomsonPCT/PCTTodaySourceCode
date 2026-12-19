object frmPlanRooms: TfrmPlanRooms
  Left = 0
  Top = 0
  Caption = 'Rooms DEF'
  ClientHeight = 609
  ClientWidth = 1104
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlMain: TPanel
    Left = 0
    Top = 0
    Width = 1104
    Height = 609
    Align = alClient
    TabOrder = 0
    object pnl: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 1102
      Height = 56
      Align = alTop
      AutoDrag = False
      Buttons = []
      Caption = 'Plan Info'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      DesignSize = (
        1096
        50)
      object cxLabel1: TcxLabel
        Left = 18
        Top = 24
        Caption = 'Plan'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 0
        AnchorX = 45
      end
      object edtPlan: TcxDBTextEdit
        Left = 51
        Top = 24
        DataBinding.DataField = 'Plan'
        DataBinding.DataSource = dsPlanInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 94
      end
      object cxLabel2: TcxLabel
        Left = 255
        Top = 25
        Caption = 'Plan Name'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 2
        AnchorX = 317
      end
      object edtPlanName: TcxDBTextEdit
        Left = 323
        Top = 24
        DataBinding.DataField = 'PlanName'
        DataBinding.DataSource = dsPlanInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 158
      end
      object cxLabel3: TcxLabel
        Left = 562
        Top = 25
        Caption = 'Base House Contract Version'
        Properties.Alignment.Horz = taRightJustify
        TabOrder = 4
        AnchorX = 717
      end
      object edtContractAddendum: TcxDBTextEdit
        Left = 723
        Top = 24
        DataBinding.DataField = 'Addendum'
        DataBinding.DataSource = dsPlanInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 86
      end
      object btnInstallEstimate: TButton
        Left = 974
        Top = 22
        Width = 100
        Height = 25
        Anchors = [akTop, akRight]
        Caption = 'Install Estimates'
        TabOrder = 6
      end
    end
    object JvCaptionPanel2: TJvCaptionPanel
      Left = 1
      Top = 57
      Width = 1102
      Height = 551
      Align = alClient
      AutoDrag = False
      Buttons = []
      Caption = 'Rooms'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object grdRooms: TcxGrid
        Left = 1
        Top = 24
        Width = 790
        Height = 520
        Align = alClient
        TabOrder = 0
        object tvRooms: TcxGridDBTableView
          OnDblClick = tvRoomsDblClick
          OnEditing = tvRoomsEditing
          DataController.DataSource = dsRooms
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvRoomsRoomNumber
            end
            item
              Format = ',0.0;(,0.0)'
              Kind = skSum
              Column = tvRoomsBase
            end
            item
              Format = ',0.0;(,0.0)'
              Kind = skSum
              Column = tvRoomsFullHeight
            end
            item
              Format = ',0.0;(,0.0)'
              Kind = skSum
              Column = tvRoomsIsland
            end
            item
              Format = ',0.0;(,0.0)'
              Kind = skSum
              Column = tvRoomsMisc
            end
            item
              Format = ',0.0;(,0.0)'
              Kind = skSum
              Column = tvRoomsPeninsula
            end
            item
              Format = ',0.0;(,0.0)'
              Kind = skSum
              Column = tvRoomsTotal
            end
            item
              Format = ',0.0;(,0.0)'
              Kind = skSum
              Column = tvRoomsUpper
            end>
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsSelection.HideSelection = True
          OptionsSelection.InvertSelect = False
          OptionsView.ShowEditButtons = gsebAlways
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmProjectPlansAmendments.styOddRow
          Styles.OnGetContentStyle = tvRoomsStylesGetContentStyle
          OnCustomDrawColumnHeader = tvRoomsCustomDrawColumnHeader
          object tvRoomsID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvRoomsContractAddendumID: TcxGridDBColumn
            Caption = 'Base House Contract ID'
            DataBinding.FieldName = 'ContractAddendumID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvRoomsRoomNumber: TcxGridDBColumn
            Caption = 'Room #'
            DataBinding.FieldName = 'RoomNumber'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvRoomsRoomName: TcxGridDBColumn
            Caption = 'Room Name'
            DataBinding.FieldName = 'ProjectRoomName'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvRoomsRoomTypeID: TcxGridDBColumn
            DataBinding.FieldName = 'RoomTypeID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvRoomsRoomType: TcxGridDBColumn
            Caption = 'Room Type'
            DataBinding.FieldName = 'RoomType'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvRoomsInstallRoomType: TcxGridDBColumn
            Caption = 'Install Room Type'
            DataBinding.FieldName = 'InstallRoomType'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 178
          end
          object tvRoomsRoomLocationID: TcxGridDBColumn
            DataBinding.FieldName = 'RoomLocationID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvRoomsLocation: TcxGridDBColumn
            Caption = 'Location Type'
            DataBinding.FieldName = 'Location'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvRoomsNotes: TcxGridDBColumn
            DataBinding.FieldName = 'Notes'
            PropertiesClassName = 'TcxTextEditProperties'
            HeaderAlignmentHorz = taCenter
            Width = 300
          end
          object tvRoomsBase: TcxGridDBColumn
            DataBinding.FieldName = 'Base'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0.0;(,0.0)'
            Visible = False
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            VisibleForCustomization = False
            Width = 55
          end
          object tvRoomsUpper: TcxGridDBColumn
            DataBinding.FieldName = 'Upper'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0.0;(,0.0)'
            Visible = False
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            VisibleForCustomization = False
            Width = 55
          end
          object tvRoomsFullHeight: TcxGridDBColumn
            Caption = 'Full Ht'
            DataBinding.FieldName = 'FullHeight'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0.0;(,0.0)'
            Visible = False
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            VisibleForCustomization = False
            Width = 55
          end
          object tvRoomsIsland: TcxGridDBColumn
            DataBinding.FieldName = 'Island'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0.0;(,0.0)'
            Visible = False
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            VisibleForCustomization = False
            Width = 55
          end
          object tvRoomsPeninsula: TcxGridDBColumn
            Caption = 'Penin'
            DataBinding.FieldName = 'Peninsula'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0.0;(,0.0)'
            Visible = False
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            VisibleForCustomization = False
            Width = 55
          end
          object tvRoomsMisc: TcxGridDBColumn
            DataBinding.FieldName = 'Misc'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0.0;(,0.0)'
            Visible = False
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            VisibleForCustomization = False
            Width = 55
          end
          object tvRoomsTotal: TcxGridDBColumn
            Caption = 'Total'
            DataBinding.ValueType = 'Float'
            DataBinding.Expression = #1'[Base]+[Upper]+[Full Ht]+[Island]+[Penin]+[Misc]'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0.0;(,0.0)'
            Visible = False
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            VisibleForCustomization = False
            Width = 55
          end
          object tvRoomsAssignedOptions: TcxGridDBColumn
            Caption = '# of Assigned Options'
            DataBinding.FieldName = 'AssignedOptions'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            VisibleForCustomization = False
            Width = 65
          end
          object tvRoomsAssignOptions: TcxGridDBColumn
            PropertiesClassName = 'TcxButtonEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.Buttons = <
              item
                Caption = 'Assign Options'
                Default = True
                Kind = bkText
              end>
            Properties.ViewStyle = vsButtonsAutoWidth
            Properties.OnButtonClick = tvRoomsAssignOptionsPropertiesButtonClick
            Visible = False
            VisibleForCustomization = False
            Width = 108
          end
        end
        object lvRooms: TcxGridLevel
          GridView = tvRooms
        end
      end
      object Panel1: TPanel
        Left = 791
        Top = 24
        Width = 304
        Height = 520
        Align = alRight
        TabOrder = 1
        object cxDBImage1: TcxDBImage
          Left = 1
          Top = 26
          Align = alClient
          DataBinding.DataField = 'Image'
          DataBinding.DataSource = dsRooms
          Properties.ReadOnly = True
          TabOrder = 0
          OnDblClick = cxDBImage1DblClick
          Height = 493
          Width = 302
        end
        object btnAddRoom: TButton
          Left = 1
          Top = 1
          Width = 302
          Height = 25
          Align = alTop
          Caption = 'Add Room'
          TabOrder = 1
          OnClick = btnAddRoomClick
        end
      end
    end
  end
  object qryPlanInfo: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'
      #9'PPA.ID'
      #9',PPA.ProjectID'
      #9',PPA.PlanID'
      #9',PA.Addendum'
      #9',PPA.BaseHouseAmount'
      #9',PPA.OCIPAmount'
      #9',PPA.Notes'
      #9',PP.[Plan]'
      #9',PP.PlanName'
      #9',PP.SortOrder'
      #9',SH.ContractAddendum'
      'FROM ProjectPlansContractAddendum PPA'
      
        #9'INNER JOIN ProjectContractAddendum PA ON PA.ProjectID = PPA.Pro' +
        'jectID AND PA.ID = PPA.ContractAddendumID'
      #9'INNER JOIN ProjectPlans PP ON PP.ID = PPA.PlanID'
      
        #9'LEFT OUTER JOIN PCOProjectStakeHolders SH ON SH.ProjectID = PPA' +
        '.ProjectID AND SH.ContractAddendumID = PPA.ContractAddendumID'
      'WHERE PPA.ProjectID = :ProjectID'
      #9'AND PPA.PlanID = :PlanID'
      #9'AND PPA.ContractAddendumID = :ContractAddendumID'
      ' ')
    Left = 120
    Top = 185
    ParamData = <
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLANID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CONTRACTADDENDUMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsPlanInfo: TDataSource
    DataSet = qryPlanInfo
    Left = 248
    Top = 185
  end
  object qryRooms: TFDQuery
    Connection = dmProjectPlansAmendments.conMPCS
    SQL.Strings = (
      'SELECT'
      #9'PR.ID'
      #9',PR.ContractAddendumID'
      #9',PR.RoomNumber'
      #9',PR.RoomName'
      #9',PR.RoomTypeID'
      #9',PR.RoomLocationID'
      #9',PR.Notes'
      #9',PR.Base'
      #9',PR.Upper'
      #9',PR.FullHeight'
      #9',PR.Island'
      #9',PR.Peninsula'
      #9',PR.Misc'
      #9',PR.Image'
      #9',PR.PlanID'
      #9',PR.RoomCategoryID'
      #9',PR.MainOptional'
      #9',PR.Description'
      #9',PR.ProjectRoomID'
      #9',T.InstallRoomTypeID'
      #9',T.Description AS RoomType'
      #9',L.Description AS Location'#9
      
        #9',(SELECT COUNT(*) FROM CompanyOptions.dbo.ProjectOptionsRooms W' +
        'HERE PlanRoomID = PR.ID) AS AssignedOptions'
      #9',PRJR.Description AS ProjectRoomName'
      #9',IRT.Description AS InstallRoomType'
      'FROM mpcs.dbo.PlanRooms PR'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.RoomTypes T ON T.ID = PR.Roo' +
        'mTypeID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.PlanRoomLocations L ON L.ID = RoomLoca' +
        'tionID'
      
        #9'LEFT OUTER JOIN CompanyOptions.dbo.ProjectRooms PRJR ON PRJR.ID' +
        ' = PR.ProjectRoomID'
      
        #9'LEFT OUTER JOIN mpcs.dbo.InstallRoomTypes IRT ON IRT.ID = T.Ins' +
        'tallRoomTypeID'
      'WHERE PR.PlanID = :PlanID'
      #9'AND PR.ContractAddendumID = :ContractAddendumID')
    Left = 104
    Top = 280
    ParamData = <
      item
        Name = 'PLANID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CONTRACTADDENDUMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsRooms: TDataSource
    DataSet = qryRooms
    Left = 144
    Top = 280
  end
end
