unit ufrmEtiger;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Buttons, StdCtrls, ComCtrls, ToolWin, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, StrUtils, cxGridExportLink, cxDropDownEdit, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  dxUIAClasses, System.UITypes;

const
  WM_DATA_IN_BUF = WM_APP + 1000;
  Alphabet: Array [1..26] of Char = ('A','B','C','D','E','F','G','H','I','J',
            'K','L','M','N','O','P','Q','R','S','T','U','V','W','X','Y','Z');
  PULLOUT_COLOR = 'Blue';

type
  TfrmEtiger = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    edJobNum: TEdit;
    btnDelete: TSpeedButton;
    btnPushParts: TSpeedButton;
    cxGrid1: TcxGrid;
    gvParts: TcxGridDBTableView;
    gvPartsID: TcxGridDBColumn;
    gvPartsjobnum: TcxGridDBColumn;
    gvPartsqty: TcxGridDBColumn;
    gvPartswidth: TcxGridDBColumn;
    gvPartslength: TcxGridDBColumn;
    gvPartsroomcab: TcxGridDBColumn;
    gvPartsdescriptions: TcxGridDBColumn;
    gvPartsmaterial: TcxGridDBColumn;
    gvPartsfinish: TcxGridDBColumn;
    gvPartsnumcut: TcxGridDBColumn;
    gvPartsskipcut: TcxGridDBColumn;
    gvPartsScrapCut: TcxGridDBColumn;
    gvPartsBookColor: TcxGridDBColumn;
    gvPartsAdjective: TcxGridDBColumn;
    gvPartsDoorStyle: TcxGridDBColumn;
    gvPartsMitered: TcxGridDBColumn;
    gvPartsPieceType: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    ToolButton2: TToolButton;
    ToolButton4: TToolButton;
    edDeleteJobNum: TEdit;
    btnView: TSpeedButton;
    ToolButton3: TToolButton;
    SpeedButton1: TSpeedButton;
    btnExport: TToolButton;
    SaveDialog2: TSaveDialog;
    gvPartsSpecialOperations: TcxGridDBColumn;
    gvPartsCabinetEdgeBanding: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure gvPartsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnPushPartsClick(Sender: TObject);
    procedure ParsePartList(sJobNum: String);
    procedure btnDeleteClick(Sender: TObject);
    function GetMiterAngle(sDescription: String): Extended;
    function IsNumber(s: Char): Boolean;
    procedure btnViewClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnExportClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobNumFull, sAllow, sUser, sFilePath, sAllowFP, sCaller : String;

  end;

var
  frmEtiger: TfrmEtiger;

implementation

uses
  ufrmDashboard, udmMain;

{$R *.dfm}

