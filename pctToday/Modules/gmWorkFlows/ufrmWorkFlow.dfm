object frmWorkFlow: TfrmWorkFlow
  Left = 0
  Top = 0
  Caption = 'Work Flow'
  ClientHeight = 961
  ClientWidth = 1343
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object pnlHeader: TPanel
    Left = 0
    Top = 0
    Width = 1343
    Height = 33
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object edtWorkFlowName: TcxDBTextEdit
      Left = 307
      Top = 7
      DataBinding.DataField = 'WorkFlowName'
      DataBinding.DataSource = dsWorkFlowStep
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 321
    end
    object cxLabel1: TcxLabel
      Left = 206
      Top = 8
      Caption = 'Work Flow Name'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 301
    end
    object ToolBar1: TToolBar
      Left = 0
      Top = 0
      Width = 56
      Height = 33
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmWorkFlows.ButtonImageList
      TabOrder = 2
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 17
        Caption = 'ToolButton1'
        ImageIndex = 8
        Style = tbsSeparator
      end
      object btnPrint: TToolButton
        Left = 17
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 7
        OnClick = btnPrintClick
      end
    end
  end
  object btnSubmissions: TButton
    Tag = 1
    Left = 926
    Top = 8
    Width = 153
    Height = 25
    Caption = 'Document Submissions'
    TabOrder = 1
    OnClick = btnSubmissionsClick
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 184
    Width = 1343
    Height = 777
    Align = alClient
    TabOrder = 2
    Properties.ActivePage = tsTemplate
    Properties.CustomButtons.Buttons = <>
    ClientRectBottom = 777
    ClientRectRight = 1343
    ClientRectTop = 26
    object tsTemplate: TcxTabSheet
      Caption = 'Template'
      ImageIndex = 1
      object pnlTemplateWorkflowStep: TPanel
        Left = 0
        Top = 0
        Width = 1343
        Height = 151
        Align = alTop
        TabOrder = 0
        object pnlTemplateImage: TPanel
          Left = 1
          Top = 1
          Width = 185
          Height = 149
          Align = alLeft
          BevelOuter = bvNone
          TabOrder = 0
          object lbTemplateDepartment: TLabel
            Left = 0
            Top = 0
            Width = 185
            Height = 15
            Align = alTop
            Alignment = taCenter
            Caption = 'Department'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
            Transparent = False
            ExplicitWidth = 69
          end
          object imgTemplateArrow: TcxImage
            Left = 0
            Top = 15
            Align = alClient
            Picture.Data = {
              0D546478536D617274496D61676589504E470D0A1A0A0000000D494844520000
              00A30000009508030000000391BA02000000017352474200AECE1CE900000004
              67414D410000B18F0BFC610500000018504C54450094FF7FC9FF22A2FF179DFF
              38ABFF56B8FF2DA6FF000000CFB4EF560000000874524E53FFFFFFFFFFFFFF00
              DE83BD59000000097048597300000EC300000EC301C76FA8640000015D494441
              54785EEDD2DB6E8330100051E756FEFF8F8B904B6363276577F25069E6859585
              D8238B6266666666666666666666666666666666666666666666666666666666
              6666FFA705EA52BF57CAA59E606964D2C8A49149239346268D4C1A993432458D
              D75B1D7E9A1B6FD73A440B1AAFA574C8A9F1564A121933AEC41E3933AEC42C32
              64DC881D7262DC884964C458892D726CACC41C3260DC890D7268DC8929E479E3
              BD2EDDFA458E8C4FC452EEF5F07C817B6C36EFC88171FCE2F922FFE370F7D148
              1143C6E1F6831123C68CA3FDBD9123068D034167048951E3D1D01A4962D87850
              3446941837F68E67234B4C183BC9A30EA53C6062C6D8222701C494F10F488298
              33BE4522C4A4F10D9221668D2F9110316D7C81A48879E314891101E304C91109
              E310091211E300491219E3018912216387648994B141C244CCF884A4899C7147
              E244D058913C91346EC80F1051E38AFC0491352E5FF549B62CDFD2ACCB776D01
              037D0000000049454E44AE426082}
            Style.BorderStyle = ebsNone
            TabOrder = 0
            Transparent = True
            Height = 134
            Width = 185
          end
          object imgTemplateNoArrow: TcxImage
            Left = 0
            Top = 56
            Picture.Data = {
              0D546478536D617274496D61676589504E470D0A1A0A0000000D494844520000
              00A30000009508030000000391BA02000000017352474200AECE1CE900000004
              67414D410000B18F0BFC610500000006504C54450094FF0000005FE43EEE0000
              000274524E53FF00E5B7304A000000097048597300000EC200000EC20115284A
              800000005E49444154785EEDCE410D00300800B1E1DFF44CDC039256411F0000
              0000000000000000000000000077CC7E8E0DC78663C3B1E1D8706C38361C1B8E
              0DC78663C3B1E1D8706C38361C1B8E0DC78663C3B1E1D8706C38361C1B8E8DFD
              C7990FFA1D211D39CF6AC90000000049454E44AE426082}
            Style.BorderStyle = ebsNone
            TabOrder = 1
            Transparent = True
            Height = 93
            Width = 185
          end
        end
        object grdTemplate1: TcxGrid
          Left = 192
          Top = 22
          Width = 777
          Height = 107
          TabOrder = 1
          object tvTemplate1: TcxGridDBTableView
            DataController.DataSource = dsTemplate1
            DataController.KeyFieldNames = 'SOPID'
            OptionsView.GroupByBox = False
            OptionsView.Header = False
            Styles.ContentOdd = dmWorkFlows.styOddRow
            object tvTemplate1WorkFlowID: TcxGridDBColumn
              DataBinding.FieldName = 'WorkFlowID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvTemplate1WorkFlowStepID: TcxGridDBColumn
              DataBinding.FieldName = 'WorkFlowStepID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvTemplate1DepartmentID: TcxGridDBColumn
              DataBinding.FieldName = 'DepartmentID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvTemplate1SOPID: TcxGridDBColumn
              DataBinding.FieldName = 'SOPID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvTemplate1WorkFlowName: TcxGridDBColumn
              DataBinding.FieldName = 'WorkFlowName'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taLeftJustify
              Visible = False
              Width = 225
            end
            object tvTemplate1StepName: TcxGridDBColumn
              DataBinding.FieldName = 'StepName'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taLeftJustify
              Visible = False
              Width = 225
            end
            object tvTemplate1SOPName: TcxGridDBColumn
              Caption = 'SOP Name'
              DataBinding.FieldName = 'SOPName'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.Alignment.Horz = taLeftJustify
              Width = 507
            end
            object tvTemplate1SOPDocument: TcxGridDBColumn
              Caption = 'SOP Document'
              DataBinding.FieldName = 'SOPDocument'
              PropertiesClassName = 'TcxHyperLinkEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              Properties.SingleClick = True
              Properties.UsePrefix = upNever
              Width = 130
            end
            object tvTemplate1SOPDocumentPublishedDate: TcxGridDBColumn
              Caption = 'SOP Document Published Date'
              DataBinding.FieldName = 'SOPDocumentPublishedDate'
              PropertiesClassName = 'TcxDateEditProperties'
              Properties.Alignment.Horz = taRightJustify
              Properties.DisplayFormat = 'mm/dd/yy'
              Width = 100
            end
          end
          object lvTemplate1: TcxGridLevel
            GridView = tvTemplate1
          end
        end
        object grdTemplate2: TcxGrid
          Left = 1008
          Top = 22
          Width = 297
          Height = 107
          TabOrder = 2
          object tvTemplate2: TcxGridDBTableView
            DataController.DataSource = dsTemplate2
            DataController.KeyFieldNames = 'SOPID'
            OptionsView.GroupByBox = False
            OptionsView.Header = False
            Styles.ContentOdd = dmWorkFlows.styOddRow
            object tvTemplate2WorkFlowID: TcxGridDBColumn
              Caption = 'Work Flow ID'
              DataBinding.FieldName = 'WorkFlowID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvTemplate2WorkFlowStepID: TcxGridDBColumn
              Caption = 'Work Flow Step ID'
              DataBinding.FieldName = 'WorkFlowStepID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvTemplate2SOPID: TcxGridDBColumn
              DataBinding.FieldName = 'SOPID'
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.DecimalPlaces = 0
              Properties.DisplayFormat = '0'
              Visible = False
              HeaderAlignmentHorz = taCenter
              Width = 55
            end
            object tvTemplate2TrainingGuideName: TcxGridDBColumn
              Caption = 'Training Guide Name'
              DataBinding.FieldName = 'TrainingGuideName'
              PropertiesClassName = 'TcxTextEditProperties'
              Visible = False
              VisibleForCustomization = False
              Width = 181
            end
            object tvTemplate2TrainingGuide: TcxGridDBColumn
              Caption = 'Training Guide Link'
              DataBinding.FieldName = 'TrainingGuide'
              PropertiesClassName = 'TcxHyperLinkEditProperties'
              Properties.Alignment.Horz = taCenter
              Properties.ReadOnly = True
              Properties.SingleClick = True
              Properties.UsePrefix = upNever
              Width = 130
            end
            object tvTemplate2TrainingGuidePublishedDate: TcxGridDBColumn
              Caption = 'GuidePublished Date'
              DataBinding.FieldName = 'TrainingGuidePublishedDate'
              PropertiesClassName = 'TcxDateEditProperties'
              Properties.Alignment.Horz = taRightJustify
              Properties.DisplayFormat = 'mm/dd/yy'
              Width = 89
            end
          end
          object lvTemplate2: TcxGridLevel
            GridView = tvTemplate2
          end
        end
      end
    end
    object tsWorkFlowSteps: TcxTabSheet
      Caption = 'Work Flow Steps'
      ImageIndex = 2
      object sbWorkFlowSteps: TScrollBox
        Left = 0
        Top = 0
        Width = 1343
        Height = 751
        Align = alClient
        TabOrder = 0
      end
    end
  end
  object pnlTemplateHeader: TPanel
    Left = 0
    Top = 150
    Width = 1343
    Height = 34
    Align = alTop
    TabOrder = 3
    object lbTemplate1: TLabel
      Left = 56
      Top = 10
      Width = 87
      Height = 15
      Alignment = taCenter
      Caption = 'Work Flow Steps'
    end
    object lbTemplate2: TLabel
      Left = 194
      Top = 10
      Width = 160
      Height = 15
      Alignment = taCenter
      Caption = 'Standard Operating Procedure'
    end
    object lbTemplate3: TLabel
      Left = 743
      Top = 10
      Width = 47
      Height = 15
      Alignment = taCenter
      Caption = 'SOP Link'
    end
    object lbTemplate4: TLabel
      Left = 841
      Top = 10
      Width = 79
      Height = 15
      Alignment = taCenter
      AutoSize = False
      Caption = 'Date Published'
      WordWrap = True
    end
    object lbTemplate6: TLabel
      Left = 1017
      Top = 10
      Width = 101
      Height = 15
      Alignment = taCenter
      Caption = 'Training Guide Link'
    end
    object lbTemplate7: TLabel
      Left = 1145
      Top = 1
      Width = 77
      Height = 28
      Alignment = taCenter
      AutoSize = False
      Caption = 'Date Published'
      WordWrap = True
    end
    object shTemplate1: TShape
      Left = 189
      Top = 0
      Width = 2
      Height = 34
    end
    object shTemplate2: TShape
      Left = 700
      Top = 0
      Width = 2
      Height = 34
    end
    object shTemplate3: TShape
      Left = 831
      Top = 0
      Width = 2
      Height = 34
    end
    object shTemplate4: TShape
      Left = 926
      Top = 0
      Width = 2
      Height = 34
    end
    object shTemplate5: TShape
      Left = 1008
      Top = 0
      Width = 2
      Height = 34
    end
    object shTemplate6: TShape
      Left = 1139
      Top = 0
      Width = 2
      Height = 34
    end
    object shTemplate7: TShape
      Left = 1228
      Top = 0
      Width = 2
      Height = 34
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 33
    Width = 1343
    Height = 117
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 4
    object cxLabel2: TcxLabel
      Left = 254
      Top = 4
      Caption = 'Purpose'
      TabOrder = 0
    end
    object mPurpose: TcxDBMemo
      Left = 307
      Top = 2
      DataBinding.DataField = 'Purpose'
      DataBinding.DataSource = dsWorkFlowStep
      Properties.ReadOnly = True
      Properties.ScrollBars = ssVertical
      Style.Color = clBtnFace
      TabOrder = 1
      Height = 109
      Width = 598
    end
  end
  object qryTemplate1: TFDQuery
    Connection = dmWorkFlows.conWorkFlows
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'
      #9'WF.ID AS WorkFlowID'
      #9',WFS.ID AS WorkFlowStepID'
      #9',WFS.DepartmentID'
      #9',S.ID AS SOPID'
      #9',WF.WorkFlowName'
      #9',WFS.StepName'
      #9',S.SOPName'
      #9',A.[Document] AS SOPDocument'
      #9',A.PublishedDate AS SOPDocumentPublishedDate'
      'FROM WorkFlows WF'
      #9'LEFT OUTER JOIN WorkFlowSteps WFS ON WFS.WorkFlowID = WF.ID'
      #9'LEFT OUTER JOIN SOPs S ON S.WorkFlowStepID = WFS.ID'
      ' '#9'LEFT OUTER JOIN ('
      #9#9'SELECT *'
      #9#9'FROM SOPDocSubApproval AS LF1'
      #9#9'WHERE (ID = ('
      #9#9#9#9#9'SELECT MAX(LF2.ID) AS MaxID'
      #9#9#9#9#9'FROM SOPDocSubApproval AS LF2'
      #9#9#9#9#9'WHERE (LF2.SOPID = LF1.SOPID)'
      #9#9#9#9#9#9'AND LF2.PublishedDate IS NOT NULL'
      #9#9#9#9#9'GROUP BY LF2.SOPID'
      #9#9#9#9#9'))) AS A ON A.SOPID = S.ID '
      'WHERE WF.ID = :WorkFlowID AND WFS.ID = :WorkFlowStepID'
      'ORDER BY WF.ID, S.ID ')
    Left = 296
    Top = 219
    ParamData = <
      item
        Name = 'WORKFLOWID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 40
      end
      item
        Name = 'WORKFLOWSTEPID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 75
      end>
  end
  object dsTemplate1: TDataSource
    DataSet = qryTemplate1
    Left = 296
    Top = 267
  end
  object qryWorkFlowStep: TFDQuery
    Connection = dmWorkFlows.conWorkFlows
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'
      #9' WFS.WorkFlowID'
      #9',WFS.ID AS WorkFlowStepID'
      #9',WFS.StepName'
      #9',WF.WorkFlowName'
      #9',D.Description AS Department'
      #9',WF.Purpose'
      'FROM WorkFlowSteps WFS'
      #9'INNER JOIN WorkFlows WF ON WF.ID = WFS.WorkFlowID'
      
        #9'LEFT OUTER JOIN WorkFLowDepartments D ON WFS.DepartmentID = D.I' +
        'D'
      'WHERE WFS.WorkFlowID = :WorkFlowID'
      'ORDER BY ISNULL(WFS.StepSortOrder, WFS.ID) DESC')
    Left = 424
    Top = 200
    ParamData = <
      item
        Name = 'WORKFLOWID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 8
      end>
  end
  object dsWorkFlowStep: TDataSource
    DataSet = qryWorkFlowStep
    Left = 424
    Top = 248
  end
  object qryTemplate2: TFDQuery
    Connection = dmWorkFlows.conWorkFlows
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT'
      #9'WF.ID AS WorkFlowID'
      #9',WFS.ID AS WorkFlowStepID'
      '--'#9',WFS.DepartmentID'
      #9',S.ID AS SOPID'
      '--'#9',WF.WorkFlowName'
      '--'#9',WFS.StepName'
      '--'#9',S.SOPName'
      '--'#9',S.SOPDocument'
      '--'#9',A.PublishedDate AS SOPDocumentPublishedDate'
      #9',S.TrainingGuideName'
      #9',A.[Document] AS TrainingGuide'
      #9',A.PublishedDate AS TrainingGuidePublishedDate'
      'FROM WorkFlows WF'
      #9'LEFT OUTER JOIN WorkFlowSteps WFS ON WFS.WorkFlowID = WF.ID'
      #9'LEFT OUTER JOIN SOPs S ON S.WorkFlowStepID = WFS.ID'
      
        #9'LEFT OUTER JOIN (SELECT TOP 1 * FROM TrainingGuidesSubApproval ' +
        'WHERE PublishedDate IS NOT NULL ORDER BY SubmissionDate DESC) A ' +
        'ON A.SOPID = S.ID'
      'WHERE WF.ID = :WorkFlowID AND WFS.ID = :WorkFlowStepID'
      'ORDER BY WF.ID, S.ID')
    Left = 816
    Top = 211
    ParamData = <
      item
        Name = 'WORKFLOWID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'WORKFLOWSTEPID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsTemplate2: TDataSource
    DataSet = qryTemplate2
    Left = 816
    Top = 267
  end
  object frxWorkFlow: TfrxReport
    Version = '2024.1.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 45523.473914155100000000
    ReportOptions.LastChange = 45523.473914155100000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 560
    Top = 413
    Datasets = <
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
      end>
    Variables = <>
    Style = <>
    Watermarks = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 215.900000000000000000
      PaperHeight = 279.400000000000000000
      PaperSize = 1
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 34.015770000000000000
        Top = 18.897650000000000000
        Width = 740.409927000000000000
        object frxDBDataset1WorkFlowName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 103.826840000000000000
          Top = 4.779530000000000000
          Width = 238.110390000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'WorkFlowName'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDataset1."WorkFlowName"]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 20.897650820000000000
          Top = 4.999999770000000000
          Width = 71.811070730000000000
          Height = 18.897649770000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Work Flow')
          ParentFont = False
        end
        object frxDBDataset1Department: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 589.606680000000000000
          Top = 3.779530000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'Department'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDataset1."Department"]')
        end
      end
      object DetailData1: TfrxDetailData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 30.236240000000000000
        Top = 139.842610000000000000
        Width = 740.409927000000000000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        object frxDBDataset1SOPName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 222.992270000000000000
          Top = 3.779530000000000000
          Width = 400.630180000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'SOPName'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDataset1."SOPName"]')
        end
        object frxDBDataset1StepName: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 15.118120000000000000
          Top = 3.779530000000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'StepName'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Fill.BackColor = 16025664
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."StepName"]')
          ParentFont = False
          Duplicates = dmHide
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 3.779530000000000000
        Top = 113.385900000000000000
        Width = 740.409927000000000000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
        RowCount = 0
      end
    end
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    DataSet = qryReport
    BCDToCurrency = False
    DataSetOptions = []
    Left = 480
    Top = 413
  end
  object qryReport: TFDQuery
    Connection = dmWorkFlows.conWorkFlows
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'
      #9' WFS.WorkFlowID'
      #9',WFS.ID AS WorkFlowStepID'
      #9',WF.WorkFlowName'
      #9',WFS.StepName'
      #9',S.SOPName'
      #9',D.Description AS Department'
      #9',WFS.StepSortOrder'
      #9', S.SOPSortOrder'
      'FROM WorkFlowSteps WFS'
      #9'INNER JOIN WorkFlows WF ON WF.ID = WFS.WorkFlowID'
      #9'INNER JOIN WorkFlowDepartments D ON WFS.DepartmentID = D.ID'
      #9'INNER JOIN SOPs S ON S.WorkFlowStepID = WFS.ID'
      'WHERE WFS.WorkFlowID = :WorkFlowID'
      'ORDER BY WFS.StepSortOrder, S.SOPSortOrder'
      '')
    Left = 136
    Top = 357
    ParamData = <
      item
        Name = 'WORKFLOWID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 10
      end>
  end
  object dsReport: TDataSource
    DataSet = qryReport
    Left = 136
    Top = 405
  end
end
