object frmDoorProfiles: TfrmDoorProfiles
  Left = 0
  Top = 0
  Caption = 'Door Profiles'
  ClientHeight = 885
  ClientWidth = 1832
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  WindowState = wsMaximized
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1832
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 266
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmCustomFinishes.cxImageList1
      ParentColor = False
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefreshGrid: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProfiles
      end
      object btnResetGrid: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'btnResetGrid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProfiles
      end
      object ToolButton2: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 94
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'btnCollapseAll'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProfiles
      end
      object btnExpandAll: TPCTExpandAll
        Left = 133
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'btnExpandAll'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProfiles
      end
      object ToolButton4: TToolButton
        Left = 172
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnAddNew: TToolButton
        Left = 180
        Top = 0
        Caption = 'btnAddNew'
        ImageIndex = 5
        OnClick = btnAddNewClick
      end
      object ToolButton5: TToolButton
        Left = 219
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 18
        Style = tbsSeparator
      end
      object btnExportToExcel: TToolButton
        Left = 227
        Top = 0
        Hint = 'Export To Excel'
        Caption = 'Export to Excel'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1832
    Height = 844
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Door Profile'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdProfiles: TcxGrid
      Left = 1
      Top = 24
      Width = 1824
      Height = 813
      Align = alClient
      TabOrder = 0
      object tvProfiles: TcxGridDBTableView
        OnDblClick = tvProfilesDblClick
        OnEditing = tvProfilesEditing
        DataController.DataSource = dsProfiles
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'CabwareDoorNumberID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvProfilesCabwareDoorNumberID
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvProfilesCabwareDoorNumberID
          end>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmCustomFinishes.styOddRow
        OnCustomDrawColumnHeader = tvProfilesCustomDrawColumnHeader
        object tvProfilesCabwareDoorNumberID: TcxGridDBColumn
          Caption = 'Cabware Door Number ID'
          DataBinding.FieldName = 'CabwareDoorNumberID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvProfilesProductionDoorNumber: TcxGridDBColumn
          Caption = 'Production Door Number'
          DataBinding.FieldName = 'ProductionDoorNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvProfilesGroupID: TcxGridDBColumn
          DataBinding.FieldName = 'GroupID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvProfilesDoorName: TcxGridDBColumn
          Caption = 'Door Name'
          DataBinding.FieldName = 'DoorName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvProfilesStyleWidth: TcxGridDBColumn
          Caption = 'Style Width'
          DataBinding.FieldName = 'StyleWidth'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 66
        end
        object tvProfilesInsideEdge: TcxGridDBColumn
          Caption = 'Inside Edge'
          DataBinding.FieldName = 'InsideEdge'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvProfilesOutsideEdge: TcxGridDBColumn
          Caption = 'Outside Edge'
          DataBinding.FieldName = 'OutsideEdge'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvProfilesPanelType: TcxGridDBColumn
          Caption = 'Panel Type'
          DataBinding.FieldName = 'PanelType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvProfilesDoorType: TcxGridDBColumn
          Caption = 'Door Type'
          DataBinding.FieldName = 'DoorType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvProfilesStandardOverlayOustideEdge: TcxGridDBColumn
          Caption = 'Standard Overlay Oustide Edge'
          DataBinding.FieldName = 'StandardOverlayOutsideEdge'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvProfilesFullOverlayFramelessOustideEdge: TcxGridDBColumn
          Caption = 'Full Overlay Frameless Outside Edge'
          DataBinding.FieldName = 'FullOverlayFramelessOutsideEdge'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvProfilesInsetOustideEdge: TcxGridDBColumn
          Caption = 'Inset Outside Edge'
          DataBinding.FieldName = 'InsetOutsideEdge'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvProfilesBeadedInsetOustideEdge: TcxGridDBColumn
          Caption = 'Beaded Inset Outside Edge'
          DataBinding.FieldName = 'BeadedInsetOutsideEdge'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvProfilesGSeriesDoorNumber: TcxGridDBColumn
          Caption = 'G Series Door Number'
          DataBinding.FieldName = 'GSeriesDoorNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvProfilesDrawerStyle: TcxGridDBColumn
          Caption = 'Drawer Style'
          DataBinding.FieldName = 'DrawerStyle'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvProfilesMinimumDoorSizeWH: TcxGridDBColumn
          Caption = 'Minimum Door Size WH'
          DataBinding.FieldName = 'MinimumDoorSizeWH'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvProfilesMinimumSolidDrawerFrontSizeWH: TcxGridDBColumn
          Caption = 'Minimum Solid Drawer Front Size WH'
          DataBinding.FieldName = 'MinimumSolidDrawerFrontSizeWH'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvProfilesMinimumDB1RoutedDrawerFrontSizeWH: TcxGridDBColumn
          Caption = 'Minimum DB1 Routed Drawer Front Size WH'
          DataBinding.FieldName = 'MinimumDB1RoutedDrawerFrontSizeWH'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvProfilesMinimumDB3RoutedDrawerFrontSizeWH: TcxGridDBColumn
          Caption = 'Minimum DB3 Routed Drawer Front Size WH'
          DataBinding.FieldName = 'MinimumDB3RoutedDrawerFrontSizeWH'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvProfilesMinimum5PieceDrawerFrontSizeWH: TcxGridDBColumn
          Caption = 'Minimum 5 Piece Drawer Front Size WH'
          DataBinding.FieldName = 'Minimum5PieceDrawerFrontSizeWH'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvProfilesChangesActions: TcxGridDBColumn
          Caption = 'Changes Actions'
          DataBinding.FieldName = 'ChangesActions'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvProfilesMaterial: TcxGridDBColumn
          DataBinding.FieldName = 'Material'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvProfilesFinish: TcxGridDBColumn
          DataBinding.FieldName = 'Finish'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvProfilesProfile: TcxGridDBColumn
          DataBinding.FieldName = 'Profile'
          PropertiesClassName = 'TcxImageProperties'
          Properties.GraphicClassName = 'TdxSmartImage'
          HeaderAlignmentHorz = taCenter
          Width = 92
        end
      end
      object lvProfiles: TcxGridLevel
        GridView = tvProfiles
      end
    end
  end
  object qryProfiles: TFDQuery
    Connection = dmCustomFinishes.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM CustomFinishesDoorsProfiles')
    Left = 288
    Top = 208
  end
  object dsProfiles: TDataSource
    DataSet = qryProfiles
    Left = 288
    Top = 264
  end
end
