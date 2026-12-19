object frmEditsJobSearch: TfrmEditsJobSearch
  Left = 0
  Top = 0
  Caption = 'Job Search'
  ClientHeight = 533
  ClientWidth = 1158
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlSearch: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 1158
    Height = 57
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Job Search'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object cxLabel1: TcxLabel
      Left = 10
      Top = 24
      Caption = 'Job #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 42
    end
    object edtJobNum: TcxTextEdit
      Left = 48
      Top = 23
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 81
    end
    object cxLabel2: TcxLabel
      Left = 153
      Top = 24
      Caption = 'Job Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 210
    end
    object edtJobName: TcxTextEdit
      Left = 216
      Top = 23
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      Width = 161
    end
    object cbBuilder: TcxLookupComboBox
      Left = 447
      Top = 23
      Properties.Alignment.Horz = taCenter
      Properties.ClearKey = 46
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Name'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsBuilders
      TabOrder = 4
      Width = 145
    end
    object cxLabel3: TcxLabel
      Left = 400
      Top = 24
      Caption = 'Builder'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 5
      AnchorX = 441
    end
    object cxLabel4: TcxLabel
      Left = 614
      Top = 24
      Caption = 'Project Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 6
      AnchorX = 690
    end
    object edtProjectName: TcxTextEdit
      Left = 696
      Top = 23
      Properties.Alignment.Horz = taCenter
      TabOrder = 7
      Width = 161
    end
    object cxLabel5: TcxLabel
      Left = 883
      Top = 24
      Caption = 'Lot #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 8
      AnchorX = 914
    end
    object edtLotNumber: TcxTextEdit
      Left = 920
      Top = 23
      Properties.Alignment.Horz = taCenter
      TabOrder = 9
      Width = 81
    end
    object btnFind: TcxButton
      Left = 1031
      Top = 22
      Width = 106
      Height = 25
      Caption = 'Job Search'
      TabOrder = 10
      OnClick = btnFindClick
    end
  end
  object pnlResults: TJvCaptionPanel
    Left = 0
    Top = 57
    Width = 1158
    Height = 476
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Results'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdResults: TcxGrid
      Left = 1
      Top = 24
      Width = 1150
      Height = 445
      Align = alClient
      TabOrder = 0
      object tvResults: TcxGridDBTableView
        OnDblClick = tvResultsDblClick
        OnEditing = tvResultsEditing
        DataController.DataSource = dsJobs
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'JobID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvResultsJobNum
          end>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmMasterCabinetFileEdits.styOddRow
        Styles.Header = dmMasterCabinetFileEdits.styBold
        object tvResultsJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvResultsJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 61
        end
        object tvResultsPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 56
        end
        object tvResultsBuilder: TcxGridDBColumn
          DataBinding.FieldName = 'Builder'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvResultsJob_Name: TcxGridDBColumn
          Caption = 'Job Name'
          DataBinding.FieldName = 'Job_Name'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvResultsLot_Num: TcxGridDBColumn
          Caption = 'Lot #'
          DataBinding.FieldName = 'Lot_Num'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 76
        end
        object tvResultsStage: TcxGridDBColumn
          Caption = 'Finalized Priority Stage'
          DataBinding.FieldName = 'Stage'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvResultsMasterCabinetFileID: TcxGridDBColumn
          Caption = 'Master Cabinet File ID'
          DataBinding.FieldName = 'MasterCabinetFileID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvResultsMasterCabinetFile: TcxGridDBColumn
          Caption = 'Master Cabinet File Ver.'
          DataBinding.FieldName = 'MasterCabinetFile'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 102
        end
        object tvResultsProjectName: TcxGridDBColumn
          Caption = 'Project Name'
          DataBinding.FieldName = 'ProjectName'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvResultsPCONumber: TcxGridDBColumn
          Caption = 'PCO #'
          DataBinding.FieldName = 'PCONumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 69
        end
      end
      object lvResults: TcxGridLevel
        GridView = tvResults
      end
    end
  end
  object qryBuilders: TFDQuery
    Connection = dmMasterCabinetFileEdits.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT ID, Name '
      'FROM Contractor'
      'ORDER BY Name')
    Left = 328
    Top = 152
  end
  object dsBuilders: TDataSource
    DataSet = qryBuilders
    Left = 328
    Top = 208
  end
  object qryJobs: TFDQuery
    Connection = dmMasterCabinetFileEdits.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBNUM VARCHAR(20) = :JobNum'
      'DECLARE @JOBNAME VARCHAR(100) = :JobName'
      'DECLARE @BUILDER VARCHAR(100) = :Builder'
      'DECLARE @PROJECTNAME VARCHAR(100) = :ProjectName'
      'DECLARE @LOTNUMBER VARCHAR(20) = :LotNumber'
      ''
      'DECLARE @SQL VARCHAR(MAX)'
      'DECLARE @WHERETABLE TABLE (WhereRecord VARCHAR(MAX))'
      'DECLARE @WHERELIST VARCHAR(MAX)'
      ''
      'IF LEN(@JOBNUM) > 0'
      'BEGIN'
      
        #9'INSERT INTO @WHERETABLE VALUES ('#39'JD.JobNum LIKE '#39#39#39'+@JOBNUM+'#39'%'#39 +
        #39#39')'
      'END'
      ''
      'IF LEN(@JOBNAME) > 0'
      'BEGIN'
      
        #9'INSERT INTO @WHERETABLE VALUES ('#39'JD.Job_Name LIKE '#39#39#39'+@JOBNAME+' +
        #39'%'#39#39#39')'
      'END'
      ''
      'IF LEN(@BUILDER) > 0'
      'BEGIN'
      
        #9'INSERT INTO @WHERETABLE VALUES ('#39'C.Name LIKE '#39#39#39'+@BUILDER+'#39'%'#39#39#39 +
        ')'
      'END'
      ''
      'IF LEN(@PROJECTNAME) > 0'
      'BEGIN'
      
        #9'INSERT INTO @WHERETABLE VALUES ('#39'P.ProjectName LIKE '#39#39#39'+@PROJEC' +
        'TNAME+'#39'%'#39#39#39')'
      'END'
      ''
      'IF LEN(@LOTNUMBER) > 0'
      'BEGIN'
      
        #9'INSERT INTO @WHERETABLE VALUES ('#39'JD.Lot_Num LIKE '#39#39#39'+@LOTNUMBER' +
        '+'#39'%'#39#39#39')'
      'END'
      ''
      #9'SET @SQL = '#39#39
      ''
      #9'SELECT @WHERELIST = '#39#39
      #9'SELECT @WHERELIST = CASE @WHERELIST'
      #9#9'WHEN '#39#39' THEN ISNULL(WhereRecord, '#39#39')'
      #9#9'ELSE @WHERELIST + '#39' AND '#39' + ISNULL(WhereRecord, '#39#39')'
      #9#9'END'
      #9'FROM @WHERETABLE'
      ''
      #9'SET @SQL = '
      #9#9#39'SELECT JD.ID AS JobID'
      #9#9',JD.JobNum'
      #9#9',JD.Part'
      #9#9',JD.Job_Name'
      #9#9',JD.Lot_Num'
      #9#9',C.Name AS Builder'
      #9#9',P.ProjectName'
      #9#9',CASE'
      #9#9#9'WHEN JD.Shipped IS NOT NULL THEN '#39#39'6 - Shipped'#39#39
      
        #9#9#9'WHEN JD.Finalized_Sales IS NOT NULL THEN '#39#39'5 - Manufacturing'#39 +
        #39
      
        #9#9#9'WHEN JD.Green_Folder_Completed IS NOT NULL THEN '#39#39'4 - Green F' +
        'older Complete'#39#39
      
        #9#9#9'WHEN JD.pd_POApproval IS NOT NULL AND JD.Final_Field_Measure ' +
        'IS NOT NULL THEN '#39#39'3 - Order Processing'#39#39
      
        #9#9#9'WHEN JD.pd_ConstructionReleaseDate IS NOT NULL THEN '#39#39'2 - Rel' +
        'eased'#39#39
      
        #9#9#9'WHEN JD.pd_ConstructionReleaseDate IS NULL THEN '#39#39'1 - Unrelea' +
        'sed'#39#39
      #9#9'ELSE '#39#39'No Stage'#39#39' END AS Stage'
      #9#9',SH.MasterCabinetFile'
      #9#9',SH.MasterCabinetFileID'
      #9#9',PCO.PCONumber'
      #9'FROM PCJobData JD'
      #9#9'INNER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      
        #9#9'INNER JOIN PCOProjectStakeHolders SH ON SH.PCOID = PD.PCOID AN' +
        'D SH.ProjectID = JD.ProjectID '
      #9#9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      #9#9'LEFT OUTER JOIN Contractor C ON C.ID = P.BuilderID'
      #9#9'LEFT OUTER JOIN PCOs PCO ON PCO.ID = PD.PCOID '#39
      ''
      'IF LEN(@WHERELIST) > 0'
      'BEGIN'
      #9'SET @SQL = @SQL + '#39' WHERE '#39' + @WHERELIST ;'
      'END'
      ''
      'EXEC (@SQL)')
    Left = 144
    Top = 160
    ParamData = <
      item
        Name = 'JOBNUM'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'JOBNAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BUILDER'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTNAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LOTNUMBER'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsJobs: TDataSource
    DataSet = qryJobs
    Left = 144
    Top = 216
  end
end
