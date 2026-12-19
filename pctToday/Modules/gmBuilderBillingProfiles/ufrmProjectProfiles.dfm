object frmProjectProfiles: TfrmProjectProfiles
  Left = 0
  Top = 0
  Caption = 'Project Profiles'
  ClientHeight = 323
  ClientWidth = 790
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object grdProfiles: TcxGrid
    Left = 0
    Top = 0
    Width = 790
    Height = 323
    Align = alClient
    TabOrder = 0
    object tvProfiles: TcxGridDBTableView
      OnEditing = tvProfilesEditing
      DataController.DataSource = dsProfiles
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvProfilesProjectName
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      Styles.ContentOdd = dmBuilderBillingProfiles.styOddRow
      OnCustomDrawColumnHeader = tvProfilesCustomDrawColumnHeader
      object tvProfilesID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProfilesBuilderID: TcxGridDBColumn
        DataBinding.FieldName = 'BuilderID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProfilesProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvProfilesJobBillingProfile: TcxGridDBColumn
        Caption = 'Job Billing Profile'
        DataBinding.FieldName = 'JobBillingProfile'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvProfilesWorkOrderBillingProfile: TcxGridDBColumn
        Caption = 'Workorder Billing Profile'
        DataBinding.FieldName = 'WorkOrderBillingProfile'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
    end
    object lvProfiles: TcxGridLevel
      GridView = tvProfiles
    end
  end
  object qryProfiles: TFDQuery
    Connection = dmBuilderBillingProfiles.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.BuilderID'
      #9',P.ProjectName'
      
        #9',(SELECT ProfileName FROM BuilderBillingProfiles WHERE ID = P.J' +
        'obBillingProfileID) AS JobBillingProfile'
      
        #9',(SELECT ProfileName FROM BuilderBillingProfiles WHERE ID = P.W' +
        'orkOrderBillingProfileID) AS WorkOrderBillingProfile'
      'FROM ProductProjects P'
      'WHERE P.BuilderID = :BuilderID'
      
        #9'AND P.JobBillingProfileID IS NOT NULL OR P.WorkOrderBillingProf' +
        'ileID IS NOT NULL')
    Left = 144
    Top = 88
    ParamData = <
      item
        Name = 'BUILDERID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 854
      end>
  end
  object dsProfiles: TDataSource
    DataSet = qryProfiles
    Left = 144
    Top = 144
  end
end
