unit ufrmDoors;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, ToolWin, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,  cxGridExportLink,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges, system.strutils,
  JvCsvData, Vcl.Grids, Vcl.DBGrids, dxSpreadSheetFormatCSV, cxCurrencyEdit,
  dxmdaset, cxPC, System.UITypes, Vcl.Buttons, dxScrollbarAnnotations,
  dxBarBuiltInMenu, dxUIAClasses;

type
  TfrmDoors = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    edJobNum: TEdit;
    ToolButton3: TToolButton;
    Label2: TLabel;
    btnDoorDrawerPartsList: TToolButton;
    btnExport: TToolButton;
    ToolButton2: TToolButton;
    pnlParts: TJvCaptionPanel;
    SaveDialog1: TSaveDialog;
    dsCSVFile: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    datCSV: TdxMemData;
    cxPageControl1: TcxPageControl;
    tsDoors: TcxTabSheet;
    tsParser: TcxTabSheet;
    cxGrid1: TcxGrid;
    gvDoors: TcxGridDBTableView;
    gvDoorsID: TcxGridDBColumn;
    gvDoorsjobnum: TcxGridDBColumn;
    gvDoorsdescription: TcxGridDBColumn;
    gvDoorsqty: TcxGridDBColumn;
    gvDoorsdoorstyle: TcxGridDBColumn;
    gvDoorswidth: TcxGridDBColumn;
    gvDoorslength: TcxGridDBColumn;
    gvDoorsroomcab: TcxGridDBColumn;
    gvDoorssection: TcxGridDBColumn;
    gvDoorsfinish: TcxGridDBColumn;
    gvDoorsmaterial: TcxGridDBColumn;
    gvDoorshinge_location: TcxGridDBColumn;
    gvDoorshinge_type: TcxGridDBColumn;
    gvDoorstopbore: TcxGridDBColumn;
    gvDoorsbottombore: TcxGridDBColumn;
    gvDoorskeyid: TcxGridDBColumn;
    gvDoorsmachining: TcxGridDBColumn;
    gvDoorssendto: TcxGridDBColumn;
    gvDoorsusermessage: TcxGridDBColumn;
    gvDoorscomment: TcxGridDBColumn;
    gvDoorsuserdefined3: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    cxGrid2: TcxGrid;
    gvCSVParser: TcxGridDBTableView;
    gvCSVParserColumn1: TcxGridDBColumn;
    gvCSVParserColumn2: TcxGridDBColumn;
    gvCSVParserColumn3: TcxGridDBColumn;
    gvCSVParserColumn4: TcxGridDBColumn;
    gvCSVParserColumn5: TcxGridDBColumn;
    gvCSVParserColumn6: TcxGridDBColumn;
    gvCSVParserColumn7: TcxGridDBColumn;
    gvCSVParserColumn8: TcxGridDBColumn;
    gvCSVParserColumn9: TcxGridDBColumn;
    gvCSVParserColumn10: TcxGridDBColumn;
    gvCSVParserColumn11: TcxGridDBColumn;
    cxGrid2Level1: TcxGridLevel;
    btnDelete: TSpeedButton;
    edDeleteJobNum: TEdit;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    btnView: TSpeedButton;
    ToolButton6: TToolButton;
    procedure FormShow(Sender: TObject);
    procedure btnDoorDrawerPartsListClick(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure gvDoorshinge_locationGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure datCSVFileGetFieldData(Sender: TObject; UserTag: Integer;
      UserData: Pointer; FieldName: string; var Value: string);
    function GetDecimal(AValue: string): string;
    procedure btnDeleteClick(Sender: TObject);
    procedure btnViewClick(Sender: TObject);
  private
    { Private declarations }
    function CleanSection(const aSection: String): String;
  public
    { Public declarations }
    sJobNumFull : String;
  end;

var
  frmDoors: TfrmDoors;

implementation

uses
  udmMain, ufrmDashboard, ufrmDrawers, ufrmEtiger, ufrmSheetGoods;

{$R *.dfm}

procedure TfrmDoors.btnDeleteClick(Sender: TObject);
begin
  if edDeleteJobNum.Text = '' then
  begin
    MessageDlg('Please enter a Job #.', mtWarning, [mbOK], 0);
    edDeleteJobNum.SetFocus;
    exit;
  end;

  sJobNumFull := edDeletejobNum.Text;

  if (MessageDlg('Doors and Drawer Faces exist for this Job. Would you like to delete them?',
       mtConfirmation, [mbYes, mbNo], 0) in [mrYes]) then
  begin
    //check if job exists in the workings table
    with dmMain.qryExtraQry do
    begin
      Close;
      sql.Clear;
      sql.Add(' SELECT jobnum FROM ProTable WHERE jobnum = '''+sJobNumFull+''' ');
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
          CommandText := 'DELETE FROM ProTable WHERE jobnum = '''+sJobNumFull+''' ';
          Execute;
        end;
      end;
      MessageDlg('Doors and Drawer Faces has been deleted from the ProTable table.', mtInformation, [mbOK], 0);
    end;
  end
  else
  begin
    exit;
  end;
  edDeleteJobNum.Clear;
  dmMain.qryPartsList.Close;
end;

procedure TfrmDoors.btnDoorDrawerPartsListClick(Sender: TObject);
var
  sCommand, sRoomNum, sFinish, sMaterial, sJobNum, sRoomName: String;
  sOpeningID, sRoomID, sHinging, sPiece, sDescription, sCabID: String;
  sWidth, sLength, sSection, sMaterialID, sHingeType, sHingeLocation, sCabNum: String;
  sRoomCab, sDoorLabel, sFilePath, sCabwareName, sDoorFileName, sCSVPath : String;
  fci, fci2, scheduleFilter: TcxFilterCriteriaItemList;
  sDrawerFileName, sDrawerCSVPath : string;
  iQuantity, i : Integer;
  s, sr, stest : TStringList;
  J: Integer;
begin
  Screen.Cursor := crHourGlass;
  datCSV.DisableControls;

  if edJobNum.Text = '' then
  begin
    MessageDlg('Please enter a Job# before you begin.', mtError, [mbOK], 0);
    Screen.Cursor := crDefault;
    datCSV.EnableControls;
    exit;
  end;

  dmMain.qryExtraQry.Close;
  dmMain.qryExtraQry.sql.Clear;
  dmMain.qryExtraQry.sql.Add('SELECT * FROM ProTable WHERE jobnum like '''+edJobNum.Text+''' ');
  dmMain.qryExtraQry.Open;
  if dmMain.qryExtraQry.RecordCount > 0 then
  begin
    MessageDlg('This job has already been pushed to ProTable.', mtError, [mbOK], 0);
  end
  else
  begin
    sFilePath := 'C:\Planit\Reports\cutlist.mdb';

    // now open the access mdb file
    with dmMain.connMDB do
    begin
      Close;
      ConnectionString := 'Provider=Microsoft.Jet.OLEDB.4.0;Data Source=' + sFilePath;
      Open;
    end;    // with

    //***************************Get Doors & Drawer Faces Parts List*****************************
    sJobNum := edJobNum.Text;

    with dmMain.qryParser2 do   //get name and path for cabwarefile
    begin
      Close;
      SQL.Clear;
      sql.Add('select Name, Path from Job where recnum = 1 ');
      Open;
      sCabwareName := FieldByName('Name').AsString;
      sDoorFileName := FieldByName('Path').AsString;
      sDoorFileName := 'D'+RightStr(sDoorFileName, POS('\', ReverseString(sDoorFileName))-2);   //get last half of path name
      sDoorFileName := LeftStr(sDoorFileName, POS('.', sDoorFileName))+'csv';          //change .job to .csv

      sDrawerFileName := FieldByName('Path').AsString;
      sDrawerFileName := 'W'+RightStr(sDrawerFileName, POS('\', ReverseString(sDrawerFileName))-2);   //get last half of path name
      sDrawerFileName := LeftStr(sDrawerFileName, POS('.', sDrawerFileName))+'csv';          //change .job to .csv

      sCSVPath := FieldByName('Path').AsString;
      sCSVPath := LeftStr(sCSVPath, Length(sCSVPath) - POS('\', reversestring(sCSVPath))+1);
    end;

    //find extra stand-alone records to post
    with dmMain.qryExtraQry do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Protable_Variables ');
      Open;
      sDoorLabel    := FieldValues['Door_Filename'];
    end;

    //insert order id record
    sCommand := 'INSERT INTO ProTable([jobnum],[hingetype]) ';
    sCommand := sCommand + 'VALUES('''+sJobNum + ''', '''+sDoorLabel+''') ';
    dmMain.cmdJobInfo.CommandText := sCommand;
    dmMain.cmdJobInfo.Execute;

    datCSV.Open;

    s := TStringList.Create;
    sr := TStringList.Create;
    stest := TStringList.Create;
    sr.Delimiter := ',';
    sr.StrictDelimiter := True;
    s.LoadFromFile(sCSVPath + sDoorFileName);

    for I := 0 to s.Count - 1  do
    begin
      datCSV.Insert;
      sr.DelimitedText := StringReplace(s[I],'"','',[rfReplaceAll]);

      for J := 0 to sr.Count - 1 do
      begin
        stest.DelimitedText := sr[J];
        datCSV.Fields[J+1].AsString :=  sr[J];
      end;
      datCSV.Post;
    end;

    s.Free;
    sr.Free;

    with gvCSVParser.DataController.Filter do
    begin
      Root.Clear;
      fci := Root.AddItemList(fboAnd);
      fci.AddItem(gvCSVParserColumn9, foNotLike, '00%', '00%');
      fci.AddItem(gvCSVParserColumn9, foNotLike, 'APPLIANCE FRAME%', 'APPLIANCE FRAME%');
      fci.AddItem(gvCSVParserColumn9, foNotLike, 'APPLIANCE FRM%', 'APPLIANCE FRM%');
      fci.AddItem(gvCSVParserColumn9, foNotLike, 'INSET W/%','INSET W/%');
      fci.AddItem(gvCSVParserColumn9, foNotLike, 'RAISED','RAISED');
      fci.AddItem(gvCSVParserColumn9, foNotLike, 'SHAKER%','SHAKER%');
      fci.AddItem(gvCSVParserColumn9, foNotLike, '1-1/2%', '1-1/2%');
      fci.AddItem(gvCSVParserColumn9, foNotLike, 'BEAD BOARD%','BEAD BOARD%');
      fci.AddItem(gvCSVParserColumn9, foNotLike, 'BRENTWOOD%','BRENTWOOD%');
      fci.AddItem(gvCSVParserColumn9, foNotLike, 'CUT FOR GL%','CUT FOR GL%');
      Active := True;
    end;

    datCSV.EnableControls;
    for i := 0 to gvCSVParser.DataController.RowCount - 1 do
    begin
      sLength := GetDecimal(datCSV.FieldByName('Col6').AsString);
      sDescription := datCSV.FieldByName('Col9').AsString;

      if ((POS('APPLIED FE',sDescription) = 0) or (POS('APL FE',sDescription) = 0)) or
        (((POS('APPLIED FE',sDescription) > 0) or (POS('APL FE',sDescription) > 0)) and (StrToFloat(sLength) <= 60)) then
      begin
        iQuantity := 1;
        if ((POS('APPLIED FE',sDescription) > 0) or (POS('APL FE',sDescription) > 0)) then
        begin
          sPiece := 'Applied End';
          sWidth := GetDecimal(datCSV.FieldByName('Col7').AsString);
        end
        else
        begin
          sPiece := 'Door';
          sWidth := GetDecimal(datCSV.FieldByName('Col5').AsString);
        end;


        if Pos('DOOR',UpperCase(datCSV.FieldByName('Col9').AsString)) > 0 then
          sPiece := 'Applied End';

        sLength := GetDecimal(datCSV.FieldByName('Col8').AsString);

        sRoomName := datCSV.FieldByName('Col2').AsString;
        sMaterialID := datCSV.FieldByName('Col10').AsString;
        sDescription := datCSV.FieldByName('Col9').AsString;

  //      sSection := ''; //blank section for doors
        sSection := RightStr(datCSV.FieldByName('Col3').AsString,POS('[',ReverseString(datCSV.FieldByName('Col3').AsString))-1);
        sSection := LeftStr(sSection, Length(sSection)-1);  //strip out remaining bracket
        if Length(sSection) > 0 then sSection := '('+sSection+')';
        sSection := CleanSection(sSection);

        sRoomNum := LeftStr(datCSV.FieldByName('Col3').AsString,POS('-',datCSV.FieldByName('Col3').AsString)-1);
        sRoomCab := LeftStr(datCSV.FieldByName('Col3').AsString,POS('[',datCSV.FieldByName('Col3').AsString)-1);

        sHinging    := datCSV.FieldByName('Col30').AsString;

        if datCSV.FieldByName('Col4').AsString = '1 of 2:' then sHinging := 'Left';
        if datCSV.FieldByName('Col4').AsString = '2 of 2:' then sHinging := 'Right';

        if not((sHinging = 'Left') or (sHinging = 'Right')) then sHinging := '';

  //      if (sRoomCab[Length(sRoomCab)] in ['A'..'Z']) then sRoomCab := LeftStr(sRoomCab, Length(sRoomCab)-1);

        sCabNum := RightStr(sRoomCab, POS('-',ReverseString(sRoomCab))-1);

        with dmMain.qryParser2 do
        begin
          //ROOM-NUM
          Close;
          SQL.Clear;
          SQL.Add('SELECT CabinetExterior, DoorHinges FROM Room WHERE RoomNum = '+sRoomNum+' ');
          Open;

          sFinish     := FieldByName('CabinetExterior').AsString;
          if sPiece = 'Door' then
            sHingeType  := FieldByName('DoorHinges').AsString
          else
            sHingeType  := '';

          sCommand := 'INSERT INTO ProTable([jobnum],[piece],[description],[qty],[width],[length],[roomcab],[section],[finish],[material],[hingelocation],[hingetype],[topbore],[bottombore]) ';
          sCommand := sCommand + 'VALUES('''+sJobNum + ''', '''+sPiece+''', '''+sDescription+''' , '''+IntToStr(iQuantity)+''', '''+sWidth+''','''+sLength+''', '''+sRoomCab+''', '''+sSection+''', ';
          sCommand := sCommand + ''''+sFinish+''', '''+sMaterialID+''', '''+sHinging+''', '''+sHingeType+''', ''4.5'', ''4.5'' ) ';
          dmMain.cmdJobInfo.CommandText := sCommand;
          dmMain.cmdJobInfo.Execute;
        end;
      end;
      gvCSVParser.DataController.GotoNext
    end;
    datCSV.First;

    datCSV.Close;
    datCSV.Open;

    s := TStringList.Create;
    sr := TStringList.Create;
    stest := TStringList.Create;
    sr.Delimiter := ',';
    sr.StrictDelimiter := True;
    s.LoadFromFile(sCSVPath + sDrawerFileName);

    for I := 0 to s.Count - 1  do
    begin
      datCSV.Insert;
      sr.DelimitedText := StringReplace(s[I],'"','',[rfReplaceAll]);

      for J := 0 to sr.Count - 1 do
      begin
        stest.DelimitedText := sr[J];
        datCSV.Fields[J+1].AsString :=  sr[J];
      end;
      datCSV.Post;
    end;
    s.Free;
    sr.Free;

    with gvCSVParser.DataController.Filter do
    begin
      Root.Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(gvCSVParserColumn9, foNotLike, '00%', '00%');
      Active := True;
    end;

    for i := 0 to gvCSVParser.DataController.RowCount - 1 do
    begin
      iQuantity := 1;
      sPiece := 'Drawer Face';
      sWidth := GetDecimal(datCSV.FieldByName('Col5').AsString);
      sLength := GetDecimal(datCSV.FieldByName('Col6').AsString);
      sRoomName := datCSV.FieldByName('Col2').AsString;
      sMaterialID := datCSV.FieldByName('Col10').AsString;
      sDescription := datCSV.FieldByName('Col9').AsString;


      sHinging    := datCSV.FieldByName('Col30').AsString;

      sSection := RightStr(datCSV.FieldByName('Col3').AsString,POS('[',ReverseString(datCSV.FieldByName('Col3').AsString))-1);
      sSection := LeftStr(sSection, Length(sSection)-1);  //strip out remaining bracket
      sSection := '('+sSection+')';
      sSection := CleanSection(sSection);

      sRoomNum := LeftStr(datCSV.FieldByName('Col3').AsString,POS('-',datCSV.FieldByName('Col3').AsString)-1);
      sRoomCab := LeftStr(datCSV.FieldByName('Col3').AsString,POS('[',datCSV.FieldByName('Col3').AsString)-1);

      if (sRoomCab[Length(sRoomCab)] in ['A'..'Z']) then sRoomCab := LeftStr(sRoomCab, Length(sRoomCab)-1);

      sCabNum := RightStr(sRoomCab, POS('-',ReverseString(sRoomCab))-1);

      with dmMain.qryParser2 do
      begin

        //ROOM-NUM
        Close;
        SQL.Clear;
        SQL.Add('SELECT CabinetExterior, DoorHinges FROM Room WHERE RoomNum = '+sRoomNum+' ');
        Open;

        sFinish     := FieldByName('CabinetExterior').AsString;
        //sHingeType  := FieldByName('DoorHinges').AsString;
        sHingeType  := '';

        sCommand := 'INSERT INTO ProTable([jobnum],[piece],[description],[qty],[width],[length],[roomcab],[section],[finish],[material],[hingelocation],[hingetype]) ';
        sCommand := sCommand + 'VALUES('''+sJobNum + ''', '''+sPiece+''', '''+sDescription+''' , '''+IntToStr(iQuantity)+''', '''+sWidth+''','''+sLength+''', '''+sRoomCab+''', '''+sSection+''', ';
        sCommand := sCommand + ''''+sFinish+''', '''+sMaterialID+''', '''+sHinging+''', '''+sHingeType+''') ';
        dmMain.cmdJobInfo.CommandText := sCommand;
        dmMain.cmdJobInfo.Execute;
      end;

      gvCSVParser.DataController.GotoNext
    end;

  {$region 'Grid Loop'}
  //  gvCSVParser.dataController.RowCount;
  //  with gvCSVParser.dataController do
  //  begin
  //    for i := 0 to rowcount - 1 do
  //    begin
  //      iQuantity := 1;
  //      sPiece := 'Drawer Face';
  //      sWidth := GetDecimal(datCSV.FieldByName('Col5').AsString);
  //      sLength := GetDecimal(datCSV.FieldByName('Col6').AsString);
  //      sRoomName := datCSV.FieldByName('Col2').AsString;
  //      sMaterialID := datCSV.FieldByName('Col10').AsString;
  //      sDescription := datCSV.FieldByName('Col9').AsString;
  //      sHinging    := datCSV.FieldByName('Col31').AsString;
  //
  //      sSection := RightStr(datCSV.FieldByName('Col3').AsString,POS('[',ReverseString(datCSV.FieldByName('Col3').AsString))-1);
  //      sSection := LeftStr(sSection, Length(sSection)-1);  //strip out remaining bracket
  //      sSection := '('+sSection+')';
  //
  //      sRoomNum := LeftStr(datCSV.FieldByName('Col3').AsString,POS('-',datCSV.FieldByName('Col3').AsString)-1);
  //      sRoomCab := LeftStr(datCSV.FieldByName('Col3').AsString,POS('[',datCSV.FieldByName('Col3').AsString)-1);
  //
  //      if (sRoomCab[Length(sRoomCab)] in ['A'..'Z']) then sRoomCab := LeftStr(sRoomCab, Length(sRoomCab)-1);
  //
  //      sCabNum := RightStr(sRoomCab, POS('-',ReverseString(sRoomCab))-1);
  //
  //      with dmMain.qryParser2 do
  //      begin
  //
  //        //ROOM-NUM
  //        Close;
  //        SQL.Clear;
  //        SQL.Add('SELECT CabinetExterior, DoorHinges FROM Room WHERE RoomNum = '+sRoomNum+' ');
  //        Open;
  //
  //        sFinish     := FieldByName('CabinetExterior').AsString;
  //        sHingeType  := FieldByName('DoorHinges').AsString;
  //
  //        sCommand := 'INSERT INTO ProTable([jobnum],[piece],[description],[qty],[width],[length],[roomcab],[section],[finish],[material],[hingelocation],[hingetype]) ';
  //        sCommand := sCommand + 'VALUES('''+sJobNum + ''', '''+sPiece+''', '''+sDescription+''' , '''+IntToStr(iQuantity)+''', '''+sWidth+''','''+sLength+''', '''+sRoomCab+''', '''+sSection+''', ';
  //        sCommand := sCommand + ''''+sFinish+''', '''+sMaterialID+''', '''+sHinging+''', '''+sHingeType+''') ';
  //        dmMain.cmdJobInfo.CommandText := sCommand;
  //        dmMain.cmdJobInfo.Execute;
  //      end;
  //
  //      GoToNext;
  //    end;
  //  end;
  {$endregion}

  {$region 'Commented out, to be replaced by csv file - MT'}
  //    //DOOR(42), DRAWER FACES(35)
  //  with dmMain.qryParser do
  //  begin
  //    Close;
  //    SQL.Clear;
  //    SQL.Add('SELECT * FROM Piece ');
  //    SQL.Add(' WHERE (Description NOT LIKE ''00%'') AND ((PieceType like ''42'') OR (PieceType like ''35'') ');
  //    SQL.Add(' OR ((PieceType like ''55'') AND (Description LIKE ''%DOOR''))) ');
  //
  //    Open;
  //    First;
  //
  //    //WIDTH, LENGTH, QTY, SECTION, CAB#
  //    while Not dmMain.qryParser.Eof do
  //    begin
  //      iQuantity     := FieldByName('Quantity').AsInteger;
  //      sWidth        := FieldByName('FinishedWidth').AsString;
  //      sLength       := FieldByName('FinishedLength').AsString;
  //      sSection      := FieldByName('SectionLabel').AsString;
  //      sOpeningID    := FieldByName('OpeningID').AsString;
  //      sRoomID       := FieldByName('RoomID').AsString;
  //      sCabID        := FieldByName('CabinetID').AsString;
  //      sMaterialID   := FieldByName('MaterialID').AsString;
  //      sPiece        := FieldByName('PieceType').AsString;
  //      if sPiece = '42' then sPiece := 'Door';
  //      if sPiece = '35' then sPiece := 'Drawer Face';
  //      if sPiece = '55' then sPiece := 'Door';
  //      sDescription  := FieldByName('Description').AsString;
  //
  //      with dmMain.qryParser2 do
  //      begin
  //
  //        //ROOM-NUM
  //        Close;
  //        SQL.Clear;
  //        SQL.Add('SELECT RoomNum FROM Room WHERE RecNum = '+sRoomID+' ');
  //        Open;
  //        sRoomNum := FieldByName('RoomNum').AsString;
  //
  //        //CAB-NUM
  //        Close;
  //        SQL.Clear;
  //        SQL.Add('SELECT CabNum FROM Cabinet WHERE RecNum = '+sCabID+' ');
  //        Open;
  //        sCabNum := FieldByName('CabNum').AsString;
  //        sRoomCab:= sRoomNum + '-' + sCabNum;
  //
  //        //HINGING, DESCRIPTION
  //        Close;
  //        SQL.Clear;
  //        SQL.Add('SELECT Hinging FROM Door WHERE OpeningID = '+sOpeningID+' ');
  //        Open;
  //        sHinging    := FieldByName('Hinging').AsString;
  //
  //        //ROOM NUM, FINISH, HINGE TYPE
  //        Close;
  //        SQL.Clear;
  //        SQL.Add('SELECT Name, CabinetExterior, DoorHinges FROM Room WHERE RoomNum = '+sRoomNum+' ');
  //        Open;
  //        sRoomName   := FieldByName('Name').AsString;
  //        sFinish     := FieldByName('CabinetExterior').AsString;
  //        sHingeType  := FieldByName('DoorHinges').AsString;
  //
  //        //MATERIAL
  //        Close;
  //        SQL.Clear;
  //        SQL.Add('SELECT Name FROM Material WHERE MaterialID = '+sMaterialID+' ');
  //        Open;
  //        sMaterial:= FieldByName('Name').AsString;
  //
  //        sCommand := 'INSERT INTO ProTable([jobnum],[piece],[description],[qty],[width],[length],[roomcab],[section],[finish],[material],[hingelocation],[hingetype]) ';
  //        sCommand := sCommand + 'VALUES('''+sJobNum + ''' , '''+sPiece+''' , '''+sDescription + ''' , '''+IntToStr(iQuantity) + '''  , '''+sWidth + ''','''+sLength+ ''' , '' ''+ '''+sRoomCab+''',  '' ''+ ''' +sSection+''', ';
  //        sCommand := sCommand + ''''+sFinish+''', '''+sMaterial+''', '''+sHinging+''', '''+sHingeType+''') ';
  //        dmMain.cmdJobInfo.CommandText := sCommand;
  //        dmMain.cmdJobInfo.Execute;
  //      end;
  //      dmMain.qryParser.Next;
  //    end;
  //  end;    // with
  {$endregion}

    with dmMain.qryPartsList do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM ProTable WHERE ((jobnum = '''+sJobNum+''') and (exportdate is null))  ORDER BY Piece, Description, Material, length DESC, width DESC ');
      Open;
    end;

    btnDoorDrawerPartsList.Enabled := False;
    btnExport.Enabled := True;

  end;

  datCSV.EnableControls;
  Screen.Cursor := crDefault;
