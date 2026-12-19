object frmPermitRanking: TfrmPermitRanking
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSizeToolWin
  Caption = 'Permit Ranking'
  ClientHeight = 321
  ClientWidth = 404
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 404
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 412
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 180
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmJobLeads.imgLstButtonGlyphs
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnSave: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 94
        Top = 0
        Caption = 'Admin'
        ImageIndex = 22
        Style = tbsCheck
        OnClick = btnAdminClick
      end
      object ToolButton2: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 23
        Style = tbsSeparator
      end
      object btnCompare: TToolButton
        Left = 141
        Top = 0
        Hint = 'Compare Rank Change Results'
        Caption = 'Compare'
        ImageIndex = 4
        OnClick = btnCompareClick
      end
    end
  end
  object cxPageControl1: TcxPageControl
    Left = 0
    Top = 41
    Width = 404
    Height = 280
    Align = alClient
    TabOrder = 1
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    Properties.HideTabs = True
    ExplicitWidth = 412
    ExplicitHeight = 292
    ClientRectBottom = 280
    ClientRectRight = 404
    ClientRectTop = 0
    object cxTabSheet1: TcxTabSheet
      Caption = 'Display'
      ImageIndex = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 412
        Height = 292
        Align = alClient
        TabOrder = 0
        object Label1: TLabel
          Left = 16
          Top = 26
          Width = 27
          Height = 16
          Caption = 'New'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label2: TLabel
          Left = 16
          Top = 50
          Width = 94
          Height = 16
          Caption = 'WorkValuation $'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label3: TLabel
          Left = 16
          Top = 69
          Width = 94
          Height = 16
          Caption = 'WorkValuation $'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label4: TLabel
          Left = 16
          Top = 88
          Width = 94
          Height = 16
          Caption = 'WorkValuation $'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label5: TLabel
          Left = 16
          Top = 107
          Width = 94
          Height = 16
          Caption = 'WorkValuation $'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label6: TLabel
          Left = 133
          Top = 50
          Width = 9
          Height = 16
          Caption = '>'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label7: TLabel
          Left = 118
          Top = 69
          Width = 49
          Height = 16
          Caption = 'between'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label8: TLabel
          Left = 118
          Top = 88
          Width = 49
          Height = 16
          Caption = 'between'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label9: TLabel
          Left = 133
          Top = 107
          Width = 9
          Height = 16
          Caption = '<'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label14: TLabel
          Left = 244
          Top = 69
          Width = 21
          Height = 16
          Caption = 'and'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label15: TLabel
          Left = 244
          Top = 88
          Width = 21
          Height = 16
          Caption = 'and'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label18: TLabel
          Left = 354
          Top = 50
          Width = 7
          Height = 16
          Caption = '1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label19: TLabel
          Left = 354
          Top = 69
          Width = 7
          Height = 16
          Caption = '2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label20: TLabel
          Left = 354
          Top = 88
          Width = 7
          Height = 16
          Caption = '3'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label21: TLabel
          Left = 354
          Top = 107
          Width = 7
          Height = 16
          Caption = '4'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label22: TLabel
          Left = 329
          Top = 9
          Width = 64
          Height = 33
          Alignment = taCenter
          AutoSize = False
          Caption = 'Permit Ranking'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          WordWrap = True
        end
        object Label23: TLabel
          Left = 16
          Top = 162
          Width = 55
          Height = 16
          Caption = 'Remodel'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label24: TLabel
          Left = 16
          Top = 186
          Width = 94
          Height = 16
          Caption = 'WorkValuation $'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label25: TLabel
          Left = 16
          Top = 205
          Width = 94
          Height = 16
          Caption = 'WorkValuation $'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label26: TLabel
          Left = 16
          Top = 224
          Width = 94
          Height = 16
          Caption = 'WorkValuation $'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label27: TLabel
          Left = 16
          Top = 243
          Width = 94
          Height = 16
          Caption = 'WorkValuation $'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label28: TLabel
          Left = 133
          Top = 186
          Width = 9
          Height = 16
          Caption = '>'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label29: TLabel
          Left = 118
          Top = 205
          Width = 49
          Height = 16
          Caption = 'between'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label30: TLabel
          Left = 118
          Top = 224
          Width = 49
          Height = 16
          Caption = 'between'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label31: TLabel
          Left = 133
          Top = 243
          Width = 9
          Height = 16
          Caption = '<'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label36: TLabel
          Left = 244
          Top = 205
          Width = 21
          Height = 16
          Caption = 'and'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label37: TLabel
          Left = 244
          Top = 224
          Width = 21
          Height = 16
          Caption = 'and'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label40: TLabel
          Left = 354
          Top = 243
          Width = 7
          Height = 16
          Caption = '4'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label41: TLabel
          Left = 354
          Top = 224
          Width = 7
          Height = 16
          Caption = '3'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label42: TLabel
          Left = 354
          Top = 205
          Width = 7
          Height = 16
          Caption = '2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label43: TLabel
          Left = 354
          Top = 186
          Width = 7
          Height = 16
          Caption = '1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label44: TLabel
          Left = 329
          Top = 145
          Width = 64
          Height = 33
          Alignment = taCenter
          AutoSize = False
          Caption = 'Permit Ranking'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          WordWrap = True
        end
        object Shape1: TShape
          Left = 16
          Top = 44
          Width = 377
          Height = 1
        end
        object Shape2: TShape
          Left = 16
          Top = 182
          Width = 377
          Height = 1
        end
        object edtNewRank1Upper: TcxDBCurrencyEdit
          Left = 171
          Top = 49
          DataBinding.DataField = 'Upper'
          DataBinding.DataSource = dsNewRank1
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Style.Color = clWindow
          StyleDisabled.Color = clMoneyGreen
          StyleDisabled.TextColor = clWindowText
          TabOrder = 0
          Width = 70
        end
        object edtNewRank2Lower: TcxDBCurrencyEdit
          Left = 171
          Top = 68
          DataBinding.DataField = 'Lower'
          DataBinding.DataSource = dsNewRank2
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Style.Color = clWindow
          StyleDisabled.Color = clMoneyGreen
          StyleDisabled.TextColor = clWindowText
          TabOrder = 1
          Width = 70
        end
        object edtNewRank3Lower: TcxDBCurrencyEdit
          Left = 171
          Top = 87
          DataBinding.DataField = 'Lower'
          DataBinding.DataSource = dsNewRank3
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Style.Color = clWindow
          StyleDisabled.Color = clMoneyGreen
          StyleDisabled.TextColor = clWindowText
          TabOrder = 3
          Width = 70
        end
        object edtNewRank4Lower: TcxDBCurrencyEdit
          Left = 171
          Top = 106
          DataBinding.DataField = 'Lower'
          DataBinding.DataSource = dsNewRank4
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Style.Color = clWindow
          StyleDisabled.Color = clMoneyGreen
          StyleDisabled.TextColor = clWindowText
          TabOrder = 5
          Width = 70
        end
        object edtNewRank2Upper: TcxDBCurrencyEdit
          Left = 269
          Top = 68
          DataBinding.DataField = 'Upper'
          DataBinding.DataSource = dsNewRank2
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Style.Color = clWindow
          StyleDisabled.Color = clMoneyGreen
          StyleDisabled.TextColor = clWindowText
          TabOrder = 2
          Width = 70
        end
        object edtNewRank3Upper: TcxDBCurrencyEdit
          Left = 269
          Top = 87
          DataBinding.DataField = 'Upper'
          DataBinding.DataSource = dsNewRank3
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Style.Color = clWindow
          StyleDisabled.Color = clMoneyGreen
          StyleDisabled.TextColor = clWindowText
          TabOrder = 4
          Width = 70
        end
        object edtRemodelRank1Upper: TcxDBCurrencyEdit
          Left = 171
          Top = 185
          DataBinding.DataField = 'Upper'
          DataBinding.DataSource = dsRemodelRank1
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Style.Color = clWindow
          StyleDisabled.Color = clMoneyGreen
          StyleDisabled.TextColor = clWindowText
          TabOrder = 6
          Width = 70
        end
        object edtRemodelRank2Lower: TcxDBCurrencyEdit
          Left = 171
          Top = 204
          DataBinding.DataField = 'Lower'
          DataBinding.DataSource = dsRemodelRank2
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Style.Color = clWindow
          StyleDisabled.Color = clMoneyGreen
          StyleDisabled.TextColor = clWindowText
          TabOrder = 7
          Width = 70
        end
        object edtRemodelRank2Upper: TcxDBCurrencyEdit
          Left = 269
          Top = 204
          DataBinding.DataField = 'Upper'
          DataBinding.DataSource = dsRemodelRank2
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Style.Color = clWindow
          StyleDisabled.Color = clMoneyGreen
          StyleDisabled.TextColor = clWindowText
          TabOrder = 8
          Width = 70
        end
        object edtRemodelRank3Lower: TcxDBCurrencyEdit
          Left = 171
          Top = 223
          DataBinding.DataField = 'Lower'
          DataBinding.DataSource = dsRemodelRank3
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Style.Color = clWindow
          StyleDisabled.Color = clMoneyGreen
          StyleDisabled.TextColor = clWindowText
          TabOrder = 9
          Width = 70
        end
        object edtRemodelRank3Upper: TcxDBCurrencyEdit
          Left = 269
          Top = 223
          DataBinding.DataField = 'Upper'
          DataBinding.DataSource = dsRemodelRank3
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Style.Color = clWindow
          StyleDisabled.Color = clMoneyGreen
          StyleDisabled.TextColor = clWindowText
          TabOrder = 10
          Width = 70
        end
        object edtRemodelRank4Lower: TcxDBCurrencyEdit
          Left = 171
          Top = 242
          DataBinding.DataField = 'Lower'
          DataBinding.DataSource = dsRemodelRank4
          Enabled = False
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '$,0;($,0)'
          Style.Color = clWindow
          StyleDisabled.Color = clMoneyGreen
          StyleDisabled.TextColor = clWindowText
          TabOrder = 11
          Width = 70
        end
      end
    end
    object cxTabSheet2: TcxTabSheet
      Caption = 'Calculation'
      ImageIndex = 1
      ExplicitWidth = 0
      ExplicitHeight = 0
      object mRankCalc: TMemo
        Left = 0
        Top = 0
        Width = 412
        Height = 292
        Align = alClient
        Lines.Strings = (
          
            '(CASE WHEN [NewRemodel] = '#39'New'#39' AND isnull([WorkValuation], (0))' +
            ' > '
          '(<new1upper>) THEN '#39'1'#39' WHEN [NewRemodel] = '
          
            #39'New'#39' AND (isnull([WorkValuation], (0)) >= (<new2lower>) AND isn' +
            'ull'
          '([WorkValuation], (0)) <= (<new2upper>)) THEN '#39'2'#39' '
          'WHEN [NewRemodel] = '#39'New'#39' AND (isnull([WorkValuation], (0)) >= '
          '(<new3lower>) '
          'AND isnull([WorkValuation], (0)) <= '
          '(<new3upper>)) THEN '#39'3'#39' WHEN [NewRemodel] = '#39'New'#39' AND isnull'
          '([WorkValuation], (0)) < (<new4lower>) THEN '#39'4'#39' WHEN '
          '[NewRemodel] = '#39'Remodel'#39' AND isnull([WorkValuation], (0)) > '
          '(<remodel1upper>) '
          'THEN '#39'1'#39' WHEN [NewRemodel] = '#39'Remodel'#39' '
          
            'AND (isnull([WorkValuation], (0)) >= (<remodel2lower>) AND isnul' +
            'l'
          '([WorkValuation], (0)) <= (<remodel2upper>)) THEN '#39'2'#39' '
          
            'WHEN [NewRemodel] = '#39'Remodel'#39' AND (isnull([WorkValuation], (0)) ' +
            '>= '
          '(<remodel3lower>) AND isnull([WorkValuation], (0)) '
          
            '<= (<remodel3upper>)) THEN '#39'3'#39' WHEN [NewRemodel] = '#39'Remodel'#39' AND' +
            ' isnull'
          '([WorkValuation], (0)) < (<remodel4lower>) '
          'THEN '#39'4'#39' END)')
        TabOrder = 0
      end
    end
    object cxTabSheet3: TcxTabSheet
      Caption = 'New Calculation'
      ImageIndex = 2
      ExplicitWidth = 0
      ExplicitHeight = 0
      object mNewCalc: TMemo
        Left = 0
        Top = 0
        Width = 412
        Height = 292
        Align = alClient
        Lines.Strings = (
          'mNewCalc')
        TabOrder = 0
      end
    end
  end
  object datNewRank1: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    OnNewRecord = datNewRank1NewRecord
    CommandText = 'SELECT * '#13#10'FROM Ranking'#13#10'WHERE NewRemodel = '#39'New'#39' AND Rank = 1'#13#10
    Parameters = <>
    Left = 104
    Top = 56
  end
  object dsNewRank1: TDataSource
    DataSet = datNewRank1
    Left = 136
    Top = 56
  end
  object ActionList1: TActionList
    Images = dmJobLeads.imgLstButtonGlyphs
    OnUpdate = ActionList1Update
    Left = 232
    Top = 16
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 13
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object datNewRank2: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    OnNewRecord = datNewRank2NewRecord
    CommandText = 'SELECT * '#13#10'FROM Ranking'#13#10'WHERE NewRemodel = '#39'New'#39' AND Rank = 2'#13#10
    Parameters = <>
    Left = 104
    Top = 84
  end
  object dsNewRank2: TDataSource
    DataSet = datNewRank2
    Left = 136
    Top = 85
  end
  object datNewRank3: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    OnNewRecord = datNewRank3NewRecord
    CommandText = 'SELECT * '#13#10'FROM Ranking'#13#10'WHERE NewRemodel = '#39'New'#39' AND Rank = 3'#13#10
    Parameters = <>
    Left = 104
    Top = 112
  end
  object dsNewRank3: TDataSource
    DataSet = datNewRank3
    Left = 136
    Top = 114
  end
  object datNewRank4: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    OnNewRecord = datNewRank4NewRecord
    CommandText = 'SELECT * '#13#10'FROM Ranking'#13#10'WHERE NewRemodel = '#39'New'#39' AND Rank = 4'#13#10
    Parameters = <>
    Left = 104
    Top = 144
  end
  object dsNewRank4: TDataSource
    DataSet = datNewRank4
    Left = 136
    Top = 144
  end
  object datRemodelRank1: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    OnNewRecord = datRemodelRank1NewRecord
    CommandText = 
      'SELECT * '#13#10'FROM Ranking'#13#10'WHERE NewRemodel = '#39'Remodel'#39' AND Rank =' +
      ' 1'#13#10
    Parameters = <>
    Left = 104
    Top = 192
  end
  object dsRemodelRank1: TDataSource
    DataSet = datRemodelRank1
    Left = 136
    Top = 192
  end
  object datRemodelRank2: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    OnNewRecord = datRemodelRank2NewRecord
    CommandText = 
      'SELECT * '#13#10'FROM Ranking'#13#10'WHERE NewRemodel = '#39'Remodel'#39' AND Rank =' +
      ' 2'#13#10#13#10
    Parameters = <>
    Left = 104
    Top = 220
  end
  object dsRemodelRank2: TDataSource
    DataSet = datRemodelRank2
    Left = 136
    Top = 221
  end
  object datRemodelRank3: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    OnNewRecord = datRemodelRank3NewRecord
    CommandText = 
      'SELECT * '#13#10'FROM Ranking'#13#10'WHERE NewRemodel = '#39'Remodel'#39' AND Rank =' +
      ' 3'#13#10#13#10
    Parameters = <>
    Left = 104
    Top = 248
  end
  object dsRemodelRank3: TDataSource
    DataSet = datRemodelRank3
    Left = 136
    Top = 250
  end
  object datRemodelRank4: TADODataSet
    Connection = dmJobLeads.dbJobLeads
    CursorType = ctStatic
    OnNewRecord = datRemodelRank4NewRecord
    CommandText = 
      'SELECT * '#13#10'FROM Ranking'#13#10'WHERE NewRemodel = '#39'Remodel'#39' AND Rank =' +
      ' 4'#13#10#13#10
    Parameters = <>
    Left = 104
    Top = 280
  end
  object dsRemodelRank4: TDataSource
    DataSet = datRemodelRank4
    Left = 136
    Top = 280
  end
  object cmdUpdRankCalc: TADOCommand
    CommandText = 
      'ALTER TABLE dbo.Permits DROP COLUMN Rank_Test'#13#10#13#10'ALTER TABLE dbo' +
      '.Permits ADD Rank_Test AS (<RankCalc>)'#13#10
    Connection = dmJobLeads.dbJobLeads
    Parameters = <>
    Left = 280
    Top = 273
  end
end
