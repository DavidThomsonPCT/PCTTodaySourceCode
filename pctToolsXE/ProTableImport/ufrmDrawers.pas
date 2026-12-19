unit ufrmDrawers;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, ToolWin, cxStyles, dxSkinsCore, 
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  dxUIAClasses, dxScrollbarAnnotations, System.UITypes;

type
  TfrmDrawers = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    edJobNum: TEdit;
    ToolButton3: TToolButton;
    Label2: TLabel;
    btnDrawerBoxPartsList: TToolButton;
    btnExport2: TToolButton;
    ToolButton2: TToolButton;
    pnlBoxes: TJvCaptionPanel;
    cxGrid2: TcxGrid;
    gvBoxes: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    gvBoxesdepth: TcxGridDBColumn;
    cxGridDBColumn8: TcxGridDBColumn;
    gvBoxesslidetype: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    SaveDialog2: TSaveDialog;
    procedure btnDrawerBoxPartsListClick(Sender: TObject);
    procedure btnExport2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobNumFull, sJobNum, sJobNum2  : String;
  end;

var
  frmDrawers: TfrmDrawers;

implementation

uses
  udmMain, cxGridExportLink;

{$R *.dfm}

procedure TfrmDrawers.btnDrawerBoxPartsListClick(Sender: TObject);
var
  sCommand, sRoomNum, sRoomName, sOpeningID,sPiece: String;
  sDescription, sOpening, sSection, sSlideType, sCabNum, sRoomCab : String;
  sDrawerLabel, sFilePath  : String;
  iQuantity : Integer; fHeight, fWidth, fLength, fThickness : Variant;
begin
  if edJobNum.Text = '' then
  begin
    MessageDlg('Please enter a Job# before you begin.', mtError, [mbOK], 0);
    exit;
  end;


  sFilePath := 'C:\Planit\Reports\cutlist.mdb';

  // now open the access mdb file
  with dmMain.connMDB do
  begin
    Close;
    ConnectionString := 'Provider=Microsoft.Jet.OLEDB.4.0;Data Source=' + sFilePath;
    Open;
  end;    // with

  //***************************Get Drawer Boxes Parts List*****************************
  sJobNum := edJobNum.Text;

  //find Label Info
  with dmMain.qryExtraQry do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Protable_Variables ');
    Open;
    sDrawerLabel  := FieldValues['Drawer_Filename'];
  end;

  sJobNum2 := sJobNum + ' (DB)';
  //insert order id record
  sCommand := 'INSERT INTO ProTable_Boxes([jobnum],[slidetype]) ';
  sCommand := sCommand + 'VALUES('''+sJobNum2+''', '''+sDrawerLabel+''') ';
  dmMain.cmdJobInfo.CommandText := sCommand;
  dmMain.cmdJobInfo.Execute;

  //DRAWER BOXES
  with dmMain.qryParser do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT [DrawerBox Query].BoxName AS Description, [DrawerBox Query].EndQuantity AS Quantity, [DrawerBox Query].SideWidth AS Height, [DrawerBox Query].EndLength AS Width, ');
    sql.Add('[DrawerBox Query].SideLength AS Length, Material.Thickness AS Thickness, [DrawerBox Query].RoomNum AS RoomNum, [DrawerBox Query].CabNum AS CabNum, [DrawerBox Query].DrawerNumber AS Opening, ');
    sql.Add('[DrawerBox Query].Slide AS SlideType, [DrawerBox Query].SideMaterial FROM [DrawerBox Query] INNER JOIN Material ON [DrawerBox Query].EndMaterial = Material.Name');
    sql.Add('WHERE [DrawerBox Query].SideMaterial like ''%BUYOUT%'' ');
    Open;
    First;
    while Not dmMain.qryParser.Eof do
    begin
      iQuantity     := FieldByName('Quantity').AsInteger;
      fHeight       := FieldByName('Height').AsFloat;
      fLength       := FieldByName('Length').AsFloat;
      sRoomNum      := FieldByName('RoomNum').AsString;
      sCabNum       := FieldByName('CabNum').AsString;
      sPiece        := 'Drawer Box';
      sOpening      := FieldByName('Opening').AsString;
      sRoomCab      := sRoomNum + '-' + sCabNum + '(' + sOpening + ')';
      sDescription  := FieldByName('Description').AsString;
      sSlideType    := FieldByName('SlideType').AsString;
      fThickness    := FieldByName('Thickness').AsFloat;
      fThickness    := ((fThickness) * 2);
      fWidth        := FieldByName('Width').AsFloat;
      fWidth        := ((fWidth) +  (fThickness));
      //INSERT EACH PART RECORD INTO TABLE
      sCommand := 'INSERT INTO ProTable_Boxes([jobnum],[piece],[description],[qty],[height],[width],[length],[roomcab_opening],[slidetype]) ';
      sCommand := sCommand + 'VALUES('''+sJobNum + ''' , '''+sPiece+''' , '''+sDescription + ''' , '''+IntToStr(iQuantity) + ''' ,'''+VarToStr(fHeight) +''','''+VarToStr(fWidth)+ ''','''+VarToStr(fLength)+''','' ''+ '''+sRoomCab+''', '''+sSlideType+''') ';
      dmMain.cmdJobInfo.CommandText := sCommand;
      dmMain.cmdJobInfo.Execute;
      //GO TO NEXT RECORD
      dmMain.qryParser.Next;
    end;

    //SHOW INSERTED RECORDS ON GRID
    with dmMain.qryBoxesList do
    begin
      Close;
      sql.Clear;
      sql.Add(
        'SELECT * FROM ProTable_Boxes WHERE (((jobnum = '''+sJobNum+''') OR (jobnum = '''+sJobNum2+
        ''')) and (exportdate is null)) ORDER BY Piece, Description, length DESC, width DESC '
        );
      Open;
    end;
    btnDrawerBoxPartsList.Enabled := False;
  end;
end;

procedure TfrmDrawers.btnExport2Click(Sender: TObject);
var
  sCommand : String;
begin
  SaveDialog2.FileName := sJobNumFull;

  if SaveDialog2.Execute then
    ExportGridToText(edJobNum.Text, cxGrid2, True, True, ',', '', '', 'csv');

  //post exported dates to exported records
  sCommand :=
    'UPDATE ProTable_Boxes SET exportdate = '''+DateToStr(Now)+
    ''' WHERE (((jobnum = '''+sJobNum+''') OR (jobnum = '''+sJobNum2+'''))  and (exportdate is null)) ';
  dmMain.cmdJobInfo.CommandText := sCommand;
  dmMain.cmdJobInfo.Execute;

  btnExport2.Enabled := False;
//  bExport1 := True;
//  btnClear1.Click;
end;

procedure TfrmDrawers.FormShow(Sender: TObject);
begin
  ToolBar1.SetFocus;
  btnExport2.Enabled := True;
  edJobNum.Text := sJobNumFull;
  dmMain.qryBoxesList.Close;
end;

end.
