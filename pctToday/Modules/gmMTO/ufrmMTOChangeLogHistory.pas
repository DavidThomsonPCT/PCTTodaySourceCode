unit ufrmMTOChangeLogHistory;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxCalendar, cxTextEdit, Grids, DBGrids,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, cxContainer, cxDBEdit,
  StdCtrls, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, dxUIAClasses, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.AppEvnts;

type
  TfrmMTOChangeLogHistory = class(TPCTSecureForm)
    Panel1: TPanel;
    Panel2: TPanel;
    dsChangeLogHistory: TDataSource;
    tvHistory: TcxGridDBTableView;
    lvHistory: TcxGridLevel;
    grdHistory: TcxGrid;
    tvHistoryChanged_Mfg_Start: TcxGridDBColumn;
    tvHistoryLogInDate: TcxGridDBColumn;
    tvHistoryLoggedInBy: TcxGridDBColumn;
    tvHistoryWhenChanged: TcxGridDBColumn;
    Label1: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label2: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label3: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBTextEdit4: TcxDBTextEdit;
    Label4: TLabel;
    cxDBTextEdit5: TcxDBTextEdit;
    Label5: TLabel;
    Label6: TLabel;
    cxDBTextEdit6: TcxDBTextEdit;
    qryChangeLogHistory: TFDQuery;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FMTOID: Integer;
    procedure SetMTOID(const Value: Integer);
    { Private declarations }
  public
    { Public declarations }
    property MTOID: Integer read FMTOID write SetMTOID;    
  end;

var
  frmMTOChangeLogHistory: TfrmMTOChangeLogHistory;

implementation

uses udmMTO;

{$R *.dfm}

{ TfrmChangeLogHistory }

procedure TfrmMTOChangeLogHistory.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;

end;

procedure TfrmMTOChangeLogHistory.FormShow(Sender: TObject);
begin
  inherited;
  qryChangeLogHistory.Close;
  qryChangeLogHistory.ParamByName('MTOID').AsInteger := FMTOID;
  qryChangeLogHistory.Open;
end;

procedure TfrmMTOChangeLogHistory.SetMTOID(const Value: Integer);
begin
  FMTOID := Value;
end;

end.
