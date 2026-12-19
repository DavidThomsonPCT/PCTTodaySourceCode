unit ufrmSheetGoods;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, ExtCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, ToolWin, ComCtrls, StdCtrls, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges;

type
  TfrmSheetGoods = class(TForm)
    pnlParts: TJvCaptionPanel;
    cxGrid1: TcxGrid;
    gvSheetGoods: TcxGridDBTableView;
    gvSheetGoodsID: TcxGridDBColumn;
    gvSheetGoodsJobID: TcxGridDBColumn;
    gvSheetGoodsItem: TcxGridDBColumn;
    gvSheetGoodsMaterial: TcxGridDBColumn;
    gvSheetGoodsQty: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    edJobNum: TEdit;
    ToolButton3: TToolButton;
    Label2: TLabel;
    btnSheetGoods: TToolButton;
    ToolButton2: TToolButton;
    procedure FormShow(Sender: TObject);
    procedure btnSheetGoodsClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID, sJobNumFull : String;
  end;

var
  frmSheetGoods: TfrmSheetGoods;

implementation

uses
  udmMain;

{$R *.dfm}

procedure TfrmSheetGoods.btnSheetGoodsClick(Sender: TObject);
var
  sCommand, sMaterial, sFilePath : String;
  iWidth, iLength, iTotalArea : Integer;
begin

  sFilePath := 'C:\Planit\Reports\cutlist.mdb';

  // now open the access mdb file
  with dmMain.connMDB do
  begin
    Close;
    ConnectionString := 'Provider=Microsoft.Jet.OLEDB.4.0;Data Source=' + sFilePath;
    Open;
  end;    // with

  //***************************Get SHEET GOODS Parts List*****************************

  with dmMain.qryParser do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT PanelSize.Width, PanelSize.Length, MaterialTotals.Name, MaterialTotals.TotalArea ');
    sql.Add('FROM PanelSize INNER JOIN MaterialTotals ON PanelSize.MaterialID = MaterialTotals.MaterialID ');
    Open;
    First;

    //WIDTH, LENGTH, QTY, SECTION, CAB#
    while Not dmMain.qryParser.Eof do
    begin
      iWidth        := (FieldByName('Width').AsInteger) ;
      iLength       := (FieldByName('Length').AsInteger) ;
      iTotalArea    := FieldByName('TotalArea').AsInteger;
      sMaterial     := FieldByName('Name').AsString;

      sCommand := 'INSERT INTO JobMaterials(JobID, Item, Material, Width, Length, TotalArea) ';
      sCommand := sCommand + 'VALUES('''+sJobID + ''' , ''Sheet Goods'' , '''+sMaterial + ''' , '''+IntToStr(iWidth) + ''', '''+IntToStr(iLength) + ''', '''+IntToStr(iTotalArea) + ''')  ';
      dmMain.adoCommand2.CommandText := sCommand;
      dmMain.adoCommand2.Execute;
      dmMain.qryParser.Next;
    end;
  end;

  with dmMain.qrySheetGoods do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM JobMaterials WHERE (jobID = '''+sJobID+''') ');
    Open;
  end;

  btnSheetGoods.Enabled := False;
end;

procedure TfrmSheetGoods.FormShow(Sender: TObject);
begin
  ToolBar1.SetFocus;
  edJobNum.Text := sJobNumFull;
  btnSheetGoods.Click;
end;

end.
