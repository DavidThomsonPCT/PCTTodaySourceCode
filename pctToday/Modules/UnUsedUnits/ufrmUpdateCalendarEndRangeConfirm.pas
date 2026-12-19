unit ufrmUpdateCalendarEndRangeConfirm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, StdCtrls,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, ADODB, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, ExtCtrls;

type
  TfrmCalendarEndRangeForm = class(TForm)
    Panel2: TPanel;
    btnYes: TButton;
    btnNo: TButton;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    dsUpdateEndRanges: TDataSource;
    tvCalendarDays: TcxGridDBColumn;
    tvOldEndRange: TcxGridDBColumn;
    tvNewEndRange: TcxGridDBColumn;
    panel1: TPanel;
    Panel3: TPanel;
    Label1: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FQry: TADODataSet;
    function GetQry: TADODataSet;
    { Private declarations }
  public
    { Public declarations }
    property Qry: TADODataSet read GetQry write FQry;
  end;

var
  frmCalendarEndRangeForm: TfrmCalendarEndRangeForm;

implementation

uses udmMfgQuantities;

{$R *.dfm}

{ TufrmCalendarEndRangeForm }

procedure TfrmCalendarEndRangeForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Qry.Free;
end;

procedure TfrmCalendarEndRangeForm.FormCreate(Sender: TObject);
begin
  Qry := TADODataSet.Create(nil);
  dsUpdateEndRanges.DataSet := Qry;
end;

function TfrmCalendarEndRangeForm.GetQry: TADODataSet;
begin
  Result := FQry;
end;

end.