end;

procedure TfrmDoors.btnExportClick(Sender: TObject);
var
  sCommand : String;
begin
  with gvDoors do
  begin
    DataController.ClearSorting(false);
    DataController.ChangeSorting(gvDoorskeyid.Index,TcxDataSortOrder.soAscending);
  end;

  SaveDialog1.FileName := sJobNumFull;

  if SaveDialog1.Execute then
    ExportGridToCSV(SaveDialog1.FileName, cxGrid1);

  //post exported dates to exported records
  sCommand :=
    'UPDATE ProTable SET exportdate = '''+DateToStr(Now)+
    ''' WHERE ((jobnum = '''+edJobNum.Text+''') and (exportdate is null)) ';
  dmMain.cmdJobInfo.CommandText := sCommand;
  dmMain.cmdJobInfo.Execute;

  btnExport.Enabled := False;
end;

procedure TfrmDoors.btnViewClick(Sender: TObject);
begin
  Toolbar1.SetFocus;

  if edDeleteJobNum.Text = '' then
  begin
    MessageDlg('Please enter a Job #.', mtWarning, [mbOK], 0);
    edDeleteJobNum.SetFocus;
    exit;
  end;

  sJobNumFull := edDeletejobNum.Text;

  with dmMain.qryPartsList do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM ProTable WHERE ((jobnum = '''+edDeleteJobNum.Text+'''))  ORDER BY Piece, Description, Material, length DESC, width DESC ');
    Open;
  end;

  edDeleteJobNum.Clear;
end;

function TfrmDoors.CleanSection(const aSection: String): String;
var
  i: integer;
  s: string;
begin
  for i := 1 to length(aSection) do
  begin
    if aSection[i] in ['0'..'9'] then s := s + aSection[i];
  end;

  if Length(s) > 0 then
    Result := ''
  else
    Result := aSection;
end;

procedure TfrmDoors.datCSVFileGetFieldData(Sender: TObject; UserTag: Integer;
  UserData: Pointer; FieldName: string; var Value: string);
begin
  Value := StringReplace(Value,'"','',[rfReplaceAll]);
end;

procedure TfrmDoors.FormShow(Sender: TObject);
var
  I: Integer;
begin
//  cxPageControl1.HideTabs := True;

  ToolBar1.SetFocus;
  btnExport.Enabled := True;
  edJobNum.Text := sJobNumFull;
  dmMain.qryPartsList.Close;
//  with dmMain.qryPartsList do
//  begin
//    Close;
//    sql.Clear;
//    sql.Add('SELECT * FROM ProTable WHERE ((jobnum = '''+sJobNumFull+''') and (exportdate is null))  ORDER BY Piece, Description, Material, length DESC, width DESC ');
//    Open;
//  end;

  for I := 1 to 42 do
  begin
    with datCSV.FieldDefs.AddFieldDef do
    begin
      Name := 'COL'+IntToStr(I);
      DataType := ftString;
      Size := 80;
      Required := False;
      CreateField(datCSV);
    end;
  end;
end;

procedure TfrmDoors.gvDoorshinge_locationGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  if AText = '0' then AText := 'None';
  if AText = '1' then AText := 'Left';
  if AText = '2' then AText := 'Right';
  if AText = '3' then AText := 'Pair';
  if AText = '4' then AText := 'Top';
  if AText = '5' then AText := 'Bottom';
  if AText = ''  then AText := '';
end;

function TfrmDoors.GetDecimal(AValue: string): string;
var aFraction : string;
    aConstant, aNumerator, aDenominator : real;
begin
  result := '';
  if ContainsText(AValue,'/') = True  then
  begin
    aConstant := StrToFloat(LeftStr(AValue, POS(' ',AValue)));
    aFraction := RightStr(AValue, POS(' ',ReverseString(AValue)));
    aNumerator := StrToFloat((LeftStr(aFraction, POS('/',aFraction)-1)));
    aDenominator := StrToFloat((RightStr(aFraction, POS('/',ReverseString(aFraction))-1)));
    result := FloatToStr(aConstant+aNumerator/aDenominator);
  end
  else result := AValue;
end;

end.
