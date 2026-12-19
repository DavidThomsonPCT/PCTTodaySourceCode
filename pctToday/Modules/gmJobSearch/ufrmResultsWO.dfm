inherited frmResultsWO: TfrmResultsWO
  Left = 2149
  Top = 76
  Caption = 'Work Order Information'
  ClientHeight = 879
  ClientWidth = 983
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 860
    Width = 983
  end
  object JvCaptionPanel1: TJvCaptionPanel [1]
    Left = 0
    Top = 0
    Width = 983
    Height = 290
    Align = alTop
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 1
    object cxGrid2: TcxGrid
      Left = 1
      Top = 24
      Width = 967
      Height = 251
      Align = alClient
      TabOrder = 0
      object gvJobInfo: TcxGridDBTableView
        Navigator.Buttons.First.Visible = True
        Navigator.Buttons.PriorPage.Visible = True
        Navigator.Buttons.Prior.Visible = True
        Navigator.Buttons.Next.Visible = True
        Navigator.Buttons.NextPage.Visible = True
        Navigator.Buttons.Last.Visible = True
        Navigator.Buttons.Insert.Visible = True
        Navigator.Buttons.Append.Visible = False
        Navigator.Buttons.Delete.Visible = True
        Navigator.Buttons.Edit.Visible = True
        Navigator.Buttons.Post.Visible = True
        Navigator.Buttons.Cancel.Visible = True
        Navigator.Buttons.Refresh.Visible = True
        Navigator.Buttons.SaveBookmark.Visible = True
        Navigator.Buttons.GotoBookmark.Visible = True
        Navigator.Buttons.Filter.Visible = True
        DataController.DataSource = dmJobSearch.dsWOJobInfo
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmJobSearch.styOddRow
        object gvJobInfoID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvJobInfoJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object gvJobInfoPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 45
        end
        object gvJobInfoContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object gvJobInfoJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object gvJobInfoLot_Num: TcxGridDBColumn
          Caption = 'Lot #'
          DataBinding.FieldName = 'Lot_Num'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object gvJobInfoSales_Initial: TcxGridDBColumn
          Caption = 'Sales Initial'
          DataBinding.FieldName = 'Sales_Initial'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object gvJobInfoJob_Location: TcxGridDBColumn
          Caption = 'Job Location'
          DataBinding.FieldName = 'Job_Location'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object gvJobInfoLF_Size_Final: TcxGridDBColumn
          Caption = 'LF Final'
          DataBinding.FieldName = 'LF_Size_Final'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object gvJobInfoConstruction_Type: TcxGridDBColumn
          Caption = 'Construction Type'
          DataBinding.FieldName = 'Construction_Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvJobInfoSite_Ready_Date: TcxGridDBColumn
          Caption = 'Site Ready Date'
          DataBinding.FieldName = 'Site_Ready_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvJobInfoCommitted_Delivery_Date: TcxGridDBColumn
          Caption = 'Committed Delivery Date'
          DataBinding.FieldName = 'Committed_Delivery_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvJobInfoPlanned_Install_Date: TcxGridDBColumn
          Caption = 'Planned Install Date'
          DataBinding.FieldName = 'Planned_Install_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvJobInfoShipped: TcxGridDBColumn
          DataBinding.FieldName = 'Shipped'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvJobInfoclosed_by_Delivery: TcxGridDBColumn
          Caption = 'Delivery Complete'
          DataBinding.FieldName = 'closed_by_Delivery'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvJobInfoInstallScorecardDate: TcxGridDBColumn
          Caption = 'Install Scorecard'
          DataBinding.FieldName = 'InstallScorecardDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvJobInfoPunch_Inst_completedate: TcxGridDBColumn
          Caption = 'Punchlist Complete'
          DataBinding.FieldName = 'Punch_Inst_completedate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
      end
      object cxGrid2Level1: TcxGridLevel
        GridView = gvJobInfo
      end
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel [2]
    Left = 0
    Top = 290
    Width = 983
    Height = 273
    Align = alTop
    Buttons = []
    Caption = 'Work Orders'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 2
    object cxGrid1: TcxGrid
      Left = 1
      Top = 24
      Width = 967
      Height = 234
      Align = alClient
      TabOrder = 0
      object gvResultsWO: TcxGridDBTableView
        OnDblClick = gvResultsWODblClick
        OnEditing = gvResultsWOEditing
        DataController.DataSource = dmJobSearch.dsResultsWO
        DataController.KeyFieldNames = 'ID'
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentEven = dmJobSearch.styOddRow
        object gvResultsWOwoJobID: TcxGridDBColumn
          DataBinding.FieldName = 'woJobID'
          Visible = False
        end
        object gvResultsWOjobnum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'jobnum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object gvResultsWOpart: TcxGridDBColumn
          Caption = 'Part'
          DataBinding.FieldName = 'part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 45
        end
        object gvResultsWOwonum: TcxGridDBColumn
          Caption = 'WO #'
          DataBinding.FieldName = 'wonum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object gvResultsWOwoclass: TcxGridDBColumn
          Caption = 'Class'
          DataBinding.FieldName = 'woclass'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvResultsWOwodescription: TcxGridDBColumn
          Caption = 'Description'
          DataBinding.FieldName = 'wodescription'
          HeaderAlignmentHorz = taCenter
          Width = 404
        end
        object gvResultsWOwologgedin: TcxGridDBColumn
          Caption = 'Logged In'
          DataBinding.FieldName = 'wologgedin'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvResultsWOwoCreatedBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'woCreatedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 74
        end
        object gvResultsWOwoinstall: TcxGridDBColumn
          Caption = 'Install'
          DataBinding.FieldName = 'woinstall'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 44
        end
        object gvResultsWOwoappt_completedate: TcxGridDBColumn
          Caption = 'Completed Date'
          DataBinding.FieldName = 'woappt_completedate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvResultsWOwoShipped: TcxGridDBColumn
          Caption = 'Shipped'
          DataBinding.FieldName = 'woShipped'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = gvResultsWO
      end
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel [3]
    Left = 0
    Top = 563
    Width = 983
    Height = 297
    Align = alClient
    Buttons = []
    Caption = 'Scorecards'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 3
    object cxGrid3: TcxGrid
      Left = 1
      Top = 24
      Width = 967
      Height = 258
      Align = alClient
      TabOrder = 0
      object gvScorecards: TcxGridDBTableView
        Navigator.Buttons.First.Visible = True
        Navigator.Buttons.PriorPage.Visible = True
        Navigator.Buttons.Prior.Visible = True
        Navigator.Buttons.Next.Visible = True
        Navigator.Buttons.NextPage.Visible = True
        Navigator.Buttons.Last.Visible = True
        Navigator.Buttons.Insert.Visible = True
        Navigator.Buttons.Append.Visible = False
        Navigator.Buttons.Delete.Visible = True
        Navigator.Buttons.Edit.Visible = True
        Navigator.Buttons.Post.Visible = True
        Navigator.Buttons.Cancel.Visible = True
        Navigator.Buttons.Refresh.Visible = True
        Navigator.Buttons.SaveBookmark.Visible = True
        Navigator.Buttons.GotoBookmark.Visible = True
        Navigator.Buttons.Filter.Visible = True
        DataController.DataSource = dmJobSearch.dsScorecards
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Kind = skCount
            Position = spFooter
            Column = gvScorecardsJobnum
          end>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmJobSearch.styOddRow
        object gvScorecardsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object gvScorecardsJobnum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'Jobnum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object gvScorecardsPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 45
        end
        object gvScorecardsJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object gvScorecardsSales_Initial: TcxGridDBColumn
          Caption = 'Sales Initial'
          DataBinding.FieldName = 'Sales_Initial'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object gvScorecardsType: TcxGridDBColumn
          DataBinding.FieldName = 'Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvScorecardsMissing_Items: TcxGridDBColumn
          Caption = 'Missing Items'
          DataBinding.FieldName = 'Missing_Items'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 49
        end
        object gvScorecardsMissing_Comments: TcxGridDBColumn
          Caption = 'Missing Comments'
          DataBinding.FieldName = 'Missing_Comments'
          HeaderAlignmentHorz = taCenter
          Width = 316
        end
        object gvScorecardsMissing_Reasons: TcxGridDBColumn
          Caption = 'Missing Reasons'
          DataBinding.FieldName = 'Missing_Reasons'
          HeaderAlignmentHorz = taCenter
          Width = 314
        end
        object gvScorecardsCompleteDate: TcxGridDBColumn
          Caption = 'Complete Date'
          DataBinding.FieldName = 'CompleteDate'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
      end
      object cxGridLevel1: TcxGridLevel
        GridView = gvScorecards
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 664
    Top = 0
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 586
    Top = 65532
  end
  inherited tmrCheckUpdate: TTimer
    Left = 490
    Top = 0
  end
end
