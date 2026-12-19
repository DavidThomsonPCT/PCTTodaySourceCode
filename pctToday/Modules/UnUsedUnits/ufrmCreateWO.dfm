object frmCreateWO: TfrmCreateWO
  Left = 2071
  Top = 265
  BorderIcons = [biSystemMenu]
  Caption = 'Please pick a Job to create a Workorder:'
  ClientHeight = 564
  ClientWidth = 762
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 762
    Height = 57
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 26
      Top = 22
      Width = 29
      Height = 13
      Caption = 'Job#:'
    end
    object edtJobNum: TEdit
      Left = 61
      Top = 19
      Width = 180
      Height = 21
      TabOrder = 0
      OnKeyDown = edtJobNumKeyDown
    end
  end
  object pnlMiddle: TPanel
    Left = 0
    Top = 57
    Width = 762
    Height = 391
    Align = alClient
    TabOrder = 1
    object grdJobs: TcxGrid
      Left = 1
      Top = 1
      Width = 760
      Height = 389
      Hint = 'Select a job to create a workorder from'
      Align = alClient
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvJobs: TcxGridDBTableView
        OnDblClick = tvJobsDblClick
        Navigator.Buttons.CustomButtons = <>
        FilterBox.CustomizeDialog = False
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvJobsEditing
        DataController.DataSource = dsJobs
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvJobsJobNum
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvJobsWOCount
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsBehavior.IncSearch = True
        OptionsBehavior.IncSearchItem = tvJobsJobNum
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        Styles.ContentOdd = frmWorkOrder.styEvenRow
        OnCustomDrawColumnHeader = tvJobsCustomDrawColumnHeader
        object tvJobsctJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Visible = False
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          VisibleForCustomization = False
          Width = 73
        end
        object tvJobsJobNumFull: TcxGridDBColumn
          Caption = 'Job# Full'
          DataBinding.FieldName = 'JobNumFull'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          Width = 55
        end
        object tvJobsJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Options.Editing = False
          Options.Moving = False
          Width = 55
        end
        object tvJobsPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 32
        end
        object tvJobsContractor: TcxGridDBColumn
          DataBinding.FieldName = 'Contractor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 122
        end
        object tvJobsJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvJobsBuyer: TcxGridDBColumn
          DataBinding.FieldName = 'Buyer'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvJobsOwner: TcxGridDBColumn
          DataBinding.FieldName = 'Owner'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 114
        end
        object tvJobsJob_Location: TcxGridDBColumn
          Caption = 'Job Location'
          DataBinding.FieldName = 'Job_Location'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 106
        end
        object tvJobsCSRegion: TcxGridDBColumn
          DataBinding.FieldName = 'CSRegion'
          DataBinding.IsNullValueType = True
          Visible = False
          Width = 30
        end
        object tvJobsSales_Initial: TcxGridDBColumn
          DataBinding.FieldName = 'Sales_Initial'
          DataBinding.IsNullValueType = True
          Visible = False
        end
        object tvJobsWOCount: TcxGridDBColumn
          Caption = '# of WO'
          DataBinding.FieldName = 'WOCount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object lvJobs: TcxGridLevel
        GridView = tvJobs
      end
    end
  end
  object pnlBottom: TPanel
    Left = 0
    Top = 448
    Width = 762
    Height = 116
    Align = alBottom
    TabOrder = 2
    object Bevel1: TBevel
      Left = 26
      Top = 20
      Width = 709
      Height = 5
    end
    object lblWOnum: TLabel
      Left = 237
      Top = 44
      Width = 91
      Height = 13
      Alignment = taRightJustify
      Caption = 'New Work Order #'
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      ParentShowHint = False
      ShowHint = False
      Transparent = True
    end
    object edWONum: TcxTextEdit
      Left = 334
      Top = 41
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.TextStyle = [fsBold]
      StyleDisabled.TextColor = clBlack
      TabOrder = 0
      Text = 'edWONum'
      Width = 91
    end
    object btnCreateWO: TButton
      Left = 334
      Top = 75
      Width = 91
      Height = 21
      Caption = 'Create WO'
      TabOrder = 1
      OnClick = btnCreateWOClick
    end
  end
  object qryJobs: TADODataSet
    Connection = dmWorkorder.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @SEARCH VARCHAR(100) = :Text'#13#10'DECLARE @SEARCHMORE VARCHA' +
      'R(200)'#13#10#13#10' SET @SEARCH = @SEARCH+'#39'%'#39#13#10' SET @SEARCHMORE = '#39'%'#39'+@SE' +
      'ARCH+'#39'%'#39#13#10#13#10' SELECT'#13#10'  JD.ID'#13#10'   ,JD.JobNum'#13#10'   ,JD.Part'#13#10'   ,JD' +
      '.Sales_Class'#13#10'   ,JD.Contractor'#13#10'   ,JD.Job_Name'#13#10'   ,JD.Buyer'#13#10 +
      '   ,JD.Owner'#13#10'   ,JD.Job_Location'#13#10'   ,CTL.StreetAdress'#13#10'   ,CSR' +
      'egion'#13#10'   ,CASE'#13#10'    WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum A' +
      'S VARCHAR(10))'#13#10'    ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.P' +
      'art'#13#10'  END AS JobNumFull'#13#10'   ,JD.Sales_Initial'#13#10'   ,((SELECT COU' +
      'NT(*) AS WOCount FROM WorkOrder WHERE woJobID = JD.ID) +'#13#10#9#9'(SEL' +
      'ECT COUNT(*) AS WOCount FROM WorkOrders WHERE JobID = JD.ID)) AS' +
      ' WOCount'#13#10' FROM PCJobData JD'#13#10'  INNER JOIN customteamlog CTL ON ' +
      'CTL.jobnum = JD.ID'#13#10' WHERE'#13#10'  CASE'#13#10'    WHEN LEN(JD.Part) = 0 TH' +
      'EN CAST(JD.JobNum AS VARCHAR(10))'#13#10'    ELSE CAST(JD.JobNum AS VA' +
      'RCHAR(10))+'#39'-'#39'+JD.Part'#13#10'  END LIKE @SEARCH'#13#10'   OR COALESCE(Sales' +
      '_Initial,'#39#39') LIKE @SEARCH'#13#10'   OR COALESCE(Contractor,'#39#39') LIKE @S' +
      'EARCHMORE'#13#10'   OR COALESCE(Job_Name,'#39#39') LIKE @SEARCHMORE'#13#10'   OR C' +
      'OALESCE(Buyer,'#39#39') LIKE @SEARCHMORE'#13#10'   OR COALESCE(Owner,'#39#39') LIK' +
      'E @SEARCHMORE'#13#10'   OR COALESCE(StreetAdress,'#39#39') LIKE @SEARCH'#13#10'   ' +
      'OR COALESCE(Job_Location,'#39#39') LIKE @SEARCHMORE '
    Parameters = <
      item
        Name = 'Text'
        DataType = ftString
        Size = 100
        Value = '34339'
      end>
    Left = 408
    Top = 209
  end
  object dsJobs: TDataSource
    DataSet = qryJobs
    Left = 408
    Top = 265
  end
end