procedure TfrmEtiger.btnDeleteClick(Sender: TObject);
begin
  if edDeleteJobNum.Text = '' then
  begin
    MessageDlg('Please enter a Job #.', mtWarning, [mbOK], 0);
    edDeleteJobNum.SetFocus;
    exit;
  end;

  sJobNumFull := edDeletejobNum.Text;

  if (MessageDlg('Do you want to delete it from the workings table?',
       mtConfirmation, [mbYes, mbNo], 0) in [mrYes]) then
  begin
    //check if job exists in the workings table
    with dmMain.qryExtraQry do
    begin
      Close;
      sql.Clear;
      sql.Add(' SELECT jobnum FROM workings WHERE jobnum = '''+sJobNumFull+''' ');
      Open;
      if RecordCount < 0 then
      begin
        MessageDlg('No parts found for this job.', mtError, [mbOK], 0);
        exit;
      end
      else
      begin
        with dmMain.adoCommand1 do
        begin
          CommandText := 'DELETE FROM workings WHERE jobnum = '''+sJobNumFull+''' ';
          Execute;
        end;
      end;
      MessageDlg('Parts has been deleted from the workings table.', mtInformation, [mbOK], 0);
    end;
  end
  else
  begin
    exit;
  end;
  edDeleteJobNum.Clear;
  dmMain.qryParts.Close;
end;

procedure TfrmEtiger.btnPushPartsClick(Sender: TObject);
begin
  sJobNumFull := edjobNum.Text;
  //check if job exists in the workings table
  //CHECK FOR PARTS
  with dmMain.qryExtraQry do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM workings WHERE jobnum like '''+sJobNumFull+''' ');
    Open;
    if RecordCount > 0 then
    begin
      MessageDlg('This job has already been pushed to the workings table.', mtError, [mbOK], 0);
      //Show Pushed parts
      with dmMain.qryParts do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT * FROM workings WHERE jobnum like '''+sJobNumFull+''' ORDER BY roomcab, descriptions ');
        Open;
      end;
      exit;
    end
    else
    begin
      Screen.Cursor := crHourglass;
      ParsePartList(sJobNumFull);
      MessageDlg('Parts have been pushed to the saw.',mtInformation,[mbOK],0);
      //Show Pushed parts
      with dmMain.qryParts do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT * FROM workings WHERE jobnum like '''+sJobNumFull+''' ORDER BY roomcab, descriptions ');
        Open;
      end;
    Screen.Cursor := crDefault;
    end;
  end;
end;


procedure TfrmEtiger.btnViewClick(Sender: TObject);
begin
  Toolbar1.SetFocus;

  if edDeleteJobNum.Text = '' then
  begin
    MessageDlg('Please enter a Job #.', mtWarning, [mbOK], 0);
    edDeleteJobNum.SetFocus;
    exit;
  end;

  sJobNumFull := edDeletejobNum.Text;

  //Show Pushed parts
  with dmMain.qryParts do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM workings WHERE jobnum like '''+sJobNumFull+''' ORDER BY roomcab, descriptions ');
    Open;
  end;
  edDeleteJobNum.Clear;
  sCaller := 'VIEW';
end;

procedure TfrmEtiger.ParsePartList(sJobNum: String);
var
  sRoomCab, sPieceType, stest,
  sFinish,
  sMaterial,
  sDoorStyle,
  sCommand,
  sFrameless,
  sSpecial, 
  sMDBPath: String;
  fLength: Extended;
  iQuantity,
  DrawerNumber, Index, i: Integer;
  bIsMitered: Boolean;
  bIsDoubled: Boolean;
  slBlue, slBrown, slGreen : TStringList;
  sColor: String;
begin
  bIsDoubled := False;
//  sJobNum := frmMain.edjobNum.Text;

  with dmMain do
  begin
    // now open the access mdb file
    with ConnMDB do
    begin
      Close;
      ConnectionString := 'Provider=Microsoft.Jet.OLEDB.4.0;Data Source=' + sFilePath; //qryJobInfo.FieldValues['Path'];
      Open;
    end;    // with
    //***************************Get OLD BROWN Book Parts*****************************
    //FRAMED - YELLOW BOOK
    with qryParser do
    begin //find out if frameless
      Close;
      SQL.Clear;
      SQL.Add('SELECT CabinetEdgeBanding FROM Room ');
      Open;
      First;
      sFrameless := FieldByName('CabinetEdgeBanding').AsString;
    end;

    if sFrameless = '' then
    begin
      begin
        with qryParser do
        begin
          Close;
          SQL.Clear;
          SQL.Add('SELECT * FROM Piece WHERE Description Like ''TK %'' OR ' +
                  'Description Like ''ST %'' OR Description Like ''NL %'' OR Description Like ''Toe Kick'' OR ' +
                  'Description Like ''%SHELF NOSE%'' OR Description Like ''Stretcher'' or Description like ''WFILLER STILE'' ');
          Open;
        end;    // with
      end;

      with qryParser2 do
      begin
        while Not qryParser.Eof do
        begin
          Close;
          SQL.Clear;
          SQL.Add('SELECT RoomNum, CabinetExterior FROM Room WHERE RecNum = ' +
                  qryParser.FieldByName('RoomID').AsString);
          Open;
          sRoomCab:= FieldByName('RoomNum').AsString;
          sFinish:= FieldByName('CabinetExterior').AsString;
          Close;
          SQL.Clear;
          SQL.Add('SELECT CabNum FROM Cabinet WHERE RecNum = ' +
                  qryParser.FieldByName('CabinetID').AsString);
          Open;
          sRoomCab:= sRoomCab + '-' + FieldByName('CabNum').AsString;
          Close;
          SQL.Clear;
          SQL.Add('SELECT Name FROM Material WHERE MaterialID = ' +
                  qryParser.FieldByName('MaterialID').AsString);
          Open;
          sMaterial:= FieldByName('Name').AsString;
          fLength:= qryParser.FieldByName('Length').AsFloat;

          if fLength >= 120 then
          begin
            fLength:= fLength / 2;
            sCommand := 'INSERT INTO workings([jobnum],[qty],[width],[length],[roomcab],[descriptions],[material],[finish],[numcut],[skipcut], [ScrapCut], [BookColor], [PieceType], [CabinetEdgeBanding], [SpecialOperations]) VALUES(''' + sJobNum + ''', ' + IntToStr((qryParser.FieldByName('Quantity').AsInteger) * 2)  + ', ' + qryParser.FieldByName('Width').AsString + ', ' + VarToStr(fLength) + ', '' ''+ '''+sRoomCab+''', ''' + qryParser.FieldByName('Description').AsString + ''', ''' + sMaterial + ''', ''' + sFinish + ''', 0, 0, 0, ''Yellow'', ' + qryParser.FieldByName('PieceType').AsString + ', ''' + sFrameless + ''', ''' + sSpecial + ''')';
          end
          else
          begin
            sCommand := 'INSERT INTO workings([jobnum],[qty],[width],[length],[roomcab],[descriptions],[material],[finish],[numcut],[skipcut], [ScrapCut], [BookColor], [PieceType], [CabinetEdgeBanding], [SpecialOperations]) VALUES(''' + sJobNum + ''', ' + qryParser.FieldByName('Quantity').AsString  + ', ' + qryParser.FieldByName('Width').AsString + ', ' + VarToStr(fLength) + ', '' ''+ '''+sRoomCab+''', ''' + qryParser.FieldByName('Description').AsString + ''', ''' + sMaterial + ''', ''' + sFinish + ''', 0, 0, 0, ''Yellow'', ' + qryParser.FieldByName('PieceType').AsString + ', ''' + sFrameless + ''', ''' + sSpecial + ''')';
          end;
          cmdJobInfo.CommandText:= sCommand;
          cmdJobInfo.Execute;
          qryParser.Next;
        end;    // while
      end;    // with
    end;

    //FRAMELESS - GREY & YELLOW   IT IS FRAMELESS!
    if sFrameless <> '' then
    begin
      with qryParser do
      begin
        Close;
        SQL.Clear;
        SQL.Add('SELECT * FROM Piece WHERE ((PieceType = 90) or (PieceType = 14) or (PieceType = 65) or (PieceType = 77) or (Description like ''%SHELF NOSE%'') or (Description like ''WF CLEAT''))  ');
        Open;
        First;
      end;    // with

      with qryParser2 do
      begin
        while Not qryParser.Eof do
        begin
          SQL.Clear;
          SQL.Add('SELECT RoomNum, CabinetExterior FROM Room WHERE RecNum = ' +
                  qryParser.FieldByName('RoomID').AsString);
          Open;
          sRoomCab:= FieldByName('RoomNum').AsString;
          sFinish:= FieldByName('CabinetExterior').AsString;
          Close;
          SQL.Clear;
          SQL.Add('SELECT CabNum FROM Cabinet WHERE RecNum = ' +
                  qryParser.FieldByName('CabinetID').AsString);
          Open;
          sRoomCab:= sRoomCab + '-' + FieldByName('CabNum').AsString;
          Close;
          SQL.Clear;
          SQL.Add('SELECT Name FROM Material WHERE MaterialID = ' +
                  qryParser.FieldByName('MaterialID').AsString);
          Open;
          sMaterial := FieldByName('Name').AsString;
          fLength   := qryParser.FieldByName('Length').AsFloat;
          sSpecial  := qryParser.FieldByName('SpecialOperations').AsString;

          if fLength >= 120 then
          begin
            fLength:= fLength / 2;
            sCommand := 'INSERT INTO workings([jobnum],[qty],[width],[length],[roomcab],[descriptions],[material],[finish],[numcut],[skipcut], [ScrapCut], [BookColor], [PieceType], [CabinetEdgeBanding], [SpecialOperations]) VALUES(''' + sJobNum + ''', ' + IntToStr((qryParser.FieldByName('Quantity').AsInteger) * 2)  + ', ' + qryParser.FieldByName('Width').AsString + ', ' + VarToStr(fLength) + ', '' ''+ '''+sRoomCab+''', ''' + qryParser.FieldByName('Description').AsString + ''', ''' + sMaterial + ''', ''' + sFinish + ''', 0, 0, 0, ''Grey'', ' + qryParser.FieldByName('PieceType').AsString + ', ''' + sFrameless + ''', ''' + sSpecial + ''')';
          end
          else
          begin
            sCommand := 'INSERT INTO workings([jobnum],[qty],[width],[length],[roomcab],[descriptions],[material],[finish],[numcut],[skipcut], [ScrapCut], [BookColor], [PieceType], [CabinetEdgeBanding], [SpecialOperations]) VALUES(''' + sJobNum + ''', ' + qryParser.FieldByName('Quantity').AsString  + ', ' + qryParser.FieldByName('Width').AsString + ', ' + VarToStr(fLength) + ', '' ''+ '''+sRoomCab+''', ''' + qryParser.FieldByName('Description').AsString + ''', ''' + sMaterial + ''', ''' + sFinish + ''', 0, 0, 0, ''Grey'', ' + qryParser.FieldByName('PieceType').AsString + ', ''' + sFrameless + ''', ''' + sSpecial + ''')';
          end;
          cmdJobInfo.CommandText:= sCommand;
          cmdJobInfo.Execute;
          qryParser.Next;
        end;    // while
      end;    // with

      with dmMain.adoCommand1 do
      begin
        CommandText :=
          'UPDATE workings SET BookColor = ''Yellow'' WHERE jobnum like '''+sJobNumFull+
          '''  AND BookColor = ''Grey'' AND SpecialOperations = ''Y'' ';
        Execute;
      end;
    end;

    //***********************GET GREEN BOOK PARTS*********************************
    with qryParser do
    begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT * FROM Piece WHERE Description Like ''Drawer Ends%'' OR ' +
              'Description Like ''Drawer Sides%'' OR Description Like ''Pullout Side%'' OR Description Like ''Pullout Ends%''');
      Open;
    end;    // with

    with qryParser2 do
    begin
      while not qryParser.Eof do
      begin
        Close;
        SQL.Clear;
        SQL.Add('SELECT RoomNum, CabinetExterior FROM Room WHERE RecNum = ' +
                  qryParser.FieldByName('RoomID').AsString);
        Open;
        sRoomCab:= FieldByName('RoomNum').AsString;
        sFinish:= FieldByName('CabinetExterior').AsString;
        Close;
        SQL.Clear;
        SQL.Add('SELECT CabNum FROM Cabinet WHERE RecNum = ' +
                qryParser.FieldByName('CabinetID').AsString);
        Open;
        sRoomCab:= sRoomCab + '-' + FieldByName('CabNum').AsString;
        Close;
        SQL.Clear;
        SQL.Add('SELECT Name FROM Material WHERE MaterialID = ' +
                qryParser.FieldByName('MaterialID').AsString);
        Open;
        sMaterial:= FieldByName('Name').AsString;
        fLength:= qryParser.FieldByName('Length').AsFloat;
        Close;
        SQL.Clear;
        SQL.Add('SELECT DrawerNumber FROM Drawer WHERE OpeningID = ' +
                qryParser.FieldByName('OpeningID').AsString);
        Open;
        DrawerNumber:= FieldByName('DrawerNumber').AsInteger;
        stest := qryParser.FieldByName('MaterialID').AsString;

        // double up on drawer ends/pullout ends
        if ((Pos('Drawer Ends', dmMain.qryParser.FieldByName('Description').AsString) > 0)
          or (Pos('Pullout Ends', qryParser.FieldByName('Description').AsString) > 0)
            or (Pos('Pullout Side', qryParser.FieldByName('Description').AsString) > 0))
              and (qryParser.FieldByName('MaterialID').AsString <> '1309')
                and (qryParser.FieldByName('MaterialID').AsString <> '1432')
                  and (qryParser.FieldByName('MaterialID').AsString <> '1310')
                  and (qryParser.FieldByName('MaterialID').AsString <> '1431') then
        begin
          if NOT bIsDoubled then
          begin
            iQuantity  := (2 * qryParser.FieldByName('Quantity').asInteger);
            bIsDoubled := True;
          end
          else
          begin
            iQuantity  := qryParser.FieldByName('Quantity').AsInteger;
            bIsDoubled := False;
            qryParser.Next;
            Continue;
          end;
        end
        // not drawer/pullout end so don't double up on part...
        else
        begin
          iQuantity  := qryParser.FieldByName('Quantity').AsInteger;
        end;

        if (Pos('Pullout Side', qryParser.FieldByName('Description').AsString) = 0)
          and (Pos('Pullout Ends', qryParser.FieldByName('Description').AsString) = 0) then
          sRoomCab:= sRoomCab + Alphabet[DrawerNumber];

        if fLength >= 120 then
        begin
          fLength:= fLength / 2;
          sCommand := 'INSERT INTO workings([jobnum],[qty],[width],[length],[roomcab],[descriptions],[material],[finish],[numcut],[skipcut], [ScrapCut], [BookColor], [PieceType], [CabinetEdgeBanding]) VALUES(''' + sJobNum + ''', ' + IntToStr(iQuantity * 2)  + ', ' + qryParser.FieldByName('Width').AsString + ', ' + VarToStr(fLength) + ', '' ''+ '''+sRoomCab+''', ''' + qryParser.FieldByName('Description').AsString + ''', ''' + sMaterial + ''', ''' + sFinish + ''', 0, 0, 0, ''Green'', ' + qryParser.FieldByName('PieceType').AsString + ', ''' + sFrameless + ''')';
        end
        else
        begin
          sCommand := 'INSERT INTO workings([jobnum],[qty],[width],[length],[roomcab],[descriptions],[material],[finish],[numcut],[skipcut], [ScrapCut], [BookColor], [PieceType], [CabinetEdgeBanding]) VALUES(''' + sJobNum + ''', ' + IntToStr(iQuantity)  + ', ' + qryParser.FieldByName('Width').AsString + ', ' + VarToStr(fLength) + ', '' ''+ '''+sRoomCab+''', ''' + qryParser.FieldByName('Description').AsString + ''', ''' + sMaterial + ''', ''' + sFinish + ''', 0, 0, 0, ''Green'', ' + qryParser.FieldByName('PieceType').AsString + ', ''' + sFrameless + ''')';
          cmdJobInfo.CommandText:= sCommand;
          cmdJobInfo.Execute;
          qryParser.Next;
        end;    // while
      end;    // with
      //************************* GET BLUE BOOK PARTS ****************************
      if sFrameless <> '' then
      begin
        with qryParser do
        begin
          Close;
          SQL.Clear;
          SQL.Add('SELECT * FROM Piece WHERE Description NOT LIKE ''%FLU%'' AND ' +
                  'Description NOT LIKE ''%ARCH%'' AND Description NOT LIKE ''%B%T%CLIP%'' ' +
                  ' AND Description NOT LIKE ''%BT%FILLER%'' AND (Description Like ''%STILE%'' OR ' +
                  'Description Like ''%RAIL%'' OR Description Like ''%MULLION%'' ' +
                  'OR Description LIKE ''%CLIP%'' OR Description LIKE ''%COLUMN%''' +
                  ' OR Description LIKE ''%TREAD%'' OR Description LIKE ' +
                  '''%FILLER%'' OR Description LIKE ''%CLMN%'') OR PieceType = 54 OR '+
                  ' (PieceType = 55 AND Description LIKE ''%RAISED%'')');
          Open;
        end;    // with
      end
      else
      begin
        with qryParser do
        begin
          Close;
          SQL.Clear;
          SQL.Add('SELECT * FROM Piece WHERE Description NOT LIKE ''%FLU%'' AND ' +
                  'Description NOT LIKE ''%ARCH%'' AND Description NOT LIKE ''%B%T%CLIP%'' ' +
                  ' AND Description NOT LIKE ''%BT%FILLER%'' AND (Description Like ''%STILE%'' OR ' +
                  'Description Like ''%RAIL%'' OR Description Like ''%MULLION%'' ' +
                  'OR Description LIKE ''%CLIP%'' OR Description LIKE ''%COLUMN%''' +
                  ' OR Description LIKE ''%TREAD%'' OR Description LIKE ' +
                  '''%FILLER%'' OR Description LIKE ''%CLMN%'') AND PieceType <> 45 ' +  //piece type 45 = Door Top Rail
                  'AND PieceType <> 46 OR PieceType = 54 OR '+
                  ' (PieceType = 55 AND Description LIKE ''%RAISED%'')'); //piece type 46 = Door Bottom Rail
          Open;
        end;    // with
      end;

      with qryParser2 do
      begin
        while Not qryParser.Eof do
        begin
          Close;
          SQL.Clear;
          SQL.Add('SELECT RoomNum, CabinetExterior FROM Room WHERE RecNum = ' +
                  qryParser.FieldByName('RoomID').AsString);
          Open;
          sRoomCab:= FieldByName('RoomNum').AsString;
          sFinish:= FieldByName('CabinetExterior').AsString;
          Close;
          SQL.Clear;
          SQL.Add('SELECT CabNum, DoorStyle FROM Cabinet WHERE RecNum = ' +
                  qryParser.FieldByName('CabinetID').AsString);
          Open;
          sRoomCab:= sRoomCab + '-' + FieldByName('CabNum').AsString;
          sDoorStyle:= FieldByName('DoorStyle').AsString;
          Close;
          SQL.Clear;
          SQL.Add('SELECT Name FROM Material WHERE MaterialID = ' +
                  qryParser.FieldByName('MaterialID').AsString);
          Open;
          sMaterial:= FieldByName('Name').AsString;                                {Ver 7 verb}
          if (UpperCase(sMaterial) = '3/4 MDF PANEL')
            or (UpperCase(sMaterial) = '3/4 MDF PLAIN')
              or (UpperCase(sMaterial) = '3/4 NOVA PREFINISH')
                or (Pos('PLY', UpperCase(sMaterial)) > 0)
                  or (Pos('MELAMINE', UpperCase(sMaterial)) > 0) then
          begin
            sMaterial:= 'test';
            qryParser.Next;
            continue;
          end;

          bIsMitered:= False;
          if GetMiterAngle(qryParser.FieldByName('Description').AsString) <> -1 then bIsMitered:= True;

          fLength:= qryParser.FieldByName('Length').AsFloat;

          sColor := 'Blue';

          if fLength >= 120 then
          begin
            fLength:= fLength / 2;
            sCommand :=
              'INSERT INTO workings([jobnum],[qty],[width],[length],[roomcab],[descriptions],'+
              '   [material],[finish],[numcut],[skipcut], [ScrapCut], [BookColor], [Adjective], '+
              '   [DoorStyle], [Mitered], [PieceType], [CabinetEdgeBanding]) '+
              ' VALUES(''' + sJobNum + ''', ' + IntToStr((qryParser.FieldByName('Quantity').AsInteger) * 2)  + ', ' +
                qryParser.FieldByName('Width').AsString + ', ' + VarToStr(fLength) + ', '' ''+ '''+sRoomCab+''', ''' +
                qryParser.FieldByName('Description').AsString + ''', ''' + sMaterial + ''', ''' +
                sFinish + ''', 0, 0, 0, ''' + sColor + ''', ''' + qryParser.FieldByName('Adjective').AsString + ''' , ''' +
                sDoorStyle + ''', ''' + BoolToStr(bIsMitered, True) + ''', ' +
                qryParser.FieldByName('PieceType').AsString + ', ''' + sFrameless + ''')';
          end
          else
          begin
            sCommand :=
              'INSERT INTO workings([jobnum],[qty],[width],[length],[roomcab],[descriptions],'+
              '   [material],[finish],[numcut],[skipcut], [ScrapCut], [BookColor], [Adjective], '+
              '   [DoorStyle], [Mitered], [PieceType], [CabinetEdgeBanding]) '+
              ' VALUES(''' + sJobNum + ''', ' + qryParser.FieldByName('Quantity').AsString  + ', ' +
                qryParser.FieldByName('Width').AsString + ', ' + VarToStr(fLength) + ', '' ''+ '''+sRoomCab+''', ''' +
                qryParser.FieldByName('Description').AsString + ''', ''' + sMaterial + ''', ''' +
                sFinish + ''', 0, 0, 0, ''' + sColor + ''', ''' + qryParser.FieldByName('Adjective').AsString + ''' , ''' +
                sDoorStyle + ''', ''' + BoolToStr(bIsMitered, True) + ''', ' +
                qryParser.FieldByName('PieceType').AsString + ', ''' + sFrameless + ''')';
          end;
          cmdJobInfo.CommandText:= sCommand;
          cmdJobInfo.Execute;
          qryParser.Next;
        end;    // while
      end;    // with
    end;    // with
    dmMain.connMDB.Close;
  end;
end;

procedure TfrmEtiger.SpeedButton1Click(Sender: TObject);
begin
  Toolbar1.SetFocus;

  dmMain.qryParts.Close;
  with dmMain.qryParts do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM workings WHERE Descriptions LIKE ''%F&P%'' AND jobnum like '''+edJobNum.Text+''' ');
    Open;
  end;
  sAllowFP  := 'True';
  sCaller   := 'FP';
end;

procedure TfrmEtiger.btnExportClick(Sender: TObject);
begin
  SaveDialog2.FileName := sJobNumFull;

  if SaveDialog2.Execute then
    ExportGridToText(SaveDialog2.FileName, cxGrid1, True, True, ',', '', '', 'csv',nil,TEncoding.ANSI);

  btnExport.Enabled := False;
end;

function TfrmEtiger.IsNumber(s: Char): Boolean;
begin
  Result:= False;
  if s in ['0','1','2','3','4','5','6','7','8','9','.'] then
    Result:= True;
end;

function TfrmEtiger.GetMiterAngle(sDescription: String): Extended;
var
  T: Integer;
  iStrLength: Integer;
  sNumber: String;
  //StrLength: Integer;
  bUsedDecimalPoint: Boolean;
begin
  Result:= -1; //used to indicate none found.

  bUsedDecimalPoint:= False;
  T := 0;
  sNumber:= '';
  iStrLength:= Length(sDescription);

  while (T < iStrLength) and not IsNumber(sDescription[T]) do
  begin
    inc(T);
  end;    // while

  if T > iStrLength then exit;

  while IsNumber(sDescription[T]) do
  begin
    if sDescription[T] = '.' then
    begin
      if not bUsedDecimalPoint then
      begin
        sNumber:= sNumber + sDescription[T]
      end
      else
      begin
        break;
      end;
    end else begin
      sNumber:= sNumber + sDescription[T];
    end;
    Inc(T);
  end;    // while

  if (sNumber <> '') and (sNumber <> '.') then Result:= StrToFloat(sNumber);
  if Result = 0 then Result:= -1;
end;

procedure TfrmEtiger.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  dmMain.qryParts.Close;
end;

procedure TfrmEtiger.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  edJobNum.Text := frmDashboard.sJobNumFull;

  if sAllow = 'True' then
  begin
    btnDelete.Visible := True;
    btnView.Visible   := True;
    edDeleteJobNum.Visible := True;
  end
  else
  begin
    btnDelete.Visible := False;
    btnView.Visible   := False;
    edDeleteJobNum.Visible := False;
  end;
end;

procedure TfrmEtiger.gvPartsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if sCaller = '' then AAllow := False;
  if sCaller = 'VIEW' then if ((sAllow = 'True') AND ((AItem <> gvPartsjobnum)) ) then AAllow := True else AAllow := False;
  if sCaller = 'FP' then if ((sAllowFP = 'True') AND (AItem = gvPartsdescriptions)) then AAllow := True else AAllow := False;
end;

end.
