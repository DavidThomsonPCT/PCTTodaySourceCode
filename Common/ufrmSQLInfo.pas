{
  Unit to display a form showing SQL information associated with a passed grid.
  By: Stan Lieberson
  23 Sep 2009

  In the calling program, create TfrmSQLInfo (don't have it set as auto-created)
  then set frmSQLInfo.G to the calling program's GDBTableView1 property,
  then call .ShowModal, e.g.:
  ...
  frmSQLInfo := tfrmSQLInfo.Create(Form1);
  frmSQLInfo.G := GDBTableView1;
  frmSQLInfo.ShowModal;
  ...                   
}
unit ufrmSQLInfo;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, {dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter,} cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvPanel, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, {cxGrid,} StdCtrls,
  Buttons, Grids;

type
  TfrmSQLInfo = class(TForm)
    mmo: TMemo;
    bbExit: TBitBtn;
    sgFields: TStringGrid;
    tmr: TTimer;
    procedure FormShow(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormCanResize(Sender: TObject; var NewWidth, NewHeight: Integer;
      var Resize: Boolean);
    procedure tmrTimer(Sender: TObject);
    procedure sgFieldsieldsDrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
  private
    { Private declarations }
  public
    { Public declarations }
    gvPassed : TcxCustomGridView;                   { passed Grid to examine }
  end;

var
  frmSQLInfo: TfrmSQLInfo;

implementation
uses adodb;

{$R *.dfm}

function FieldTypeStr ( FT : tFieldType ) : string;
var
  S : string;
begin
  case FT of
    ftString: S := 'string '+S;
    ftSmallInt: S := 'small int.';
    ftInteger: S := 'integer';
    ftWord: S := 'word';
    ftBoolean: S := 'boolean';
    ftFloat: S := 'floating-point';
    ftCurrency: S := 'money';
    ftDate: S := 'date';
    ftTime: S := 'time';
    ftDateTime: S := 'date time';
    ftAutoInc: S := 'auto inc.';
    ftBlob: S := 'blob';
    ftMemo: S := 'memo';
    ftFixedChar: S := 'fixed char '+S;
    ftWideString: S := 'wide string '+S;
    ftLargeInt: S := 'large int.';
    ftArray: S := 'array';
    ftVariant: S := 'variant';
    ftTimeStamp: S := 'dbExpress timestamp';
    ftBytes: S := 'bytes';
    ftVarBytes: S := 'var bytes';
    ftGraphic: S := 'graphic';
    ftFmtMemo: S := 'fmt memo';
    ftParadoxOLE: S := 'Paradox OLE';
    ftDBaseOle: S := 'DBase OLE';
    ftTypedBinary: S := 'typed binary';
    ftCursor: S := 'cursor';
    ftFixedWideChar: S := 'fixed wide char';
    ftWideMemo: S := 'wide memo';
    ftUnknown: S := 'unknown';
    else S := 'other';
  end; {"case"}
  result := S;
end;

procedure TfrmSQLInfo.FormCanResize(Sender: TObject; var NewWidth,
  NewHeight: Integer; var Resize: Boolean);
begin
  Resize := NewHeight > sgFields.Top+60;
end;

procedure TfrmSQLInfo.FormResize(Sender: TObject);
begin
  sgFields.Height := frmSQLInfo.ClientHeight-sgFields.Top-8;
end;

procedure TfrmSQLInfo.FormShow(Sender: TObject);
var
   S  : string;
   W  : wideString;
   R  : integer;
   I  : integer;
begin
  if gvPassed = nil then begin
    messageDlg('No grid was passed to the SQLInfo routine.',mtError,[mbOk],0);
    tmr.Enabled := true;
    EXIT;
  end;
{
  display basic info:
}
  S := gvPassed.Name;
  frmSQLInfo.Caption := 'SQL Info for '+S;
  mmo.Lines.Add(frmSQLInfo.Caption);
  mmo.Lines.Add('');
  S := intToStr(TcxGridDBTableView(gvPassed).DataController.DataSet.FieldDefs.Count);
  S := format('Grid has %d records, %d columns from %s fields.',
              [TcxGridDBTableView(gvPassed).DataController.DataSet.RecordCount,
               TcxGridDBTableView(gvPassed).ColumnCount,S]);
  mmo.Lines.Add(S);
  mmo.Lines.Add('');
  mmo.Lines.Add('The SQL:');
  mmo.Lines.Add('----------------------------');
  mmo.Lines.Add(tadoquery(TcxGridDBTableView(gvPassed).DataController.DataSource.DataSet).SQL.Text);
  mmo.Lines.Add('----------------------------');
{
  initialize field-display string grid sgFields:
}
  sgFields.RowCount := 1;
  sgFields.Cells[0,0] := '  Header name';
  sgFields.Cells[1,0] := '  Table field name';
  sgFields.Cells[2,0] := '  Field type';
  sgFields.Cells[3,0] := '  Col. width';
  sgFields.ColWidths[3] := 64;
{
  display field information:
}
  with TcxGridDBTableView(gvPassed) do begin
    for R := 0 to ColumnCount - 1 do begin
      sgFields.RowCount := sgFields.RowCount+1;
      sgFields.Cells[0,R+1] := Columns[R].Caption;
      sgFields.Cells[1,R+1] := DataController.DataSet.FieldDefs.Items[R].Name;
      sgFields.Cells[2,R+1] := FieldTypeStr(
                 DataController.DataSource.DataSet.FieldDefs.Items[R].DataType);
      sgFields.Cells[3,R+1] := intToStr(Columns[R].Width);
    end;
  end;

  sgFields.FixedRows := 1;
end;

procedure TfrmSQLInfo.sgFieldsieldsDrawCell(Sender: TObject; ACol, ARow: Integer;
  Rect: TRect; State: TGridDrawState);
begin
  if Odd(ARow) then
    (Sender as TSTringGrid).FixedColor := clInfoBk;
end;

procedure TfrmSQLInfo.tmrTimer(Sender: TObject);
begin
  tmr.Enabled := false;
  frmSQLInfo.Close;
end;

end.
